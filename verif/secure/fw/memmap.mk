# Secure-zone memory map (c1c2_secure.sv), one place: boot ROM at 0x0, ITCM
# at 0x1000_0000 and the DTCM right after it. The application zone's DDR is
# at 0x8000_0000 on the same bus, so the TCMs are kept out of that range.
ROM_BASE  := 0x00000000
ROM_SIZE  := 0x2000
IMEM_BASE := 0x10000000
IMEM_SIZE := 0x10000
DMEM_BASE := 0x10010000
DMEM_SIZE := 0x8000
