/* c1relay - the C1C2 demo data path on the board: bytes from a TCP connection are sealed
 * record by record by the PKCS#11 token on the secure core (AES-256-GCM, keys that never
 * leave it) and sent on; in the other direction records are opened and the plaintext sent on.
 *
 *   c1relay loop <port> [k]  one board alone (test and measurement). A client connects and
 *                            sends one mode byte:
 *                              'E'  then plaintext; gets records back
 *                              'D'  then records;   gets the plaintext back
 *                            Both directions use the same session keys, so what 'E' produced
 *                            'D' opens, as long as this program keeps running.
 *
 * Record on the wire: length of the ciphertext (4 bytes, big endian), IV (12), tag (16),
 * ciphertext (1 to 4096 bytes).
 *
 * The token needs about 5.4 ms for a 4 KB record and the application core about as long to
 * move 4 KB in and out of its network stack, so the two must overlap: while a record is with
 * the token, the next one is being received and the previous one sent (cx_mbx_idle).
 * Measured on the VC707 (50 MHz, 100 Mb/s link, relaytest.py, 3 MB): 447 kB/s sealing and
 * 444 kB/s opening. The limit is the application core, not the token: Linux spends about
 * 5.5 ms of processor time to take 4 KB from TCP and send 4 KB (a bare TCP echo, nettest
 * tcpecho, does 740 kB/s), and the token's copies and the calls come on top. The token
 * alone does 670 kB/s (p11bench).
 * The NIC driver should be loaded with wide=1 (64-bit accesses to its buffers): 7 % faster.
 * Needs root (/dev/mem). One connection at a time. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <errno.h>
#include <poll.h>
#include <time.h>
#include <signal.h>
#include <arpa/inet.h>
#include <netinet/tcp.h>
#include <sys/socket.h>
#include "c1p11.h"

#define REC  CX3_P11_MAX_REC
#define HDR  32u                    /* length 4, IV 12, tag 16 */
volatile uint32_t __result_block[64];

/* Input is taken from the socket in large pieces into one buffer and the records are cut
 * from it in place (a system call costs this core 20 to 50 us even when it brings nothing);
 * results go out from two buffers in turn, so that one can be sent while the next is made. */
#define KMAX 8u                     /* most records sent with one system call */
#define STG  (4u * (HDR + REC))
typedef struct {
    uint8_t  b[KMAX * (HDR + REC)] __attribute__((aligned(16)));
    unsigned len, off, nrec;        /* results up to len, sent up to off */
} rout_t;
static unsigned batch = 1;          /* records collected before they are sent together. More than one
                                       did not help on the VC707 (3 MB each way, 2026-12-29): 1: 447 kB/s,
                                       2: 426, 4: 409, 8: 376. The kernel's cost is per byte, not per call */

static uint8_t  ibuf[STG] __attribute__((aligned(16)));
static unsigned ird, ifill;         /* input consumed up to ird, filled up to ifill */
static rout_t   rout[2];
static int      src = -1, dst = -1, framed_in, in_eof, in_bad, corked;
static rout_t  *pend;               /* being sent while the token works */
static unsigned hook_skip;
static unsigned long long n_rec, n_in, n_out, t_tok, n_recv, n_send;
#ifdef CX_P11_PROF                  /* diagnostic build: where a record's time goes */
extern unsigned long long cx_p11_prof[4];
static unsigned long long t_recv, t_send;
#define TIMED(acc, call) do { unsigned long long t_ = us(); call; acc += us() - t_; } while (0)
#else
#define TIMED(acc, call) call
#endif

static unsigned long long us(void)
{ struct timespec t; clock_gettime(CLOCK_MONOTONIC, &t); return (unsigned long long)t.tv_sec * 1000000u + t.tv_nsec / 1000u; }

/* the next record of the input, if all of it has arrived: where its data starts, how long it
 * is and where the record after it starts. 'E': whatever is there, up to REC bytes */
static int next_rec(unsigned *body, unsigned *len, unsigned *end)
{
    unsigned avail = ifill - ird;
    if (!framed_in) {
        if (!avail) return 0;
        *body = ird; *len = avail < REC ? avail : REC; *end = ird + *len;
        return 1;
    }
    if (avail < HDR) return 0;
    const uint8_t *q = ibuf + ird;
    unsigned n = (unsigned)q[0] << 24 | (unsigned)q[1] << 16 | (unsigned)q[2] << 8 | q[3];
    if (n == 0 || n > REC) { in_bad = 1; return 0; }
    if (avail < HDR + n) return 0;
    *body = ird + HDR; *len = n; *end = ird + HDR + n;
    return 1;
}

/* take what the socket has, without waiting. 1 = got something. Only called when no record
 * before ird is still needed (the token has its copy by then) */
