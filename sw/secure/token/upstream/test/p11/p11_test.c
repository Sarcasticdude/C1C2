/* p11_test.c - Phase B token test from the CSP-lite application core:
 * every PKCS#11 operation the V5 protocol uses, over the real IPC mailbox to
 * the token on the secure core, plus the token's policy checks.
 * Verdict in the NS result block (top of NS DMEM) and on UART1. */
#include <stdint.h>
#include <string.h>
#include "p11.h"
#include "p11_client.h"
#include "platform.h"
#include "hal_uart.h"
#include "sha256.h"

static uint32_t n_checks, n_fails, first_fail;
static void check(uint32_t id, int ok)
{
    n_checks++;
    if (!ok) {
        if (!n_fails) first_fail = id;
        n_fails++;
        cx_puts("  FAIL check ");
        cx_putdec(id);
        cx_puts("\n");
    }
    __result_block[1] = n_checks; __result_block[2] = n_fails; __result_block[3] = first_fail;
}

static void timed(const char *what, uint32_t t0)
{
    cx_puts("  ");
    cx_puts(what);
    cx_puts(" cycles=");
    cx_putdec(cx_cycles() - t0);
    cx_puts("\n");
}

static CK_BBOOL T = CK_TRUE;
static uint8_t ek[1568], ct[1568], pk[1312], sig[2420], buf[1100], buf2[1100];

