import serial

ser = serial.Serial('/dev/ttyACM0', 9600, parity=serial.PARITY_EVEN, timeout=1)

print("持续监听 ttyACM1，Ctrl+C 退出...")
try:
    while True:
        data = ser.read(256)
        if data:
            print(f"收到: {data.hex()}")
except KeyboardInterrupt:
    print("\n停止监听")

ser.close()