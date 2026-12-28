# libc1p11.a (PKCS#11 client for Linux on the C1C2 application core) and p11test.
# Static RV64IMAC soft-float, for the board's initramfs:
#   python3 linux/make_image_add.py <in Image> <out Image> --add usr/bin/p11test=sw/linux/c1p11/p11test
CROSS ?= /opt/riscv/bin/riscv64-unknown-linux-gnu-
TOK   := ../../secure/token/upstream
INC   := -I. -I$(TOK)/csplite_b/app -I$(TOK)/csplite_b/include
CFLAGS := -march=rv64imac -mabi=lp64 -O2 -Wall -DCX_C1C2 $(EXTRA_CFLAGS) $(INC)
all: libc1p11.a p11test p11bench p11rand libc1p11.so p11dl
p11_client.o: $(TOK)/csplite_b/app/p11_client.c
	$(CROSS)gcc $(CFLAGS) -c -o $@ $<
c1p11_linux.o: c1p11_linux.c c1p11.h ../c1mbx_ko/c1mbx_ioctl.h
	$(CROSS)gcc $(CFLAGS) -c -o $@ $<
libc1p11.a: p11_client.o c1p11_linux.o
	$(CROSS)ar rcs $@ $^
p11test: p11test.c libc1p11.a $(TOK)/test/p11/p11_test.c shim/platform.h
	$(CROSS)gcc $(CFLAGS) -static -Ishim -I$(TOK)/test/p11 -I$(TOK)/src -o $@ p11test.c libc1p11.a
	$(CROSS)strip $@
p11bench: p11bench.c libc1p11.a
	$(CROSS)gcc $(CFLAGS) -static -I$(TOK)/src -o $@ p11bench.c libc1p11.a
	$(CROSS)strip $@
p11rand: p11rand.c libc1p11.a
	$(CROSS)gcc $(CFLAGS) -static -o $@ p11rand.c libc1p11.a
	$(CROSS)strip $@
# the same client as a PKCS #11 module that programs load (dlopen), and a program that does so
PIC := $(CFLAGS) -fPIC -fvisibility=default
libc1p11.so: $(TOK)/csplite_b/app/p11_client.c c1p11_linux.c p11_module.c p11_stubs.c c1p11.h
	$(CROSS)gcc $(PIC) -shared -Wl,-soname,libc1p11.so -o $@ $(TOK)/csplite_b/app/p11_client.c c1p11_linux.c p11_module.c p11_stubs.c
	$(CROSS)strip --strip-unneeded $@
p11dl: p11dl.c
	$(CROSS)gcc $(CFLAGS) -o $@ p11dl.c -ldl
	$(CROSS)strip $@
clean:
	rm -f *.o *.a *.so p11test p11bench p11rand p11dl
.PHONY: all clean
