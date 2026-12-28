/* p11_client.h - PKCS#11 v3.2 client on the CSP-lite application core
 * (functions follow pkcs11f.h; see p11_client.c for the supported subset). */
#ifndef P11_CLIENT_H
#define P11_CLIENT_H
#include <stdint.h>
#include "p11.h"

#define CX3_P11_MAX_REC 1024u      /* record plaintext per C_EncryptMessage */

/* token status from C_Initialize's HELLO (MBX2_ST_*) */
uint32_t p11_token_status(void);
/* boot class, before C_Initialize: the secure core verifies the signed NS
 * image (header+signature in hdr_sig, payload where the header says) */
CK_RV p11_boot_verify_ns(const void *hdr_sig, uint32_t len, uint32_t min_secver, uint32_t *entry);
#endif
