# lsulq (load request queue) directed tests. M-mode, satp=Bare.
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
# l7_sv39_u.S is l7_sv39.S with -DUMODE (it #includes it)
l7_sv39_u.elf: l7_sv39.S
