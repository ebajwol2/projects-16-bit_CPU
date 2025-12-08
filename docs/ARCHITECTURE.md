# CPU Architecture Documentation

## Overview

This is a custom 16-bit CPU designed from scratch, implementing a simple 3-stage pipeline architecture. The CPU is designed for educational purposes and demonstrates fundamental computer architecture concepts.

## Block Diagram

```
                    ┌─────────────┐
                    │     ROM     │ (Instruction Memory)
                    └──────┬──────┘
                           │
                    ┌──────▼──────┐
                    │  Program    │
                    │  Counter    │
                    └──────┬──────┘
                           │
                    ┌──────▼──────┐
                    │   Control   │
                    │    Unit     │
                    └──────┬──────┘
                           │
        ┌──────────────────┼──────────────────┐
        │                  │                  │
   ┌────▼────┐      ┌──────▼──────┐    ┌─────▼─────┐
   │Register │      │     ALU     │    │    RAM    │
   │  File   │◄─────┤             │───►│  (Data)   │
   └─────────┘      └─────────────┘    └───────────┘
```

## Components

### 1. Program Counter (PC)
- **Function**: Tracks the current instruction address
- **Size**: 16 bits
- **Features**: 
  - Increment by 1
  - Jump to absolute address
  - Branch with offset

### 2. Instruction Memory (ROM)
- **Size**: 256 words × 16 bits
- **Function**: Stores program instructions
- **Access**: Read-only, addressed by PC

### 3. Control Unit
- **Function**: Decodes instructions and generates control signals
- **Outputs**:
  - ALU operation code
  - Register write enable
  - Memory read/write enables
  - Multiplexer select signals
  - Branch/jump signals

### 4. Register File
- **Size**: 8 registers × 16 bits
- **Registers**:
  - R0: Hardwired to zero
  - R1-R6: General purpose
  - R7: Stack pointer (convention)
- **Ports**: 2 read ports, 1 write port

### 5. Arithmetic Logic Unit (ALU)
- **Operations**:
  - Arithmetic: ADD, SUB
  - Logical: AND, OR, XOR, NOT
  - Shift: SHL, SHR
  - Comparison: LT, EQ
- **Flags**: Zero flag, Negative flag

### 6. Data Memory (RAM)
- **Size**: 256 words × 16 bits
- **Function**: Stores data and variables
- **Access**: Read/write, addressed by ALU result

## Datapath

### Instruction Fetch Stage
1. PC provides address to ROM
2. ROM returns instruction
3. PC increments (or jumps)

### Instruction Decode Stage
1. Control unit decodes instruction
2. Register file reads source operands
3. Immediate values are sign-extended

### Execute Stage
1. ALU performs operation
2. Memory access (if needed)
3. Write-back to register file

## Pipeline

The CPU implements a simple 3-stage pipeline:

1. **Fetch**: Read instruction from ROM
2. **Decode**: Decode instruction and read registers
3. **Execute**: Execute operation, access memory, write back

Note: This implementation is simplified and may have pipeline hazards in complex programs.

## Control Signals

| Signal | Function |
|--------|----------|
| `alu_op` | ALU operation code |
| `reg_write` | Enable register write |
| `mem_write` | Enable memory write |
| `mem_read` | Enable memory read |
| `alu_src` | ALU source (0=reg, 1=imm) |
| `reg_dst` | Register destination select |
| `mem_to_reg` | Write-back source (0=ALU, 1=mem) |
| `branch` | Branch instruction |
| `jump` | Jump instruction |
| `halt` | Halt execution |

## Timing

- **Clock**: Single-phase clock
- **Cycle Time**: Determined by critical path (typically memory access)
- **Throughput**: 1 instruction per cycle (ideal case)

## Memory Hierarchy

```
┌─────────────────┐
│   ROM (256×16)  │  Instruction Memory
└─────────────────┘
         │
    ┌────▼────┐
    │   CPU   │
    └────┬────┘
         │
┌────────▼────────┐
│   RAM (256×16)  │  Data Memory
└─────────────────┘
```

## Design Decisions

1. **16-bit architecture**: Balance between complexity and functionality
2. **8 registers**: Sufficient for most programs, keeps design simple
3. **256-word memory**: Adequate for educational programs
4. **RISC-like ISA**: Simple, regular instruction format
5. **Separate instruction/data memory**: Harvard architecture for simplicity

## Limitations

- No interrupt handling
- No cache
- Simple pipeline (may have hazards)
- Limited addressing modes
- No floating-point support

## Future Enhancements

- Interrupt controller
- Cache memory
- More sophisticated pipeline with hazard detection
- Additional addressing modes
- Floating-point unit
- I/O peripherals

