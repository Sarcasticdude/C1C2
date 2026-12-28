#include <string.h>
#include "cx_boot.h"
#include "mldsa44.h"
#include "sha256.h"

static int ct_differ(const uint8_t *a, const uint8_t *b, size_t n)
{
    uint8_t d = 0;
    while (n--) d |= *a++ ^ *b++;
    return d != 0;
}

int cx_boot_verify(const uint8_t *hdr_sig, const uint8_t *payload, uint32_t max_len,
                   uint16_t want_type, uint32_t min_security_version,
                   const uint8_t boot_pk[MLDSA44_PUBLICKEYBYTES])
{
    cxb_header_t h;
    uint8_t d[SHA256_LEN];
    memcpy(&h, hdr_sig, sizeof h);                /* one read of the header */

    if (h.magic != CXB_MAGIC || h.format != CXB_FORMAT || h.type != want_type) return CXB_E_FORMAT;
    for (unsigned i = 0; i < sizeof h.reserved; i++)
        if (h.reserved[i]) return CXB_E_FORMAT;
    if (h.payload_len == 0 || h.payload_len > max_len) return CXB_E_RANGE;

    sha256(d, boot_pk, MLDSA44_PUBLICKEYBYTES);
    if (ct_differ(d, h.key_id, sizeof h.key_id)) return CXB_E_KEY;
    if (h.security_version < min_security_version) return CXB_E_ROLLBACK;

    /* signature over the header copy we just checked */
    if (crypto_sign_verify_ctx(hdr_sig + CXB_HDR_LEN, CXB_SIG_LEN, (const uint8_t *)&h, sizeof h,
                               (const uint8_t *)CXB_CTX, sizeof CXB_CTX - 1, boot_pk))
        return CXB_E_SIGNATURE;

    sha256(d, payload, h.payload_len);
    if (ct_differ(d, h.payload_sha256, sizeof d)) return CXB_E_DIGEST;
    return CXB_OK;
}
