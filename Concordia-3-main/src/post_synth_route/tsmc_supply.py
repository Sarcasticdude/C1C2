import re

def insert_vdd_vss(verilog_code):
    updated_code = []
    inside_module = False
    module_name = ""
    vdd_inserted = False
    input_found = False

    module_pattern = re.compile(r'^(\s*module\s+)(\w+)\s*\(([^)]*)\)(\s*;)', re.IGNORECASE)
    input_pattern = re.compile(r'^\s*input\s+(.*);')

    for line in verilog_code.splitlines():
        module_match = module_pattern.match(line)

        if module_match:
            prefix, module_name, ports, suffix = module_match.groups()
            port_list = [p.strip() for p in ports.split(',') if p.strip()]
            if 'VDD' not in port_list:
                port_list += ['VDD', 'VSS']
            updated_line = f"{prefix}{module_name} ({', '.join(port_list)}){suffix}"
            updated_code.append(updated_line)
            inside_module = True
            input_found = False
            vdd_inserted = False
            continue

        if inside_module and input_pattern.match(line):
            input_found = True
            inputs = input_pattern.match(line).group(1).strip().rstrip(',')
            input_list = [i.strip() for i in inputs.split(',') if i.strip()]
            if 'VDD' not in input_list:
                input_list += ['VDD', 'VSS']
            line = f"  input {', '.join(input_list)};"
            vdd_inserted = True

        if inside_module and not input_found and not vdd_inserted and re.match(r'^\s*output\s+', line):
            # Insert input line before first output if no input line was found
            updated_code.append("  input VDD, VSS;")
            vdd_inserted = True

        if re.match(r'^\s*endmodule', line):
            inside_module = False

        updated_code.append(line)

    return '\n'.join(updated_code)

# Example usage
with open("tcb018gbwp7t.v", "r") as file:
    verilog_text = file.read()

modified_verilog = insert_vdd_vss(verilog_text)

with open("output.v", "w") as file:
    file.write(modified_verilog)

print("VDD and VSS inserted successfully.")














