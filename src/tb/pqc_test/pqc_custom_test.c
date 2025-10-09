// File: pqc_custom_test.c
#include <stdio.h>
#include <stdint.h>

// Kyber parameters (replace with your exact values if different):
#define KYBER_Q   3329
#define QINV      62209       // -q^{-1} mod 2^16
#define MONT      2285        // 2^16 mod q

/*************************************************
 * Montgomery reduction; a * R^{-1} mod q, with R=2^16
 *************************************************/
static int16_t montgomery_reduce(int32_t a)
{
    int16_t t = (int16_t)a * QINV;
    t = (a - (int32_t)t * KYBER_Q) >> 16;
    return t;
}

/*************************************************
 * Barrett reduction; maps a mod q into
 * {-(q-1)/2, …, (q-1)/2}
 *************************************************/
static int16_t barrett_reduce(int16_t a)
{
    const int16_t v = ((1 << 26) + KYBER_Q / 2) / KYBER_Q;
    int16_t t = (int16_t)(((int32_t)v * a + (1 << 25)) >> 26);
    t *= KYBER_Q;
    return a - t;
}

/*************************************************
 * Custom instruction emulations
 *************************************************/

// 1) fqmul_k: montgomery_reduce(lower16(rs1) * lower16(rs2))
int32_t fqmul_k(int32_t rs1, int32_t rs2)
{
    int16_t a = (int16_t)(rs1 & 0xFFFF);
    int16_t b = (int16_t)(rs2 & 0xFFFF);
    return (int32_t)montgomery_reduce((int32_t)a * b);
}

// 2) barret_red: barrett_reduce(lower16(rs1))
int32_t barret_red(int32_t rs1, int32_t _rs2)
{
    int16_t a = (int16_t)(rs1 & 0xFFFF);
    return (int32_t)barrett_reduce(a);
}

// 3) butterfly_k:
//    sum = a_low + b_low
//    diff = a_low - b_low
//    pack: [ diff (upper16) | sum (lower16) ]
int32_t butterfly_k(int32_t rs1, int32_t rs2)
{
    int16_t a = (int16_t)(rs1 & 0xFFFF);
    int16_t b = (int16_t)(rs2 & 0xFFFF);
    int16_t sum  = a + b;
    int16_t diff = a - b;
    return ((int32_t)(diff & 0xFFFF) << 16) | (uint16_t)sum;
}

// 4) fqmul_upper: montgomery_reduce(upper16(rs1) * upper16(rs2))
int32_t fqmul_upper(int32_t rs1, int32_t rs2)
{
    int16_t a = (int16_t)(rs1 >> 16);
    int16_t b = (int16_t)(rs2 >> 16);
    return (int32_t)montgomery_reduce((int32_t)a * b);
}

// 5) barret_red_k_upper: barrett_reduce(upper16(rs1))
int32_t barret_red_k_upper(int32_t rs1, int32_t _rs2)
{
    int16_t a = (int16_t)(rs1 >> 16);
    return (int32_t)barrett_reduce(a);
}

// 6) butterfly_k_upper: same as butterfly_k, but on upper 16-bit halves
int32_t butterfly_k_upper(int32_t rs1, int32_t rs2)
{
    int16_t a = (int16_t)(rs1 >> 16);
    int16_t b = (int16_t)(rs2 >> 16);
    int16_t sum  = a + b;
    int16_t diff = a - b;
    return ((int32_t)(diff & 0xFFFF) << 16) | (uint16_t)sum;
}

int main(int argc, char **argv)
{
    if (argc != 3) {
        fprintf(stderr, "Usage: %s <rs1_hex_or_dec> <rs2_hex_or_dec>\n", argv[0]);
        return 1;
    }

    int32_t rs1 = (int32_t)strtol(argv[1], NULL, 0);
    int32_t rs2 = (int32_t)strtol(argv[2], NULL, 0);

    printf("Inputs: rs1 = 0x%08X   rs2 = 0x%08X\n\n", rs1, rs2);
    printf(" fqmul_k:           0x%08X\n", fqmul_k(rs1, rs2));
    printf(" barret_red:        0x%08X\n", barret_red(rs1, rs2));
    printf(" butterfly_k:       0x%08X\n", butterfly_k(rs1, rs2));
    printf(" fqmul_upper:       0x%08X\n", fqmul_upper(rs1, rs2));
    printf(" barret_red_k_upper:0x%08X\n", barret_red_k_upper(rs1, rs2));
    printf(" butterfly_k_upper: 0x%08X\n", butterfly_k_upper(rs1, rs2));

    return 0;
}
