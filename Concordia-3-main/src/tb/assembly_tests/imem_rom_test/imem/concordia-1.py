#!/usr/bin/env python3
"""
bootloader_program.py

A simple “heartbeat → request” host tool that handles only the bootloader upload.
Protocol:
  1) Host (this script) sends a heartbeat byte (0x55) periodically.
  2) FPGA/chip echoes that 0x55 back.
  3) Immediately after echoing 0x55, the chip sends one selector byte:
       • 0x00 → host should send bootloader image (boot2.hex).
       • any other value → ignore (application handling comes later).
  4) Host, upon seeing selector == 0x00, streams:
       a) a 2-byte little-endian length (always 1024 for the bootloader),
       b) exactly 1024 bytes of payload (parsed from boot2.hex, padded/truncated to 1024).
  5) The chip will accept and program those 1024 bytes.

This script never stops; it keeps sending heartbeats and listening for 0x55 echoes. 
"""

import serial
import threading
import time
import sys
import os
import re

# -----------------------------------------------------------------------------
# Configuration
# -----------------------------------------------------------------------------
SERIAL_PORT      = "/dev/ttyUSB1"    # Adjust to your actual serial port
BAUD_RATE        = 115200
HEARTBEAT_BYTE   = b'\x55'
HEARTBEAT_INTERVAL = 1.0             # seconds between heartbeats

BOOTLOADER_HEX   = "boot2.hex"       # Four bytes per line, plain hex (e.g. "0x1A2B3C4D")
BOOTLOADER_SIZE  = 1024              # Always send exactly 1 KB

# -----------------------------------------------------------------------------
# Parse a “four-bytes-per-line” hex file → raw bytes
# -----------------------------------------------------------------------------
def parse_simple_hex(filename):
    """
    Reads a text file where each non-blank line contains exactly four bytes in hex,
    optionally prefixed with '0x', e.g.:

      0x1A2B3C4D
      89ABCDEF
      01234567
      ...

    Returns a bytes object containing the concatenation of all those 4-byte words,
    in the order they appear. If any line does not match exactly eight hex digits,
    raises ValueError.
    """
    data = bytearray()
    pattern = re.compile(r'^(?:0x)?([0-9A-Fa-f]{8})$')

    with open(filename, 'r') as f:
        lineno = 0
        for raw in f:
            lineno += 1
            line = raw.strip()
            if not line:
                continue
            m = pattern.match(line)
            if not m:
                raise ValueError(
                    f"Line {lineno}: invalid format (expected 8 hex digits optionally prefixed with 0x): '{line}'"
                )
            hexstr = m.group(1)
            word_bytes = bytes.fromhex(hexstr)
            data.extend(word_bytes)

    return bytes(data)

# -----------------------------------------------------------------------------
# send_bootloader(): stream exactly 1024 bytes
# -----------------------------------------------------------------------------
def send_bootloader(ser):
    """
    1) parse BOOTLOADER_HEX → raw bytes
    2) pad or truncate to exactly 1024 bytes
    3) send 2-byte little-endian length (1024)
    4) send payload
    """
    if not os.path.isfile(BOOTLOADER_HEX):
        print(f"[ERROR] Bootloader file not found: {BOOTLOADER_HEX}")
        return

    try:
        raw = parse_simple_hex(BOOTLOADER_HEX)
    except ValueError as ve:
        print(f"[ERROR] Parsing '{BOOTLOADER_HEX}': {ve}")
        return

    # Pad or truncate to exactly BOOTLOADER_SIZE
    if len(raw) < BOOTLOADER_SIZE:
        raw = raw + bytes([0x00]) * (BOOTLOADER_SIZE - len(raw))
    elif len(raw) > BOOTLOADER_SIZE:
        print(f"[WARNING] '{BOOTLOADER_HEX}' is {len(raw)} bytes (> {BOOTLOADER_SIZE}). Truncating.")
        raw = raw[:BOOTLOADER_SIZE]

    length = len(raw)
    print(f"[HOST] Sending bootloader → {length} bytes")

    # 2-byte little-endian length
    ser.write(length.to_bytes(2, 'little'))
    ser.flush()

    # Send all payload bytes
    sent = 0
    while sent < length:
        chunk = raw[sent : sent + 256]
        ser.write(chunk)
        ser.flush()
        sent += len(chunk)
        print(f"[HOST]  Sent {sent}/{length} bytes", end="\r")
    print()
    print(f"[HOST] Bootloader transfer complete.")

# -----------------------------------------------------------------------------
# SerialReader thread: watches for incoming bytes, handles 0x55 echo → selector
# -----------------------------------------------------------------------------
class SerialReader(threading.Thread):
    def __init__(self, ser):
        super().__init__(daemon=True)
        self.ser = ser

    def run(self):
        while True:
            try:
                b = self.ser.read(1)
                if not b:
                    continue
                val = b[0]
                # Print all chip-side bytes
                if 32 <= val <= 126:
                    print(f"[CHIP] 0x{val:02X} ('{chr(val)}')")
                else:
                    print(f"[CHIP] 0x{val:02X}")

                # If we see 0x55 (heartbeat echo), read selector byte
                if b == HEARTBEAT_BYTE:
                    nxt = self.ser.read(1)
                    if not nxt:
                        continue
                    code = nxt[0]
                    if code == 0x00:
                        print("[HOST] Chip requests: BOOTLOADER")
                        send_bootloader(self.ser)
                    else:
                        print(f"[HOST] Chip sent selector 0x{code:02X} (not bootloader); ignoring.")
            except Exception as e:
                print(f"[HOST] Reader error: {e}")
                break

# -----------------------------------------------------------------------------
# HeartbeatSender thread: repeatedly sends 0x55 when idle
# -----------------------------------------------------------------------------
class HeartbeatSender(threading.Thread):
    def __init__(self, ser, interval=1.0):
        super().__init__(daemon=True)
        self.ser = ser
        self.interval = interval

    def run(self):
        while True:
            time.sleep(self.interval)
            try:
                self.ser.write(HEARTBEAT_BYTE)
                self.ser.flush()
                # Uncomment to log each heartbeat:
                # print("[HOST] → 0x55 (heartbeat)")
            except Exception:
                break

# -----------------------------------------------------------------------------
# Main loop: opens serial, starts threads, forwards stdin to chip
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

    # Start reader and heartbeat
    reader = SerialReader(ser)
    heartbeat = HeartbeatSender(ser, HEARTBEAT_INTERVAL)
    reader.start()
    heartbeat.start()

    print("[HOST] Ready. Type any text to send to chip. Ctrl-C to quit.")
    try:
        while True:
            line = sys.stdin.readline()
            if not line:
                continue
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
