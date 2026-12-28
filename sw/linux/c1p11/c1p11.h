/* c1p11 - PKCS#11 (v3.2 subset) on the C1C2 application core under Linux: the
 * functions of p11_client.c (C_Initialize, C_OpenSession, C_GenerateKeyPair,
 * C_EncapsulateKey, C_DeriveKey, C_Sign, C_EncryptMessage, ...; prototypes in
 * pkcs11/pkcs11f.h), each one request to the token on the secure core through
 * the mailbox.
 *
 * Call c1p11_open() once before C_Initialize. With the c1mbx driver loaded (sw/linux/c1mbx_ko)
 * it opens /dev/c1mbx: requests sleep until the mailbox's interrupt and several programs can
 * use the token at the same time. Without it, or with C1P11_DEVMEM set in the environment, it
 * maps the mailbox registers and the shared window through /dev/mem (root) and polls; then
 * only one program at a time may use the token. Do not mix the two ways at the same time. */
#ifndef C1P11_H
#define C1P11_H
#include "p11.h"
#include "p11_client.h"

int  c1p11_open(void);          /* 0, or -1 with errno set */
void c1p11_close(void);

int  c1p11_fd(void);            /* the driver's file descriptor (readable in poll() when the request this
                                   program submitted is answered), or -1 when /dev/mem is used */

/* Set to a function to have it called while a request waits for the token (several milliseconds
 * for a 4 KB record): a relay does its socket work there. NULL: just wait.
 * /dev/mem: it is called over and over, once for each look at the mailbox (0.7 us apart).
 * Driver: it is called, then the answer is waited for at most c1p11_idle_wait_us microseconds,
 * which the function sets (0: look and call again at once; 0xFFFFFFFF: until the answer is
 * there), and so on. It can itself sleep in poll() on its sockets and c1p11_fd(). */
extern void (*cx_mbx_idle)(void);
extern uint32_t c1p11_idle_wait_us;
#endif
