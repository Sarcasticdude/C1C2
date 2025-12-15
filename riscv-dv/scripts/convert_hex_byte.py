#!/usr/bin/env python3
import sys

def convert_hex_file(input_filename, output_filename):
    bytes_list = []
    with open(input_filename, "r") as infile:
        for line in infile:
            line = line.strip()
            # Skip empty lines and address markers
            if not line or line.startswith("@"):
                continue
            # Remove spaces
            hexdata = line.replace(" ", "")
            # Process every 2 hex digits (1 byte)
            for i in range(0, len(hexdata), 2):
                byte = hexdata[i:i+2]
                if len(byte) == 2:
                    bytes_list.append(byte.upper())

    # Write each byte on a separate line
    with open(output_filename, "w") as outfile:
        for byte in bytes_list:
            outfile.write(byte + "\n")

def main():
    if len(sys.argv) != 3:
        print("Usage: {} <input_hex_file> <output_hex_file>".format(sys.argv[0]))
        sys.exit(1)
    convert_hex_file(sys.argv[1], sys.argv[2])

if __name__ == "__main__":
    main()