int main(void)
{
    CK_SESSION_HANDLE h;
    CK_RV rv;
    uint32_t t;
    hal_uart_init(CX_PORT_PC);
    for (int i = 0; i < 60; i++) __result_block[i] = 0;
    cx_puts("\nPhase B token test (app core -> mailbox -> secure core)\n");

    t = cx_cycles();
    rv = C_Initialize(0);
    check(1, rv == CKR_OK);
    timed("C_Initialize (HELLO)", t);
    cx_puts("  token status=");
    cx_puthex(p11_token_status(), 8);
    cx_puts("\n");
    check(2, C_OpenSession(0, CKF_SERIAL_SESSION, 0, 0, &h) == CKR_OK);

    /* device identity */
    CK_OBJECT_CLASS cls = CKO_PRIVATE_KEY;
    CK_KEY_TYPE kt = CKK_ML_DSA;
    CK_ATTRIBUTE f[2] = { { CKA_CLASS, &cls, sizeof cls }, { CKA_KEY_TYPE, &kt, sizeof kt } };
    CK_OBJECT_HANDLE dpriv = 0, dpub = 0;
    CK_ULONG n;
    C_FindObjectsInit(h, f, 2); C_FindObjects(h, &dpriv, 1, &n); C_FindObjectsFinal(h);
    cls = CKO_PUBLIC_KEY;
    C_FindObjectsInit(h, f, 2); C_FindObjects(h, &dpub, 1, &n); C_FindObjectsFinal(h);
    check(3, dpriv && dpub);
    CK_ATTRIBUTE v = { CKA_VALUE, pk, sizeof pk };
    check(4, C_GetAttributeValue(h, dpub, &v, 1) == CKR_OK && v.ulValueLen == 1312);
    v.pValue = buf; v.ulValueLen = sizeof buf;
    check(5, C_GetAttributeValue(h, dpriv, &v, 1) == CKR_ATTRIBUTE_SENSITIVE);       /* policy */

    /* random */
    uint8_t r1[32], r2[32];
    check(6, C_GenerateRandom(h, r1, 32) == CKR_OK && C_GenerateRandom(h, r2, 32) == CKR_OK && memcmp(r1, r2, 32));

    /* ML-KEM-1024: key pair, encapsulate to it, decapsulate, both secrets agree */
    CK_MECHANISM mk = { CKM_ML_KEM_KEY_PAIR_GEN, 0, 0 };
    CK_ULONG ps = CKP_ML_KEM_1024;
    CK_ATTRIBUTE pubt[] = { { CKA_PARAMETER_SET, &ps, sizeof ps }, { CKA_ENCAPSULATE, &T, 1 } };
    CK_ATTRIBUTE privt[] = { { CKA_PARAMETER_SET, &ps, sizeof ps }, { CKA_DECAPSULATE, &T, 1 } };
    CK_OBJECT_HANDLE hek, hdk, hk1, hk2, hek2;
    t = cx_cycles();
    check(10, C_GenerateKeyPair(h, &mk, pubt, 2, privt, 2, &hek, &hdk) == CKR_OK);
    timed("C_GenerateKeyPair ML-KEM-1024", t);
    v.pValue = ek; v.ulValueLen = sizeof ek;
    check(11, C_GetAttributeValue(h, hek, &v, 1) == CKR_OK && v.ulValueLen == 1568);
    CK_OBJECT_CLASS pcls = CKO_PUBLIC_KEY;
    CK_KEY_TYPE kkt = CKK_ML_KEM;
    CK_ATTRIBUTE imp[] = { { CKA_CLASS, &pcls, sizeof pcls }, { CKA_KEY_TYPE, &kkt, sizeof kkt },
                           { CKA_PARAMETER_SET, &ps, sizeof ps }, { CKA_VALUE, ek, 1568 } };
    check(12, C_CreateObject(h, imp, 4, &hek2) == CKR_OK);
    CK_MECHANISM mkem = { CKM_ML_KEM, 0, 0 };
    CK_ATTRIBUTE st[] = { { CKA_DERIVE, &T, 1 } };
    n = sizeof ct;
    t = cx_cycles();
    check(13, C_EncapsulateKey(h, &mkem, hek2, st, 1, ct, &n, &hk1) == CKR_OK && n == 1568);
    timed("C_EncapsulateKey", t);
    t = cx_cycles();
    check(14, C_DecapsulateKey(h, &mkem, hdk, st, 1, ct, 1568, &hk2) == CKR_OK);
    timed("C_DecapsulateKey", t);

    /* HKDF: same derivation from both secrets -> same public IV via HKDF_DATA
     * (info = CX-SC v3 binary label with the IV purpose) */
    uint8_t info[8] = { 0, 12, 1, 1, 8 /* CX3_P_IV */, 1, 3, 0 }, iv1[12], iv2[12];
    CK_HKDF_PARAMS hp = { CK_TRUE, CK_TRUE, CKM_SHA256, CKF_HKDF_SALT_NULL, 0, 0, 0, info, 8 };
    CK_MECHANISM mdata = { CKM_HKDF_DATA, &hp, sizeof hp };
    CK_ULONG L = 12;
    CK_ATTRIBUTE dt[] = { { CKA_VALUE_LEN, &L, sizeof L } };
    CK_OBJECT_HANDLE d1, d2;
    check(20, C_DeriveKey(h, &mdata, hk1, dt, 1, &d1) == CKR_OK && C_DeriveKey(h, &mdata, hk2, dt, 1, &d2) == CKR_OK);
    v.pValue = iv1; v.ulValueLen = 12;
    C_GetAttributeValue(h, d1, &v, 1);
    v.pValue = iv2; v.ulValueLen = 12;
    C_GetAttributeValue(h, d2, &v, 1);
    check(21, !memcmp(iv1, iv2, 12));                          /* encaps and decaps agree */
    info[4] = 7;                                               /* CX3_P_KEY: secret -> refused as data */
    check(22, C_DeriveKey(h, &mdata, hk1, dt, 1, &d1) == CKR_KEY_FUNCTION_NOT_PERMITTED);
    /* an AES key from each side */
    CK_KEY_TYPE aes = CKK_AES;
    L = 32;
    CK_ATTRIBUTE kt1[] = { { CKA_KEY_TYPE, &aes, sizeof aes }, { CKA_VALUE_LEN, &L, sizeof L }, { CKA_ENCRYPT, &T, 1 } };
    CK_ATTRIBUTE kt2[] = { { CKA_KEY_TYPE, &aes, sizeof aes }, { CKA_VALUE_LEN, &L, sizeof L }, { CKA_DECRYPT, &T, 1 } };
    info[1] = 32;
    CK_MECHANISM mder = { CKM_HKDF_DERIVE, &hp, sizeof hp };
    CK_OBJECT_HANDLE ka, kb;
    check(23, C_DeriveKey(h, &mder, hk1, kt1, 3, &ka) == CKR_OK && C_DeriveKey(h, &mder, hk2, kt2, 3, &kb) == CKR_OK);

    /* AES-GCM messages: encrypt with ka (token counter), decrypt with kb */
    CK_MECHANISM mg = { CKM_AES_GCM, 0, 0 };
    check(30, C_MessageEncryptInit(h, &mg, ka) == CKR_OK && C_MessageDecryptInit(h, &mg, kb) == CKR_OK);
    for (int i = 0; i < 1024; i++) buf[i] = (uint8_t)(i * 7);
    uint8_t aad[14] = { 3, 0x21 }, ivu[12], tag[16];
    memcpy(ivu, iv1, 12);
    CK_GCM_MESSAGE_PARAMS gp = { ivu, 12, 0, CKG_GENERATE_COUNTER_XOR, tag, 128 };
    n = 1024;
    t = cx_cycles();
    check(31, C_EncryptMessage(h, &gp, sizeof gp, aad, 14, buf, 1024, buf2, &n) == CKR_OK);
    timed("C_EncryptMessage 1 KB", t);
    check(32, !memcmp(ivu, iv1, 12));                          /* counter 0: iv unchanged */
    CK_GCM_MESSAGE_PARAMS dp = { ivu, 12, 0, CKG_NO_GENERATE, tag, 128 };
    n = 1024;
    t = cx_cycles();
    check(33, C_DecryptMessage(h, &dp, sizeof dp, aad, 14, buf2, 1024, buf2, &n) == CKR_OK && !memcmp(buf, buf2, 1024));
    timed("C_DecryptMessage 1 KB", t);
    memcpy(ivu, iv1, 12);
    n = 16;
    check(34, C_EncryptMessage(h, &gp, sizeof gp, aad, 14, buf, 16, buf2, &n) == CKR_OK && ivu[11] == (uint8_t)(iv1[11] ^ 1));
    tag[0] ^= 1;
    n = 16;
    check(35, C_DecryptMessage(h, &dp, sizeof dp, aad, 14, buf2, 16, buf2, &n) == CKR_AEAD_DECRYPT_FAILED);
    memcpy(ivu, iv1, 12);
    ivu[0] ^= 0x80;                                            /* a different fixed IV: refused */
    n = 16;
    check(36, C_EncryptMessage(h, &gp, sizeof gp, aad, 14, buf, 16, buf2, &n) == CKR_MECHANISM_PARAM_INVALID);

    /* ML-DSA-44 with the device key; HMAC */
    static const uint8_t msg[] = "CX-SC v3 CertificateVerify content";
    CK_SIGN_ADDITIONAL_CONTEXT cx = { CKH_HEDGE_PREFERRED, 0, 0 };
    CK_MECHANISM md = { CKM_ML_DSA, &cx, sizeof cx };
    n = sizeof sig;
    t = cx_cycles();
    check(40, C_SignInit(h, &md, dpriv) == CKR_OK && C_Sign(h, (CK_BYTE_PTR)msg, sizeof msg, sig, &n) == CKR_OK && n == 2420);
    timed("C_Sign ML-DSA-44", t);
    t = cx_cycles();
    check(41, C_VerifyInit(h, &md, dpub) == CKR_OK && C_Verify(h, (CK_BYTE_PTR)msg, sizeof msg, sig, 2420) == CKR_OK);
    timed("C_Verify ML-DSA-44", t);
    sig[100] ^= 1;
    check(42, C_VerifyInit(h, &md, dpub) == CKR_OK && C_Verify(h, (CK_BYTE_PTR)msg, sizeof msg, sig, 2420) == CKR_SIGNATURE_INVALID);
    CK_MECHANISM mh = { CKM_SHA256_HMAC, 0, 0 };
    uint8_t mac[32];
    L = 32;
    CK_KEY_TYPE gs = CKK_GENERIC_SECRET;
    CK_ATTRIBUTE ht[] = { { CKA_KEY_TYPE, &gs, sizeof gs }, { CKA_VALUE_LEN, &L, sizeof L }, { CKA_SIGN, &T, 1 } };
    CK_OBJECT_HANDLE fk;
    info[4] = 9;                                               /* CX3_P_FINISHED */
    check(43, C_DeriveKey(h, &mder, hk1, ht, 3, &fk) == CKR_OK);
    n = 32;
    check(44, C_SignInit(h, &mh, fk) == CKR_OK && C_Sign(h, (CK_BYTE_PTR)msg, sizeof msg, mac, &n) == CKR_OK && n == 32);
    check(45, C_VerifyInit(h, &mh, fk) == CKR_OK &&                 /* sign-only key: verify refused */
              C_Verify(h, (CK_BYTE_PTR)msg, sizeof msg, mac, 32) == CKR_KEY_FUNCTION_NOT_PERMITTED);

    /* session isolation: closing the session destroys its objects */
    check(50, C_CloseSession(h) == CKR_OK);
    check(51, C_OpenSession(0, CKF_SERIAL_SESSION, 0, 0, &h) == CKR_OK);
    v.pValue = ek; v.ulValueLen = sizeof ek;
    check(52, C_GetAttributeValue(h, hek, &v, 1) == CKR_OBJECT_HANDLE_INVALID);
    v.pValue = pk; v.ulValueLen = sizeof pk;
    check(53, C_GetAttributeValue(h, dpub, &v, 1) == CKR_OK);     /* token object survives */

    cx_puts(n_fails ? "P11 TEST: FAIL\n" : "P11 TEST: PASS\n");
    __result_block[0] = n_fails ? RES_FAIL : RES_PASS;
#ifdef CX_C1C2
    return (int)n_fails;                /* the C1C2 test harness reports the verdict */
#else
    for (;;) {}
#endif
}
