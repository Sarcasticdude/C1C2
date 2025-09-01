// File: pqc_simulator.c
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <ctype.h>

// Kyber parameters
#define KYBER_Q 3329
#define QINV    62209   // –q⁻¹ mod 2¹⁶

// Montgomery reduction: a * R⁻¹ mod q, R=2¹⁶
static int16_t montgomery_reduce(int32_t a) {
    int16_t t = (int16_t)a * QINV;
    t = (a - (int32_t)t * KYBER_Q) >> 16;
    return t;
}

// Barrett reduction: center a mod q
static int16_t barrett_reduce(int16_t a) {
    const int16_t v = ((1 << 26) + KYBER_Q/2) / KYBER_Q;
    int16_t t = (int16_t)(((int32_t)v * a + (1 << 25)) >> 26);
    t *= KYBER_Q;
    return a - t;
}

// PQC instruction emulations
static int32_t fqmul_k(int32_t rs1, int32_t rs2) {
    int16_t a = (int16_t)(rs1 & 0xFFFF);
    int16_t b = (int16_t)(rs2 & 0xFFFF);
    return montgomery_reduce((int32_t)a * b);
}

static int32_t barret_red(int32_t rs1, int32_t _rs2) {
    int16_t a = (int16_t)(rs1 & 0xFFFF);
    return barrett_reduce(a);
}

static int32_t butterfly_k(int32_t rs1, int32_t rs2) {
    int16_t a = (int16_t)(rs1 & 0xFFFF);
    int16_t b = (int16_t)(rs2 & 0xFFFF);
    int16_t sum  = a + b;
    int16_t diff = a - b;
    return ((diff & 0xFFFF) << 16) | (uint16_t)sum;
}

static int32_t fqmul_upper(int32_t rs1, int32_t rs2) {
    int16_t a = (int16_t)(rs1 >> 16);
    int16_t b = (int16_t)(rs2 >> 16);
    return montgomery_reduce((int32_t)a * b);
}

static int32_t barret_red_k_upper(int32_t rs1, int32_t _rs2) {
    int16_t a = (int16_t)(rs1 >> 16);
    return barrett_reduce(a);
}

static int32_t butterfly_k_upper(int32_t rs1, int32_t rs2) {
    int16_t a = (int16_t)(rs1 >> 16);
    int16_t b = (int16_t)(rs2 >> 16);
    int16_t sum  = a + b;
    int16_t diff = a - b;
    return ((diff & 0xFFFF) << 16) | (uint16_t)sum;
}

// Parse a token like "x5" or "5" → integer 0..31
static int parse_reg(const char *s) {
    while (*s && !isdigit((unsigned char)*s)) s++;
    return atoi(s);
}

int main(int argc, char **argv) {
    if (argc != 2) {
        fprintf(stderr, "Usage: %s <program.S>\n", argv[0]);
        return 1;
    }

    // Register file x0..x31 (x0 always zero)
    int32_t regs[32] = {0};

    FILE *f = fopen(argv[1], "r");
    if (!f) { perror("fopen"); return 1; }

    char line[256];
    while (fgets(line, sizeof(line), f)) {
        // skip blank/comments
        char *p = line;
        while (isspace((unsigned char)*p)) p++;
        if (!*p || *p=='#' || *p==';') continue;

        // get mnemonic
        char *mn = strtok(p, " \t\n,");
        if (!mn) continue;

        if (strcmp(mn, "li") == 0) {
            // li rd, IMM  → LUI + ADDI
            char *rds = strtok(NULL, " \t\n,");
            char *ims = strtok(NULL, " \t\n,");
            if (!rds || !ims) continue;

            int rd = parse_reg(rds);
            int32_t imm = (int32_t)strtol(ims, NULL, 0);

            int32_t hi = (imm + (1<<11)) >> 12;      // upper 20
            int32_t lo = imm - (hi << 12);           // lower 12

            // LUI
            if (rd) regs[rd] = hi << 12;
            printf("%08x\n", (uint32_t)regs[rd]);

            // ADDI
            if (rd) regs[rd] += lo;
            printf("%08x\n", (uint32_t)regs[rd]);

        } else {
            // custom rd rs1 rs2
            char *rds = strtok(NULL, " \t\n,");
            char *s1s = strtok(NULL, " \t\n,");
            char *s2s = strtok(NULL, " \t\n,");
            if (!rds||!s1s||!s2s) continue;

            int rd  = parse_reg(rds);
            int rs1 = parse_reg(s1s);
            int rs2 = parse_reg(s2s);
            int32_t res;

            if      (strcmp(mn, "fqmul_k")            == 0) res = fqmul_k(regs[rs1], regs[rs2]);
            else if (strcmp(mn, "barret_red")         == 0) res = barret_red(regs[rs1], regs[rs2]);
            else if (strcmp(mn, "butterfly_k")        == 0) res = butterfly_k(regs[rs1], regs[rs2]);
            else if (strcmp(mn, "fqmul_upper")        == 0) res = fqmul_upper(regs[rs1], regs[rs2]);
            else if (strcmp(mn, "barret_red_k_upper") == 0) res = barret_red_k_upper(regs[rs1], regs[rs2]);
            else if (strcmp(mn, "butterfly_k_upper")  == 0) res = butterfly_k_upper(regs[rs1], regs[rs2]);
            else {
                fprintf(stderr, "Unknown mnemonic '%s' at line: %s", mn, line);
                continue;
            }

            if (rd) regs[rd] = res;
            printf("%08x\n", (uint32_t)regs[rd]);
        }
    }

    fclose(f);
    return 0;
}
