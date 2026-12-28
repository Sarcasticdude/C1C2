/* p11dl - loads a PKCS #11 module the way any application does (dlopen, C_GetFunctionList,
 * C_GetInterface) and uses the token through the function lists only.
 *   p11dl [module, default /c1c2/libc1p11.so] */
#include <dlfcn.h>
#include <stdio.h>
#include <string.h>
#include "p11.h"

#define CHECK(what, cond) do { int ok_ = (cond); printf("  %-58s %s\n", what, ok_ ? "ok" : "FAIL"); fails += !ok_; } while (0)

int main(int argc, char **argv)
{
    const char *mod = argc > 1 ? argv[1] : "/c1c2/libc1p11.so";
    int fails = 0;
    void *h = dlopen(mod, RTLD_NOW);
    if (!h) { fprintf(stderr, "p11dl: %s\n", dlerror()); return 2; }
    CK_RV (*getfl)(CK_FUNCTION_LIST_PTR_PTR) = (CK_RV (*)(CK_FUNCTION_LIST_PTR_PTR))dlsym(h, "C_GetFunctionList");
    CK_RV (*getif)(CK_UTF8CHAR_PTR, CK_VERSION_PTR, CK_INTERFACE_PTR_PTR, CK_FLAGS) =
        (CK_RV (*)(CK_UTF8CHAR_PTR, CK_VERSION_PTR, CK_INTERFACE_PTR_PTR, CK_FLAGS))dlsym(h, "C_GetInterface");
    if (!getfl || !getif) { fprintf(stderr, "p11dl: no C_GetFunctionList / C_GetInterface in %s\n", mod); return 2; }
    CK_FUNCTION_LIST_PTR f = 0;
    CK_INTERFACE_PTR itf = 0;
    CHECK("C_GetFunctionList", getfl(&f) == CKR_OK && f && f->version.major == 2);
    CHECK("C_GetInterface, default", getif(0, 0, &itf, 0) == CKR_OK && itf);
    CK_FUNCTION_LIST_3_2_PTR f3 = itf ? itf->pFunctionList : 0;
    CHECK("  it is the 3.2 list", f3 && f3->version.major == 3 && f3->version.minor == 2);
    if (fails) return 1;

    CK_INFO info;
    CK_SLOT_ID slots[4];
    CK_ULONG n = 4;
    CK_TOKEN_INFO ti;
    CK_MECHANISM_TYPE ml[16];
    CK_MECHANISM_INFO mi;
    CHECK("C_Initialize", f->C_Initialize(0) == CKR_OK);
    CHECK("C_GetInfo", f->C_GetInfo(&info) == CKR_OK && info.cryptokiVersion.major == 3);
    CHECK("C_GetSlotList: one slot", f->C_GetSlotList(CK_TRUE, slots, &n) == CKR_OK && n == 1);
    CHECK("C_GetTokenInfo", f->C_GetTokenInfo(slots[0], &ti) == CKR_OK && (ti.flags & CKF_RNG));
    printf("    token \"%.32s\" model \"%.16s\"\n", ti.label, ti.model);
    n = 16;
    CHECK("C_GetMechanismList", f->C_GetMechanismList(slots[0], ml, &n) == CKR_OK && n >= 5);
    CHECK("C_GetMechanismInfo(CKM_AES_GCM)", f->C_GetMechanismInfo(slots[0], CKM_AES_GCM, &mi) == CKR_OK &&
          (mi.flags & CKF_MESSAGE_ENCRYPT));
    CHECK("a function the token has not: CKR_FUNCTION_NOT_SUPPORTED", f->C_DigestInit(0, 0) == CKR_FUNCTION_NOT_SUPPORTED);

    CK_SESSION_HANDLE s = 0;
    CK_BYTE r1[32], r2[32];
    CHECK("C_OpenSession", f->C_OpenSession(slots[0], CKF_SERIAL_SESSION, 0, 0, &s) == CKR_OK);
    CHECK("C_GenerateRandom twice, different", f->C_GenerateRandom(s, r1, 32) == CKR_OK &&
          f->C_GenerateRandom(s, r2, 32) == CKR_OK && memcmp(r1, r2, 32));

    /* through the 3.2 list: an ML-KEM-1024 exchange inside the token, HKDF, one AES-256-GCM record */
    static CK_BYTE ek[1568], ct[1568], pt[1000], enc[1000], dec[1000];
    CK_BBOOL T = CK_TRUE;
    CK_ULONG ps = CKP_ML_KEM_1024, L = 32;
    CK_MECHANISM mk = { CKM_ML_KEM_KEY_PAIR_GEN, 0, 0 }, mkem = { CKM_ML_KEM, 0, 0 };
    CK_ATTRIBUTE pubt[] = { { CKA_PARAMETER_SET, &ps, sizeof ps }, { CKA_ENCAPSULATE, &T, 1 } };
    CK_ATTRIBUTE privt[] = { { CKA_PARAMETER_SET, &ps, sizeof ps }, { CKA_DECAPSULATE, &T, 1 } };
    CK_ATTRIBUTE st[] = { { CKA_DERIVE, &T, 1 } };
    CK_OBJECT_HANDLE hek, hdk, hek2, k1, k2, ka, kb;
    CHECK("C_GenerateKeyPair ML-KEM-1024", f3->C_GenerateKeyPair(s, &mk, pubt, 2, privt, 2, &hek, &hdk) == CKR_OK);
    CK_ATTRIBUTE v = { CKA_VALUE, ek, sizeof ek };
    CHECK("C_GetAttributeValue: the public key", f3->C_GetAttributeValue(s, hek, &v, 1) == CKR_OK);
    CK_OBJECT_CLASS pcls = CKO_PUBLIC_KEY;
    CK_KEY_TYPE kkt = CKK_ML_KEM, aes = CKK_AES;
    CK_ATTRIBUTE imp[] = { { CKA_CLASS, &pcls, sizeof pcls }, { CKA_KEY_TYPE, &kkt, sizeof kkt },
                           { CKA_PARAMETER_SET, &ps, sizeof ps }, { CKA_VALUE, ek, 1568 } };
    CHECK("C_CreateObject: import it", f3->C_CreateObject(s, imp, 4, &hek2) == CKR_OK);
    n = sizeof ct;
    CHECK("C_EncapsulateKey", f3->C_EncapsulateKey(s, &mkem, hek2, st, 1, ct, &n, &k1) == CKR_OK);
    CHECK("C_DecapsulateKey", f3->C_DecapsulateKey(s, &mkem, hdk, st, 1, ct, 1568, &k2) == CKR_OK);
    CK_BYTE hinfo[8] = { 0, 32, 1, 1, 7, 1, 3, 0 };
    CK_HKDF_PARAMS hp = { CK_TRUE, CK_TRUE, CKM_SHA256, CKF_HKDF_SALT_NULL, 0, 0, 0, hinfo, 8 };
    CK_MECHANISM mder = { CKM_HKDF_DERIVE, &hp, sizeof hp }, mg = { CKM_AES_GCM, 0, 0 };
    CK_ATTRIBUTE kt1[] = { { CKA_KEY_TYPE, &aes, sizeof aes }, { CKA_VALUE_LEN, &L, sizeof L }, { CKA_ENCRYPT, &T, 1 } };
    CK_ATTRIBUTE kt2[] = { { CKA_KEY_TYPE, &aes, sizeof aes }, { CKA_VALUE_LEN, &L, sizeof L }, { CKA_DECRYPT, &T, 1 } };
    CHECK("C_DeriveKey (HKDF) on both sides", f3->C_DeriveKey(s, &mder, k1, kt1, 3, &ka) == CKR_OK &&
          f3->C_DeriveKey(s, &mder, k2, kt2, 3, &kb) == CKR_OK);
    CK_BYTE iv[12] = { 1, 2, 3 }, iv_used[12], tag[16], aad[14] = { 3, 0x21 };
    for (unsigned i = 0; i < sizeof pt; i++) pt[i] = (CK_BYTE)(i * 7);
    memcpy(iv_used, iv, 12);
    CK_GCM_MESSAGE_PARAMS gp = { iv_used, 12, 0, CKG_GENERATE_COUNTER_XOR, tag, 128 };
    CHECK("C_MessageEncryptInit / C_MessageDecryptInit", f3->C_MessageEncryptInit(s, &mg, ka) == CKR_OK &&
          f3->C_MessageDecryptInit(s, &mg, kb) == CKR_OK);
    n = sizeof enc;
    CHECK("C_EncryptMessage", f3->C_EncryptMessage(s, &gp, sizeof gp, aad, sizeof aad, pt, sizeof pt, enc, &n) == CKR_OK &&
          n == sizeof pt && memcmp(enc, pt, sizeof pt));
    CK_GCM_MESSAGE_PARAMS dp = { iv_used, 12, 0, CKG_NO_GENERATE, tag, 128 };
    n = sizeof dec;
    CHECK("C_DecryptMessage gives the plaintext back", f3->C_DecryptMessage(s, &dp, sizeof dp, aad, sizeof aad, enc, sizeof pt, dec, &n) == CKR_OK &&
          n == sizeof pt && !memcmp(dec, pt, sizeof pt));
    enc[10] ^= 1;
    n = sizeof dec;
    CHECK("a changed record is refused", f3->C_DecryptMessage(s, &dp, sizeof dp, aad, sizeof aad, enc, sizeof pt, dec, &n) != CKR_OK);
    CHECK("C_CloseSession", f->C_CloseSession(s) == CKR_OK);
    CHECK("C_Finalize", f->C_Finalize(0) == CKR_OK);
    printf("p11dl: %s, %d failed\n", fails ? "FAIL" : "PASS", fails);
    dlclose(h);
    return fails ? 1 : 0;
}
