import serial
import threading
import time
import sys
import os

# -----------------------------------------------------------------------------
# Configuration
# -----------------------------------------------------------------------------

SERIAL_PORT = "/dev/ttyUSB1"    # Adjust as needed
BAUD_RATE   = 115200
HEARTBEAT_BYTE = b'\x55'        # Sent when idle

# Filenames of your two images (Intel HEX format):
BOOTLOADER_HEX = "boot2.hex"
APPLICATION_HEX = "app.hex"

# How often (in seconds) we send heartbeat when idle:
HEARTBEAT_INTERVAL = 1.0

# -----------------------------------------------------------------------------
# Intel-HEX → binary parser (produces full binary image, filling unused with 0xFF)
# -----------------------------------------------------------------------------
def parse_intel_hex(filename):
    """
    Read an Intel-HEX file and return a 'bytes' object containing
    that image laid out in memory. We pad with 0xFF for any holes.
    Supports only Data (00), Extended Linear Address (04), and End Of File (01).
    """
    mem = bytearray()
    high_addr = 0
    with open(filename, "r") as f:
        for line in f:
            line = line.strip()
            if not line or line[0] != ":":
                continue
            byte_count = int(line[1:3], 16)
            addr       = int(line[3:7], 16)
            record     = int(line[7:9], 16)
            data_str   = line[9:9 + (byte_count * 2)]
            data_bytes = bytes.fromhex(data_str)

            if record == 0x00:
                # Data record
                absolute = high_addr + addr
                end_of_data = absolute + byte_count
                if len(mem) < end_of_data:
                    mem.extend(b'\xFF' * (end_of_data - len(mem)))
                mem[absolute : end_of_data] = data_bytes
            elif record == 0x04:
                # Extended Linear Address: next 16 bits of address
                upper_16 = int(line[9:13], 16)
                high_addr = (upper_16 << 16)
            elif record == 0x01:
                # End Of File record
                break
            else:
                # We ignore other record types for now
                continue

    return bytes(mem)


# -----------------------------------------------------------------------------
# send_image(): stream a binary payload over serial
# -----------------------------------------------------------------------------
def send_image(ser, filename):
    """
    1) parse 'filename' (Intel HEX) into a contiguous bytes object.
    2) send 2-byte little-endian length
    3) send each payload byte in order
    """
    if not os.path.isfile(filename):
        print(f"[ERROR] File not found: {filename}")
        return

    payload = parse_intel_hex(filename)
    length = len(payload)
    print(f"[HOST] Programming '{filename}' → {length} bytes...")

    # 2-byte little-endian length:
    length_le = length.to_bytes(2, "little")
    ser.write(length_le)
    ser.flush()

    # Now stream every byte of payload
    CHUNK = 1024
    sent = 0
    while sent < length:
        chunk = payload[sent : sent + CHUNK]
        ser.write(chunk)
        ser.flush()
        sent += len(chunk)
        # (Optional) show progress
        print(f"[HOST]  Sent {sent}/{length} bytes", end="\r")
    print()
    print(f"[HOST] Done sending '{filename}'.")


# -----------------------------------------------------------------------------
# Reader thread: prints incoming bytes, handles programming handshake
# -----------------------------------------------------------------------------
class SerialReader(threading.Thread):
    def __init__(self, ser):
        super().__init__(daemon=True)
        self.ser = ser
        self.lock = threading.Lock()
        self.last_heartbeat = 0

    def run(self):
        while True:
            try:
                b = self.ser.read(1)
                if not b:
                    continue
                # Print raw-hex plus ASCII if printable
                val = b[0]
                if 32 <= val <= 126:
                    print(f"[CHIP] 0x{val:02X} ('{chr(val)}')")
                else:
                    print(f"[CHIP] 0x{val:02X}")

                # If it's a heartbeat echo (0x55), read next byte to decide which image:
                if b == HEARTBEAT_BYTE:
                    # Immediately read a single byte that tells us "which image?"
                    nxt = self.ser.read(1)
                    if not nxt:
                        continue
                    code = nxt[0]
                    if code == 0x00:
                        print("[HOST] Chip requests: BOOTLOADER")
                        send_image(self.ser, BOOTLOADER_HEX)
                    else:
                        print("[HOST] Chip requests: APPLICATION")
                        send_image(self.ser, APPLICATION_HEX)

            except Exception as e:
                print(f"[HOST] Reader error: {e}")
                break


# -----------------------------------------------------------------------------
# Writer thread: sends heartbeat when idle
# -----------------------------------------------------------------------------
class HeartbeatSender(threading.Thread):
    def __init__(self, ser, interval=1.0):
        super().__init__(daemon=True)
        self.ser = ser
        self.interval = interval

    def run(self):
        while True:
            # Sleep for interval, then send heartbeat
            time.sleep(self.interval)
            try:
                self.ser.write(HEARTBEAT_BYTE)
                self.ser.flush()
                # print(f"[HOST] → 0x55 (heartbeat)")
            except Exception:
                break


# -----------------------------------------------------------------------------
# Main loop: also listens to user input on stdin and forwards to chip
# -----------------------------------------------------------------------------
def main():
    try:
        ser = serial.Serial(
            port=SERIAL_PORT,
            baudrate=BAUD_RATE,
            parity=serial.PARITY_NONE,
            stopbits=serial.STOPBITS_ONE,
            bytesize=serial.EIGHTBITS,
            timeout=0.1,
        )
        print(f"[HOST] Opened {SERIAL_PORT} at {BAUD_RATE} baud.")

    except Exception as e:
        print(f"[HOST] Could not open serial port: {e}")
        return

    # Start reader and heartbeat threads
    reader = SerialReader(ser)
    heartbeat = HeartbeatSender(ser, HEARTBEAT_INTERVAL)
    reader.start()
    heartbeat.start()

    print("[HOST] Ready. Type any characters to send to chip. Ctrl-C to quit.")

    try:
        while True:
            # Read full line from stdin (blocking)
            line = sys.stdin.readline()
            if not line:
                # EOF or no input, just continue
                continue
            # Send the raw bytes of what user typed (including newline)
            data = line.encode("utf-8", errors="ignore")
            ser.write(data)
            ser.flush()
            print(f"[HOST] Sent: {data!r}")

    except KeyboardInterrupt:
        print("\n[HOST] KeyboardInterrupt: closing.")
    finally:
        if ser.is_open:
            ser.close()
        print("[HOST] Serial port closed.")


if __name__ == "__main__":
    main()
