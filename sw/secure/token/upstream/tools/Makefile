# Host tools.  make -C tools && ./tools/cx_provision provision/dev --dev
DSA = ../third_party/mldsa44_m4fstack
DSASRC = $(addprefix $(DSA)/,fips202.c keccakf1600.c ntt.c packing.c poly.c polyvec.c port_c.c rounding.c sign.c \
                             smallpoly.c stack.c symmetric-shake.c)
cx_provision: cx_provision.c randombytes_host.c ../src/sha256.c $(DSASRC)
	$(CC) -O2 -Wall -DCX_HOST_TEST -I$(DSA) -I../src -o $@ cx_provision.c ../src/sha256.c $(DSASRC) randombytes_host.c
cx_bootsign: cx_bootsign.c randombytes_host.c ../src/sha256.c $(DSASRC)
	$(CC) -O2 -Wall -DCX_HOST_TEST -I$(DSA) -I../src -I../boot -o $@ cx_bootsign.c randombytes_host.c ../src/sha256.c $(DSASRC)
cx_ca: cx_ca.c randombytes_host.c ../src/sha256.c $(DSASRC)
	$(CC) -O2 -Wall -DCX_HOST_TEST -I$(DSA) -I../src -o $@ cx_ca.c randombytes_host.c ../src/sha256.c $(DSASRC)
all: cx_provision cx_bootsign cx_ca
clean:
	rm -f cx_provision cx_bootsign cx_ca
