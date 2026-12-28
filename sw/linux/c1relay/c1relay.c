/* c1relay - the C1C2 demo data path on the board: bytes from a TCP connection are sealed
 * record by record by the PKCS#11 token on the secure core (AES-256-GCM, keys that never
 * leave it) and sent on; in the other direction records are opened and the plaintext sent on.
 *
 * Two boards (the demo):
 *   c1relay send <pc port> connect <peer host> <peer port>     the sending board (board 1)
 *   c1relay send <pc port> listen <peer port>
 *   c1relay recv <pc port> listen <peer port>                  the receiving board (board 2)
 *   c1relay recv <pc port> connect <peer host> <peer port>
 * The two relays first run the CX-SC v3 handshake of Demo V5 over the peer connection
 * (upstream src/cx3_proto.c: ML-KEM-1024, mutual ML-DSA-44 authentication against the pinned
 * key of the other board, HKDF key schedule; every key operation is a PKCS#11 call to the
 * token, upstream csplite_b/app/cx3_keys_p11.c). Then the sender takes a TCP connection on
 * its PC port and seals what arrives; the receiver opens the records and writes the plaintext
 * to the PC connected to its PC port. When the sending PC closes, the receiving PC's
 * connection is closed too, and both relays wait for the next pair. Either side can be the
 * one that listens for the peer connection: the sender is always the handshake's initiator.
 * Record on the peer link: a cx_proto.h frame of type CX_DATA_CT without the CRC (TCP checks
 * the bytes, AES-GCM authenticates them): AA 55 type flags seq(2) len(2) ciphertext tag(16).
 *
 * One board alone (test and measurement):
 *   c1relay loop <port> [k]  A client connects and sends one mode byte:
 *                              'E'  then plaintext; gets records back
 *                              'D'  then records;   gets the plaintext back
 *                            Both directions use the same session keys, so what 'E' produced
 *                            'D' opens, as long as this program keeps running.
 *                            Record: ciphertext length (4, big endian), IV (12), tag (16),
 *                            ciphertext (1 to 4096 bytes).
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
 * Two boards, VC707 against the PC build of this program as the other board (pairtest.py, 3 MB,
 * 2026-12-29): handshake 0.7 to 1.1 s in either role; the board sealing 434 to 455 kB/s, the
 * board opening 434 to 439 kB/s; a bit flipped on the link ends the stream at that record and
 * the session; a peer with another key is refused in the handshake.
 * Needs root (/dev/c1mbx of the c1mbx driver, or /dev/mem without it). One connection at a time.
 *
 * RELAY_HOST: the same program for a PC, with the token inside the process (no secure core).
 * It stands in for the other board in tests. */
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
#include "p11.h"
#include "p11_client.h"
#include "cx3_hs.h"
#include "cx3_keys.h"
#include "cx_link.h"
#ifdef RELAY_HOST
static int  c1p11_open(void) { return 0; }
static int  c1p11_fd(void) { return -1; }
static uint32_t c1p11_idle_wait_us __attribute__((unused));
static void (*cx_mbx_idle)(void) __attribute__((unused));   /* the token is in this process: nothing overlaps */
#else
#include "c1p11.h"
#endif

#define REC  CX3_P11_MAX_REC
#define HDR  32u                    /* loop mode: length 4, IV 12, tag 16 */
#define FHDR 8u                     /* peer link: cx_proto.h frame header */
volatile uint32_t __result_block[64];
extern int cx_peer_fd;

enum { M_LOOP_SEAL, M_LOOP_OPEN, M_CX_SEAL, M_CX_OPEN };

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
static int      mode, src = -1, dst = -1, in_eof, in_bad, corked;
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
 * is and where the record after it starts. Plaintext input: whatever is there, up to REC */
