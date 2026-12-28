# PKCS#11 token firmware for the C1C2 secure core.
#   make [OUT=<dir>] [BOARD=1|2] [UART_DIV=27] [C2_DEBUG=0]  -> <dir>/c1_{rom,imem,dmem}.hex
# The three hex files are what verif/c1c2/run_soc.sh and scripts/build_c1c2_nv.sh load.
#   make fsbl [OUT=<dir>] [SECVER=1] [SEED=<boot seed>] ...  -> <dir>/fsbl.cxb
#        the same token with the second boot stage in front (c2boot), as one signed image
#        for the boot ROM of sw/secure/boot; SEED defaults to the public development seed.
#   make image ...                                            -> <dir>/token.cxb
#        DEVELOPMENT ONLY: the token as a signed image for the boot ROM, without the second
#        stage: it releases the application core unchecked, as the plain build does. For boards
#        whose application core still boots from the SD card by itself. Never sign this with
#        a key a product's boot ROM trusts.
# UART_DIV: secure console divisor (27 = 115200 baud at 50 MHz; 1 for simulation).
# BOARD: which development identity (upstream/provision/dev) the token holds.
U        := upstream
FWTOOLS  := ../../../verif/secure/fw
OUT      ?= build
BOARD    ?= 1
UART_DIV ?= 27
C2_DEBUG ?= 0
CROSS    ?= riscv32-unknown-elf-
CC       := $(CROSS)gcc

DSA_DIR  := $(U)/third_party/mldsa44_m4fstack
INC      := -I. -I$(U)/src -I$(U)/kyber -I$(U)/platform/csplite -I$(U)/csplite_b/include \
            -I$(U)/csplite_b/token -I$(U)/boot -I$(DSA_DIR)
CFLAGS   := -march=rv32imc_zicsr_zkne_zknd_zknh_zbkb_zbkc_zbkx -mabi=ilp32 -Os -g \
            -ffreestanding -nostartfiles -ffunction-sections -fdata-sections \
            -fomit-frame-pointer -fno-asynchronous-unwind-tables -fno-unwind-tables \
            -Wall -Wextra -Wno-unused-parameter \
            -DMAX_PAYLOAD_SIZE=1024 -DCPU_HZ=50000000u -DCX_CSPLITE -DCX_C1C2 -DCX_FAST_WIPE -DCX_GHASH_CLMUL -DCX_KECCAK_ZBKB \
            -DCX_DILITHIUM_ISE -DBRDL_PC=$(UART_DIV) -DBRDL_PEER=1 -DBOARD_ID=$(BOARD) -DC2_DEBUG=$(C2_DEBUG) \
            $(EXTRA_CFLAGS) $(INC)
SRC      := start_c1c2.S c1c2_main.c $(U)/platform/csplite/platform.c $(U)/csplite_b/token/token.c \
            $(U)/boot/cx_boot.c $(U)/src/rng_drbg.c $(U)/src/drbg.c $(U)/src/trng_zkr.c $(U)/src/sha256.c \
            $(U)/src/hal_uart.c $(U)/kyber/keccak_zbkb.c \
            $(addprefix $(U)/kyber/,cbd.c fips202.c indcpa.c kem.c ntt.c poly.c polyvec.c reduce.c symmetric-shake.c verify.c) \
            $(addprefix $(DSA_DIR)/,fips202.c keccakf1600.c ntt.c packing.c poly.c polyvec.c port_c.c \
                                    rounding.c sign.c smallpoly.c stack.c symmetric-shake.c) \
            $(U)/provision/dev/identity_b$(BOARD).c

# The record path (AES-256-GCM) is built for speed, everything else for size. On the secure core
# a 4 KB seal costs 84.7 cycles a byte at -Os, 70.3 at -O2 and 53.7 at -O3 (verif/secure/fw
# gcm test with EXTRA_CFLAGS, all known answers right, 2026-12-28); -O3 adds about 5 KB of code.
HOT_OPT  ?= -O3
HOTOBJ    = $(OUT)/hot_aes_gcm.o $(OUT)/hot_aes_rvk32.o
$(OUT)/hot_%.o: $(U)/src/%.c FORCE
	@mkdir -p $(OUT)
	$(CC) $(CFLAGS) $(HOT_OPT) -c -o $@ $<

SECVER   ?= 1
SEED     ?= $(U)/provision/dev/boot_seed.bin
BOOT     := ../boot

all: $(OUT)/c1_imem.hex
fsbl: $(OUT)/fsbl.cxb
image: $(OUT)/token.cxb
.PHONY: all fsbl image FORCE
$(OUT)/token.elf: $(HOTOBJ) FORCE
	@mkdir -p $(OUT)
	$(CC) $(CFLAGS) $(SRC) $(HOTOBJ) -T link_fsbl.ld -Wl,--gc-sections -Wl,--print-memory-usage -o $@
$(OUT)/token.cxb: $(OUT)/token.elf
	$(CROSS)objcopy -O binary $< $(OUT)/token.bin
	$(MAKE) -s -C $(BOOT) tools OUT=$(abspath $(OUT))
	$(OUT)/cx_bootsign sign $(SEED) $(OUT)/token.bin 2 0x10000000 0x10000000 $(SECVER) $@
$(OUT)/fsbl.elf: $(HOTOBJ) FORCE
	@mkdir -p $(OUT)
	$(CC) $(CFLAGS) -DCX_FSBL -I$(BOOT) $(SRC) $(BOOT)/c2boot.c $(BOOT)/c1sd.c $(HOTOBJ) -T link_fsbl.ld \
	      -Wl,--gc-sections -Wl,--print-memory-usage -o $@
	$(CROSS)size $@
	$(CROSS)objdump -d $@ > $(OUT)/fsbl.dis
$(OUT)/fsbl.cxb: $(OUT)/fsbl.elf
	$(CROSS)objcopy -O binary $< $(OUT)/fsbl.bin
	$(MAKE) -s -C $(BOOT) tools OUT=$(abspath $(OUT))
	$(OUT)/cx_bootsign sign $(SEED) $(OUT)/fsbl.bin 2 0x10000000 0x10000000 $(SECVER) $@
$(OUT)/c1.elf: $(HOTOBJ) FORCE
	@mkdir -p $(OUT)
	$(CC) $(CFLAGS) $(SRC) $(HOTOBJ) -T link_c1c2.ld -Wl,--gc-sections -Wl,--print-memory-usage -o $@
	$(CROSS)size $@
	$(CROSS)objdump -d $@ > $(OUT)/c1.dis
$(OUT)/c1_imem.hex: $(OUT)/c1.elf
	python3 $(FWTOOLS)/elf2hex.py $< 0x00000000 0x2000  $(OUT)/c1_rom.hex
	python3 $(FWTOOLS)/elf2hex.py $< 0x10000000 0x10000 $(OUT)/c1_imem.hex
	python3 $(FWTOOLS)/elf2hex.py $< 0x10010000 0x8000  $(OUT)/c1_dmem.hex
