# Concordia-2 on the Alinx AXKU5: boot automation.
#
# Writing the SD card is NOT automated here: the card has to be in the PC for that, not in the
# board. Write it first (README, "Writing the SD card"), put it in the board, then `make boot`.
#
# Nothing here names a specific bitstream or image, so the same Makefile works on every branch:
#   BIT        newest .bit in bitstream/ or src/out_*/ (override: make boot BIT=path/to.bit)
#   settings   read from that bitstream's own build log by scripts/boot_info.sh: SD mode
#              (native 4-bit or SPI), DMA, core clock. Override any of them on the command line.
#
#   make info        which bitstream, its settings, console and JTAG cable
#   make boot        program the FPGA, capture the console, follow the boot to "login:"
#   make login       same, then log in as root
#   make boot-only   program and start the capture, return at once (console in $(LOGDIR))
#   make program     program the FPGA only (no console capture)
#   make stage1      build the stage 1 that matches BIT -> stage1/stage1-for-<md5>.bin
#   make card-cmds   print (do not run) the commands that write this boot onto the card
#   make release     stop a console capture left running by an earlier boot

SHELL  := /bin/bash
BIT    ?= $(shell ls -t bitstream/*.bit src/out_*/*.bit 2>/dev/null | head -1)
LOGDIR ?= sdboot_axku5_$(shell date +%Y%m%d_%H%M%S)
VIVADO ?= /opt/Xilinx/2018.2/VIV/Vivado/2018.2/bin/vivado

# settings of BIT, from its build log (empty = unknown: pass it on the command line)
INFO          := $(if $(BIT),$(shell scripts/boot_info.sh "$(BIT)" 2>/dev/null))
info_get       = $(firstword $(patsubst $(1)=%,%,$(filter $(1)=%,$(INFO))))
SDCARD_NATIVE ?= $(call info_get,SDCARD_NATIVE)
DMA_EN        ?= $(call info_get,DMA_EN)
CORE_HZ       ?= $(call info_get,CORE_HZ)
BIT_MD5       := $(call info_get,BIT_MD5)
STAGE1_OUT    := stage1/stage1-for-$(shell echo $(BIT_MD5) | cut -c1-8).bin

# images for card-cmds (only printed): Linux images live in linux/ on most branches
LINUX_DIR ?= linux
MHZ        = $(shell [ -n "$(CORE_HZ)" ] && echo $$(( $(CORE_HZ) / 1000000 )))
OPENSBI   ?= $(LINUX_DIR)/fw_jump-$(MHZ)m.bin
DTB       ?= $(LINUX_DIR)/my-soc-$(MHZ)m.dtb
KERNEL    ?= $(LINUX_DIR)/Image-console-fast.bin

.PHONY: help info check boot login boot-only program stage1 card-cmds release

help:
	@sed -n '1,/^SHELL/p' Makefile | grep -E '^#' | sed 's/^# \{0,1\}//'

check:
	@[ -n "$(BIT)" ] && [ -s "$(BIT)" ] || { echo "no bitstream found: build one or pass BIT=..."; exit 1; }

info: check
	@echo "bitstream     : $(BIT)"
	@echo "md5           : $(BIT_MD5)"
	@scripts/boot_info.sh "$(BIT)" | grep BUILD_LOG | sed 's/BUILD_LOG=/build log     : /;s/: $$/: (not found -- pass SDCARD_NATIVE=, DMA_EN=, CORE_HZ= yourself)/'
	@echo "SD mode       : $(if $(filter 1,$(SDCARD_NATIVE)),native 4-bit,$(if $(filter 0,$(SDCARD_NATIVE)),SPI,unknown))"
	@echo "DMA           : $(if $(DMA_EN),$(DMA_EN),unknown)"
	@echo "core clock    : $(if $(CORE_HZ),$(CORE_HZ) Hz,unknown)"
	@echo "console       : $$(ls /dev/serial/by-id/usb-Silicon_Labs_CP2102N_* 2>/dev/null | head -1 || echo 'not found')"
	@echo "JTAG cable    : $$(lsusb -d 0403:6014 >/dev/null 2>&1 && echo 'FT232H present' || echo 'not found')"

# The card keeps the mode it was first initialised in until it loses power: after booting an
# SPI-mode bitstream, power-cycle the board before booting a native one (and the other way).
native_note = $(if $(filter 1,$(SDCARD_NATIVE)),@echo "note: native SD bitstream -- power-cycle the board first if the card was last booted in SPI mode")

boot: check
	$(native_note)
	WAIT_LOGIN=1 scripts/boot_sd.sh "$(BIT)" "$(LOGDIR)"

login: check
	$(native_note)
	LOGIN=1 scripts/boot_sd.sh "$(BIT)" "$(LOGDIR)"

boot-only: check
	$(native_note)
	scripts/boot_sd.sh "$(BIT)" "$(LOGDIR)"

program: check
	$(VIVADO) -mode batch -nojournal -nolog -notrace -source scripts/program_axku5.tcl -tclargs "$(BIT)"

stage1: check
	@[ -n "$(SDCARD_NATIVE)" ] && [ -n "$(DMA_EN)" ] && [ -n "$(CORE_HZ)" ] || \
	  { echo "settings unknown for $(BIT): pass SDCARD_NATIVE=0|1 DMA_EN=0|1 CORE_HZ=<Hz>"; exit 1; }
	$(MAKE) -C stage1 clean
	$(MAKE) -C stage1 stage1.bin $(if $(filter 1,$(SDCARD_NATIVE)),SD_NATIVE=1) \
	    $(if $(filter 1,$(DMA_EN)),DMA_SD=1) CORE_HZ=$(CORE_HZ)
	cp stage1/stage1.bin $(STAGE1_OUT)
	$(MAKE) -C stage1 clean
	@echo "stage 1 for $(BIT): $(STAGE1_OUT)  (md5 $$(md5sum $(STAGE1_OUT) | cut -c1-8))"

card-cmds: check
	@[ -f "$(STAGE1_OUT)" ] || echo "# first build stage 1: make stage1"
	@for f in "OPENSBI $(OPENSBI)" "DTB $(DTB)" "KERNEL $(KERNEL)"; do set -- $$f; \
	  [ -f "$$2" ] || echo "# missing $$2 -- pass $$1=<file>"; done
	@echo "# Card in the PC; run from the repository root. Every write is read back and verified."
	@echo "# New card (partitions it and writes all four images; ERASES the card):"
	@echo "sudo STAGE1_BIN=$(STAGE1_OUT) OPENSBI=$(OPENSBI) KERNEL=$(KERNEL) DTB=$(DTB) scripts/prepare_sd_card.sh /dev/<card>"
	@echo "# Card already partitioned (rewrite the slots):"
	@echo "sudo STAGE1_BIN=$(STAGE1_OUT) tools/write_stage1.sh"
	@echo "sudo tools/write_slot.sh opensbi $(OPENSBI)"
	@echo "sudo tools/write_slot.sh dtb     $(DTB)"
	@echo "sudo tools/write_slot.sh kernel  $(KERNEL)"

release:
	@for p in $$(ps -eo pid,args | awk '/[t]scap.py/ {print $$1}'); do \
	  echo "stopping console capture $$p"; kill $$p; done; true
