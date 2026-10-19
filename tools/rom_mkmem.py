# rom_mkmem.py <rom.bin> <out.mem>: little-endian 32-bit words, one hex word per line ($readmemh). Used for src/soc/core/rom.mem and rom_512.mem:
#   as -march=rv64imac_zifencei -mabi=lp64 [--defsym ROM_SD_DIV512=1] rom_stage0.S -> objcopy -O binary -> this script.
import struct,sys
d=open(sys.argv[1],'rb').read()
open(sys.argv[2],'w').write('\n'.join('%08x'%struct.unpack_from('<I',d,i)[0] for i in range(0,len(d),4))+'\n')
