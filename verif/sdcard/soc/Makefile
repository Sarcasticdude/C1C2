# SD controller SoC tests (SDCARD_EN). M-mode, satp=Bare. *.S = assembly tests, *.c = C tests
# linked with crt0.s.
CROSS ?= /opt/riscv/bin/riscv64-unknown-linux-gnu-
RV_ARCH ?= rv64ima_zicsr_zifencei
ASM  := $(wildcard *.S)
CSRC := $(wildcard *.c)
all: $(ASM:.S=.bin) $(CSRC:.c=.bin)
%.elf: %.S link.ld
	$(CROSS)gcc -march=$(RV_ARCH) -mabi=lp64 -nostdlib -nostartfiles -T link.ld -o $@ $<
%.elf: %.c crt0.s link.ld
	$(CROSS)gcc -march=$(RV_ARCH) -mabi=lp64 -mcmodel=medany -O2 -ffreestanding -nostdlib -nostartfiles -T link.ld -o $@ crt0.s $<
%.bin: %.elf
	$(CROSS)objcopy -O binary $< $@
clean:
	rm -f *.elf *.bin
.PHONY: all clean
