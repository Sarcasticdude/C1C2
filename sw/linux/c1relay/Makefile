# c1relay: the demo data path on the board (static RV64IMAC soft-float, for the board's Linux)
CROSS ?= /opt/riscv/bin/riscv64-unknown-linux-gnu-
P11   := ../c1p11
TOK   := ../../secure/token/upstream
CFLAGS := -march=rv64imac -mabi=lp64 -O2 -Wall -DCX_C1C2 -I$(P11) -I$(TOK)/csplite_b/app -I$(TOK)/csplite_b/include
c1relay: c1relay.c $(P11)/libc1p11.a
	$(CROSS)gcc $(CFLAGS) -static -o $@ c1relay.c $(P11)/libc1p11.a
	$(CROSS)strip $@
$(P11)/libc1p11.a: FORCE
	$(MAKE) -s -C $(P11) libc1p11.a
# diagnostic build: prints where a record's time goes (client compiled in with its timing)
c1relay_prof: c1relay.c $(P11)/c1p11_linux.c $(TOK)/csplite_b/app/p11_client.c
	$(CROSS)gcc $(CFLAGS) -DCX_P11_PROF -static -o $@ $^
	$(CROSS)strip $@
clean:
	rm -f c1relay c1relay_prof
FORCE:
.PHONY: clean FORCE