static int next_rec(unsigned *body, unsigned *len, unsigned *end)
{
    unsigned avail = ifill - ird;
    const uint8_t *q = ibuf + ird;
    if (mode == M_LOOP_SEAL || mode == M_CX_SEAL) {
        if (!avail) return 0;
        *body = ird; *len = avail < REC ? avail : REC; *end = ird + *len;
        return 1;
    }
    if (mode == M_LOOP_OPEN) {
        if (avail < HDR) return 0;
        unsigned n = (unsigned)q[0] << 24 | (unsigned)q[1] << 16 | (unsigned)q[2] << 8 | q[3];
        if (n == 0 || n > REC) { in_bad = 1; return 0; }
        if (avail < HDR + n) return 0;
        *body = ird + HDR; *len = n; *end = ird + HDR + n;
        return 1;
    }
    /* a frame from the peer; only data records come without the CRC */
    if (avail < FHDR) return 0;
    if (q[0] != CX_SYNC0 || q[1] != CX_SYNC1) { in_bad = 1; return 0; }
    unsigned n = q[6] | (unsigned)q[7] << 8, crc = q[2] == CX_DATA_CT ? 0 : CX_CRC_LEN;
    if (n > REC + CX_TAG_LEN) { in_bad = 1; return 0; }
    if (avail < FHDR + n + crc) return 0;
    *body = ird + FHDR; *len = n; *end = ird + FHDR + n + crc;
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
    int plain = mode == M_LOOP_SEAL || mode == M_CX_SEAL, mbx = c1p11_fd();
    if (mbx < 0 && hook_skip) { hook_skip--; return; }
    pump_out(pend, 1);
    if (!next_rec(&b, &l, &e) || (plain && l < REC)) pump_in();
    int have = next_rec(&b, &l, &e) && (!plain || l == REC);
    int out_left = pend && pend->off < pend->len, in_left = !(have || in_eof || in_bad);
    if (mbx < 0) { hook_skip = !out_left && !in_left ? 0x7fffffffu : 2000; return; }
    /* with the driver: sleep until the token has answered, or until there is socket work */
    if (in_bad || (!out_left && !in_left)) { c1p11_idle_wait_us = 0xFFFFFFFFu; return; }
    struct pollfd f[3] = { { mbx, POLLIN, 0 }, { src, (short)(in_left ? POLLIN : 0), 0 },
                           { dst, (short)(out_left ? POLLOUT : 0), 0 } };
    poll(f, 3, 1000);
    c1p11_idle_wait_us = 0;
}

static void wait_io(int want_in, int want_out)
{
    struct pollfd f[2] = { { src, (short)(want_in && !in_eof ? POLLIN : 0), 0 }, { dst, (short)(want_out ? POLLOUT : 0), 0 } };
    poll(f, 2, 1000);
}

static int flush_out(rout_t *o)
{
    while (o && o->off < o->len && !in_bad) if (!pump_out(o, 0)) wait_io(0, 1);
    return in_bad ? -1 : 0;
}

#define OK(x) do { CK_RV r_ = (x); if (r_ != CKR_OK) { fprintf(stderr, "c1relay: %s -> 0x%lx\n", #x, (unsigned long)r_); return -1; } } while (0)

static CK_SESSION_HANDLE h;
static uint8_t iv0[12];

/* loop mode: session keys as a handshake would leave them, both ends in this one token */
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

/* one record through the token: len bytes at body (with its header just before it, where the
 * mode has one); the result is appended to o */
static int record_crypt(uint8_t *body, unsigned len, rout_t *o)
{
    CK_ULONG n = REC;
    uint8_t *w = o->b + o->len;                     /* appended to what the buffer already holds */
    unsigned add = 0;
    unsigned long long t = us();
    if (mode == M_LOOP_SEAL) {
        uint8_t iv[12], tag[16];
        memcpy(iv, iv0, 12);
        CK_GCM_MESSAGE_PARAMS gp = { iv, 12, 0, CKG_GENERATE_COUNTER_XOR, tag, 128 };
        OK(C_EncryptMessage(h, &gp, sizeof gp, (CK_BYTE_PTR)aad, sizeof aad, body, len, w + HDR, &n));
        w[0] = (uint8_t)(n >> 24); w[1] = (uint8_t)(n >> 16); w[2] = (uint8_t)(n >> 8); w[3] = (uint8_t)n;
        memcpy(w + 4, iv, 12);
        memcpy(w + 16, tag, 16);
        add = HDR + (unsigned)n;
    } else if (mode == M_LOOP_OPEN) {
        uint8_t iv[12], tag[16];                    /* copies: the input buffer may move meanwhile */
        memcpy(iv, body - HDR + 4, 12);
        memcpy(tag, body - HDR + 16, 16);
        CK_GCM_MESSAGE_PARAMS dp = { iv, 12, 0, CKG_NO_GENERATE, tag, 128 };
        OK(C_DecryptMessage(h, &dp, sizeof dp, (CK_BYTE_PTR)aad, sizeof aad, body, len, w, &n));
        add = (unsigned)n;
    } else if (mode == M_CX_SEAL) {
        uint8_t wf;
        uint16_t ws;
        uint16_t k = cx3k_seal(CX_DATA_CT, 0, body, (uint16_t)len, w + FHDR, &wf, &ws);
        if (!k) { fprintf(stderr, "c1relay: the token did not seal the record\n"); return -1; }
        w[0] = CX_SYNC0; w[1] = CX_SYNC1; w[2] = CX_DATA_CT; w[3] = wf;
        w[4] = (uint8_t)ws; w[5] = (uint8_t)(ws >> 8); w[6] = (uint8_t)k; w[7] = (uint8_t)(k >> 8);
        add = FHDR + k;
    } else {
        const uint8_t *fh = body - FHDR;
        if (len <= CX_TAG_LEN ||
            cx3k_open_to(CX_DATA_CT, fh[3], (uint16_t)(fh[4] | fh[5] << 8), body, (uint16_t)len, w)) return -1;
        add = len - CX_TAG_LEN;
    }
    o->len += add;
    o->nrec++;
    t_tok += us() - t;
    n_rec++; n_in += len; n_out += add;
    return 0;
}

