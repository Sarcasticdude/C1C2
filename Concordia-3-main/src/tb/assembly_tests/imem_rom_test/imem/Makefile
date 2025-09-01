# === File: Makefile ===

# Toolchain
CC       = riscv64-unknown-elf-gcc
OBJCOPY  = riscv64-unknown-elf-objcopy
OBJDUMP  = riscv64-unknown-elf-objdump


# Flags
CFLAGS   = -march=rv32imac_zicsr -mabi=ilp32 -Wall -Wextra -nostdlib -g
LDSCRIPT = linker.ld
OBJCOPY_FLAGS = -O verilog -j .text -j .rom_helpers --gap-fill=0x00 --pad-to=0x80000400 


# Source and target
TARGET   = boot2
SRC      = boot_stage2.S spi.S uart.S start.S

# Default rule
all: $(TARGET).elf $(TARGET).dis inst.hex data.hex 
# Link
$(TARGET).elf: $(SRC)
	$(CC) $(CFLAGS) -T $(LDSCRIPT) -o $@ $^

# Disassembly
$(TARGET).dis: $(TARGET).elf
	$(OBJDUMP) -d -M no-aliases $< > $@

# Instruction memory
inst.hex: $(TARGET).elf
	$(OBJCOPY) $(OBJCOPY_FLAGS) $< inst.hex
	./convert_hex inst.hex boot2.hex
	cp boot2.hex ../../inst_formatted.hex

# Data memory
data.hex: $(TARGET).elf
	$(OBJCOPY) -O verilog -j .data -j .rodata -j .bss $< data.hex
	./convert_hex data.hex data.hex


program:
	python3 program.py

# Clean
clean:
	rm -f *.o *.elf *.dis *.hex machine.hex

.PHONY: all clean
