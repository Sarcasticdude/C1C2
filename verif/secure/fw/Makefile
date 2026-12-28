# Build one directed test for the secure core (C1 v2 in c1c2_secure).
#   make TEST=<name> OUT=<dir>   -> <dir>/c1_{rom,imem,dmem}.hex
# Source: tests/<name>/c1.c.
include memmap.mk
TEST ?= isa
# optional per-test flags: tests/<name>/flags.mk sets TEST_CFLAGS
-include tests/$(TEST)/flags.mk
OUT  ?= build/$(TEST)
CC   := riscv32-unknown-elf-gcc
ARCH := -march=rv32imc_zicsr_zkne_zknd_zknh -mabi=ilp32
CFLAGS := $(ARCH) -O2 -g -ffreestanding -fno-builtin -nostdlib -Wall -Icommon -Itests/$(TEST) \
          -DIMEM_BASE=$(IMEM_BASE)u -DIMEM_SIZE=$(IMEM_SIZE)u -DDMEM_BASE=$(DMEM_BASE)u \
          $(TEST_CFLAGS) $(EXTRA_CFLAGS)

all: $(OUT)/c1_imem.hex

$(OUT)/c1.ld: common/link.ld.in memmap.mk | $(OUT)
	sed -e 's/@ROM_BASE@/$(ROM_BASE)/; s/@ROM_SIZE@/$(ROM_SIZE)/' \
	    -e 's/@IMEM_BASE@/$(IMEM_BASE)/; s/@IMEM_SIZE@/$(IMEM_SIZE)/' \
	    -e 's/@DMEM_BASE@/$(DMEM_BASE)/; s/@DMEM_SIZE@/$(DMEM_SIZE)/' $< > $@

$(OUT)/c1.elf: tests/$(TEST)/c1.c $(wildcard tests/$(TEST)/*.c tests/$(TEST)/*.h) common/start.S common/result.h $(OUT)/c1.ld
	$(CC) $(CFLAGS) -T $(OUT)/c1.ld common/start.S tests/$(TEST)/c1.c -o $@
	riscv32-unknown-elf-objdump -d $@ > $(OUT)/c1.dis

$(OUT)/c1_imem.hex: $(OUT)/c1.elf
	python3 elf2hex.py $< $(ROM_BASE) $(ROM_SIZE) $(OUT)/c1_rom.hex
	python3 elf2hex.py $< $(IMEM_BASE) $(IMEM_SIZE) $(OUT)/c1_imem.hex
	python3 elf2hex.py $< $(DMEM_BASE) $(DMEM_SIZE) $(OUT)/c1_dmem.hex

$(OUT):
	mkdir -p $@
.PHONY: all