/* One stream: from src to dst until src ends (plaintext input: the connection closes; frames
 * from the peer: CX_END). 0 = clean end, -1 = connection error, -2 = the token refused a
 * record, -3 = the peer sent an alert or closed in mid-stream */
static int serve(int m)
{
    int oi = 0, rc = 0;
    unsigned body, len, end;
    mode = m;
    in_eof = in_bad = 0; pend = 0; corked = 0;
    if (mode != M_CX_OPEN) ird = ifill = 0;                 /* the peer's stream runs on across calls */
    for (int i = 0; i < 2; i++) rout[i].len = rout[i].off = rout[i].nrec = 0;
    n_rec = n_in = n_out = t_tok = n_recv = n_send = 0;
#ifdef CX_P11_PROF
    t_recv = t_send = 0;
    memset(cx_p11_prof, 0, sizeof cx_p11_prof);
#endif
    unsigned long long t0 = 0;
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
                wait_io(1, pend && pend->off < pend->len);
            }
        }
        if (in_bad) { rc = -1; break; }
        if (!next_rec(&body, &len, &end)) {                 /* the input closed */
            if (mode == M_CX_OPEN) rc = -3;                 /* the peer may only end with CX_END */
            else if (ifill != ird) rc = -1;                 /* cut record */
            break;
        }
        if ((mode == M_LOOP_SEAL || mode == M_CX_SEAL) && len < REC && !in_eof && pump_in())
            continue;                                       /* more has come: a full record is cheaper */
        if (!t0) t0 = us();                                 /* the clock starts with the first record */
        if (mode == M_CX_OPEN && ibuf[body - FHDR + 2] != CX_DATA_CT) {
            uint8_t type = ibuf[body - FHDR + 2];
            ird = end;
            if (type == CX_END) break;
            if (type == CX_HS_ALERT) { fprintf(stderr, "c1relay: the peer sent an alert\n"); rc = -3; break; }
            continue;                                       /* nothing else is expected: skipped */
        }
        if (cur->nrec >= batch) {                           /* full: it goes out while the next ones are made */
            if (flush_out(pend)) { rc = -1; break; }        /* (the older one first, normally long gone) */
            pend = cur; oi ^= 1; cur = &rout[oi]; cur->len = cur->off = cur->nrec = 0;
        }
        ird = end;                                          /* the token takes its copy before the hook runs */
        hook_skip = 0;
        cx_mbx_idle = idle_hook;
        int e = record_crypt(ibuf + body, len, cur);
        cx_mbx_idle = 0;
        if (e) { rc = -2; break; }
    }
    /* what was made goes out, also the good records before a refused one (which added nothing) */
    if (rc != -1 && (flush_out(pend) || flush_out(cur)) && rc == 0) rc = -1;
    push();
    unsigned long long dt = t0 ? us() - t0 : 0;
    fprintf(stderr, "c1relay: %s: %llu records, %llu bytes in, %llu out, %llu ms (%llu kB/s), token %llu us a record, "
            "%llu recv %llu send calls%s\n",
            mode == M_LOOP_SEAL || mode == M_CX_SEAL ? "seal" : "open", n_rec, n_in, n_out, dt / 1000,
            dt ? n_in * 1000 / dt : 0, n_rec ? t_tok / n_rec : 0, n_recv, n_send,
            rc == -2 ? ", REFUSED by the token" : rc == -3 ? ", ended by the peer" : rc ? ", connection error" : "");
