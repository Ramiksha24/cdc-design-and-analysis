Clock Domain Crossing (CDC)
From Failure to Fix | Metastability Analysis

Clock Domain Crossing (CDC) is a critical challenge in digital design. Improper handling can lead to metastability, resulting in unpredictable and unreliable system behavior.

This project demonstrates:

❌ Unsafe CDC (direct signal crossing)

✅ Safe CDC (double-flop synchronization)

📊 Waveform-based validation and analysis

Why This Matters

In real hardware systems:

Multiple clock domains operate asynchronously

Signals do not align automatically

Direct sampling leads to metastability and data corruption

This project shows how improper CDC design fails — and how proper synchronization fixes it.

📂 Repository Structure
cdc-design-and-analysis/
│
├── rtl/
│   ├── CDC_design.v
│   ├── clock_divider.v
│   ├── good_cdc.v
│
├── testbench/
│   └── (testbench files)
│
├── docs/
│   ├── bad_cdc.png
│   ├── good_cdc.png
│   ├── cdc_bad.png
│   ├── cdc_good.png
│   ├── schematic_bad_cdc.png
│   ├── STA_CDC_Technical_Presentation.pdf
│
└── .gitignore
Bad CDC — Unsynchronized Crossing
Problem

A signal from one clock domain is directly sampled in another domain without synchronization.

Consequences

Metastability

Glitches

Unpredictable output behavior

Waveform

✅ Good CDC — Double Flop Synchronizer
Solution

A two-stage flip-flop synchronizer is used to safely transfer signals across clock domains.

Why It Works

The first flip-flop may enter metastability

The second flip-flop allows time for resolution

Output becomes stable and reliable

Waveform

Key Insight

The first flip-flop absorbs metastability.
The second flip-flop protects the system.

Design Components

CDC_design.v → Top-level CDC implementation

clock_divider.v → Generates multiple clock domains

good_cdc.v → Double-flop synchronizer logic

Tools Used

Verilog (RTL Design)

Xilinx Vivado (Simulation & Analysis)

Learning Outcomes

Understanding metastability and CDC risks

Implementing safe synchronization techniques

Debugging using waveforms and timing behavior

Comparing incorrect vs correct hardware design

Takeaway

In hardware, signals don’t wait for permission — they cross domains recklessly.
Good design ensures they arrive safely.

👩‍💻 Author

Ramiksha C Shetty
Electronics & Communication Engineering
RTL Design | FPGA | VLSI Enthusiast
