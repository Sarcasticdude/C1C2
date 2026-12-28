/* cx3_proto.c - CX-SC v3 handshake state machines (initiator FPGA1, responder
 * FPGA2) over the board-to-board UART: framing, fragment acknowledgement,
 * message encoding, transcript hash and the order of the key schedule.
 * All key operations go through cx3_keys.h, so the same code runs with the
 * keys on the secure core (Phase A, cx3_keys_sw.c) or behind the PKCS#11
 * token (Phase B, csplite_b/app/cx3_keys_p11.c). Message layout: cxsc3.h. */
#include <string.h>
#include "cx3_hs.h"
#include "cx3_keys.h"
#include "cx_link.h"
#include "identity.h"
#include "rng.h"

#define PEER CX_PORT_PEER

#if defined(CX_HOST_TEST)
#include <stdio.h>
#include <stdlib.h>
#define HTRACE(...) do { if (getenv("CX_TRACE")) { fprintf(stderr, "[hs%d] ", BOARD_ID); fprintf(stderr, __VA_ARGS__); } } while (0)
#else
#define HTRACE(...) do { } while (0)
#endif
static int hs_fail(int line)
{
    HTRACE("local check failed at line %d\n", line);
    (void)line;
    return -CX3_A_HANDSHAKE;
}
#define HSFAIL() hs_fail(__LINE__)
#define EK_LEN  1568
#define PK_LEN  1312
#define SIG_LEN 2420

cx3_prof_t cx3_prof;

static inline uint32_t cyc(void)
{
#if defined(__riscv) && !defined(CX_HOST_TEST)
    uint32_t c;
    __asm__ volatile ("csrr %0, mcycle" : "=r"(c));
    return c;
#else
    return 0;
#endif
}

static int ct_differ(const uint8_t *a, const uint8_t *b, size_t n)
{
    uint8_t d = 0;
    while (n--) d |= *a++ ^ *b++;
    return d != 0;
}

static uint16_t be16(const uint8_t *p) { return (uint16_t)(p[0] << 8 | p[1]); }

/* ------------------------------------------------------------ transcript */
/* TH = SHA-256 over HSMsg(m) = type(1) | len(3, BE) | body, message bodies
 * only (no frame headers, CRCs, fragment boundaries or record tags) */
static sha256_t th_state;

static void th_add(uint8_t type, const uint8_t *body, size_t len)
{
    uint8_t h[4] = { type, (uint8_t)(len >> 16), (uint8_t)(len >> 8), (uint8_t)len };
    sha256_update(&th_state, h, 4);
    sha256_update(&th_state, body, len);
}

static void th_now(uint8_t out[SHA256_LEN])
{
    sha256_t t = th_state;
    sha256_final(&t, out);
}

/* RFC 8446 4.4.3: 64 x 0x20 | context string | 0x00 | TH */
static size_t cv_content(uint8_t owner, uint8_t *out)
{
    static const char ci[] = "CX-SC v3, initiator CertificateVerify";
    static const char cr[] = "CX-SC v3, responder CertificateVerify";
    memset(out, 0x20, 64);
    memcpy(out + 64, owner == CX3_INITIATOR ? ci : cr, sizeof ci);   /* includes the 0x00 */
    th_now(out + 64 + sizeof ci);
    return 64 + sizeof ci + SHA256_LEN;
}

/* ------------------------------------------------------------ framing */
/* Every handshake fragment is acknowledged at the link level (HS_ACK, clear)
 * and resent as the identical bytes on NACK / timeout. The ACK of the LAST
 * fragment of a message is held back until this side is back on the link
 * (its next receive or send): the polled UART has a 16-byte FIFO and no
 * interrupt, so the ACK doubles as "ready": the peer never transmits while
 * we decapsulate, verify or derive. A frame from the peer's next flight also
 * acknowledges our last fragment (implicit ACK): it is kept in aux[] and
 * handed to the next receive. */
#ifndef T_ACK_MS
#define T_ACK_MS 300u
#endif

static cx_hdr_t pend_h;
static uint8_t  have_pend;
static cx_hdr_t last_acc;           /* last fragment we accepted (duplicate detection) */
static uint8_t  have_last;
static uint8_t  ack_pending;        /* last fragment of a message accepted, ACK not yet sent */

