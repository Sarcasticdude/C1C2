# c1mbx: static user-space tool for the board's RV64IMAC Linux (soft float).
CROSS ?= /opt/riscv/bin/riscv64-unknown-linux-gnu-
KAT   := ../../../verif/secure/fw/tests/gcm
c1mbx: c1mbx.c $(KAT)/kat_gcm.h
	$(CROSS)gcc -march=rv64imac -mabi=lp64 -O2 -Wall -static -I$(KAT) -o $@ $<
	$(CROSS)strip $@
clean:
	rm -f c1mbx
