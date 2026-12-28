/* p11_stubs.c - for libc1p11.so: every Cryptoki function, answering CKR_FUNCTION_NOT_SUPPORTED,
 * as a weak symbol. The functions the token's client (p11_client.c) and p11_module.c do
 * implement replace these when the library is linked. The names come from the OASIS header;
 * this file must not see the real prototypes, so it includes only the types. */
#define CK_PTR *
#define CK_DECLARE_FUNCTION(returnType, name) returnType name
#define CK_DECLARE_FUNCTION_POINTER(returnType, name) returnType (* name)
#define CK_CALLBACK_FUNCTION(returnType, name) returnType (* name)
#ifndef NULL_PTR
#define NULL_PTR 0
#endif
#include "pkcs11/pkcs11t.h"

CK_RV c1p11_unsupported(void) { return CKR_FUNCTION_NOT_SUPPORTED; }
#define CK_PKCS11_FUNCTION_INFO(name) CK_RV name(void) __attribute__((weak, alias("c1p11_unsupported")));
#include "pkcs11/pkcs11f.h"