static int alert_code(const cx_hdr_t *h, const uint8_t *p)
{
    return -(int)(0x100 | (h->len >= 2 && p[1] ? p[1] : CX3_A_HANDSHAKE));
}

static int is_dup(const cx_hdr_t *h)
{
    return have_last && h->type == last_acc.type && h->seq == last_acc.seq &&
           h->flags == last_acc.flags && h->len == last_acc.len;
}

static void link_ack(const cx_hdr_t *h)
{
    uint8_t t = h->type;
    cx_send(PEER, CX_HS_ACK, 0, h->seq, &t, 1);
}

static void accept(const cx_hdr_t *h)
{
    last_acc = *h;
    have_last = 1;
    if (h->flags & CX3_FLAG_LAST) ack_pending = 1;     /* sent once we are ready again */
    else link_ack(h);
}

static void flush_ack(void)
{
    if (ack_pending) {
        ack_pending = 0;
        link_ack(&last_acc);
    }
}

/* send one fragment until the peer acknowledges it */
static int send_frag(const cx3_bufs_t *b, uint8_t type, uint8_t flags, uint16_t seq,
                     const uint8_t *p, uint16_t len)
{
    cx_hdr_t h;
    flush_ack();
    for (int tries = 0; tries < CX3_FRAG_TRIES; tries++) {
        cx_send(PEER, type, flags, seq, p, len);
        for (;;) {
            int r = cx_recv(PEER, &h, b->aux, CX3_FRAME_LEN, HAL_MS(T_ACK_MS));
            if (r != CX_OK) break;                                   /* lost / corrupted: resend */
            if (h.type == CX_HS_ACK) {
                if (h.seq == seq && h.len >= 1 && b->aux[0] == type) return 0;
                continue;                                            /* stale ACK */
            }
            if (h.type == CX_NACK) break;
            if (is_dup(&h)) { link_ack(&h); continue; }             /* peer missed our ACK */
            if (h.type == CX_HS_ALERT) {                             /* clear or sealed: peer gave up */
                pend_h = h;
                have_pend = 1;
                return CX3_E_PEER_ALERT;
            }
            pend_h = h;                                              /* peer moved on: implicit ACK */
            have_pend = 1;
            return 0;
        }
    }
    return CX3_E_LINK;
}

/* next fragment of `type` from the peer (payload in frame[]), already
 * de-duplicated; NACKs corrupted frames */
static int recv_frag(const cx3_bufs_t *b, uint8_t type, cx_hdr_t *h)
{
    flush_ack();
    for (int bad = 0; ; ) {
        int r;
        if (have_pend) {
            *h = pend_h;
            have_pend = 0;
            memcpy(b->frame, b->aux, h->len);
            r = CX_OK;
        } else {
            r = cx_recv(PEER, h, b->frame, CX3_FRAME_LEN, HAL_MS(T_HS_MS));
        }
        if (r == CX_RX_TIMEOUT) return CX3_E_TIMEOUT;
        if (r != CX_OK) {
            if (++bad > 4 * CX3_FRAG_TRIES) return CX3_E_LINK;
            cx_send(PEER, CX_NACK, 0, h->seq, 0, 0);
            continue;
        }
        if (is_dup(h)) { link_ack(h); continue; }
        if (h->type == CX_HS_ACK || h->type == CX_NACK) continue;   /* stale link control */
        if (h->type < CX_HS_CLIENT_HELLO || h->type > CX_HS_ALERT)  /* data-stage leftovers of an */
            continue;                                                /* aborted session: not ours */
        if (h->type == CX_HS_ALERT) return CX_HS_ALERT;
        if (h->type != type) { HTRACE("unexpected frame %02x (want %02x) seq=%u\n", h->type, type, h->seq); return CX3_E_LINK; }
        return 0;
    }
}

/* an alert in frame `buf`: opened if it is sealed, else as sent */
static int read_alert(const cx_hdr_t *h, uint8_t *buf)
{
    if (h->len >= 18 && cx3k_open(h->type, h->flags, h->seq, buf, h->len) == 0)
        return alert_code(&(cx_hdr_t){ .len = (uint16_t)(h->len - 16) }, buf);
    return alert_code(h, buf);
}

