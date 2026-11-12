# Stage 1 build. Produces stage1.bin, which goes on the SD card at LBA 64
# (the LBA rom_stage0.S hardcodes -- change both together).
#
#   make            -> stage1.bin + size report
#   make card       -> also writes it to $(DEV) at LBA 64  (needs root)
CROSS   ?= /opt/riscv/bin/riscv64-unknown-linux-gnu-
CC       = $(CROSS)gcc
OBJCOPY  = $(CROSS)objcopy
OBJDUMP  = $(CROSS)objdump

# -march without 'c': stage 0 jumps to the base of this image and the boot path
# is simpler if nothing here is compressed. No FP: OpenSBI has not run yet, so
# mstatus.FS is off and any FP instruction would trap.
CFLAGS  = -march=rv64ima_zicsr_zifencei -mabi=lp64 -mcmodel=medany -Os -g \
          -ffreestanding -fno-builtin -fno-stack-protector -Wall -Wextra \
          -fno-pic -mno-relax
LDFLAGS = -nostdlib -nostartfiles -T link.ld -Wl,--build-id=none -Wl,--no-warn-rwx-segments

OBJS = start.o stage1.o

# SIM=1 builds the small-payload variant for the Verilator SD model, and rebuilds
# the disk image (which embeds stage1.bin, so order matters).
ifeq ($(SIM),1)
CFLAGS += -DSIM_SMALL
endif

# DMA_SD=1: move the payload block data with the DMA (needs a DMA_EN bitstream).
ifeq ($(DMA_SD),1)
CFLAGS += -DDMA_SD=1
endif

# SD_NATIVE=1: SD card in native 4-bit mode on the LiteSDCard controller (needs an
# SDCARD_NATIVE bitstream). SD_HS=0 keeps the card at 25 MHz. SIM_REAL_ID=1 (with SIM=1)
# identifies the card at the real <= 400 kHz clock instead of the fast simulation clock.
ifeq ($(SD_NATIVE),1)
CFLAGS += -DSD_NATIVE=1
endif
ifeq ($(SD_HS),0)
CFLAGS += -DSD_HS=0
endif
ifeq ($(SIM_REAL_ID),1)
CFLAGS += -DSIM_REAL_ID=1
endif
# SD_CORE_HZ=<Hz>: core clock for the native SD dividers only (CORE_HZ also sets the UART).
ifneq ($(SD_CORE_HZ),)
CFLAGS += -DSD_CORE_HZ=$(SD_CORE_HZ)u
endif

# CORE_HZ=<Hz>: UART and SD-SPI dividers for a non-production core clock (1300 MHz / CDIV).
# CORE46=1 is shorthand for the 46.428571 MHz build (AXKU5_CORE_CDIV 28).
ifeq ($(CORE46),1)
CORE_HZ = 46428571
endif
ifneq ($(CORE_HZ),)
CFLAGS += -DCORE_HZ=$(CORE_HZ)u
endif
# UART_BAUD=<baud>: console baud (default 57600). Must match the DTB/OpenSBI current-speed.
ifneq ($(UART_BAUD),)
CFLAGS += -DUART_BAUD=$(UART_BAUD)u
endif


all: stage1.bin
	@echo "--- stage 1 size ---"
	@$(CROSS)size stage1.elf
	@echo "bin: $$(stat -c%s stage1.bin) bytes  (stage 0 copies 32768)"
	@test $$(stat -c%s stage1.bin) -le 32768 || { echo "TOO BIG"; exit 1; }

stage1.elf: $(OBJS) link.ld
	$(CC) $(CFLAGS) $(LDFLAGS) $(OBJS) -o $@

stage1.bin: stage1.elf
	$(OBJCOPY) -O binary $< $@

stage1.lst: stage1.elf
	$(OBJDUMP) -d -S $< > $@

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@
%.o: %.S
	$(CC) $(CFLAGS) -c $< -o $@

# LBA 64 must match `li a1, 64` in src/soc/core/rom_stage0.S
# Also from clean: the card must never get a SIM_SMALL build.
card:
	$(MAKE) clean
	$(MAKE) stage1.bin
	@test -n "$(DEV)" || { echo "usage: make card DEV=/dev/sdX"; exit 1; }
	dd if=stage1.bin of=$(DEV) bs=512 seek=64 conv=fsync

# Build the sim disk image and link it where Verilator's $readmemh will find it
# (it resolves against the run directory, which is src/).
# Builds from CLEAN on purpose: make does not track CFLAGS, so a bare
# `make SIM=1` after a real build silently reuses REAL-offsets objects. That
# produced a sim disk whose stage 1 demanded 83008 blocks from a 56-block
# partition, and stage 1 correctly refused to boot. Three files; just rebuild.
simdisk:
	$(MAKE) clean
	$(MAKE) SIM=1 stage1.bin
	python3 mkdisk.py
	ln -sfn ../stage1/sim_disk.hex ../src/sim_disk.hex
	@echo "linked ../src/sim_disk.hex"

clean:
	rm -f $(OBJS) stage1.elf stage1.bin stage1.lst sim_disk.hex

.PHONY: all card simdisk clean
