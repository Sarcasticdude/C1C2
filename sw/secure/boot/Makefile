# C1C2 secure boot: the secure core's boot ROM and the host-side signing tool.
#   make rom  [OUT=<dir>] [UART_DIV=27] [ROM_UART_BOOT=1] [ROM_SIZE=0x8000]
#        -> <dir>/c1_rom.hex, and empty c1_imem.hex / c1_dmem.hex (the TCMs are filled at boot)
#   make tools [OUT=<dir>]  -> <dir>/cx_bootsign   (host; signs images with a boot seed)
# The FSBL is built and signed in sw/secure/token (make fsbl).
TOK      := ../token
U        := $(TOK)/upstream
FWTOOLS  := ../../../verif/secure/fw
OUT      ?= build
UART_DIV ?= 27
ROM_UART_BOOT ?= 1
ROM_SIZE ?= 0x8000
CROSS    ?= riscv32-unknown-elf-
CC       := $(CROSS)gcc
DSA_DIR  := $(U)/third_party/mldsa44_m4fstack
DSA_SRC  := $(addprefix $(DSA_DIR)/,fips202.c keccakf1600.c ntt.c packing.c poly.c polyvec.c port_c.c \
                                    rounding.c sign.c smallpoly.c stack.c symmetric-shake.c)
INC      := -I. -I$(U)/src -I$(U)/kyber -I$(U)/platform/csplite -I$(U)/boot -I$(DSA_DIR)
CFLAGS   := -march=rv32imc_zicsr_zkne_zknd_zknh_zbkb_zbkc_zbkx -mabi=ilp32 -Os -g \
            -ffreestanding -nostartfiles -ffunction-sections -fdata-sections \
            -fomit-frame-pointer -fno-asynchronous-unwind-tables -fno-unwind-tables \
            -Wall -Wextra -Wno-unused-parameter -Wno-unused-function \
            -DCPU_HZ=50000000u -DCX_CSPLITE -DCX_C1C2 -DCX_KECCAK_ZBKB -DCX_DILITHIUM_ISE \
            -DBRDL_PC=$(UART_DIV) -DBRDL_PEER=1 -DROM_UART_BOOT=$(ROM_UART_BOOT) $(EXTRA_CFLAGS) $(INC)
ROM_SRC  := $(TOK)/start_c1c2.S rom_main.c c1sd.c $(U)/platform/csplite/platform.c $(U)/boot/cx_boot.c \
            $(U)/src/sha256.c $(U)/src/hal_uart.c $(U)/kyber/keccak_zbkb.c $(DSA_SRC)

rom: $(OUT)/c1_rom.hex
tools: $(OUT)/cx_bootsign
.PHONY: rom tools FORCE
$(OUT)/rom.elf: FORCE
	@mkdir -p $(OUT)
	$(CC) $(CFLAGS) $(ROM_SRC) -T rom.ld -Wl,--defsym=ROM_SIZE=$(ROM_SIZE) -Wl,--gc-sections \
	      -Wl,--print-memory-usage -o $@
	$(CROSS)size $@
	$(CROSS)objdump -d $@ > $(OUT)/rom.dis
$(OUT)/c1_rom.hex: $(OUT)/rom.elf
	python3 $(FWTOOLS)/elf2hex.py $< 0x00000000 $(ROM_SIZE) $@
	python3 -c "open('$(OUT)/c1_imem.hex','w').write('00000000\n'*16384); open('$(OUT)/c1_dmem.hex','w').write('00000000\n'*8192)"
$(OUT)/cx_bootsign: $(U)/tools/cx_bootsign.c
	@mkdir -p $(OUT)
	gcc -O2 -w -DCX_HOST_TEST -I$(DSA_DIR) -I$(U)/src -I$(U)/boot -o $@ $(U)/tools/cx_bootsign.c \
	    $(U)/tools/randombytes_host.c $(U)/src/sha256.c $(DSA_SRC)