/* the alert that ended a send_frag() */
static int pending_alert(const cx3_bufs_t *b)
{
    have_pend = 0;
    return read_alert(&pend_h, b->aux);
}

/* M1/M2 (before any key exists): fragments with seq = fragment index */
static int send_clear(const cx3_bufs_t *b, uint8_t type, const uint8_t *body, uint16_t len)
{
    uint16_t off = 0, idx = 0;
    do {
        uint16_t k = (uint16_t)(len - off > CX3_FRAG ? CX3_FRAG : len - off);
        int r = send_frag(b, type, (uint8_t)(off + k == len ? CX3_FLAG_LAST : 0), idx++, body + off, k);
        if (r) return r == CX3_E_PEER_ALERT ? pending_alert(b) : r;
        off = (uint16_t)(off + k);
    } while (off < len);
    return 0;
}

/* receive a clear message; `first` = its first fragment, already in frame[] */
static int recv_clear(const cx3_bufs_t *b, uint8_t type, uint8_t *body, uint16_t cap, uint16_t *len,
                      const cx_hdr_t *first)
{
    cx_hdr_t h;
    uint16_t off = 0, idx = 0;
    for (;;) {
        if (first) {
            h = *first;
            first = 0;
        } else {
            int r = recv_frag(b, type, &h);
            if (r == CX_HS_ALERT) return alert_code(&h, b->frame);
            if (r) return r;
        }
        if (h.type != type || h.seq != idx) return CX3_E_LINK;
        if (off + h.len > cap) return -CX3_A_DECODE;
        memcpy(body + off, b->frame, h.len);
        accept(&h);
        off = (uint16_t)(off + h.len);
        idx++;
        if (h.flags & CX3_FLAG_LAST) break;
    }
    *len = off;
    return 0;
}

/* encrypted handshake message: one record per fragment */
static int send_rec(const cx3_bufs_t *b, uint8_t type, const uint8_t *body, uint16_t len)
{
    uint16_t off = 0;
    do {
        uint16_t k = (uint16_t)(len - off > CX3_FRAG ? CX3_FRAG : len - off);
        uint8_t wf;
        uint16_t ws;
        uint16_t n = cx3k_seal(type, (uint8_t)(off + k == len ? CX3_FLAG_LAST : 0), body + off, k,
                               b->frame, &wf, &ws);
        if (!n) return -CX3_A_PROTOCOL;
        int r = send_frag(b, type, wf, ws, b->frame, n);   /* resend = identical record bytes */
        if (r) return r == CX3_E_PEER_ALERT ? pending_alert(b) : r;
        off = (uint16_t)(off + k);
    } while (off < len);
    return 0;
}

static int recv_rec(const cx3_bufs_t *b, uint8_t type, uint8_t *body, uint16_t cap, uint16_t *len)
{
    cx_hdr_t h;
    uint16_t off = 0;
    for (;;) {
        int r = recv_frag(b, type, &h);
        if (r == CX_HS_ALERT) return read_alert(&h, b->frame);
        if (r) return r;
        cx_hdr_t hdr = h;
        if (cx3k_open(type, h.flags, h.seq, b->frame, h.len)) {
            HTRACE("record open failed type=%02x flags=%02x seq=%u len=%u rx_seq=%llu\n", type, h.flags, h.seq, h.len,
                   (unsigned long long)cx3k_rx_seq());
            return -CX3_A_DECRYPT;
        }
        uint16_t ptlen = (uint16_t)(h.len - CX_TAG_LEN);
        if (off + ptlen > cap) return -CX3_A_DECODE;
        memcpy(body + off, b->frame, ptlen);
        accept(&hdr);
        off = (uint16_t)(off + ptlen);
        if (h.flags & CX3_FLAG_LAST) break;
    }
    *len = off;
    return 0;
}

void cx3_send_alert(uint8_t code)
{
    uint8_t a[2 + 16] = { 2, code };            /* level fatal, code */
    if (cx3k_tx_ready()) {
        uint8_t wf;
        uint16_t ws;
        uint16_t n = cx3k_seal(CX_HS_ALERT, 0, a, 2, a, &wf, &ws);
        if (n) { cx_send(PEER, CX_HS_ALERT, wf, ws, a, n); return; }
    }
    cx_send(PEER, CX_HS_ALERT, 0, 0, a, 2);
}

