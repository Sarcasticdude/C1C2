def generate_hex_file():
    filename = "data_formatted.hex"
    size_kb = 16
    size_bytes = size_kb * 1024  # 16384 bytes
    
    base_address = 0x80008000
    target_address = 0x80008100
    target_value = 0x03
    
    # Calculate the offset (index) for the specific address
    offset = target_address - base_address
    
    # Check if the target is within the memory range
    if offset < 0 or offset >= size_bytes:
        print(f"Error: Target address {hex(target_address)} is out of range.")
        return

    print(f"Generating {filename}...")
    print(f"Size: {size_bytes} bytes")
    print(f"Writing {hex(target_value)} at offset {hex(offset)} (Address {hex(target_address)})")

    with open(filename, 'w') as f:
        for i in range(size_bytes):
            if i == offset:
                # Write the specific value at the calculated offset
                f.write(f"{target_value:02x}\n")
            else:
                # Write 00 for all other locations
                f.write("00\n")

    print("Done.")

if __name__ == "__main__":
    generate_hex_file()
