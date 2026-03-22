import serial
import time
import numpy as np
import tensorflow as tf

# ====================================================================
# CONFIGURATION
# ====================================================================
SERIAL_PORT = 'COM11'   # Change if needed
BAUD_RATE   = 115200
NUM_TESTS   = 20        # Number of images to stream

print("Loading Real MNIST Test Data...")
_, (x_test, y_test) = tf.keras.datasets.mnist.load_data()

try:
    ser = serial.Serial(SERIAL_PORT, BAUD_RATE, timeout=30)
    time.sleep(2)
    ser.reset_input_buffer()
    print(f"[+] Connected to FPGA on {SERIAL_PORT}")
except Exception as e:
    print(f"[-] ERROR: Could not open {SERIAL_PORT}. Close Vitis Terminal!")
    exit()

print("[*] Waiting for 'READY' from FPGA...")
while True:
    line = ser.readline().decode('utf-8', errors='ignore').strip()
    if "READY" in line:
        print("[+] FPGA is READY!\n")
        break

# Select 20 random indices
np.random.seed(42) # For reproducible presentations
test_indices = np.random.choice(len(x_test), NUM_TESTS, replace=False)

print("="*90)
print(f"{'True':<5} | {'Pred':<5} | {'Mode Used':<16} | {'Conf':<6} | {'CPU Cyc':<10} | {'FPGA Cyc':<10} | {'Speedup':<8} | {'Status'}")
print("="*90)

correct_count = 0
speedups = []
int16_triggers = 0

for idx in test_indices:
    img = x_test[idx]
    label = y_test[idx]
    
    # 4-Byte Sync + 784 Pixels + 1 Label
    payload = bytes([0xAA, 0xBB, 0xCC, 0xDD]) + img.flatten().tobytes() + bytes([label])
    ser.write(payload)
    ser.flush()
    
    # Read Response
    try:
        while True:
            line = ser.readline().decode('utf-8', errors='ignore').strip()
            if line.startswith("RESULT:"):
                parts = line.replace("RESULT:", "").split(',')
                pred   = int(parts[0])
                mode   = parts[1]
                conf   = float(parts[2])
                sw_cyc = int(parts[3])
                hw_cyc = int(parts[4])
                
                status = "PASS" if pred == label else "FAIL"
                if pred == label: correct_count += 1
                if mode == "INT16_ADAPTIVE": int16_triggers += 1
                
                speedup = sw_cyc / hw_cyc if hw_cyc > 0 else 0
                speedups.append(speedup)
                
                print(f"{label:<5} | {pred:<5} | {mode:<16} | {conf:.2f} | {sw_cyc:<10} | {hw_cyc:<10} | {speedup:<6.1f}x  | {status}")
                break
    except Exception as e:
        pass

print("="*90)
print("FINAL HARDWARE BENCHMARK REPORT")
print("="*90)
print(f"Total Images Tested : {NUM_TESTS}")
print(f"Overall Accuracy    : {(correct_count/NUM_TESTS)*100:.1f}%")
print(f"Avg Speedup vs ARM  : {np.mean(speedups):.2f}x")
print(f"Adaptive Triggers   : {int16_triggers} times the FPGA caught low confidence and switched to INT16")
ser.close()