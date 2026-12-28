/* cxsc3.h - CX-SC v3: authenticated post-quantum channel FPGA1 <-> FPGA2.
 *
 * TLS 1.3 / SIGMA-I shape (RFC 8446 handshake, SP 800-227 5.2.3 ephemeral
 * authenticated KEM in both directions), one round trip before data:
 *
 *   FPGA1 (initiator)                               FPGA2 (responder)
 *   M1 ClientHello {ver, suite, r_c, ek}  ------>   check ek (FIPS 203 7.2), Encaps
 *                                         <------   M2 ServerHello {ver, suite, r_s, ct}
 *                                         <======   M3 Cert_s, CertVerify_s, Finished_s   [s_hs]
 *   Decaps, check pinned key, verify CV + Finished
 *   M4 Cert_c, CertVerify_c, Finished_c   ======>   check pinned key, verify CV + Finished
 *   DATA records [c_ap]                   ======>   ACK records [s_ap]
 *
 *   KEM  ML-KEM-1024 (FIPS 203), ephemeral key pair per session (initiator)
 *   SIG  ML-DSA-44 (FIPS 204) pure, hedged, ctx = "" over the transcript hash
 *   KDF  HKDF-SHA-256 (RFC 5869 = SP 800-56C Rev.2 two-step), RFC 8446 7.1
 *        schedule; the HKDF info is a fixed binary structure (KMS-KDF-040):
 *        L(2) | format(1) | suite(1) | purpose(1) | owner(1) | version(1) |
 *        ctx_len(1) | ctx  (ctx = transcript hash or empty)
 *   AEAD AES-256-GCM per direction, nonce = iv XOR seq64 (SP 800-38D 8.2.1),
 *        AAD = ver | type | flags | epoch | seq64(8, BE) | ptlen(2, BE)
 *   ID   pinned raw public keys (RFC 7250 style): Cert carries the ML-DSA-44
 *        public key, the receiver compares SHA-256(pk) with the pinned value.
 *        Each board stores only its 32-byte ML-DSA seed xi (FIPS 204 3.6.3).
 *
 * Frames keep the V4 framing (cx_proto.h). Every board-to-board frame after
 * M2 is an AEAD record; data ACKs are authenticated (they name the
 * acknowledged record). Handshake fragments are acknowledged at the link
 * level (HS_ACK / NACK in the clear: they only steer resends) and resent as
 * the identical bytes on loss or corruption - a resent record is the same
 * plaintext under the same sequence number, never new data under an old
 * nonce. Any cryptographic failure aborts the handshake with an alert. */
#ifndef CXSC3_H
#define CXSC3_H
#include <stddef.h>
#include <stdint.h>
#include "aes_gcm.h"
#include "cx_proto.h"
#include "sha256.h"

#define CX3_VERSION 3
#define CX3_SUITE   0x01        /* ML-KEM-1024 / ML-DSA-44 / AES-256-GCM / HKDF-SHA-256 */

/* board-to-board frame types (the PC link keeps protocol v2) */
#define CX_HS_CLIENT_HELLO 0x70
#define CX_HS_SERVER_HELLO 0x71
#define CX_HS_CERT         0x72
#define CX_HS_CERT_VERIFY  0x73
#define CX_HS_FINISHED     0x74
#define CX_KEY_UPDATE      0x75
#define CX_HS_ALERT        0x7E
#define CX_HS_ACK          0x76    /* link-level: fragment (type = payload[0], seq) arrived */

#define CX3_FRAG        1024    /* handshake fragment size (plaintext bytes) */
#define CX3_FLAG_LAST   0x02    /* last fragment of a message (= CX_FLAG_LAST) */
#define CX3_EPOCH_SHIFT 6       /* flags[7:6] = key epoch mod 4 */
#define CX3_RX_WINDOW   32      /* records the receiver may skip ahead (lost frames) */

#define CX3_SIG_ALG     0x0904  /* ML-DSA-44 (draft-ietf-tls-mldsa code point) */
#define CX3_CERT_CXC    0x01    /* CX-Cert v1, CA-signed (CX3_IDENTITY_CERT builds) */
#define CX3_CERT_RPK    0x02    /* raw public key (RFC 7250), pinned by SHA-256 */
#define CX3_HELLO_LEN   (2 + 32 + 1568)
#define CX3_CERT_LEN    (1 + 2 + 1312)

/* CX-Cert v1 (fixed layout, little-endian; milestone 2 identity):
 *   magic "CXC1"(4) | version(1)=1 | role(1) | usage(2) | serial(4) |
 *   device_id(16) | subject ML-DSA-44 pk(1312) | issuer = SHA-256(CA pk)(32)
 *   || CA signature: ML-DSA-44 pure, hedged, ctx "CX-SC/cert/v1", over the 1372 bytes before it */