static int pump_in(void)
{
    if (in_eof || in_bad) return 0;
    if (ird == ifill) ird = ifill = 0;
    else if (ird && STG - ifill < HDR + REC) { memmove(ibuf, ibuf + ird, ifill - ird); ifill -= ird; ird = 0; }
    if (ifill == STG) return 0;
    ssize_t k;
    TIMED(t_recv, k = recv(src, ibuf + ifill, STG - ifill, MSG_DONTWAIT));
    n_recv++;
    if (k == 0) { in_eof = 1; return 0; }
    if (k < 0) { if (errno != EAGAIN && errno != EWOULDBLOCK && errno != EINTR) in_bad = 1; return 0; }
    ifill += (unsigned)k;
    return 1;
}

/* more = another result is certain to follow (a record is with the token): the kernel may then
 * hold a part-filled packet back for it. A packet costs this core about a millisecond whatever
 * its size, so short ones are worth avoiding; push() sends what is held when the input pauses. */
static int pump_out(rout_t *o, int more)
{
    if (!o || o->off == o->len) return 0;
    ssize_t k;
    TIMED(t_send, k = send(dst, o->b + o->off, o->len - o->off, MSG_DONTWAIT | MSG_NOSIGNAL | (more ? MSG_MORE : 0)));
    n_send++;
    if (k <= 0) { if (k < 0 && errno != EAGAIN && errno != EWOULDBLOCK && errno != EINTR) in_bad = 1; return 0; }
    o->off += (unsigned)k;
    if (more) corked = 1;
    return 1;
}

static void push(void)
{
    int one = 1;
    if (corked) { setsockopt(dst, IPPROTO_TCP, TCP_NODELAY, &one, sizeof one); corked = 0; }
}

/* called by the PKCS#11 client over and over while the token works on the current record:
 * send the previous result, and fetch input unless the next record is already here. Then
 * nothing until the token answers, or another look in about 1.5 ms if something is missing
 * (a poll of the mailbox takes 0.7 us). */
static void idle_hook(void)
{
    unsigned b, l, e;
    if (hook_skip) { hook_skip--; return; }
    pump_out(pend, 1);
    if (!next_rec(&b, &l, &e) || (!framed_in && l < REC)) pump_in();
    int have = next_rec(&b, &l, &e) && (framed_in || l == REC);
    int done = (!pend || pend->off == pend->len) && (have || in_eof || in_bad);
    hook_skip = done ? 0x7fffffffu : 2000;
}

static void wait_io(int want_out)
{
    struct pollfd f[2] = { { src, (short)(in_eof ? 0 : POLLIN), 0 }, { dst, (short)(want_out ? POLLOUT : 0), 0 } };
    poll(f, 2, 1000);
}

static int flush_out(rout_t *o)
{
    while (o && o->off < o->len && !in_bad) if (!pump_out(o, 0)) wait_io(1);
    return in_bad ? -1 : 0;
}

#define OK(x) do { CK_RV r_ = (x); if (r_ != CKR_OK) { fprintf(stderr, "c1relay: %s -> 0x%lx\n", #x, (unsigned long)r_); return -1; } } while (0)

static CK_SESSION_HANDLE h;
static uint8_t iv0[12];

