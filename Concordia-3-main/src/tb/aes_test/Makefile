CC       = riscv64-unknown-elf-gcc
OBJCOPY  = riscv64-unknown-elf-objcopy
CFLAGS   = -march=rv32i_zicsr_zkne_zknd -mabi=ilp32 -nostdlib -Wall -O2
INCLUDES = -I. -Iinclude
LDSCRIPT = linker.ld
TARGET   = firmware

SRC = main.c start.s aes_rvk32_.c utils.c
OBJ      = $(SRC:.c=.o)

all: $(TARGET).elf $(TARGET).dis inst.hex data.hex

$(TARGET).elf: $(SRC)
	@echo "🔧 Compiling and linking..."
	$(CC) $(CFLAGS) $(INCLUDES) -T $(LDSCRIPT) -o $@ $^

$(TARGET).dis: $(TARGET).elf
	@echo "📦 Generating disassembly..."
	@riscv64-unknown-elf-objdump -d $< > $@

inst.hex: $(TARGET).elf
	@echo "📤 Extracting .text to inst.hex..."
	$(OBJCOPY) -O verilog -j .text $< inst.hex
	@./convert_hex inst.hex machine.hex
	@cp machine.hex ../inst_formatted.hex

data.hex: $(TARGET).elf
	@echo "📤 Extracting .data/.rodata/.bss to data.hex..."
	$(OBJCOPY) -O verilog -j .data -j .rodata -j .bss $< data.hex
	@./convert_hex data.hex data.hex
	@cp data.hex ../data_formatted.hex

clean:
	@echo "🧹 Cleaning build files..."
	rm -f *.elf *.o *.dis *.hex machine.hex

.PHONY: all clean
