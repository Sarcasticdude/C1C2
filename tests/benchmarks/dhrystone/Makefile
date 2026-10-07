# Dhrystone 2.2 (from cva6/verif/tests/custom/dhrystone), ported to the Concordia-2 TB:
# printf goes to the UART (vprintf_uart in syscalls.c; cva6 ships debug_printf as an empty
# stub and routes putchar to HTIF, which this TB lacks). RVC on. Reproduces the binary that
# self-checked 18/18 on 2026-09-26 (scratchpad/bench/dhrystone4.bin) byte for byte.
CROSS  ?= /opt/riscv/bin/riscv64-unknown-linux-gnu-
COMMON := -march=rv64imac_zicsr_zifencei -mabi=lp64 -O3 -g -static -mcmodel=medany \
          -fvisibility=hidden -nostdlib -nostartfiles -ffunction-sections -fdata-sections -I.
OBJS   := dhrystone.o dhrystone_main.o syscalls.o uart.o crt.o
all: dhrystone.bin
dhrystone.o dhrystone_main.o: %.o: %.c dhrystone.h            # K&R-era source
	$(CROSS)gcc $(COMMON) -std=gnu89 -fcommon -w -DITERATIONS=20 -c $<
syscalls.o uart.o: %.o: %.c uart.h util.h
	$(CROSS)gcc $(COMMON) -std=gnu11 -w -c $<
crt.o: crt.S encoding.h
	$(CROSS)gcc $(COMMON) -c $<
dhrystone.elf: $(OBJS) link.ld
	$(CROSS)gcc $(COMMON) -T link.ld $(OBJS) -lgcc -o $@
dhrystone.bin: dhrystone.elf
	$(CROSS)objcopy -O binary $< $@
clean:
	rm -f *.o *.elf *.bin
.PHONY: all clean
