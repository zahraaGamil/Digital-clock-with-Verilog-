Digital clock project

Overview
This project presents the design, simulation, and hardware implementation of a Digital Clock System written in Verilog HDL. The design divides a board's onboard clock down to a precise $1\text{ Hz}$ tick to track hours, minutes, and seconds. It supports two operational modes: Normal Mode (real-time counting) and Set Mode (manual manual adjustment of hours and minutes via dedicated pushbuttons).
Top-Level Architecture
The system follows a modular RTL design structure. The top module (top_clock) integrates two main functional blocks: the clock divider (clk_divider) and the main logic controller (counters).

Block Descriptions
1. Clock Divider Module (clk_divider)
Description: Generates a precise  1Hz clock enable tick (clk_1hz) from the high-frequency board oscillator input (clk_in).

Logic: Uses an internal counter that toggles or pulses the output signal once the defined counter threshold is reached, ensuring standard 1-second interval increments.
2. Counters & Control Logic Module (counters)
Description: Implements the core time tracking and state manipulation logic.

Logic:
Normal Mode (set_mode = 0): Cascaded counters increment seconds (0–59), minutes 0–59 and hours (0–23). Seconds roll over to increment minutes, and minutes roll over to increment hours.

Set Mode (set_mode = 1): Bypasses automatic 1-second increments for minutes and hours. Pressing min_button or hour_button directly increments the respective counter for manual time setting.

Reset (rst): Active synchronous reset clears all time registers back to 00:00:00.
Verification & Simulation
The design was verified using ModelSim with a dedicated testbench (tb_top_clock). Simulation waveforms confirm:
Accurate 1 HZ pulse generation.
Correct cascading overflow behavior 59s--->59min--->23h.
Glitch-free manual time modification during set_mode.
FPGA Synthesis & Resource Utilization
The RTL code was synthesized and fitted for the Gowin LittleBee GW1NR-9 FPGA (GW1NR-LV9QN88PC6/I5) using Gowin EDA.
Resource Utilization Summary
Target Device: GW1NR-LV9QN88PC6/I5
Logic Resource Utilization: 	 2%(	93(93 LUT, 0 ALU) / 8640)
LUTs (Look-Up Tables):  93 LUT
Registers / Flip-Flops (FFs): 50 / 6693	 (<1%)
I/O Pins Used: 22 Pins
Tools Used
HDL: Verilog
Simulation: ModelSim 
Synthesis & P&R: Gowin EDA
Target FPGA Family: Gowin LittleBee GW1NR-9