/* ------------------------------------------------------------ messages */
#ifdef CX3_IDENTITY_CERT
/* Cert: type CXC | len(2) | CX-Cert v1. Accept it only if the CX Device CA
 * signed it, for CX-SC device authentication, for the role the peer plays;
 * the subject key then goes to big[] for the CertificateVerify check. */
static int check_cert(const cx3_bufs_t *b, const uint8_t *m, uint16_t len, uint8_t peer_role)
{
    uint8_t h[SHA256_LEN];
    uint32_t magic;
    if (len != CX3_CERTC_LEN || m[0] != CX3_CERT_CXC || be16(m + 1) != CXC_LEN) return -CX3_A_DECODE;
    const uint8_t *c = m + 3;
    memcpy(&magic, c, 4);
    if (magic != CXC_MAGIC || c[4] != 1) return -CX3_A_DECODE;
    if (c[CXC_OFF_ROLE] != peer_role || !(c[CXC_OFF_USAGE] & CXC_USAGE_CXSC)) return -CX3_A_BAD_CERT;
    sha256(h, cx3_ca_pk, PK_LEN);
    if (ct_differ(h, c + CXC_OFF_ISSUER, SHA256_LEN)) return -CX3_A_BAD_CERT;
    if (cx3k_verify(cx3_ca_pk, c, CXC_TBS_LEN, c + CXC_TBS_LEN, (const uint8_t *)CXC_CTX, sizeof CXC_CTX - 1))
        return -CX3_A_BAD_CERT;
    memcpy(b->big, c + CXC_OFF_PK, PK_LEN);
    return 0;
}

static uint16_t build_cert(uint8_t *out)
{
    out[0] = CX3_CERT_CXC;
    out[1] = CXC_LEN >> 8;
    out[2] = CXC_LEN & 0xFF;
    memcpy(out + 3, cx3_my_cert, CXC_LEN);
    return CX3_CERTC_LEN;
}
#else
/* Cert: type RPK | len(2) | ML-DSA-44 pk; accept only the pinned key */
static int check_cert(const cx3_bufs_t *b, const uint8_t *m, uint16_t len, uint8_t peer_role)
{
    uint8_t h[SHA256_LEN];
    (void)peer_role;
    if (len != CX3_CERT_LEN || m[0] != CX3_CERT_RPK || be16(m + 1) != PK_LEN) return -CX3_A_DECODE;
    sha256(h, m + 3, PK_LEN);
    if (ct_differ(h, cx3_peer_pin, SHA256_LEN)) return -CX3_A_BAD_CERT;
    memcpy(b->big, m + 3, PK_LEN);
    return 0;
}

static uint16_t build_cert(uint8_t *out)
{
    if (cx3k_own_pk(out + 3)) return 0;
    out[0] = CX3_CERT_RPK;
    out[1] = PK_LEN >> 8;
    out[2] = PK_LEN & 0xFF;
    return CX3_CERT_LEN;
}
#endif

/* own Cert + CertificateVerify + Finished (flight M3 or M4) */
static int send_auth_flight(const cx3_bufs_t *b, uint8_t role)
{
    uint8_t cv[64 + 38 + SHA256_LEN], fin[SHA256_LEN], th[SHA256_LEN];
    uint32_t t = cyc();
    uint16_t clen_cert = build_cert(b->hs);
    if (!clen_cert) return HSFAIL();
    cx3_prof.keygen_dsa = cyc() - t;
    int r = send_rec(b, CX_HS_CERT, b->hs, clen_cert);
    if (r) return r;
    th_add(CX_HS_CERT, b->hs, clen_cert);

    size_t clen = cv_content(role, cv);
    t = cyc();
    r = cx3k_sign(cv, clen, b->hs + 4);                           /* ML-DSA-44, hedged, ctx "" */
    cx3_prof.sign = cyc() - t;
    if (r) return HSFAIL();
    b->hs[0] = CX3_SIG_ALG >> 8;
    b->hs[1] = CX3_SIG_ALG & 0xFF;
    b->hs[2] = SIG_LEN >> 8;
    b->hs[3] = SIG_LEN & 0xFF;
    if ((r = send_rec(b, CX_HS_CERT_VERIFY, b->hs, CX3_CV_LEN))) return r;
    th_add(CX_HS_CERT_VERIFY, b->hs, CX3_CV_LEN);

    th_now(th);
    if (cx3k_finished(role, th, fin)) return HSFAIL();
    th_add(CX_HS_FINISHED, fin, SHA256_LEN);
    if (role == CX3_RESPONDER) {                  /* TH(M1..M3c) is complete: derive before sending, */
        th_now(th);                               /* so we are listening when M4 starts */
        if (cx3k_app_secrets(th)) return HSFAIL();
    }
    return send_rec(b, CX_HS_FINISHED, fin, SHA256_LEN);
}

