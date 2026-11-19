obj-m := c2eth.o

KDIR  ?= $(HOME)/Desktop/cpu/linux-6.6.123
CROSS ?= /home/roott/Desktop/vex/riscv/bin/riscv64-unknown-linux-gnu-

all:
	$(MAKE) -C $(KDIR) M=$(CURDIR) ARCH=riscv CROSS_COMPILE=$(CROSS) KBUILD_MODPOST_WARN=1 modules

clean:
	$(MAKE) -C $(KDIR) M=$(CURDIR) ARCH=riscv CROSS_COMPILE=$(CROSS) clean
