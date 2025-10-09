#!/usr/bin/env python3
import sys

def convert_hex_file(input_filename, output_filename):
    words = []
    with open(input_filename, "r") as infile:
        for line in infile:
            line = line.strip()
            # Skip empty lines and address markers
            if not line or line.startswith("@"):
                continue
            # Remove spaces
            hexdata = line.replace(" ", "")
            # Process every 8 hex digits (4 bytes) as one 32-bit word
            for i in range(0, len(hexdata), 8):
                word = hexdata[i:i+8]
                if len(word) == 8:
                    # Reverse byte order in the word
                    bytes_list = [word[j:j+2] for j in range(0, 8, 2)]
                    reversed_word = "".join(bytes_list[::-1])
                    words.append(reversed_word.upper())

    # Combine two 32-bit words into one 64-bit line
    combined_words = []
    for i in range(0, len(words), 2):
        if i + 1 < len(words):
            combined = words[i+1] + words[i]  # reverse order to match little-endian pairs
        else:
            combined = words[i]  # last single word if odd count
        combined_words.append(combined)

    # Write the 64-bit words to output file
    with open(output_filename, "w") as outfile:
        for w in combined_words:
            outfile.write(w + "\n")

def main():
    if len(sys.argv) != 3:
        print("Usage: {} <input_hex_file> <output_hex_file>".format(sys.argv[0]))
        sys.exit(1)
    convert_hex_file(sys.argv[1], sys.argv[2])

if __name__ == "__main__":
    main()