/* the peer's Cert + CertificateVerify + Finished */
static int recv_auth_flight(const cx3_bufs_t *b, uint8_t role)
{
    uint8_t cv[64 + 38 + SHA256_LEN], fin[SHA256_LEN], th[SHA256_LEN];
    uint16_t len;
    uint8_t peer = role == CX3_INITIATOR ? CX3_RESPONDER : CX3_INITIATOR;

    int r = recv_rec(b, CX_HS_CERT, b->hs, CX3_HS_LEN, &len);
    if (r) return r;
    if ((r = check_cert(b, b->hs, len, peer))) return r;          /* peer pk -> big[] */
    th_add(CX_HS_CERT, b->hs, len);

    size_t clen = cv_content(peer, cv);                           /* over TH(.. Cert) */
    if ((r = recv_rec(b, CX_HS_CERT_VERIFY, b->hs, CX3_HS_LEN, &len))) return r;
    if (len != CX3_CV_LEN || be16(b->hs) != CX3_SIG_ALG || be16(b->hs + 2) != SIG_LEN) return -CX3_A_DECODE;
    uint32_t t = cyc();
    r = cx3k_verify(b->big, cv, clen, b->hs + 4, 0, 0);          /* pure, ctx "" */
    cx3_prof.verify = cyc() - t;
    if (r) { HTRACE("CertificateVerify invalid\n"); return -CX3_A_DECRYPT; }   /* decrypt_error, as TLS */
    th_add(CX_HS_CERT_VERIFY, b->hs, CX3_CV_LEN);

    th_now(th);
    if (cx3k_finished(peer, th, fin)) return HSFAIL();    /* over TH(.. CertVerify) */
    if ((r = recv_rec(b, CX_HS_FINISHED, b->hs, CX3_HS_LEN, &len))) return r;
    if (len != SHA256_LEN || ct_differ(b->hs, fin, SHA256_LEN)) { HTRACE("Finished mismatch\n"); return -CX3_A_DECRYPT; }
    th_add(CX_HS_FINISHED, fin, SHA256_LEN);
    secure_zero(fin, sizeof fin);
    return 0;
}

static void hs_begin(uint8_t role)
{
    cx3k_reset(role);
    sha256_init(&th_state);
    memset(&cx3_prof, 0, sizeof cx3_prof);
    have_pend = have_last = ack_pending = 0;
}

static int finish(const cx3_bufs_t *b, int r)
{
    if (r) HTRACE("handshake ends r=%d (%s)\n", r, r <= -256 ? "peer alert" : r == CX3_E_LINK ? "link" :
                  r == CX3_E_TIMEOUT ? "timeout" : "local check");
    flush_ack();                                  /* e.g. the initiator's Fin_c, last of all */
    if (r < 0 && r != CX3_E_TIMEOUT && r != CX3_E_LINK && r > -256)
        cx3_send_alert((uint8_t)-r);
    else if (r == CX3_E_LINK)
        cx3_send_alert(CX3_A_UNEXPECTED);
    secure_zero(b->big, CX3_BIG_LEN);
    secure_zero(b->hs, CX3_HS_LEN);
    secure_zero(b->frame, CX3_FRAME_LEN);
    secure_zero(b->aux, CX3_FRAME_LEN);
    sha256_init(&th_state);
    if (r) cx3k_wipe();
    return r;
}

/* after the last flight: exporter session id and the application keys */
static int go_application(uint8_t sid[8])
{
    uint8_t th[SHA256_LEN];
    th_now(th);                                                   /* TH(M1..M4c) */
    if (cx3k_sid(th, sid) || cx3k_go_application()) return HSFAIL();
    return 0;
}

