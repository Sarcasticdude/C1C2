# C1C2 directed tests for the application core (run on the SoC with the secure
# core running verif/secure/fw/tests/mbxsvc: see verif/c1c2/run_soc.sh).
CROSS   ?= /opt/riscv/bin/riscv64-unknown-linux-gnu-
RV_ARCH ?= rv64ima_zicsr_zifencei
KAT     := ../../../verif/secure/fw/tests/gcm
SRCS    := $(wildcard *.c)
all: $(SRCS:.c=.bin)
%.elf: %.c start.S link.ld mbx.h m1_mailbox.c
	$(CROSS)gcc -march=$(RV_ARCH) -mabi=lp64 -mcmodel=medany -O2 -ffreestanding -fno-builtin -nostdlib \
	    -nostartfiles -Wall -I$(KAT) -T link.ld -o $@ start.S $<
%.bin: %.elf
	$(CROSS)objcopy -O binary $< $@
clean:
	rm -f *.elf *.bin
.PHONY: all clean
