# C1C2 directed tests for the application core (run on the SoC with the secure
# core running verif/secure/fw/tests/mbxsvc: see verif/c1c2/run_soc.sh).
CROSS   ?= /opt/riscv/bin/riscv64-unknown-linux-gnu-
RV_ARCH ?= rv64ima_zicsr_zifencei
KAT     := ../../../verif/secure/fw/tests/gcm
SRCS    := $(wildcard *.c)
all: $(SRCS:.c=.bin) secboot_decoy.bin
secboot_decoy.elf: secboot_decoy.S link.ld
	$(CROSS)gcc -march=$(RV_ARCH) -mabi=lp64 -nostdlib -nostartfiles -T link.ld -o $@ $<
%.elf: %.c start.S link.ld mbx.h m1_mailbox.c
	$(CROSS)gcc -march=$(RV_ARCH) -mabi=lp64 -mcmodel=medany -O2 -ffreestanding -fno-builtin -nostdlib \
	    -nostartfiles -Wall -I$(KAT) $(CFLAGS_X) -T link.ld -o $@ start.S $<
# m3_token: the token's client library and its own test, from sw/secure/token
TOK := ../../../sw/secure/token/upstream
m3_token.elf: CFLAGS_X := -DCX_C1C2 -Ip11shim -I$(TOK)/csplite_b/app -I$(TOK)/csplite_b/include -I$(TOK)/test/p11 \
                          -I$(TOK)/src -Wno-unused-function
m3_token.elf: $(TOK)/csplite_b/app/p11_client.c $(TOK)/test/p11/p11_test.c $(wildcard p11shim/*.h)
m4_secboot.elf: CFLAGS_X := -DCX_C1C2 -Ip11shim -I$(TOK)/csplite_b/app -I$(TOK)/csplite_b/include -I$(TOK)/src \
                            -Wno-unused-function
m4_secboot.elf: $(TOK)/csplite_b/app/p11_client.c $(wildcard p11shim/*.h)
%.bin: %.elf
	$(CROSS)objcopy -O binary $< $@
clean:
	rm -f *.elf *.bin
.PHONY: all clean