#ifdef CX_P11_PROF
    if (n_rec)
        fprintf(stderr, "c1relay: a record: %llu us into the window, %llu us until the token answered, %llu us out of the window; "
                "inside send %llu us, inside recv %llu us\n", cx_p11_prof[0] / n_rec, cx_p11_prof[1] / n_rec,
                cx_p11_prof[2] / n_rec, t_send / n_rec, t_recv / n_rec);
#endif
    return rc;
}

static void bye(int s) { (void)s; C_Finalize(0); _exit(0); }

static int listen_on(const char *port)
{
    int one = 1, l = socket(AF_INET, SOCK_STREAM, 0);
    struct sockaddr_in a = { .sin_family = AF_INET, .sin_port = htons((uint16_t)atoi(port)), .sin_addr.s_addr = INADDR_ANY };
    setsockopt(l, SOL_SOCKET, SO_REUSEADDR, &one, sizeof one);
    if (bind(l, (struct sockaddr *)&a, sizeof a) || listen(l, 1)) { perror("c1relay: listen"); return -1; }
    return l;
}

static void tune(int c)
{
    int one = 1, big = 256 * 1024;
    setsockopt(c, IPPROTO_TCP, TCP_NODELAY, &one, sizeof one);
    setsockopt(c, SOL_SOCKET, SO_SNDBUF, &big, sizeof big);
}

static int connect_to(const char *host, const char *port)        /* host: an IPv4 address */
{
    struct sockaddr_in a = { .sin_family = AF_INET, .sin_port = htons((uint16_t)atoi(port)) };
    if (inet_pton(AF_INET, host, &a.sin_addr) != 1) return -1;
    int c = socket(AF_INET, SOCK_STREAM, 0);
    if (connect(c, (struct sockaddr *)&a, sizeof a)) { close(c); c = -1; }
    return c;
}

/* ------------------------------------------------------------ one board alone */
static int run_loop(const char *port)
{
    if (keys()) return 1;
    int l = listen_on(port);
    if (l < 0) return 1;
    fprintf(stderr, "c1relay: session keys ready, listening on port %s\n", port);
    for (;;) {
        int c = accept(l, 0, 0);
        if (c < 0) continue;
        tune(c);
        char m = 0;
        if (recv(c, &m, 1, MSG_WAITALL) == 1 && (m == 'E' || m == 'D')) {
            src = dst = c;
            serve(m == 'E' ? M_LOOP_SEAL : M_LOOP_OPEN);
        }
        shutdown(c, SHUT_WR);
        close(c);
    }
}

/* ------------------------------------------------------------ two boards */
static uint8_t hs_big[CX3_BIG_LEN], hs_hs[CX3_HS_LEN], hs_frame[CX3_FRAME_LEN], hs_aux[CX3_FRAME_LEN];

/* the handshake on cx_peer_fd. 0 = the record keys are in the token */
static int handshake(int sender)
{
    const cx3_bufs_t b = { hs_big, hs_hs, hs_frame, hs_aux };
    uint8_t sid[8];
    int r;
    unsigned long long t = us();
    if (sender) r = cx3_handshake_initiator(&b, sid);
    else {
        cx_hdr_t first;
        if (cx_recv(CX_PORT_PEER, &first, hs_frame, CX3_FRAME_LEN, HAL_MS(T_HS_MS)) != CX_OK) {
            fprintf(stderr, "c1relay: no handshake from the peer\n");
            return -1;
        }
        r = cx3_handshake_responder(&b, &first, sid);
    }
    if (r) {
        fprintf(stderr, "c1relay: handshake FAILED (%d: %s)\n", r, r <= -256 ? "the peer refused, alert" :
                r == CX3_E_TIMEOUT ? "timeout" : r == CX3_E_LINK ? "link" : "refused here, alert");
        return -1;
    }
    fprintf(stderr, "c1relay: handshake done in %llu ms, peer authenticated, session %02x%02x%02x%02x%02x%02x%02x%02x\n",
            (us() - t) / 1000, sid[0], sid[1], sid[2], sid[3], sid[4], sid[5], sid[6], sid[7]);
    return 0;
}

