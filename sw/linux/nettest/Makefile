# nettest: static user-space tool for the board's RV64IMAC Linux (no FPU: soft float)
CROSS ?= /opt/riscv/bin/riscv64-unknown-linux-gnu-
nettest: nettest.c
	$(CROSS)gcc -march=rv64imac -mabi=lp64 -O2 -static -Wall -o $@ $<
clean:
	rm -f nettest
