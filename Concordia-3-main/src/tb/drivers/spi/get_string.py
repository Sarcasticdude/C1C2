import serial

uart = serial.Serial('/dev/ttyUSB0', 115200, timeout=2)

# Step 1: Send start sync byte
uart.write(b'S')

# Step 2: Wait for echo confirmation
echo = uart.read(1)
if echo != b'S':
    print(f"Sync failed. Received: {echo}")
    exit(1)

print("Handshake complete. Proceeding...")

# Step 3: Wait for OK signal
ok = uart.read(1)
if ok != b'K':
    print(f"Error: Expected 'K' but got {ok}")
    exit(1)

print("Flash operation done. Receiving data...")

# Step 4: Read 16 bytes
data = uart.read(16)
if len(data) < 16:
    print(f"Incomplete data received: {len(data)} bytes")
    exit(1)

with open("flash_output.bin", "wb") as f:
    f.write(data)

print("Done. Received data:", data.hex())
