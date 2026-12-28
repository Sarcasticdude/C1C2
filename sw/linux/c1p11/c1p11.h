/* c1p11 - PKCS#11 (v3.2 subset) on the C1C2 application core under Linux: the
 * functions of p11_client.c (C_Initialize, C_OpenSession, C_GenerateKeyPair,
 * C_EncapsulateKey, C_DeriveKey, C_Sign, C_EncryptMessage, ...; prototypes in
 * pkcs11/pkcs11f.h), each one request to the token on the secure core through
 * the mailbox.
 *
 * Call c1p11_open() once before C_Initialize: it maps the mailbox registers and
 * the start of the shared window through /dev/mem (root). One process at a
 * time: there is no kernel driver arbitrating the mailbox yet, and requests
 * are polled. */
#ifndef C1P11_H
#define C1P11_H
#include "p11.h"
#include "p11_client.h"

int  c1p11_open(void);          /* 0, or -1 with errno set */
void c1p11_close(void);

/* Set to a function to have it called repeatedly while a request waits for the token (several
 * milliseconds for a 4 KB record): a relay does its socket work there. NULL: plain polling. */
extern void (*cx_mbx_idle)(void);
#endif
