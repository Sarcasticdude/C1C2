# c1relay: the demo data path on the board.
#   make                  c1relay_b1, c1relay_b2: static RV64IMAC soft-float, for the boards' Linux
#                         (board 1 sends, board 2 receives; each pins the other's ML-DSA key)
#   make host             c1relay_host_b1, c1relay_host_b2: the same program for this PC with the
#                         token inside the process; stands in for the other board in tests
#   make c1relay_prof     board 1 build that prints where a record's time goes
CROSS ?= /opt/riscv/bin/riscv64-unknown-linux-gnu-
HOSTCC ?= gcc
P11   := ../c1p11
TOK   := ../../secure/token/upstream
DSA   := $(TOK)/third_party/mldsa44_m4fstack
INC   := -I$(P11) -I$(TOK)/csplite_b/app -I$(TOK)/csplite_b/include -I$(TOK)/src
CFLAGS := -march=rv64imac -mabi=lp64 -O2 -Wall -DCX_C1C2 $(INC)
# the handshake and its key layer are built with their host-test switch on the board as well:
# it replaces the machine-mode cycle counter they read on the secure core and turns on their
# traces (CX_TRACE=1 in the environment)
HS    := $(TOK)/src/cx3_proto.c $(TOK)/csplite_b/app/cx3_keys_p11.c
# TCP loses nothing, and the secure core can be busy for seconds before the relay acknowledges
# a handshake fragment: no resend after the UART link's 300 ms
HSDEF := -DCX_HOST_TEST -DT_ACK_MS=30000u
APP   := c1relay.c cx_link_tcp.c $(TOK)/src/sha256.c $(TOK)/csplite_b/app/rng_app.c

all: c1relay_b1 c1relay_b2
c1relay_b%: $(APP) $(HS) $(P11)/libc1p11.a
	mkdir -p obj_b$*
	for f in $(HS); do $(CROSS)gcc $(CFLAGS) $(HSDEF) -DBOARD_ID=$* -c -o obj_b$*/$$(basename $$f .c).o $$f || exit 1; done
	$(CROSS)gcc $(CFLAGS) -DBOARD_ID=$* -static -o $@ $(APP) obj_b$*/*.o $(TOK)/provision/dev/pin_b$*.c $(P11)/libc1p11.a
	$(CROSS)strip $@
c1relay_prof: $(APP) $(HS) $(P11)/c1p11_linux.c $(TOK)/csplite_b/app/p11_client.c
	mkdir -p obj_prof
	for f in $(HS); do $(CROSS)gcc $(CFLAGS) $(HSDEF) -DBOARD_ID=1 -c -o obj_prof/$$(basename $$f .c).o $$f || exit 1; done
	$(CROSS)gcc $(CFLAGS) -DBOARD_ID=1 -DCX_P11_PROF -static -o $@ $(APP) obj_prof/*.o $(TOK)/provision/dev/pin_b1.c \
	      $(P11)/c1p11_linux.c $(TOK)/csplite_b/app/p11_client.c
	$(CROSS)strip $@
$(P11)/libc1p11.a: FORCE
	$(MAKE) -s -C $(P11) libc1p11.a

# PC build: client, token and its algorithms in one process (the client's host transport)
HFLAGS := -O2 -g -Wall -Wno-unused-parameter -Wno-unused-function -DRELAY_HOST $(HSDEF) -DCX_C1C2 -DKYBER_NO_ISE \
          -DMAX_PAYLOAD_SIZE=1024 $(INC) -I$(TOK)/csplite_b/token -I$(TOK)/boot -I$(TOK)/kyber -I$(DSA)
HSRC  := c1relay.c cx_link_tcp.c host_rng.c $(HS) $(TOK)/csplite_b/app/p11_client.c $(TOK)/csplite_b/token/token.c \
         $(TOK)/boot/cx_boot.c $(TOK)/src/sha256.c $(TOK)/src/aes_gcm.c $(TOK)/test/host_sim/aes_soft.c \
         $(TOK)/tools/randombytes_host.c \
         $(addprefix $(TOK)/kyber/,cbd.c fips202.c indcpa.c kem.c ntt.c poly.c polyvec.c reduce.c symmetric-shake.c verify.c) \
         $(addprefix $(DSA)/,fips202.c keccakf1600.c ntt.c packing.c poly.c polyvec.c port_c.c rounding.c sign.c \
                             smallpoly.c stack.c symmetric-shake.c)
host: c1relay_host_b1 c1relay_host_b2
c1relay_host_b%: $(HSRC)
	$(HOSTCC) $(HFLAGS) -DBOARD_ID=$* -o $@ $(HSRC) $(TOK)/provision/dev/identity_b$*.c

FORCE:
.PHONY: all host FORCE