/* ------------------------------------------------------------ initiator */
int cx3_handshake_initiator(const cx3_bufs_t *b, uint8_t sid[8])
{
    uint8_t th[SHA256_LEN];
    uint16_t len;
    int r;
    uint32_t t0 = cyc(), t;

    hs_begin(CX3_INITIATOR);

    /* M1 ClientHello: ephemeral ML-KEM-1024 public key */
    t = cyc();
    if (cx3k_kem_keygen(b->hs + 34)) { r = HSFAIL(); goto out; }
    cx3_prof.kem = cyc() - t;
    b->hs[0] = CX3_VERSION;
    b->hs[1] = CX3_SUITE;
    cx3k_random(b->hs + 2, 32);
    th_add(CX_HS_CLIENT_HELLO, b->hs, CX3_HELLO_LEN);  /* before sending: listen right after */
    if ((r = send_clear(b, CX_HS_CLIENT_HELLO, b->hs, CX3_HELLO_LEN))) goto out;

    /* M2 ServerHello -> Decaps -> handshake keys */
    if ((r = recv_clear(b, CX_HS_SERVER_HELLO, b->hs, CX3_HS_LEN, &len, 0))) goto out;
    if (len != CX3_HELLO_LEN || b->hs[0] != CX3_VERSION || b->hs[1] != CX3_SUITE) {
        r = -CX3_A_ILLEGAL_PARAM;
        goto out;
    }
    th_add(CX_HS_SERVER_HELLO, b->hs, len);
    t = cyc();
    r = cx3k_kem_decaps(b->hs + 34);
    cx3_prof.kem += cyc() - t;
    if (r) { r = -CX3_A_ILLEGAL_PARAM; goto out; }
    th_now(th);
    if (cx3k_handshake_keys(th)) { r = HSFAIL(); goto out; }

    /* M3 from the responder, then our M4 */
    if ((r = recv_auth_flight(b, CX3_INITIATOR))) goto out;
    th_now(th);
    if (cx3k_app_secrets(th)) { r = HSFAIL(); goto out; }   /* over TH(M1..M3c) */
    if ((r = send_auth_flight(b, CX3_INITIATOR))) goto out;
    r = go_application(sid);
    cx3_prof.total = cyc() - t0;
out:
    return finish(b, r);
}

/* ------------------------------------------------------------ responder */
int cx3_handshake_responder(const cx3_bufs_t *b, const void *first_hdr, uint8_t sid[8])
{
    uint8_t th[SHA256_LEN];
    uint16_t len;
    int r;
    uint32_t t0 = cyc(), t;

    hs_begin(CX3_RESPONDER);

    /* M1 ClientHello: version, suite */
    if ((r = recv_clear(b, CX_HS_CLIENT_HELLO, b->hs, CX3_HS_LEN, &len, first_hdr))) goto out;
    if (len != CX3_HELLO_LEN || b->hs[0] != CX3_VERSION || b->hs[1] != CX3_SUITE) {
        r = -CX3_A_ILLEGAL_PARAM;
        goto out;
    }
    th_add(CX_HS_CLIENT_HELLO, b->hs, len);

    /* M2 ServerHello: Encaps(ek) -> ct, K (FIPS 203 7.2 check of ek inside) */
    b->big[0] = CX3_VERSION;
    b->big[1] = CX3_SUITE;
    cx3k_random(b->big + 2, 32);
    t = cyc();
    r = cx3k_kem_encaps(b->hs + 34, b->big + 34);
    cx3_prof.kem = cyc() - t;
    if (r) { r = -CX3_A_ILLEGAL_PARAM; goto out; }
    th_add(CX_HS_SERVER_HELLO, b->big, CX3_HELLO_LEN);
    th_now(th);
    if (cx3k_handshake_keys(th)) { r = HSFAIL(); goto out; }
    if ((r = send_clear(b, CX_HS_SERVER_HELLO, b->big, CX3_HELLO_LEN))) goto out;

    /* our M3 (application secrets derived before Finished goes out), then M4 */
    if ((r = send_auth_flight(b, CX3_RESPONDER))) goto out;
    if ((r = recv_auth_flight(b, CX3_RESPONDER))) goto out;
    r = go_application(sid);
    cx3_prof.total = cyc() - t0;
out:
    return finish(b, r);
}
