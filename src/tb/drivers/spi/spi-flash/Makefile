# === File: Makefile ===

# Toolchain
CC       = riscv64-unknown-elf-gcc
OBJCOPY  = riscv64-unknown-elf-objcopy
OBJDUMP  = riscv64-unknown-elf-objdump

# Flags
CFLAGS   = -march=rv32imac_zicsr -mabi=ilp32 -Wall -Wextra -nostdlib -g
LDSCRIPT = linker.ld

# Source and target
TARGET   = boot
# SRC      = main.S uart.S spi_flash.c spi.S gpio.c start.S
# SRC      = erase_flash.S uart.S spi.S start.S
SRC        = flash_test.S spi.S uart.S

#SRC      = main.S start.S
# Default rule
all: $(TARGET).elf $(TARGET).dis inst.hex data.hex

# Link
$(TARGET).elf: $(SRC)
	$(CC) $(CFLAGS) -T $(LDSCRIPT) -o $@ $^

# Disassembly for reference
$(TARGET).dis: $(TARGET).elf
	$(OBJDUMP) -d $< > $@

# Instruction memory (text section)
inst.hex: $(TARGET).elf
	$(OBJCOPY) -O verilog -j .text $< inst.hex
	./convert_hex inst.hex machine.hex
	cp machine.hex ../../../inst_formatted.hex

# Data memory (data, rodata, bss)
data.hex: $(TARGET).elf
	$(OBJCOPY) -O verilog -j .data -j .rodata -j .bss $< data.hex
	./convert_hex data.hex data.hex

program: machine.hex data.hex
	python3 program.py
	python3 send_get.py
# Clean build artifacts
clean:
	rm -f *.o *.elf *.dis *.hex machine.hex

.PHONY: all clean
