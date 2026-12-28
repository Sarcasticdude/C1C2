# AES-GCM as the token firmware builds it: GHASH with clmul, -Os.
TEST_CFLAGS := -march=rv32imc_zicsr_zkne_zknd_zknh_zbkb_zbkc_zbkx -DCX_GHASH_CLMUL -Os
