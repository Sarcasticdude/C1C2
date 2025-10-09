import serial
import time

# Serial port configuration
serial_port = "/dev/ttyUSB1"  # Update this to match your device
baud_rate = 115200
parity = serial.PARITY_NONE
stopbits = serial.STOPBITS_ONE

def save_flash_data(data):
    """Save received 16-byte flash data to flash_result.hex"""
    with open("flash_result.hex", "w") as f:
        for b in data:
            f.write(f"0x{b:02X}\n")
    print("Flash data written to flash_result.hex")

def communicate_with_target():
    try:
        # Open serial port
        ser = serial.Serial(
            port=serial_port,
            baudrate=baud_rate,
            parity=parity,
            stopbits=stopbits,
            bytesize=serial.EIGHTBITS,
            timeout=5  # Increased timeout for reliability
        )
        print(f"Opened serial port: {serial_port}")

        # Optional delay to allow board to boot/reset
        time.sleep(0.5)

        # Step 1: Send sync byte
        sync_byte = 0x55
        ser.write(bytes([sync_byte]))
        print(f"Sent sync byte: 0x{sync_byte:02X}")

        # Step 2: Wait for echo
        echoed = ser.read(2)
        if len(echoed) != 1 or echoed[0] != sync_byte:
            print(f"Sync echo failed. Received: {echoed.hex() if echoed else 'nothing'}")
            return
        print(f"Received echo byte: 0x{echoed[0]:02X} ✓")

        # Step 3: Wait for 'K' response
        ok = ser.read(1)
        if len(ok) != 1 or ok[0] != ord('K'):
            print(f"Did not receive OK ('K') marker. Got: {ok.hex() if ok else 'nothing'}")
            return
        print("Received OK marker ✓")

        # Step 4: Receive 16 bytes of flash data
        flash_data = ser.read(16)
        if len(flash_data) != 16:
            print(f"Error: Expected 16 bytes, got {len(flash_data)}")
            return

        print("Received 16-byte flash data:")
        for i, b in enumerate(flash_data):
            print(f"  Byte {i:02}: 0x{b:02X}")

        save_flash_data(flash_data)

    except Exception as e:
        print(f"Error: {e}")

    finally:
        if 'ser' in locals() and ser.is_open:
            ser.close()
            print("Closed serial port.")

if __name__ == '__main__':
    communicate_with_target()
