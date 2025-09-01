import serial
import time

serial_port = "/dev/ttyUSB1"
baud_rate = 115200

def read_flash_and_data():
    try:
        ser = serial.Serial(
            port=serial_port,
            baudrate=baud_rate,
            parity=serial.PARITY_NONE,
            stopbits=serial.STOPBITS_ONE,
            bytesize=serial.EIGHTBITS,
            timeout=3
        )
        print(f"Opened {serial_port} at {baud_rate} baud.")

        # Step 1: Send handshake byte
        handshake = 0x55
        ser.write(bytes([handshake]))
        print(f"Sent handshake: 0x{handshake:02X}")

        # Step 2: Wait for echo
        echoed = ser.read(1)
        if not echoed or echoed[0] != handshake:
            print(f"Handshake failed. Received: {echoed.hex() if echoed else 'None'}")
            return
        print("Handshake successful ✓")

        # Step 3: Read Manufacturer ID
        id_byte = ser.read(1)
        if not id_byte or len(id_byte) != 1:
            print("Failed to read Manufacturer ID")
            return
        print(f"Flash Manufacturer ID: 0x{id_byte[0]:02X}")

        # Step 4: Read 16 bytes sent from flash
        flash_data = ser.read(16)
        if len(flash_data) != 16:
            print(f"Expected 16 bytes, received {len(flash_data)}")
            return

        print("Flash Data (16 bytes):")
        print(" ".join(f"{b:02X}" for b in flash_data))

    except Exception as e:
        print(f"Error: {e}")
    finally:
        if 'ser' in locals() and ser.is_open:
            ser.close()
            print("Closed serial port.")

if __name__ == '__main__':
    read_flash_and_data()
