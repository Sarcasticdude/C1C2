/* p11_module.c - what makes libc1p11.so a PKCS #11 module that a program can load:
 * C_GetFunctionList (2.40 list), C_GetInterface and C_GetInterfaceList (3.0 and 3.2 lists),
 * and the functions that describe the library, its one slot and the token. The cryptographic
 * functions are those of p11_client.c, each a request to the token on the secure core;
 * everything else answers CKR_FUNCTION_NOT_SUPPORTED (p11_stubs.c).
 * The library opens the mailbox when it is loaded (c1p11_open). The token has no PIN and no
 * login; one session for each process. */
#include <string.h>
#include "c1p11.h"

__attribute__((constructor)) static void c1p11_load(void) { c1p11_open(); }

static void pad(CK_UTF8CHAR *d, const char *s, size_t n)
{
    size_t l = strlen(s);
    memset(d, ' ', n);
    memcpy(d, s, l < n ? l : n);
}

CK_RV C_GetInfo(CK_INFO_PTR p)
{
    if (!p) return CKR_ARGUMENTS_BAD;
    memset(p, 0, sizeof *p);
    p->cryptokiVersion.major = 3; p->cryptokiVersion.minor = 2;
    pad(p->manufacturerID, "C1C2", sizeof p->manufacturerID);
    pad(p->libraryDescription, "C1C2 secure core token client", sizeof p->libraryDescription);
    p->libraryVersion.major = 1;
    return CKR_OK;
}

CK_RV C_GetSlotList(CK_BBOOL tokenPresent, CK_SLOT_ID_PTR pSlotList, CK_ULONG_PTR pulCount)
{
    (void)tokenPresent;
    if (!pulCount) return CKR_ARGUMENTS_BAD;
    if (pSlotList) {
        if (*pulCount < 1) { *pulCount = 1; return CKR_BUFFER_TOO_SMALL; }
        pSlotList[0] = 0;
    }
    *pulCount = 1;
    return CKR_OK;
}

CK_RV C_GetSlotInfo(CK_SLOT_ID slotID, CK_SLOT_INFO_PTR p)
{
    if (slotID != 0) return CKR_SLOT_ID_INVALID;
    if (!p) return CKR_ARGUMENTS_BAD;
    memset(p, 0, sizeof *p);
    pad(p->slotDescription, "C1C2 mailbox to the secure core", sizeof p->slotDescription);
    pad(p->manufacturerID, "C1C2", sizeof p->manufacturerID);
    p->flags = CKF_TOKEN_PRESENT | CKF_HW_SLOT;
    p->hardwareVersion.major = 1;
    return CKR_OK;
}

CK_RV C_GetTokenInfo(CK_SLOT_ID slotID, CK_TOKEN_INFO_PTR p)
{
    if (slotID != 0) return CKR_SLOT_ID_INVALID;
    if (!p) return CKR_ARGUMENTS_BAD;
    memset(p, 0, sizeof *p);
    pad(p->label, "C1C2 token", sizeof p->label);
    pad(p->manufacturerID, "C1C2", sizeof p->manufacturerID);
    pad(p->model, "Concordia-1 v2", sizeof p->model);
    pad(p->serialNumber, "0", sizeof p->serialNumber);
    p->flags = CKF_RNG | CKF_TOKEN_INITIALIZED;
    p->ulMaxSessionCount = 2;                           /* in the token; one for each process */
    p->ulSessionCount = CK_UNAVAILABLE_INFORMATION;
    p->ulMaxRwSessionCount = 0;
    p->ulRwSessionCount = CK_UNAVAILABLE_INFORMATION;
    p->ulTotalPublicMemory = p->ulFreePublicMemory = CK_UNAVAILABLE_INFORMATION;
    p->ulTotalPrivateMemory = p->ulFreePrivateMemory = CK_UNAVAILABLE_INFORMATION;
    p->hardwareVersion.major = 1;
    p->firmwareVersion.major = 1;
    return CKR_OK;
}

