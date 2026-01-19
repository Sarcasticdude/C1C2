import sys

def combine_bytes(input_file, output_file, group_size=4):
    # Read bytes (strip whitespace and ignore empty lines)
    with open(input_file, "r") as f:
        bytes_list = [line.strip().lower() for line in f if line.strip()]

    with open(output_file, "w") as f:
        for i in range(0, len(bytes_list), group_size):
            group = bytes_list[i:i + group_size]
            if len(group) == group_size:
                combined = ''.join(reversed(group))
                f.write(combined + "\n")


if __name__ == "__main__":
    if len(sys.argv) != 3:
        print("Usage: python combine.py <input_file> <output_file>")
        sys.exit(1)

    input_file = sys.argv[1]
    output_file = sys.argv[2]

    combine_bytes(input_file, output_file)

