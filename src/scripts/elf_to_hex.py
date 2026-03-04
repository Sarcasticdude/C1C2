#!/usr/bin/env python3
"""Extract .text and .data sections from a RISC-V ELF file to Verilog hex format.
No external dependencies - parses ELF directly.
Usage: python3 elf_to_hex.py <elf_file> <inst_hex_out> <data_hex_out>
"""
import struct
import sys

def read_elf(filename):
    with open(filename, 'rb') as f:
        data = f.read()
    
    # Parse ELF header
    if data[:4] != b'\x7fELF':
        raise ValueError("Not an ELF file")
    
    ei_class = data[4]  # 1=32-bit, 2=64-bit
    is_64 = (ei_class == 2)
    
    if is_64:
        # 64-bit ELF header
        e_shoff = struct.unpack_from('<Q', data, 40)[0]
        e_shentsize = struct.unpack_from('<H', data, 58)[0]
        e_shnum = struct.unpack_from('<H', data, 60)[0]
        e_shstrndx = struct.unpack_from('<H', data, 62)[0]
    else:
        e_shoff = struct.unpack_from('<I', data, 32)[0]
        e_shentsize = struct.unpack_from('<H', data, 46)[0]
        e_shnum = struct.unpack_from('<H', data, 48)[0]
        e_shstrndx = struct.unpack_from('<H', data, 50)[0]
    
    # Read section headers
    sections = []
    for i in range(e_shnum):
        offset = e_shoff + i * e_shentsize
        if is_64:
            sh_name = struct.unpack_from('<I', data, offset)[0]
            sh_type = struct.unpack_from('<I', data, offset + 4)[0]
            sh_addr = struct.unpack_from('<Q', data, offset + 16)[0]
            sh_offset = struct.unpack_from('<Q', data, offset + 24)[0]
            sh_size = struct.unpack_from('<Q', data, offset + 32)[0]
        else:
            sh_name = struct.unpack_from('<I', data, offset)[0]
            sh_type = struct.unpack_from('<I', data, offset + 4)[0]
            sh_addr = struct.unpack_from('<I', data, offset + 12)[0]
            sh_offset = struct.unpack_from('<I', data, offset + 16)[0]
            sh_size = struct.unpack_from('<I', data, offset + 20)[0]
        sections.append({
            'name_idx': sh_name,
            'type': sh_type,
            'addr': sh_addr,
            'offset': sh_offset,
            'size': sh_size
        })
    
    # Read section name string table
    if e_shstrndx < len(sections):
        strtab = sections[e_shstrndx]
        strtab_data = data[strtab['offset']:strtab['offset'] + strtab['size']]
    else:
        strtab_data = b''
    
    # Get section names
    for s in sections:
        name_end = strtab_data.find(b'\x00', s['name_idx'])
        if name_end >= 0:
            s['name'] = strtab_data[s['name_idx']:name_end].decode('ascii', errors='replace')
        else:
            s['name'] = ''
    
    return data, sections

def section_to_verilog_hex(elf_data, section):
    """Convert a section to Verilog hex format (one byte per line with @address header)."""
    addr = section['addr']
    offset = section['offset']
    size = section['size']
    
    lines = []
    lines.append("@{:08X}".format(addr))
    
    section_bytes = elf_data[offset:offset + size]
    for b in section_bytes:
        lines.append("{:02X}".format(b))
    
    return '\n'.join(lines) + '\n'

def section_to_byte_hex(elf_data, section):
    """Convert a section to byte-per-line hex format (no address headers)."""
    offset = section['offset']
    size = section['size']
    
    lines = []
    section_bytes = elf_data[offset:offset + size]
    for b in section_bytes:
        lines.append("{:02X}".format(b))
    
    return '\n'.join(lines) + '\n'

def main():
    if len(sys.argv) != 4:
        print("Usage: {} <elf_file> <inst_hex_out> <data_hex_out>".format(sys.argv[0]))
        sys.exit(1)
    
    elf_file = sys.argv[1]
    inst_out = sys.argv[2]
    data_out = sys.argv[3]
    
    elf_data, sections = read_elf(elf_file)
    
    # Find .text and .data sections
    text_section = None
    data_section = None
    
    for s in sections:
        if s['name'] == '.text':
            text_section = s
        elif s['name'] == '.data':
            data_section = s
    
    # Write instruction hex
    if text_section and text_section['size'] > 0:
        with open(inst_out, 'w') as f:
            f.write(section_to_byte_hex(elf_data, text_section))
        print("  .text: {} bytes at 0x{:X}".format(text_section['size'], text_section['addr']))
    else:
        # Write empty file
        with open(inst_out, 'w') as f:
            f.write("00\n")
        print("  .text: not found or empty")
    
    # Write data hex
    if data_section and data_section['size'] > 0:
        with open(data_out, 'w') as f:
            f.write(section_to_byte_hex(elf_data, data_section))
        print("  .data: {} bytes at 0x{:X}".format(data_section['size'], data_section['addr']))
    else:
        # Write minimal file (single zero byte)
        with open(data_out, 'w') as f:
            f.write("00\n")
        print("  .data: not found or empty")

if __name__ == "__main__":
    main()