static const struct { CK_MECHANISM_TYPE type; CK_ULONG min, max; CK_FLAGS flags; } mechs[] = {
    { CKM_ML_KEM_KEY_PAIR_GEN, 1024, 1024, CKF_HW | CKF_GENERATE_KEY_PAIR },
    { CKM_ML_KEM,              1024, 1024, CKF_HW | CKF_ENCAPSULATE | CKF_DECAPSULATE },
    { CKM_ML_DSA,                44,   44, CKF_HW | CKF_SIGN | CKF_VERIFY },
    { CKM_HKDF_DERIVE,           32,   32, CKF_HW | CKF_DERIVE },
    { CKM_HKDF_DATA,             32,   32, CKF_HW | CKF_DERIVE },
    { CKM_SHA256_HMAC,           32,   32, CKF_HW | CKF_SIGN | CKF_VERIFY },
    { CKM_AES_GCM,               32,   32, CKF_HW | CKF_MESSAGE_ENCRYPT | CKF_MESSAGE_DECRYPT },
};
#define NMECH (sizeof mechs / sizeof mechs[0])

CK_RV C_GetMechanismList(CK_SLOT_ID slotID, CK_MECHANISM_TYPE_PTR pList, CK_ULONG_PTR pulCount)
{
    if (slotID != 0) return CKR_SLOT_ID_INVALID;
    if (!pulCount) return CKR_ARGUMENTS_BAD;
    if (pList) {
        if (*pulCount < NMECH) { *pulCount = NMECH; return CKR_BUFFER_TOO_SMALL; }
        for (unsigned i = 0; i < NMECH; i++) pList[i] = mechs[i].type;
    }
    *pulCount = NMECH;
    return CKR_OK;
}

CK_RV C_GetMechanismInfo(CK_SLOT_ID slotID, CK_MECHANISM_TYPE type, CK_MECHANISM_INFO_PTR p)
{
    if (slotID != 0) return CKR_SLOT_ID_INVALID;
    if (!p) return CKR_ARGUMENTS_BAD;
    for (unsigned i = 0; i < NMECH; i++)
        if (mechs[i].type == type) {
            p->ulMinKeySize = mechs[i].min; p->ulMaxKeySize = mechs[i].max; p->flags = mechs[i].flags;
            return CKR_OK;
        }
    return CKR_MECHANISM_INVALID;
}

/* ------------------------------------------------------------ function lists */
#define CK_PKCS11_FUNCTION_INFO(name) name,
static CK_FUNCTION_LIST_3_2 list32 = { { 3, 2 },
#include "pkcs11/pkcs11f.h"
};
#define CK_PKCS11_3_0_ONLY 1
static CK_FUNCTION_LIST_3_0 list30 = { { 3, 0 },
#include "pkcs11/pkcs11f.h"
};
#undef CK_PKCS11_3_0_ONLY
#define CK_PKCS11_2_0_ONLY 1
static CK_FUNCTION_LIST list240 = { { 2, 40 },
#include "pkcs11/pkcs11f.h"
};
#undef CK_PKCS11_2_0_ONLY
#undef CK_PKCS11_FUNCTION_INFO

static CK_INTERFACE ifaces[] = {
    { (CK_UTF8CHAR_PTR)"PKCS 11", &list32, 0 },         /* the first is the default */
    { (CK_UTF8CHAR_PTR)"PKCS 11", &list30, 0 },
    { (CK_UTF8CHAR_PTR)"PKCS 11", &list240, 0 },
};
#define NIF (sizeof ifaces / sizeof ifaces[0])

CK_RV C_GetFunctionList(CK_FUNCTION_LIST_PTR_PTR pp)
{
    if (!pp) return CKR_ARGUMENTS_BAD;
    *pp = &list240;
    return CKR_OK;
}

CK_RV C_GetInterfaceList(CK_INTERFACE_PTR pList, CK_ULONG_PTR pulCount)
{
    if (!pulCount) return CKR_ARGUMENTS_BAD;
    if (pList) {
        if (*pulCount < NIF) { *pulCount = NIF; return CKR_BUFFER_TOO_SMALL; }
        memcpy(pList, ifaces, sizeof ifaces);
    }
    *pulCount = NIF;
    return CKR_OK;
}

CK_RV C_GetInterface(CK_UTF8CHAR_PTR pName, CK_VERSION_PTR pVersion, CK_INTERFACE_PTR_PTR pp, CK_FLAGS flags)
{
    if (!pp) return CKR_ARGUMENTS_BAD;
    if (flags || (pName && strcmp((const char *)pName, "PKCS 11"))) return CKR_FUNCTION_FAILED;
    for (unsigned i = 0; i < NIF; i++) {
        const CK_VERSION *v = (const CK_VERSION *)ifaces[i].pFunctionList;
        if (!pVersion || (pVersion->major == v->major && pVersion->minor == v->minor)) { *pp = &ifaces[i]; return CKR_OK; }
    }
    return CKR_FUNCTION_FAILED;
}
