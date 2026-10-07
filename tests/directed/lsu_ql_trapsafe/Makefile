# LSU_QL_TRAPSAFE directed tests (issue regression for the lsu_ql ghost transaction).
# rv64ima_zicsr (NO RVC) reproduces the binaries validated on 2026-10-06 byte for byte;
# RVC changes the store-burst timing these tests sweep.
CROSS ?= /opt/riscv/bin/riscv64-unknown-linux-gnu-
RV_ARCH ?= rv64ima_zicsr
SRCS  := $(wildcard *.S)
all: $(SRCS:.S=.bin)
%.elf: %.S common.h bursts.h bursts2.h bursts3.h link.ld
	$(CROSS)gcc -march=$(RV_ARCH) -mabi=lp64 -nostdlib -nostartfiles -T link.ld -o $@ $<
%.bin: %.elf
	$(CROSS)objcopy -O binary $< $@
clean:
	rm -f *.elf *.bin
.PHONY: all clean