/* session keys as a handshake would leave them, both ends in this one token */
static int keys(void)
{
    static uint8_t ek[1568], ct[1568];
    CK_BBOOL T = CK_TRUE;
    CK_ULONG n, ps = CKP_ML_KEM_1024, L = 12;
    CK_MECHANISM mk = { CKM_ML_KEM_KEY_PAIR_GEN, 0, 0 }, mkem = { CKM_ML_KEM, 0, 0 };
    CK_ATTRIBUTE pubt[] = { { CKA_PARAMETER_SET, &ps, sizeof ps }, { CKA_ENCAPSULATE, &T, 1 } };
    CK_ATTRIBUTE privt[] = { { CKA_PARAMETER_SET, &ps, sizeof ps }, { CKA_DECAPSULATE, &T, 1 } };
    CK_ATTRIBUTE st[] = { { CKA_DERIVE, &T, 1 } };
    CK_OBJECT_HANDLE hek, hdk, hk1, hk2, hek2, d1, ka, kb;
    OK(C_Initialize(0));
    OK(C_OpenSession(0, CKF_SERIAL_SESSION, 0, 0, &h));
    OK(C_GenerateKeyPair(h, &mk, pubt, 2, privt, 2, &hek, &hdk));
    CK_ATTRIBUTE v = { CKA_VALUE, ek, sizeof ek };
    OK(C_GetAttributeValue(h, hek, &v, 1));
    CK_OBJECT_CLASS pcls = CKO_PUBLIC_KEY;
    CK_KEY_TYPE kkt = CKK_ML_KEM, aes = CKK_AES;
    CK_ATTRIBUTE imp[] = { { CKA_CLASS, &pcls, sizeof pcls }, { CKA_KEY_TYPE, &kkt, sizeof kkt },
                           { CKA_PARAMETER_SET, &ps, sizeof ps }, { CKA_VALUE, ek, 1568 } };
    OK(C_CreateObject(h, imp, 4, &hek2));
    n = sizeof ct;
    OK(C_EncapsulateKey(h, &mkem, hek2, st, 1, ct, &n, &hk1));
    OK(C_DecapsulateKey(h, &mkem, hdk, st, 1, ct, 1568, &hk2));
    uint8_t info[8] = { 0, 12, 1, 1, 8, 1, 3, 0 };
    CK_HKDF_PARAMS hp = { CK_TRUE, CK_TRUE, CKM_SHA256, CKF_HKDF_SALT_NULL, 0, 0, 0, info, 8 };
    CK_MECHANISM mdata = { CKM_HKDF_DATA, &hp, sizeof hp }, mder = { CKM_HKDF_DERIVE, &hp, sizeof hp };
    CK_ATTRIBUTE dt[] = { { CKA_VALUE_LEN, &L, sizeof L } };
    OK(C_DeriveKey(h, &mdata, hk1, dt, 1, &d1));
    v.pValue = iv0; v.ulValueLen = 12;
    OK(C_GetAttributeValue(h, d1, &v, 1));
    L = 32; info[1] = 32; info[4] = 7;
    CK_ATTRIBUTE kt1[] = { { CKA_KEY_TYPE, &aes, sizeof aes }, { CKA_VALUE_LEN, &L, sizeof L }, { CKA_ENCRYPT, &T, 1 } };
    CK_ATTRIBUTE kt2[] = { { CKA_KEY_TYPE, &aes, sizeof aes }, { CKA_VALUE_LEN, &L, sizeof L }, { CKA_DECRYPT, &T, 1 } };
    OK(C_DeriveKey(h, &mder, hk1, kt1, 3, &ka));
    OK(C_DeriveKey(h, &mder, hk2, kt2, 3, &kb));
    CK_MECHANISM mg = { CKM_AES_GCM, 0, 0 };
    OK(C_MessageEncryptInit(h, &mg, ka));
    OK(C_MessageDecryptInit(h, &mg, kb));
    return 0;
}

static const uint8_t aad[14] = { 3, 0x21 };

/* one record through the token: len bytes at body (for 'D' its header is the 32 bytes before);
 * the result is appended to o */
static int record_crypt(int seal, uint8_t *body, unsigned len, rout_t *o)
{
    CK_ULONG n = REC;
    uint8_t *w = o->b + o->len;                     /* appended to what the buffer already holds */
    unsigned long long t = us();
    if (seal) {
        uint8_t iv[12], tag[16];
        memcpy(iv, iv0, 12);
        CK_GCM_MESSAGE_PARAMS gp = { iv, 12, 0, CKG_GENERATE_COUNTER_XOR, tag, 128 };
        OK(C_EncryptMessage(h, &gp, sizeof gp, (CK_BYTE_PTR)aad, sizeof aad, body, len, w + HDR, &n));
        w[0] = (uint8_t)(n >> 24); w[1] = (uint8_t)(n >> 16); w[2] = (uint8_t)(n >> 8); w[3] = (uint8_t)n;
        memcpy(w + 4, iv, 12);
        memcpy(w + 16, tag, 16);
        o->len += HDR + (unsigned)n;
    } else {
        uint8_t iv[12], tag[16];                    /* copies: the input buffer may move meanwhile */
        memcpy(iv, body - HDR + 4, 12);
        memcpy(tag, body - HDR + 16, 16);
        CK_GCM_MESSAGE_PARAMS dp = { iv, 12, 0, CKG_NO_GENERATE, tag, 128 };
        OK(C_DecryptMessage(h, &dp, sizeof dp, (CK_BYTE_PTR)aad, sizeof aad, body, len, w, &n));
        o->len += (unsigned)n;
    }
    o->nrec++;
    t_tok += us() - t;
    n_rec++; n_in += len; n_out += o->len - (unsigned)(w - o->b);
    return 0;
}