static int run_pair(int sender, const char *pc_port, int peer_listens, const char *peer_host, const char *peer_port)
{
    int pl = listen_on(pc_port), ll = peer_listens ? listen_on(peer_port) : -1;
    if (pl < 0 || (peer_listens && ll < 0)) return 1;
    for (;;) {                                              /* one session after another */
        if (peer_listens) {
            fprintf(stderr, "c1relay: waiting for the peer on port %s\n", peer_port);
            cx_peer_fd = accept(ll, 0, 0);
        } else {
            while ((cx_peer_fd = connect_to(peer_host, peer_port)) < 0) sleep(2);
        }
        if (cx_peer_fd < 0) continue;
        tune(cx_peer_fd);
        ird = ifill = 0;
        if (handshake(sender) == 0) {
            for (;;) {                                      /* one PC connection after another */
                fprintf(stderr, "c1relay: waiting for the PC on port %s\n", pc_port);
                /* while no PC is connected the peer may end the session: it closes, or it sends
                 * an alert. Anything else from it (the handshake's last acknowledge, or records
                 * before the receiving PC is there) waits in the socket for serve() */
                struct pollfd w[2] = { { pl, POLLIN, 0 }, { cx_peer_fd, POLLIN, 0 } };
                uint8_t peek[3];
                int rc, pc = -1, over = 0;
                while (pc < 0 && !over) {
                    do rc = poll(w, 2, -1); while (rc < 0 && errno == EINTR);
                    if (w[0].revents & POLLIN) pc = accept(pl, 0, 0);
                    else if (w[1].revents & (POLLIN | POLLHUP | POLLERR)) {
                        ssize_t k = recv(cx_peer_fd, peek, 3, MSG_PEEK | MSG_DONTWAIT);
                        if (k <= 0 || (k == 3 && peek[2] == CX_HS_ALERT)) over = 1;
                        else if (k == 3) w[1].fd = -1;      /* a frame for later: stop watching */
                        else usleep(1000);                  /* the rest of its header is on the way */
                    }
                }
                if (over) { fprintf(stderr, "c1relay: the peer ended the session\n"); break; }
                tune(pc);
                if (sender) {
                    src = pc; dst = cx_peer_fd;
                    rc = serve(M_CX_SEAL);
                    if (rc == 0) cx_send(CX_PORT_PEER, CX_END, 0, 0, 0, 0);
                } else {
                    src = cx_peer_fd; dst = pc;
                    rc = serve(M_CX_OPEN);
                    if (rc == -2) cx3_send_alert(CX3_A_DECRYPT);
                }
                shutdown(pc, SHUT_WR);
                close(pc);
                if (rc) break;                              /* the session is over */
            }
        }
        cx3k_wipe();
        close(cx_peer_fd);
        cx_peer_fd = -1;
        sleep(1);                                           /* not a storm of handshakes with a wrong peer */
    }
}

static int usage(void)
{
    fprintf(stderr, "usage: c1relay loop <port> [records sent together, 1..8, default 1]\n"
                    "       c1relay send|recv <pc port> listen <peer port>\n"
                    "       c1relay send|recv <pc port> connect <peer IPv4 address> <peer port>\n");
    return 2;
}

int main(int argc, char **argv)
{
    if (argc < 3) return usage();
    int loop = !strcmp(argv[1], "loop"), sender = !strcmp(argv[1], "send");
    if (!loop && !sender && strcmp(argv[1], "recv")) return usage();
    if (c1p11_open()) { perror("c1p11_open (/dev/mem)"); return 2; }
    signal(SIGINT, bye); signal(SIGTERM, bye); signal(SIGPIPE, SIG_IGN);
    int r;
    if (loop) {
        if (argc > 3) batch = (unsigned)atoi(argv[3]);
        if (batch < 1 || batch > KMAX) batch = 1;
        r = run_loop(argv[2]);
    } else if (argc == 5 && !strcmp(argv[3], "listen")) r = run_pair(sender, argv[2], 1, 0, argv[4]);
    else if (argc == 6 && !strcmp(argv[3], "connect")) r = run_pair(sender, argv[2], 0, argv[4], argv[5]);
    else return usage();
    C_Finalize(0);
    return r;
}
