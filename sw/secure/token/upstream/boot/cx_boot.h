/* cx_boot.h - CSP-lite signed boot image (replaces the V4 Dilithium2-round-3
 * + AES-ECB-with-the-FIPS-197-example-key scheme).
 *
 *   image = header (128 B) | signature (2420 B) | payload (payload_len B)
 *
 *   signature = ML-DSA-44.Sign(sk_boot, header, ctx = "CSP-lite/boot/v1")
 *               (FIPS 204 pure, hedged); the header carries SHA-256(payload),
 *               so one signature covers everything.
 *
 * The verifier (cx_boot_verify) checks, in order: magic/format/type/lengths,
 * key id = the pinned boot key, security_version >= the device floor
 * (anti-rollback), the signature, then SHA-256 of the payload (constant-time
 * compare). It runs on the copy that will execute (load once, verify that
 * copy, never re-read the source). Nothing is decrypted: confidentiality,
 * if wanted, is a separate AES-GCM layer that never decides trust.
 * All multi-byte fields little-endian. */
#ifndef CX_BOOT_H
#define CX_BOOT_H
#include <stddef.h>
#include <stdint.h>

#define CXB_MAGIC        0x31425843u      /* "CXB1" */
#define CXB_FORMAT       1
#define CXB_HDR_LEN      128
#define CXB_SIG_LEN      2420
#define CXB_CTX          "CSP-lite/boot/v1"

enum { CXB_TYPE_NS_APP = 1, CXB_TYPE_S_APP = 2 };

typedef struct __attribute__((packed)) {
    uint32_t magic;            /* CXB_MAGIC */
    uint16_t format;           /* CXB_FORMAT */
    uint16_t type;             /* CXB_TYPE_* */
    uint32_t security_version; /* anti-rollback counter */
    uint32_t load_addr;
    uint32_t entry;
    uint32_t payload_len;
    uint8_t  payload_sha256[32];
    uint8_t  key_id[8];        /* first 8 bytes of SHA-256(boot public key) */
    uint8_t  reserved[64];     /* zero; signed */
} cxb_header_t;

_Static_assert(sizeof(cxb_header_t) == CXB_HDR_LEN, "header layout");

enum {
    CXB_OK = 0, CXB_E_FORMAT = -1, CXB_E_KEY = -2, CXB_E_ROLLBACK = -3,
    CXB_E_SIGNATURE = -4, CXB_E_DIGEST = -5, CXB_E_RANGE = -6
};

/* hdr_sig: header followed by the signature; payload: the copy that will run.
 * max_len bounds payload_len (the destination window). */
int cx_boot_verify(const uint8_t *hdr_sig, const uint8_t *payload, uint32_t max_len,
                   uint16_t want_type, uint32_t min_security_version,
                   const uint8_t boot_pk[1312]);

#endif
