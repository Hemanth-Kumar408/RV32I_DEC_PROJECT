
# RISC-V Single Cycle Processor (RV32I)-Verilog Implementation on FPGA board
This project presents the hardware description (Verilog), testbenches, and simulation setup for a modular, single-cycle processor based on the RV32I RISC-V instruction set architecture.

## Project Structure

```
RV32I_DEC_PROJECT/
├── RV32I/            # RTL source files (decoder module)
├── TESTBENCH/             # Testbench files
├── sim_tb.v            # Simulation scripts / waveforms
├── DATAPATH/           # Diagrams  for referring the interference of all the units
└── README.md
```
FILES WITH DVP IS THE DIGITAL VAULT PIN WHICH IS THE EXTENSION OF MY PROJECT IN WHICH USING THE ABOVE RISC-V SINGLE CYCLE PROCESSOR WE PERFORM THE OPERATION OF THE DIGITAL VAULT PIN
```
RV32I_DEC_PROJECT/
├── DVP-RV32I/            # additional RTL source files to the above processor to obtain the intended operation on the board 
├── TESTBENCH_DVP/             # Testbench files
```

# Project highlights
• RTL Design: Complete Verilog implementation of a single-cycle RISC-V (RV32I) core
• Architecture: Modular datapath and control unit separation for easy scalability
• Verification: Cycle-accurate simulation and waveform debugging via Icarus Verilog & GTKWave
• Synthesis: RTL-to-gate-level hardware schematic generated in Xilinx Vivado
• Documentation: Comprehensive deck on microarchitecture, execution flow, and defence applications

# RV32I Instruction Decoder
A hardware instruction decoder for the **RV32I** base integer instruction set of RISC-V, written in [Verilog / SystemVerilog]. It takes a 32-bit instruction word and produces the fields and control signals needed by the rest of a processor datapath.

## Features

- Decodes all RV32I instruction formats: R, I, S, B, U, J
- Extracts `opcode`, `rd`, `rs1`, `rs2`, `funct3`, `funct7`
- Generates sign-extended immediates for each format
- Produces control signals (e.g., `reg_write`, `mem_read`, `mem_write`, `branch`, `alu_src`, `alu_op`) [adjust to match your design]
- Self-checking testbench with [N] test cases

## Supported Instructions

| Format | Instructions |
|--------|--------------|
| R-type | ADD, SUB, SLL, SLT, SLTU, XOR, SRL, SRA, OR, AND |
| I-type | ADDI, SLTI, SLTIU, XORI, ORI, ANDI, SLLI, SRLI, SRAI, LW, JALR |
| S-type | SW |
| B-type | BEQ, BNE, BLT, BGE, BLTU, BGEU |
| U-type | LUI, AUIPC |
| J-type | JAL |



## Instruction Formats

```
 31        25 24    20 19    15 14  12 11         7 6      0
+------------+--------+--------+------+------------+--------+
|   funct7   |  rs2   |  rs1   |funct3|     rd     | opcode |  R-type
+------------+--------+--------+------+------------+--------+
|        imm[11:0]    |  rs1   |funct3|     rd     | opcode |  I-type
+------------+--------+--------+------+------------+--------+
|  imm[11:5] |  rs2   |  rs1   |funct3|  imm[4:0]  | opcode |  S-type
+------------+--------+--------+------+------------+--------+
|imm[12|10:5]|  rs2   |  rs1   |funct3|imm[4:1|11]| opcode |  B-type
+------------+--------+--------+------+------------+--------+
|              imm[31:12]              |     rd     | opcode |  U-type
+------------+--------+--------+------+------------+--------+
|        imm[20|10:1|11|19:12]         |     rd     | opcode |  J-type
+------------+--------+--------+------+------------+--------+
```


# Tools used

Verilog HDL
Icarus Verilog - Simulation
GTKWave - Waveform visualization
Xilinx Vivado - RTL analysis, Schematic generation