/* one connection, until its sender closes. 0 = clean end */
static int serve(int seal)
{
    int oi = 0, rc = 0;
    unsigned body, len, end;
    framed_in = !seal; in_eof = in_bad = 0; pend = 0; corked = 0;
    ird = ifill = 0;
    for (int i = 0; i < 2; i++) rout[i].len = rout[i].off = rout[i].nrec = 0;
    n_rec = n_in = n_out = t_tok = n_recv = n_send = 0;
#ifdef CX_P11_PROF
    t_recv = t_send = 0;
    memset(cx_p11_prof, 0, sizeof cx_p11_prof);
#endif
    unsigned long long t0 = us();
    rout_t *cur = &rout[oi];                                /* results are collected here */
    for (;;) {
        while (!next_rec(&body, &len, &end) && !in_eof && !in_bad) {     /* no record to work on */
            int did = pump_out(pend, 0);
            if (!did && (!pend || pend->off == pend->len) && cur->len) {  /* send what is collected, too */
                pend = cur; oi ^= 1; cur = &rout[oi]; cur->len = cur->off = cur->nrec = 0;
                did = 1;
            }
            did |= pump_in();
            if (!did && !next_rec(&body, &len, &end)) {
                push();
                wait_io(0);
            }
        }
        if (in_bad) { rc = -1; break; }
        if (!next_rec(&body, &len, &end)) { if (ifill != ird) rc = -1; break; }   /* end of input (cut record: error) */
        if (cur->nrec >= batch) {                           /* full: it goes out while the next ones are made */
            if (flush_out(pend)) { rc = -1; break; }        /* (the older one first, normally long gone) */
            pend = cur; oi ^= 1; cur = &rout[oi]; cur->len = cur->off = cur->nrec = 0;
        }
        ird = end;                                          /* the token takes its copy before the hook runs */
        hook_skip = 0;
        cx_mbx_idle = idle_hook;
        int e = record_crypt(seal, ibuf + body, len, cur);
        cx_mbx_idle = 0;
        if (e) { rc = -2; break; }
    }
    /* what was made goes out, also the good records before a refused one (which added nothing) */
    if (rc != -1 && (flush_out(pend) || flush_out(cur)) && rc == 0) rc = -1;
    push();
    unsigned long long dt = us() - t0;
    fprintf(stderr, "c1relay: %s: %llu records, %llu bytes in, %llu out, %llu ms (%llu kB/s), token %llu us a record, "
            "%llu recv %llu send calls%s\n",
            seal ? "seal" : "open", n_rec, n_in, n_out, dt / 1000, dt ? n_in * 1000 / dt : 0, n_rec ? t_tok / n_rec : 0,
            n_recv, n_send, rc == -2 ? ", REFUSED by the token" : rc ? ", connection error" : "");
#ifdef CX_P11_PROF
    if (n_rec)
        fprintf(stderr, "c1relay: a record: %llu us into the window, %llu us until the token answered, %llu us out of the window; "
                "inside send %llu us, inside recv %llu us\n", cx_p11_prof[0] / n_rec, cx_p11_prof[1] / n_rec,
                cx_p11_prof[2] / n_rec, t_send / n_rec, t_recv / n_rec);
#endif
    return rc;
}

static void bye(int s) { (void)s; C_Finalize(0); _exit(0); }

int main(int argc, char **argv)
{
    if (argc < 3 || argc > 4 || strcmp(argv[1], "loop")) { fprintf(stderr, "usage: c1relay loop <port> [records sent together, 1..8, default 1]\n"); return 2; }
    if (argc > 3) batch = (unsigned)atoi(argv[3]);
    if (batch < 1 || batch > KMAX) batch = 1;
    int one = 1, big = 256 * 1024;
    if (c1p11_open()) { perror("c1p11_open (/dev/mem)"); return 2; }
    signal(SIGINT, bye); signal(SIGTERM, bye); signal(SIGPIPE, SIG_IGN);
    if (keys()) { C_Finalize(0); return 1; }
    int l = socket(AF_INET, SOCK_STREAM, 0);
    struct sockaddr_in a = { .sin_family = AF_INET, .sin_port = htons(atoi(argv[2])), .sin_addr.s_addr = INADDR_ANY };
    setsockopt(l, SOL_SOCKET, SO_REUSEADDR, &one, sizeof one);
    if (bind(l, (struct sockaddr *)&a, sizeof a) || listen(l, 1)) { perror("listen"); C_Finalize(0); return 1; }
    fprintf(stderr, "c1relay: session keys ready, listening on port %s\n", argv[2]);
    for (;;) {
        int c = accept(l, 0, 0);
        if (c < 0) continue;
        setsockopt(c, IPPROTO_TCP, TCP_NODELAY, &one, sizeof one);
        setsockopt(c, SOL_SOCKET, SO_SNDBUF, &big, sizeof big);
        char mode = 0;
        if (recv(c, &mode, 1, MSG_WAITALL) == 1 && (mode == 'E' || mode == 'D')) {
            src = dst = c;
            serve(mode == 'E');
        }
        shutdown(c, SHUT_WR);
        close(c);
    }
}
