/* p11bench - AES-256-GCM throughput through the token from Linux on the C1C2 application
 * core: keys agreed with ML-KEM-1024 + HKDF inside the token (as a session would), then
 * records of the largest size the token takes, encrypted and decrypted one after another.
 *   p11bench [records, default 200] [bytes a record, default and most 4096]   needs root (/dev/mem)
 *   p11bench sweep                         correctness over record lengths and buffer alignments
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
/* record buffers aligned as malloc gives them; the client copies an aligned record straight into the window */
static uint8_t ek[1568], ct[1568];
static uint8_t pt[CX3_P11_MAX_REC] __attribute__((aligned(16))), ctx[CX3_P11_MAX_REC + 16] __attribute__((aligned(16))),
               back[CX3_P11_MAX_REC + 16] __attribute__((aligned(16)));

static uint64_t us(void) { struct timespec t; clock_gettime(CLOCK_MONOTONIC, &t); return (uint64_t)t.tv_sec * 1000000u + t.tv_nsec / 1000u; }
/* the token has two session slots and keeps them across programs: always give ours back */
#define OK(x) do { CK_RV r_ = (x); if (r_ != CKR_OK) { printf("%s -> 0x%lx\n", #x, (unsigned long)r_); C_Finalize(0); return 1; } } while (0)

int main(int argc, char **argv)
{
    int sweep = argc > 1 && !strcmp(argv[1], "sweep");
    if (sweep) argc = 1;
    unsigned nrec = argc > 1 ? (unsigned)atoi(argv[1]) : 200;
    unsigned rlen = argc > 2 ? (unsigned)atoi(argv[2]) : CX3_P11_MAX_REC;
    if (!nrec || !rlen || rlen > CX3_P11_MAX_REC) { printf("usage: p11bench [records] [bytes a record, 1..%u]\n", CX3_P11_MAX_REC); return 2; }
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

    if (sweep) {
        /* every record length class at every buffer alignment, in place too, and one damaged
         * record: the client copies aligned and unaligned buffers by different code */
        static const unsigned lens[] = { 1, 3, 7, 8, 9, 15, 16, 17, 31, 63, 100, 1023, 1024, 1025, 4089, 4095, 4096 };
        static uint8_t a_[CX3_P11_MAX_REC + 32] __attribute__((aligned(16))), b_[CX3_P11_MAX_REC + 32] __attribute__((aligned(16))),
                       c_[CX3_P11_MAX_REC + 32] __attribute__((aligned(16)));
        unsigned runs = 0, wrong = 0;
        for (unsigned li = 0; li < sizeof lens / sizeof lens[0]; li++)
            for (unsigned off = 0; off < 9; off++) {
                unsigned len = lens[li];
                if (len > CX3_P11_MAX_REC) continue;
                uint8_t *p = a_ + off, *c = (off & 1) ? b_ + (off + 3) % 8 : b_ + off, *d = c_ + (9 - off) % 8;
                int inplace = off == 4 || off == 5;
                for (unsigned i = 0; i < len; i++) p[i] = (uint8_t)(i * 13 + li + off);
                memset(b_, 0xee, sizeof b_); memset(c_, 0xdd, sizeof c_);
                if (inplace) { c = p; }
                uint8_t keep[4096 + 32];
                memcpy(keep, p, len);
                memcpy(ivu, iv, 12);
                CK_GCM_MESSAGE_PARAMS gp = { ivu, 12, 0, CKG_GENERATE_COUNTER_XOR, tag, 128 };
                n = len;
                OK(C_EncryptMessage(h, &gp, sizeof gp, aad, 14, p, len, c, &n));
                int bad = n != len || (!inplace && c[len] != 0xee) || (len >= 16 && !memcmp(c, keep, len));
                CK_GCM_MESSAGE_PARAMS dp = { ivu, 12, 0, CKG_NO_GENERATE, tag, 128 };
                if (off == 8) {             /* damaged: must be refused and the output left alone */
                    c[len / 2] ^= 0x10;
                    n = len;
                    bad |= C_DecryptMessage(h, &dp, sizeof dp, aad, 14, c, len, d, &n) == CKR_OK;
                    for (unsigned i = 0; i < len; i++) bad |= d[i] != 0xdd;
                    c[len / 2] ^= 0x10;
                }
                n = len;
                OK(C_DecryptMessage(h, &dp, sizeof dp, aad, 14, c, len, d, &n));
                bad |= n != len || memcmp(d, keep, len) != 0 || d[len] != 0xdd;
                runs++; wrong += bad != 0;
                if (bad) printf("sweep: wrong at %u bytes, alignment case %u\n", len, off);
            }
        printf("sweep: %u cases (lengths 1 to %u, aligned, unaligned, in place, damaged), %u wrong\n",
               runs, CX3_P11_MAX_REC, wrong);
        C_Finalize(0);
        return wrong != 0;
    }
    for (unsigned i = 0; i < sizeof pt; i++) pt[i] = (uint8_t)(i * 7 + 1);
#ifdef CX_P11_PROF
    extern unsigned long long cx_p11_prof[4];
    memset(cx_p11_prof, 0, sizeof cx_p11_prof);
#endif
    uint64_t te = 0, td = 0;
#ifdef CX_P11_PROF
    unsigned long long pe[3] = { 0, 0, 0 };
#endif
    unsigned bad = 0;
    for (unsigned r = 0; r < nrec; r++) {
        memcpy(ivu, iv, 12);
        CK_GCM_MESSAGE_PARAMS gp = { ivu, 12, 0, CKG_GENERATE_COUNTER_XOR, tag, 128 };
        n = sizeof ctx;
#ifdef CX_P11_PROF
        unsigned long long p0[4]; memcpy(p0, cx_p11_prof, sizeof p0);
#endif
        uint64_t t = us();
        OK(C_EncryptMessage(h, &gp, sizeof gp, aad, 14, pt, rlen, ctx, &n));
        te += us() - t;
#ifdef CX_P11_PROF
        for (int i = 0; i < 3; i++) pe[i] += cx_p11_prof[i] - p0[i];
#endif
        CK_GCM_MESSAGE_PARAMS dp = { ivu, 12, 0, CKG_NO_GENERATE, tag, 128 };
        n = sizeof back;
        t = us();
        OK(C_DecryptMessage(h, &dp, sizeof dp, aad, 14, ctx, rlen, back, &n));
        td += us() - t;
        bad += memcmp(pt, back, rlen) != 0;
    }
    unsigned long long bytes = (unsigned long long)nrec * rlen;
    printf("%u records of %u bytes, %u wrong\n", nrec, rlen, bad);
#ifdef CX_P11_PROF
    printf("an encrypt request: %llu us into the window, %llu us waiting for the token, %llu us out\n",
           pe[0] / nrec, pe[1] / nrec, pe[2] / nrec);
    printf("a decrypt request: %llu us into the window, %llu us waiting for the token, %llu us out\n",
           (cx_p11_prof[0] - pe[0]) / nrec, (cx_p11_prof[1] - pe[1]) / nrec, (cx_p11_prof[2] - pe[2]) / nrec);
#endif
    printf("encrypt: %llu us a record, %llu kB/s\n", (unsigned long long)(te / nrec), bytes * 1000ull / (te ? te : 1));
    printf("decrypt: %llu us a record, %llu kB/s\n", (unsigned long long)(td / nrec), bytes * 1000ull / (td ? td : 1));
    C_Finalize(0);
    return bad != 0;
}
