import serial
import time
import os

# Serial port configuration
serial_port = "/dev/ttyUSB1"  # Change as needed
baud_rate = 115200
parity = serial.PARITY_NONE
stopbits = serial.STOPBITS_ONE

# Chunk size
CHUNK_SIZE = 256

# Flash base address
FLASH_BASE_ADDR = 0x000000

def load_machine_code(filename):
    payload = []
    with open(filename, 'r') as f:
        for line in f:
            instruction = line.strip()
            if not instruction:
                continue
            if instruction.lower().startswith("0x"):
                instruction = instruction[2:]
            if len(instruction) < 8:
                continue
            for i in range(6, -1, -2):
                byte = int(instruction[i:i+2], 16)
                payload.append(byte)
    return payload

def write_chunk_to_file(chunk, index):
    os.makedirs("chunks", exist_ok=True)
    with open(f"chunks/chunk_{index:03d}.hex", "w") as f:
        for i in range(0, len(chunk), 4):
            group = chunk[i:i+4]
            instr = "".join(f"{b:02X}" for b in group[::-1])
            f.write(f"0x{instr}\n")


def send_program(filename):
    payload = load_machine_code(filename)
    payload_len = len(payload)
    print(f"[✓] Loaded payload: {payload_len} bytes")

    ser = serial.Serial(
        port=serial_port,
        baudrate=baud_rate,
        parity=parity,
        stopbits=stopbits,
        bytesize=serial.EIGHTBITS,
        timeout=2
    )
    print(f"[✓] Opened {serial_port} at {baud_rate} baud")

    ser.write(bytes([0x55]))
    echoed = ser.read(1)
    if not echoed or echoed[0] != 0x55:
        print("[!] Handshake failed")
        return
    print("[✓] Handshake OK")

    chunk_index = 0
    full_echo = []

    for offset in range(0, payload_len, CHUNK_SIZE):
        chunk = payload[offset:offset + CHUNK_SIZE]
        if len(chunk) < CHUNK_SIZE:
            chunk += [0x00] * (CHUNK_SIZE - len(chunk))

        addr = FLASH_BASE_ADDR + offset
        ser.write(bytes([
            addr & 0xFF,
            (addr >> 8) & 0xFF,
            (addr >> 16) & 0xFF
        ]))
        print(f"[>] Sent base address: 0x{addr:06X}")

        for b in chunk:
            ser.write(bytes([b]))

        time.sleep(0.01)
        ser.write(bytes([0xAA]))

        echo = bytearray()
        start = time.time()
        while len(echo) < CHUNK_SIZE and time.time() - start < 5:
            if ser.in_waiting:
                echo.extend(ser.read(ser.in_waiting))
            time.sleep(0.01)

        full_echo += list(echo)
        write_chunk_to_file(echo, chunk_index)

        if list(echo) == chunk:
            print(f"[✓] Chunk {chunk_index+1} OK")
        else:
            print(f"[!] Chunk {chunk_index+1} mismatch ❌")
        chunk_index += 1

    with open("machine_received.hex", "w") as f:
        for i in range(0, len(full_echo), 4):
            group = full_echo[i:i+4]
            instr = "".join(f"{b:02X}" for b in group[::-1])
            f.write(f"0x{instr}\n")

    print("[✓] Programming complete")
    ser.close()

if __name__ == '__main__':
    send_program('flash_rom_image.hex')
