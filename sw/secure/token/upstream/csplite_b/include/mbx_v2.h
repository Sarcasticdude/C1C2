/* mbx_v2.h - CSP-lite mailbox ABI v2: the PKCS#11 v3.2 token on the secure
 * core, called from the application core (Demo V5 Phase B).
 *
 * Hardware: the IPC mailbox at 0x2000_0500 (Concordia-1 src/mailbox; register
 * map as in src/software_stack/include/mailbox_abi.h, csp-lite-mbx@188bec5).
 * NS writes CMD, PARAM/TX/RX address+length and sets CSR_NS.VALID; the S core
 * answers with OUTPUT_LEN, RV, ARG0..2 and CSR_S.DONE (|ERROR); NS reads them
 * and writes CSR_NS.RESP_ACK. The hardware sanitizer only lets PARAM/TX/RX
 * point into NS memory (0x8000_0000..0x8001_7FFF), and the bus firewall keeps
 * NS out of S memory, so every buffer the token touches is NS memory.
 *
 * Request = one parameter block (PARAM, <= 256 B, starts with mbx2_hdr_t) +
 * optional input bytes (TX) + optional output buffer (RX). Handles and
 * lengths come back in ARG0..2 / OUTPUT_LEN; RV is a CK_RV value directly.
 * No secret ever leaves through ARG/RV/RX: secret keys are handles only. */
#ifndef MBX_V2_H
#define MBX_V2_H
#include <stdint.h>

/* ------------------------------------------------------------ hardware */
#define MBX_BASE        0x20000500u
#define MBX_CSR_NS      0x00
#define MBX_CMD         0x04
#define MBX_PARAM_ADDR  0x08
#define MBX_PARAM_LEN   0x0c
#define MBX_TX_ADDR     0x10
#define MBX_TX_LEN      0x14
#define MBX_RX_ADDR     0x18
#define MBX_RX_LEN      0x1c
#define MBX_ARG0        0x20
#define MBX_ARG1        0x24
#define MBX_ARG2        0x28
#define MBX_CSR_S       0x30
#define MBX_OUTPUT_LEN  0x34
#define MBX_RV          0x38
#define MBX_VIOL_CNT    0x3c

#define MBX_NS_VALID    (1u << 0)
#define MBX_NS_READY    (1u << 1)
#define MBX_NS_ABORT    (1u << 2)
#define MBX_NS_RESP_ACK (1u << 3)
#define MBX_S_DONE      (1u << 0)
#define MBX_S_ERROR     (1u << 1)

#define MBX_NS_WINDOW_LO 0x80000000u
#define MBX_NS_WINDOW_HI 0x80018000u     /* exclusive */

/* ------------------------------------------------------------ commands */
#define MBX2_ABI          2u
#define MBX2_PARAM_MAX    256u

enum {
    /* boot class: before C_Initialize only */
    MBX2_HELLO              = 0x0F00,
    MBX2_BOOT_VERIFY_NS     = 0x0F01,
    /* PKCS#11 v3.2 */
    MBX2_OPEN_SESSION       = 0x1001,
    MBX2_CLOSE_SESSION      = 0x1004,
    MBX2_GENERATE_RANDOM    = 0x1010,
    MBX2_GENERATE_KEY_PAIR  = 0x1020,
    MBX2_GET_ATTRIBUTE      = 0x1021,
    MBX2_CREATE_OBJECT      = 0x1022,
    MBX2_DESTROY_OBJECT     = 0x1023,
    MBX2_ENCAPSULATE        = 0x1030,
    MBX2_DECAPSULATE        = 0x1031,
    MBX2_DERIVE_KEY         = 0x1040,
    MBX2_SIGN               = 0x1050,
    MBX2_VERIFY             = 0x1051,
    MBX2_MSG_ENCRYPT_INIT   = 0x1060,
    MBX2_ENCRYPT_MESSAGE    = 0x1061,
    MBX2_MSG_DECRYPT_INIT   = 0x1062,
    MBX2_DECRYPT_MESSAGE    = 0x1063,
    MBX2_MSG_FINAL          = 0x1064
};

/* every parameter block starts with this */
typedef struct {
    uint32_t abi;           /* MBX2_ABI */
    uint32_t cmd;           /* must equal the CMD register */
    uint32_t session;       /* token session handle (0 for HELLO/OPEN_SESSION) */
    uint32_t mech;          /* CKM_* (0 if none) */
} mbx2_hdr_t;

/* compact key template: what the token needs out of a CK_ATTRIBUTE array */
typedef struct {
    uint32_t cls;           /* CKO_* */
    uint32_t key_type;      /* CKK_* */
    uint32_t param_set;     /* CKP_* (ML-KEM / ML-DSA) */
    uint32_t value_len;     /* CKA_VALUE_LEN for secret keys */
    uint32_t usage;         /* MBX2_U_* */
} mbx2_tmpl_t;

