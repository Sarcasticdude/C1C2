# === File: Makefile ===

# Toolchain
CC       = riscv64-unknown-elf-gcc
OBJCOPY  = riscv64-unknown-elf-objcopy
OBJDUMP  = riscv64-unknown-elf-objdump

# Flags
CFLAGS   = -march=rv32i_zicsr -mabi=ilp32 -Wall -Wextra -nostdlib -g
LDSCRIPT = linker.ld

# Source and target
TARGET   = boot
# SRC      = main.c uart.c spi_flash.c spi.S
SRC = blinky.c gpio.c start.S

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

# Data memory (data, rodata, bss)
data.hex: $(TARGET).elf
	$(OBJCOPY) -O verilog -j .data -j .rodata -j .bss $< data.hex
	./convert_hex data.hex data.hex

# Clean build artifacts
clean:
	rm -f *.o *.elf *.dis *.hex machine.hex

.PHONY: all clean
