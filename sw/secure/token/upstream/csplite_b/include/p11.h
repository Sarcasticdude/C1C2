/* p11.h - include the OASIS PKCS #11 v3.2 headers with the platform macros
 * pkcs11.h asks for (bare metal, no DLL decoration). */
#ifndef P11_H
#define P11_H
#define CK_PTR *
#define CK_DECLARE_FUNCTION(returnType, name) returnType name
#define CK_DECLARE_FUNCTION_POINTER(returnType, name) returnType (* name)
#define CK_CALLBACK_FUNCTION(returnType, name) returnType (* name)
#ifndef NULL_PTR
#define NULL_PTR 0
#endif
#include "pkcs11/pkcs11.h"
#endif
