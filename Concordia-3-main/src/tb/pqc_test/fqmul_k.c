// File: pqc_custom_test.c
#include <stdio.h>
#include <stdint.h>


// Kyber parameters (replace with your exact values if different):
#define KYBER_Q   3329
#define QINV      62209       // -q^{-1} mod 2^16
#define MONT      2285        // 2^16 mod q


// 1) fqmul_k: montgomery_reduce(lower16(rs1) * lower16(rs2))
int32_t fqmul_k(int32_t rs1, int32_t rs2)
{
    int16_t a = (int16_t)(rs1 & 0xFFFF);
    int16_t b = (int16_t)(rs2 & 0xFFFF);

    int32_t P = a*b;
    printf("Step1:  P = 0x%08X\n", P);

    int32_t t0 = (P & 0xFFFF) * QINV;
    printf("Step2:  t0 = 0x%08X\n", t0);

    int32_t m = (t0 & 0xFFFF);
    printf("Step3:  m = 0x%08X\n", m);

    int32_t Mq = m * KYBER_Q;
    printf("Step4:  Mq = 0x%08X\n", Mq);

    int32_t U = P - Mq;
    printf("Step5:  U = 0x%08X\n", U);

    int32_t u = U >> 16;
    int16_t result = (int16_t)(u);


    return result;
}


int main() {
    int32_t rs1 = 0x1234;
    int32_t rs2 = 0x5678;

    printf("Inputs: rs1 = 0x%08X   rs2 = 0x%08X\n\n", rs1, rs2);

    printf(" fqmul_k:           0x%08X\n", fqmul_k(rs1, rs2));
}