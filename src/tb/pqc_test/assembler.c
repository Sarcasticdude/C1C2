#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <ctype.h>

typedef struct {
    const char *name;
    uint32_t code26;  // inst[28:26]
} inst_map_t;

/* Your six custom mnemonics → their inst[28:26] codes */
static inst_map_t inst_map[] = {
    { "butterfly_k",        0 },
    { "barret_red",         3 },
    { "fqmul_k",            7 },
    { "butterfly_k_upper",  4 },
    { "barret_red_k_upper", 5 },
    { "fqmul_upper",        6 },
    { NULL, 0 }
};

/* Utility: strip leading/trailing whitespace in place */
static void trim(char *s) {
    char *end;
    while (isspace((unsigned char)*s)) s++;
    if (*s == 0) return;
    end = s + strlen(s) - 1;
    while (end > s && isspace((unsigned char)*end)) end--;
    end[1] = '\0';
}

/* Parse register "xN" or "N" → 0..31 */
static int parse_reg(const char *tok) {
    if ((tok[0]=='x'||tok[0]=='X') && isdigit((unsigned char)tok[1]))
        return atoi(tok+1);
    return atoi(tok);
}

/* Encode R-type: custom insts */
static uint32_t encode_custom(uint32_t code26, int rd, int rs1, int rs2) {
    return (code26 << 26)
         | (rs2   << 20)
         | (rs1   << 15)
         | (0     << 12)  /* funct3=000 */
         | (rd    <<  7)
         | 0x57;          /* opcode=0b1010111 */
}

/* Encode I-type: ADDI */
static uint32_t encode_addi(int rd, int rs1, int32_t imm12) {
    uint32_t simm = (uint32_t)(imm12 & 0xFFF);
    return (simm << 20)
         | (rs1  << 15)
         | (0    << 12)  /* funct3=000 */
         | (rd   <<  7)
         | 0x13;         /* opcode=0010011 */
}

/* Encode U-type: LUI */
static uint32_t encode_lui(int rd, int32_t imm20) {
    uint32_t uimm = (uint32_t)(imm20 & 0xFFFFF);
    return (uimm << 12)
         | (rd << 7)
         | 0x37;         /* opcode=0110111 */
}

int main(int argc, char **argv) {
    if (argc != 2) {
        fprintf(stderr, "Usage: %s file.S\n", argv[0]);
        return 1;
    }
    FILE *f = fopen(argv[1], "r");
    if (!f) { perror("fopen"); return 1; }

    char line[256];
    while (fgets(line, sizeof(line), f)) {
        trim(line);
        if (line[0]=='\0' || line[0]=='#' || line[0]==';')
            continue;

        /* tokenize by whitespace */
        char *tok = strtok(line, " \t");
        if (!tok) continue;

        if (strcmp(tok, "li")==0) {
            /* li rd, imm  → either ADDI or LUI+ADDI */
            char *rds = strtok(NULL, " \t,");
            char *ims = strtok(NULL, " \t,");
            if (!rds || !ims) { fprintf(stderr,"Bad li syntax\n"); continue; }
            int rd = parse_reg(rds);
            long imm = strtol(ims, NULL, 0);

            /* if fits signed 12-bit: one ADDI */
            if (imm >= -2048 && imm <= 2047) {
                uint32_t inst = encode_addi(rd, /*rs1=*/0, (int32_t)imm);
                printf("%08X\n", inst);
            } else {
                /* split into LUI+ADDI */
                int32_t hi = (int32_t)((imm + (1<<11)) >> 12);
                int32_t lo = (int32_t)(imm - (hi<<12));
                uint32_t inst1 = encode_lui(rd, hi);
                uint32_t inst2 = encode_addi(rd, rd, lo);
                printf("%08X\n", inst1);
                printf("%08X\n", inst2);
            }
        }
        else {
            /* custom instruction */
            char *rds = strtok(NULL, " \t,");
            char *s1s = strtok(NULL, " \t,");
            char *s2s = strtok(NULL, " \t,");
            if (!rds||!s1s||!s2s) { fprintf(stderr,"Bad custom syntax\n"); continue; }
            int rd  = parse_reg(rds);
            int rs1 = parse_reg(s1s);
            int rs2 = parse_reg(s2s);

            /* lookup code */
            uint32_t code26 = UINT32_MAX;
            for (inst_map_t *m = inst_map; m->name; ++m) {
                if (strcmp(m->name, tok)==0) {
                    code26 = m->code26;
                    break;
                }
            }
            if (code26==UINT32_MAX) {
                fprintf(stderr,"Unknown mnemonic '%s'\n", tok);
                continue;
            }

            uint32_t inst = encode_custom(code26, rd, rs1, rs2);
            printf("%08X\n", inst);
        }
    }

    fclose(f);
    return 0;
}
