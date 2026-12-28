# First board firmware: the mailbox service of tests/mbxsvc (AES-GCM sources in tests/gcm).
TEST_CFLAGS := -march=rv32imc_zicsr_zkne_zknd_zknh_zbkb_zbkc_zbkx -DCX_GHASH_CLMUL -Os -Itests/gcm -Itests/mbxsvc
