# DMA directed tests. M-mode, satp=Bare.
CROSS ?= /opt/riscv/bin/riscv64-unknown-linux-gnu-
RV_ARCH ?= rv64ima_zicsr_zifencei
SRCS  := $(wildcard *.S)
all: $(SRCS:.S=.bin)
%.elf: %.S common.h link.ld
	$(CROSS)gcc -march=$(RV_ARCH) -mabi=lp64 -nostdlib -nostartfiles -T link.ld -o $@ $<
%.bin: %.elf
	$(CROSS)objcopy -O binary $< $@
clean:
	rm -f *.elf *.bin
.PHONY: all clean
