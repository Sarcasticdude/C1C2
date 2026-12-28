# Enhanced C1 memory map, one place: 8 KB boot ROM at 0x0, then IMEM and
# DMEM. Keep in sync with rv32i_soc.sv / wb_intercon.sv.
ROM_BASE  := 0x00000000
ROM_SIZE  := 0x2000
IMEM_BASE := 0x80000000
IMEM_SIZE := 0x10000
DMEM_BASE := 0x80010000
DMEM_SIZE := 0x8000
