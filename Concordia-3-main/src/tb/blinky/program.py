import serial
import time
import sys

# Serial port configuration
serial_port = "/dev/ttyUSB1"  # Replace with your UART port (e.g., COMx on Windows)
baud_rate = 115200
parity = serial.PARITY_NONE
stopbits = serial.STOPBITS_ONE

# Fixed sizes
IMEM_SIZE = 32 * 1024   # 32 KB = 32768 bytes
DMEM_SIZE =  8 * 1024   #  8 KB =  8192 bytes
TOTAL_SIZE = IMEM_SIZE + DMEM_SIZE  # 40960 bytes

def load_machine_code(filename):
    """
    Read a machine code file where each non-blank line is one 32-bit word (8 hex digits,
    optionally prefixed by '0x'), and return a list of payload bytes in little-endian order.
    """
    payload = []
    with open(filename, 'r') as f:
        for line in f:
            instruction = line.strip()
            if not instruction:
                continue  # Skip empty lines
            if instruction.lower().startswith("0x"):
                instruction = instruction[2:]
            if len(instruction) < 8:
                continue  # Skip if not a full 8-hex-digit word
            # Convert 8 hex digits into 4 bytes in little-endian order.
            for i in range(6, -1, -2):
                byte = int(instruction[i:i+2], 16)
                payload.append(byte)
    return payload

def write_echoed_payload(echoed_payload):
    """
    Write echoed payload bytes to machine_received.hex.
    If payload length is a multiple of 4, group bytes as 32-bit instructions;
    otherwise, write one byte per line.
    """
    filename = "machine_received.hex"
    with open(filename, "w") as f:
        if len(echoed_payload) % 4 == 0:
            # Group into 4-byte instructions; reverse back to big-endian hex string
            for i in range(0, len(echoed_payload), 4):
                group = echoed_payload[i:i+4]
                instr = "".join(f"{b:02X}" for b in group[::-1])
                f.write(f"0x{instr}\n")
        else:
            # Write each byte on a new line
            for b in echoed_payload:
                f.write(f"0x{b:02X}\n")
    print(f"Echoed payload written to {filename}")

def send_program(_):
    """
    Instead of loading a single file, we now:
      1) Load 'inst.hex' → pad to 32 KB
      2) Load 'data.hex' → pad to  8 KB
      3) Concatenate into a 40960-byte payload
      4) Send it over serial with handshake and collect echo
    """
    try:
        # 1) Load and expand inst.hex
        inst_bytes = load_machine_code("inst.hex")
        if len(inst_bytes) > IMEM_SIZE:
            print(f"Error: 'inst.hex' contains {len(inst_bytes)} bytes, exceeds {IMEM_SIZE}.", file=sys.stderr)
            return
        if len(inst_bytes) < IMEM_SIZE:
            inst_bytes.extend([0x00] * (IMEM_SIZE - len(inst_bytes)))

        # 2) Load and expand data.hex
        data_bytes = load_machine_code("data.hex")
        if len(data_bytes) > DMEM_SIZE:
            print(f"Error: 'data.hex' contains {len(data_bytes)} bytes, exceeds {DMEM_SIZE}.", file=sys.stderr)
            return
        if len(data_bytes) < DMEM_SIZE:
            data_bytes.extend([0x00] * (DMEM_SIZE - len(data_bytes)))

        # 3) Concatenate
        payload = inst_bytes + data_bytes
        payload_length = len(payload)
        print(f"Total payload length: {payload_length} bytes (32KB + 8KB).")

        # 4) Open serial port
        ser = serial.Serial(
            port=serial_port,
            baudrate=baud_rate,
            parity=parity,
            stopbits=stopbits,
            bytesize=serial.EIGHTBITS,
            timeout=2  # Base timeout for each read call
        )
        print(f"Opened serial port: {serial_port} at {baud_rate} baud.")

        # --- Handshake ---
        handshake_byte = 0x55
        ser.write(bytes([handshake_byte]))
        print(f"Sent handshake byte: 0x{handshake_byte:02X}")
        echoed = ser.read(1)
        if len(echoed) == 0 or echoed[0] != handshake_byte:
            print("Handshake failed: did not receive correct echo.")
            ser.close()
            return
        print("Handshake successful.")

        echoed = ser.read(1)  # dummy read

        # --- Send Payload Bytes ---
        print("Sending payload bytes...")
        for b in payload:
            ser.write(bytes([b]))
        print("Payload sent.")

        # --- Allow bootloader to process ---
        time.sleep(0.05)  # Adjust if needed

        # --- Receive Echoed Payload for Verification ---
        print("Waiting for payload echo from bootloader...")

        echoed_payload = bytearray()
        overall_timeout = 30        # Maximum overall seconds to wait
        inactivity_timeout = 3      # Wait for 3s of no new data before assuming done
        start_time = time.time()
        last_data_time = time.time()
        last_count = 0

        while True:
            if ser.in_waiting:
                data = ser.read(ser.in_waiting)
                echoed_payload.extend(data)
                last_data_time = time.time()
            else:
                if time.time() - last_data_time > inactivity_timeout:
                    print("No new data for a while; assuming echo is complete.")
                    break

            if len(echoed_payload) != last_count:
                print(f"Received {len(echoed_payload)} of {payload_length} bytes...")
                last_count = len(echoed_payload)

            if len(echoed_payload) >= payload_length:
                break

            if time.time() - start_time > overall_timeout:
                print("Overall timeout reached, stopping read loop.")
                break

            time.sleep(0.01)

        print(f"Total echoed bytes received: {len(echoed_payload)}")

        if len(echoed_payload) != payload_length:
            print(f"Error: Expected {payload_length} echoed bytes, but got {len(echoed_payload)}.")
        else:
            print("Echo received successfully.")

        # Write the echoed payload to a file for inspection
        write_echoed_payload(list(echoed_payload))

        # Verify echoed payload matches the original
        if list(echoed_payload) == payload:
            print("Programming Successful: Echoed payload matches.")
        else:
            print("Programming Failed: Echoed payload does not match.")

    except Exception as e:
        print(f"Error during transmission: {e}")
    finally:
        ser.close()
        print("Closed serial port.")

if __name__ == '__main__':
    # The argument here is unused; send_program will always load inst.hex + data.hex
    send_program('machine.hex')
