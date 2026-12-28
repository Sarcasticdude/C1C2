/* p11bench - AES-256-GCM throughput through the token from Linux on the C1C2 application
 * core: keys agreed with ML-KEM-1024 + HKDF inside the token (as a session would), then
 * records of the largest size the token takes, encrypted and decrypted one after another.
 *   p11bench [records, default 200]        needs root (/dev/mem)
 * A program that ends without C_Finalize leaves its session open in the token (two slots);
 * after two such exits C_OpenSession answers CKR_SESSION_COUNT until the token restarts. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include "c1p11.h"
#include "p11.h"
#include "p11_client.h"

volatile uint32_t __result_block[64];
static uint8_t ek[1568], ct[1568], pt[CX3_P11_MAX_REC], ctx[CX3_P11_MAX_REC + 16], back[CX3_P11_MAX_REC + 16];

static uint64_t us(void) { struct timespec t; clock_gettime(CLOCK_MONOTONIC, &t); return (uint64_t)t.tv_sec * 1000000u + t.tv_nsec / 1000u; }
/* the token has two session slots and keeps them across programs: always give ours back */
#define OK(x) do { CK_RV r_ = (x); if (r_ != CKR_OK) { printf("%s -> 0x%lx\n", #x, (unsigned long)r_); C_Finalize(0); return 1; } } while (0)

int main(int argc, char **argv)
{
    unsigned nrec = argc > 1 ? (unsigned)atoi(argv[1]) : 200;
    CK_SESSION_HANDLE h;
    CK_BBOOL T = CK_TRUE;
    CK_ULONG n, ps = CKP_ML_KEM_1024, L = 12;
    if (c1p11_open()) { perror("c1p11_open (/dev/mem)"); return 2; }
    OK(C_Initialize(0));
    OK(C_OpenSession(0, CKF_SERIAL_SESSION, 0, 0, &h));

    CK_MECHANISM mk = { CKM_ML_KEM_KEY_PAIR_GEN, 0, 0 }, mkem = { CKM_ML_KEM, 0, 0 };
    CK_ATTRIBUTE pubt[] = { { CKA_PARAMETER_SET, &ps, sizeof ps }, { CKA_ENCAPSULATE, &T, 1 } };
    CK_ATTRIBUTE privt[] = { { CKA_PARAMETER_SET, &ps, sizeof ps }, { CKA_DECAPSULATE, &T, 1 } };
    CK_ATTRIBUTE st[] = { { CKA_DERIVE, &T, 1 } };
    CK_OBJECT_HANDLE hek, hdk, hk1, hk2, hek2, d1, ka, kb;
    uint64_t t0 = us();
    OK(C_GenerateKeyPair(h, &mk, pubt, 2, privt, 2, &hek, &hdk));
    CK_ATTRIBUTE v = { CKA_VALUE, ek, sizeof ek };
    OK(C_GetAttributeValue(h, hek, &v, 1));
    CK_OBJECT_CLASS pcls = CKO_PUBLIC_KEY;
    CK_KEY_TYPE kkt = CKK_ML_KEM, aes = CKK_AES;
    CK_ATTRIBUTE imp[] = { { CKA_CLASS, &pcls, sizeof pcls }, { CKA_KEY_TYPE, &kkt, sizeof kkt },
                           { CKA_PARAMETER_SET, &ps, sizeof ps }, { CKA_VALUE, ek, 1568 } };
    OK(C_CreateObject(h, imp, 4, &hek2));
    n = sizeof ct;
    OK(C_EncapsulateKey(h, &mkem, hek2, st, 1, ct, &n, &hk1));
    OK(C_DecapsulateKey(h, &mkem, hdk, st, 1, ct, 1568, &hk2));
    uint8_t info[8] = { 0, 12, 1, 1, 8, 1, 3, 0 }, iv[12], ivu[12], tag[16], aad[14] = { 3, 0x21 };
    CK_HKDF_PARAMS hp = { CK_TRUE, CK_TRUE, CKM_SHA256, CKF_HKDF_SALT_NULL, 0, 0, 0, info, 8 };
    CK_MECHANISM mdata = { CKM_HKDF_DATA, &hp, sizeof hp }, mder = { CKM_HKDF_DERIVE, &hp, sizeof hp };
    CK_ATTRIBUTE dt[] = { { CKA_VALUE_LEN, &L, sizeof L } };
    OK(C_DeriveKey(h, &mdata, hk1, dt, 1, &d1));
    v.pValue = iv; v.ulValueLen = 12;
    OK(C_GetAttributeValue(h, d1, &v, 1));
    L = 32; info[1] = 32; info[4] = 7;
    CK_ATTRIBUTE kt1[] = { { CKA_KEY_TYPE, &aes, sizeof aes }, { CKA_VALUE_LEN, &L, sizeof L }, { CKA_ENCRYPT, &T, 1 } };
    CK_ATTRIBUTE kt2[] = { { CKA_KEY_TYPE, &aes, sizeof aes }, { CKA_VALUE_LEN, &L, sizeof L }, { CKA_DECRYPT, &T, 1 } };
    OK(C_DeriveKey(h, &mder, hk1, kt1, 3, &ka));
    OK(C_DeriveKey(h, &mder, hk2, kt2, 3, &kb));
    CK_MECHANISM mg = { CKM_AES_GCM, 0, 0 };
    OK(C_MessageEncryptInit(h, &mg, ka));
    OK(C_MessageDecryptInit(h, &mg, kb));
    printf("session keys (ML-KEM-1024, HKDF): %u ms\n", (unsigned)((us() - t0) / 1000));

    for (unsigned i = 0; i < sizeof pt; i++) pt[i] = (uint8_t)(i * 7 + 1);
    uint64_t te = 0, td = 0;
    unsigned bad = 0;
    for (unsigned r = 0; r < nrec; r++) {
        memcpy(ivu, iv, 12);
        CK_GCM_MESSAGE_PARAMS gp = { ivu, 12, 0, CKG_GENERATE_COUNTER_XOR, tag, 128 };
        n = sizeof ctx;
        uint64_t t = us();
        OK(C_EncryptMessage(h, &gp, sizeof gp, aad, 14, pt, sizeof pt, ctx, &n));
        te += us() - t;
        CK_GCM_MESSAGE_PARAMS dp = { ivu, 12, 0, CKG_NO_GENERATE, tag, 128 };
        n = sizeof back;
        t = us();
        OK(C_DecryptMessage(h, &dp, sizeof dp, aad, 14, ctx, sizeof pt, back, &n));
        td += us() - t;
        bad += memcmp(pt, back, sizeof pt) != 0;
    }
    unsigned long long bytes = (unsigned long long)nrec * sizeof pt;
    printf("%u records of %u bytes, %u wrong\n", nrec, (unsigned)sizeof pt, bad);
    printf("encrypt: %llu us a record, %llu kB/s\n", (unsigned long long)(te / nrec), bytes * 1000ull / (te ? te : 1));
    printf("decrypt: %llu us a record, %llu kB/s\n", (unsigned long long)(td / nrec), bytes * 1000ull / (td ? td : 1));
    C_Finalize(0);
    return bad != 0;
}
