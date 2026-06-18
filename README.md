# 8-Bit Arithmetic Logic Unit (ALU)

## Overview

This project implements an 8-bit Arithmetic Logic Unit (ALU) in SystemVerilog. The ALU performs arithmetic, logical, shift, rotate, and comparison operations based on a 4-bit control signal.

The design is purely combinational and was verified through simulation using Icarus Verilog and EDA Playground.

## Features

- Addition
- Subtraction
- Multiplication
- Division
- Logical Shift Left
- Logical Shift Right
- Rotate Left
- Rotate Right
- Bitwise AND
- Bitwise OR
- Bitwise XOR
- Bitwise NOR
- Bitwise NAND
- Bitwise XNOR
- Greater-Than Comparison
- Equality Comparison
- Carry Flag Generation

## Inputs

| Signal | Width | Description |
|----------|----------|----------|
| A | 8-bit | Operand A |
| B | 8-bit | Operand B |
| ALU_Sel | 4-bit | Operation Select |

## Outputs

| Signal | Width | Description |
|----------|----------|----------|
| ALU_Out | 8-bit | ALU Result |
| CarryOut | 1-bit | Carry Flag |

## Design Approach

The ALU is implemented using a combinational `always @(*)` block and a `case` statement for operation selection.

A temporary 9-bit wire is used during addition to detect carry generation beyond the 8-bit output width.

The design introduces several concepts commonly found in processor datapaths, including arithmetic operations, logical operations, shifting, rotation, comparison logic, and status flag generation.

## Supported Operations

| ALU_Sel | Operation |
|----------|----------|
| 0000 | Addition |
| 0001 | Subtraction |
| 0010 | Multiplication |
| 0011 | Division |
| 0100 | Logical Shift Left |
| 0101 | Logical Shift Right |
| 0110 | Rotate Left |
| 0111 | Rotate Right |
| 1000 | Bitwise AND |
| 1001 | Bitwise OR |
| 1010 | Bitwise XOR |
| 1011 | Bitwise NOR |
| 1100 | Bitwise NAND |
| 1101 | Bitwise XNOR |
| 1110 | Greater-Than Comparison |
| 1111 | Equality Comparison |

## Verification

The ALU was verified using a dedicated SystemVerilog testbench.

### Test Procedure

1. Initialize operands:
   - A = 10
   - B = 2

2. Iterate through all 16 operation codes.

3. Observe outputs using EPWave waveform analysis.

4. Verify carry generation separately using:
   - A = 246 (0xF6)
   - B = 10 (0x0A)

Expected result:

| Result | CarryOut |
|----------|----------|
| 00000000 | 1 |

The observed simulation results matched the expected behavior for all tested operations.

## Sample Results

Operation:Result 

 ADD: 12 
 SUB: 8 
 MUL: 20 
 DIV: 5 
 SHL: 20 
 SHR: 5 
 AND: 2 
 OR: 10 
 XOR: 8 
 A > B: 1 
 A == B: 0 

## Limitations

Current implementation uses fixed 8-bit operands.

Known limitations:

- No overflow flag
- No zero flag
- No negative flag
- Multiplication results larger than 8 bits are truncated
- Division-by-zero handling is not implemented



## Tools Used

- SystemVerilog
- Icarus Verilog
- EDA Playground
- EPWave

## Project Status

Completed and verified through simulation.
