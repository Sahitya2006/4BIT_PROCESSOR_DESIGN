# 4BIT_PROCESSOR_DESIGN
This project implements a simple 4‑bit processor using VHDL. The processor includes:  ALU (ADD, SUB, AND, OR)  Register File (R0, R1)  Control Unit (Instruction decoder)  Instruction Memory (hardcoded program)  Program Counter (PC)  Simulation is performed in ModelSim, with waveform visualization.

⚙️ Instruction Set
Opcode	Operation	Example
0000	Load immediate into R0	0000 0101 → R0 = 5
0001	Load immediate into R1	0001 0011 → R1 = 3
0010	ADD R0 + R1 → R0	0010 0000
0011	SUB R0 - R1 → R0	0011 0000
0100	AND R0 & R1 → R0	0100 0000
0101	OR R0	R1 → R0	

Expected Results
R0 = 5, R1 = 3 (load instructions)
R0 = 8 after ADD
R0 = 5 after SUB
R0 = 1 after AND
R0 = 7 after OR

Waveform shows:
Clock toggling
PC incrementing
Instruction fetch and execution
Result output reflecting ALU operations
