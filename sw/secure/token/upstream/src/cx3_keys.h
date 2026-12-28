/* cx3_keys.h - the key operations of CX-SC v3, behind one interface so the
 * same handshake (cx3_proto.c) and the same FPGA1/FPGA2 programs run
 *   Phase A: everything on the secure core      (cx3_keys_sw.c, cxsc3.c)
 *   Phase B: app core + PKCS#11 token on the secure core (csplite_b/app/cx3_keys_p11.c)
 * Secrets (ML-KEM dk and K, handshake/traffic secrets, the ML-DSA key) stay
 * behind this interface; the protocol layer only sees public values
 * (ek, ct, signatures, Finished, IVs, sid) and sealed records. */
#ifndef CX3_KEYS_H
#define CX3_KEYS_H
#include <stddef.h>
#include <stdint.h>

void     cx3k_reset(uint8_t role);                     /* new handshake: wipe everything */
void     cx3k_wipe(void);
void     cx3k_random(uint8_t *p, size_t n);

/* ML-KEM-1024: the initiator's ephemeral key pair stays inside; K is kept
 * for cx3k_handshake_keys() */
int      cx3k_kem_keygen(uint8_t ek[1568]);
int      cx3k_kem_decaps(const uint8_t ct[1568]);
int      cx3k_kem_encaps(const uint8_t ek[1568], uint8_t ct[1568]);   /* FIPS 203 7.2 check */

/* RFC 8446 key schedule (HKDF-SHA-256, binary info); th = transcript hash */
int      cx3k_handshake_keys(const uint8_t th[32]);    /* K -> c_hs/s_hs, records use them */
int      cx3k_finished(uint8_t owner, const uint8_t th[32], uint8_t out[32]);
int      cx3k_app_secrets(const uint8_t th[32]);       /* c_ap/s_ap/exporter (held until go) */
int      cx3k_sid(const uint8_t th[32], uint8_t sid[8]);
int      cx3k_go_application(void);                    /* records switch to c_ap/s_ap, epoch 1 */

/* ML-DSA-44 device identity: own public key, CertificateVerify signature
 * (pure, hedged, ctx ""), verification with the peer's key */
int      cx3k_own_pk(uint8_t pk[1312]);
int      cx3k_sign(const uint8_t *m, size_t mlen, uint8_t sig[2420]);
int      cx3k_verify(const uint8_t pk[1312], const uint8_t *m, size_t mlen, const uint8_t sig[2420],
                     const uint8_t *ctx, size_t ctxlen);        /* ctx: "" for CertificateVerify,
                                                                   "CX-SC/cert/v1" for CA signatures */

/* AEAD records (cxsc3.h record format); 0 = refused */
uint16_t cx3k_seal(uint8_t type, uint8_t flags, const uint8_t *pt, uint16_t len,
                   uint8_t *out, uint8_t *wire_flags, uint16_t *wire_seq);
int      cx3k_open(uint8_t type, uint8_t wire_flags, uint16_t wire_seq, uint8_t *rec, uint16_t len);
#ifdef CX_C1C2
int      cx3k_open_to(uint8_t type, uint8_t wire_flags, uint16_t wire_seq, const uint8_t *rec, uint16_t len,
                      uint8_t *out);                   /* plaintext to out, the record untouched */
#endif
int      cx3k_tx_ready(void);                          /* traffic keys exist (alerts get sealed) */
uint64_t cx3k_tx_seq(void);                            /* next record number to send */
uint64_t cx3k_rx_seq(void);                            /* next record number expected */
int      cx3k_key_update_tx(void);
int      cx3k_key_update_rx(void);

#endif