#define CXC_MAGIC       0x31435843u     /* "CXC1" */
#define CXC_TBS_LEN     (4 + 1 + 1 + 2 + 4 + 16 + 1312 + 32)
#define CXC_LEN         (CXC_TBS_LEN + 2420)
#define CXC_OFF_ROLE    5
#define CXC_OFF_USAGE   6
#define CXC_OFF_PK      28
#define CXC_OFF_ISSUER  (28 + 1312)
#define CXC_USAGE_CXSC  0x0001          /* CX-SC v3 device authentication */
#define CXC_CTX         "CX-SC/cert/v1"
#define CX3_CERTC_LEN   (1 + 2 + CXC_LEN)
#define CX3_CV_LEN      (2 + 2 + 2420)

/* alert codes (HS_ALERT payload: level=2 fatal, code) */
enum {
    CX3_A_DECODE = 50, CX3_A_BAD_CERT = 42, CX3_A_DECRYPT = 51, CX3_A_HANDSHAKE = 40,
    CX3_A_PROTOCOL = 70, CX3_A_ILLEGAL_PARAM = 47, CX3_A_UNEXPECTED = 10
};

/* HKDF info "purpose" codes (fixed binary context, no strings) */
enum {
    CX3_P_DERIVED = 1, CX3_P_C_HS = 2, CX3_P_S_HS = 3, CX3_P_C_AP = 4, CX3_P_S_AP = 5,
    CX3_P_EXP = 6, CX3_P_KEY = 7, CX3_P_IV = 8, CX3_P_FINISHED = 9, CX3_P_UPDATE = 10,
    CX3_P_SID = 11
};
enum { CX3_INITIATOR = 1, CX3_RESPONDER = 2 };

/* one direction of the record layer */
typedef struct {
    cx_gcm_t gcm;
    uint8_t  secret[SHA256_LEN];  /* current traffic secret (for KEY_UPDATE) */
    uint8_t  iv[12];
    uint64_t seq;                 /* records sealed/opened under this key */
    uint8_t  epoch;
    uint8_t  owner;               /* role whose traffic this is */
} cx3_dir_t;

typedef struct {
    uint8_t   role;
    uint8_t   hs[SHA256_LEN];     /* handshake secret */
    uint8_t   c_hs[SHA256_LEN], s_hs[SHA256_LEN];
    uint8_t   exp[SHA256_LEN];
    cx3_dir_t tx, rx;
    uint8_t   sid[8];
    uint32_t  auth_fail;
} cx3_t;

/* identity of this board: ML-DSA seed + pinned SHA-256 of the peer's key */
typedef struct {
    uint8_t xi[32];
    uint8_t peer_pk_hash[32];
} cx3_identity_t;

void cx3_init(cx3_t *s, uint8_t role);
void cx3_wipe(cx3_t *s);

/* key schedule */
void cx3_expand_label(uint8_t *out, size_t L, const uint8_t secret[SHA256_LEN], uint8_t purpose,
                      uint8_t owner, const uint8_t *ctx, size_t ctxlen);
/* th = transcript hash at that point (cx3_proto.c keeps the transcript) */
void cx3_derive_handshake(cx3_t *s, const uint8_t K[32], const uint8_t th[SHA256_LEN]);   /* TH(M1..M2) */
void cx3_derive_application(cx3_t *s, uint8_t c_ap[SHA256_LEN], uint8_t s_ap[SHA256_LEN],
                            const uint8_t th[SHA256_LEN]);                                /* TH(M1..M3c) */
void cx3_set_dir(cx3_dir_t *d, const uint8_t secret[SHA256_LEN], uint8_t owner);
void cx3_finished(const cx3_t *s, uint8_t owner, const uint8_t th[SHA256_LEN], uint8_t out[SHA256_LEN]);
void cx3_make_sid(cx3_t *s, const uint8_t th[SHA256_LEN]);                                /* TH(M1..M4c) */
int  cx3_key_update(cx3_dir_t *d);                           /* ratchet one direction */

/* records: out = ciphertext || tag (len + 16). flags carry the epoch. */
uint16_t cx3_seal(cx3_dir_t *d, uint8_t type, uint8_t flags, const uint8_t *pt, uint16_t len,
                  uint8_t *out, uint8_t *wire_flags, uint16_t *wire_seq);
/* in-place open; checks epoch and that seq is new (in order or < CX3_RX_WINDOW
 * ahead). 0 = ok (seq advances past it), -1 = reject (state unchanged) */
int  cx3_open(cx3_dir_t *d, uint8_t type, uint8_t wire_flags, uint16_t wire_seq,
              uint8_t *rec, uint16_t reclen);

#endif