#define MBX2_U_ENCRYPT     0x01u
#define MBX2_U_DECRYPT     0x02u
#define MBX2_U_SIGN        0x04u
#define MBX2_U_VERIFY      0x08u
#define MBX2_U_DERIVE      0x10u
#define MBX2_U_ENCAPSULATE 0x20u
#define MBX2_U_DECAPSULATE 0x40u

typedef struct { mbx2_hdr_t h; } mbx2_plain_t;                         /* HELLO, OPEN/CLOSE_SESSION, MSG_FINAL */
typedef struct { mbx2_hdr_t h; uint32_t len; } mbx2_random_t;           /* RX = len bytes */
typedef struct { mbx2_hdr_t h; mbx2_tmpl_t pub, priv; } mbx2_keypair_t; /* ARG0 = hPub, ARG1 = hPriv */
typedef struct { mbx2_hdr_t h; uint32_t handle, attr; } mbx2_getattr_t; /* RX = value (public objects) */
typedef struct { mbx2_hdr_t h; mbx2_tmpl_t t; } mbx2_create_t;          /* TX = CKA_VALUE; ARG0 = handle */
typedef struct { mbx2_hdr_t h; uint32_t handle; } mbx2_handle_t;        /* DESTROY_OBJECT, *_INIT */
typedef struct { mbx2_hdr_t h; uint32_t key; mbx2_tmpl_t t; } mbx2_kem_t; /* ENCAPS: RX = ct; DECAPS: TX = ct; ARG0 = secret */

/* CKM_HKDF_DERIVE / CKM_HKDF_DATA (CK_HKDF_PARAMS, salt/info inline) */
typedef struct {
    mbx2_hdr_t h;
    uint32_t base;          /* base key handle (IKM for extract, PRK for expand-only) */
    uint8_t  extract, expand;
    uint8_t  salt_type;     /* CKF_HKDF_SALT_NULL / _DATA / _KEY */
    uint8_t  info_len;      /* <= 64 */
    uint32_t salt_key;      /* handle if CKF_HKDF_SALT_KEY */
    uint32_t salt_len;      /* <= 64, if CKF_HKDF_SALT_DATA */
    uint32_t out_len;       /* bytes (CKA_VALUE_LEN / data length) */
    mbx2_tmpl_t t;          /* new key (HKDF_DERIVE); ignored for HKDF_DATA (RX gets the bytes) */
    uint8_t  salt[64];
    uint8_t  info[64];
} mbx2_derive_t;            /* ARG0 = new handle (DERIVE) */

/* SIGN / VERIFY: CKM_ML_DSA (CK_SIGN_ADDITIONAL_CONTEXT inline) or CKM_SHA256_HMAC */
typedef struct {
    mbx2_hdr_t h;
    uint32_t key;
    uint32_t hedge;         /* CKH_HEDGE_* */
    uint32_t ctx_len;       /* <= 64 */
    uint32_t sig_len;       /* VERIFY: TX = message || signature(sig_len) */
    uint8_t  ctx[64];
} mbx2_sign_t;

/* ENCRYPT_MESSAGE / DECRYPT_MESSAGE: CKM_AES_GCM with CK_GCM_MESSAGE_PARAMS.
 * Encrypt: iv = the fixed IV, ivgen = CKG_GENERATE_COUNTER_XOR; the token XORs
 * its own per-key counter into it (TLS 1.3 style) and refuses a different
 * fixed IV later; RX = ciphertext | tag(16) | iv used(12).
 * Decrypt: iv = the full nonce, tag given; RX = plaintext only if the tag is
 * valid (else CKR_AEAD_DECRYPT_FAILED, nothing written). */
typedef struct {
    mbx2_hdr_t h;
    uint32_t ivgen;
    uint32_t aad_len;       /* <= 64 */
    uint8_t  iv[12];
    uint8_t  tag[16];
    uint8_t  aad[64];
} mbx2_gcm_t;

/* BOOT_VERIFY_NS: TX = image header + signature (cx_boot.h, in NS DMEM); the
 * payload is read where the header says it was loaded (NS IMEM window). */
typedef struct {
    mbx2_hdr_t h;
    uint32_t min_security_version;
} mbx2_boot_t;              /* ARG0 = entry point on success */

_Static_assert(sizeof(mbx2_derive_t) <= MBX2_PARAM_MAX, "param block");
_Static_assert(sizeof(mbx2_gcm_t) <= MBX2_PARAM_MAX, "param block");
_Static_assert(sizeof(mbx2_sign_t) <= MBX2_PARAM_MAX, "param block");

/* token status in HELLO's ARG0 */
#define MBX2_ST_READY      0x01u      /* service up, DRBG instantiated */
#define MBX2_ST_TRNG_OK    0x02u      /* entropy from the Zkr TRNG (not the lab fallback) */
#define MBX2_ST_BOOT_DONE  0x04u      /* an NS image passed BOOT_VERIFY_NS */
#define MBX2_TOKEN_VERSION 0x00050002u

#endif
