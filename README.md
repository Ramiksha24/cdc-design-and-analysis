# Clock Domain Crossing (CDC): From Failure to Fix

> Demonstrating unsafe vs safe clock domain crossing and metastability mitigation using double-flop synchronization.

---

## Overview

This project explores **Clock Domain Crossing (CDC)** challenges in digital design and demonstrates both **incorrect (unsafe)** and **correct (safe)** approaches.

It includes:
- ❌ Unsafe CDC (direct signal crossing)
- ✅ Safe CDC (double flip-flop synchronizer)
- 📊 Waveform-based validation
- 🧠 RTL + schematic-level understanding

---

## Motivation

Modern digital systems rarely run on a single clock.

Different modules operate on **asynchronous clock domains**, and improper signal transfer leads to:
- Metastability ⚠️
- Data corruption
- Unpredictable silicon behavior

This project answers a simple but deadly question:

> *What actually goes wrong in CDC… and how do we fix it properly?*

---

## Tech Stack

- **Language:** Verilog HDL  
- **Tools:** Xilinx Vivado  
- **Simulation:** Testbench + waveform analysis  
- **Concepts:** CDC, Metastability, Synchronizers  

---

## Design Details

### Architecture

The design consists of:

- `clock_divider.v`  
  → Generates slower clock domain (clk_50) from fast clock (clk_200)

- `CDC_design.v`  
  → Demonstrates unsafe CDC (direct crossing)

- `good_cdc.v`  
  → Implements safe CDC using double flip-flop synchronizer

- `testbench/`  
  → Stimulates design and verifies behavior

---

### Key Concepts Used

- Clock Domain Crossing (CDC)
- Metastability
- Double Flip-Flop Synchronizer
- Asynchronous clock interaction

---

## ⚙️ Implementation

###  Unsafe CDC (Bad Design)

- Direct transfer of signal from fast clock domain → slow clock domain  
- No synchronization  
- Output becomes unstable and unreliable  

📉 Result: **Metastability risk**

---

### ✅ Safe CDC (Good Design)

- Two flip-flops in destination clock domain  
- First FF may go metastable  
- Second FF stabilizes output  

📈 Result: **Reliable and predictable behavior**

---

## 📊 Simulation Results

### 🔸 Unsafe CDC Waveform



![waveform](docs/cdc_bad.png)


- Output is inconsistent  
- Glitches observed  
- Timing violations possible  

---

### 🔸 Safe CDC Waveform


![waveform](docs/cdc_good.png)

- Stable output  
- No glitches  
- Proper synchronization achieved  


---

## How to Run

1. Open project in **Vivado**
2. Add RTL files from `/rtl`
3. Add testbench files
4. Run simulation
5. Observe waveform differences between:
   - Unsafe CDC
   - Safe CDC

---

## Challenges Faced

- Understanding real metastability behavior (not just theory)
- Debugging asynchronous signal issues
- Aligning simulation observations with hardware reality

---

## Future Improvements

- Implement **FIFO-based CDC**
- Add **handshake synchronization**
- Perform **Static Timing Analysis (STA) for CDC paths**
- Deploy on FPGA for real hardware validation

---

##  Documentation

Detailed explanation available in:

📄 `docs/STA_CDC_Technical_Presentation.pdf`

Includes:
- CDC theory
- STA considerations
- Design comparison
- Practical insights

---

## Contributing

Feel free to fork, improve, and experiment with advanced CDC techniques.

---

##  License

Open-source project (MIT License)

---

## Acknowledgements

- Digital Design fundamentals  
- FPGA documentation  
- Practical RTL debugging experience  

---
