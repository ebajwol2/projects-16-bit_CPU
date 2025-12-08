# Instruction Set Architecture (ISA)

## Overview

This 16-bit CPU implements a RISC-like instruction set with 16-bit instructions. The instruction format supports both register-to-register (R-type) and immediate (I-type) operations.

## Instruction Format

### R-Type Instructions (Arithmetic/Logic)
```
[15:12] Opcode (4 bits)
[11:9]  Source register 1 (RS) - 3 bits
[8:6]   Source register 2 (RT) - 3 bits
[5:3]   Destination register (RD) - 3 bits
[2:0]   ALU operation code - 3 bits
```

### I-Type Instructions (Immediate)
```
[15:12] Opcode (4 bits)
[11:9]  Source register (RS) - 3 bits
[8:6]   Destination register (RT) - 3 bits
[5:0]   Immediate value - 6 bits (sign-extended)
```

### Memory Instructions
```
[15:12] Opcode (4 bits)
[11:9]  Base register (RS) - 3 bits
[8:6]   Data register (RT) - 3 bits
[5:0]   Offset - 6 bits
```

### Branch/Jump Instructions
```
[15:12] Opcode (4 bits)
[11:9]  Source register 1 (RS) - 3 bits
[8:6]   Source register 2 (RT) - 3 bits
[5:0]   Branch offset or jump address - 6 bits
```

## Instruction Set

### Arithmetic Operations (Opcode: 0x0)

| Instruction | Format | Description |
|------------|--------|-------------|
| ADD | `ADD RD, RS, RT` | RD = RS + RT |
| SUB | `SUB RD, RS, RT` | RD = RS - RT |
| AND | `AND RD, RS, RT` | RD = RS & RT |
| OR  | `OR RD, RS, RT`  | RD = RS \| RT |
| XOR | `XOR RD, RS, RT` | RD = RS ^ RT |

### Immediate Operations (Opcode: 0x2)

| Instruction | Format | Description |
|------------|--------|-------------|
| LDI | `LDI RT, IMM` | RT = sign_extend(IMM) |

### Memory Operations

| Instruction | Format | Description | Opcode |
|------------|--------|-------------|--------|
| ST | `ST RT, OFFSET(RS)` | MEM[RS + OFFSET] = RT | 0x6 |
| LD | `LD RT, OFFSET(RS)` | RT = MEM[RS + OFFSET] | 0x7 |

### Control Flow

| Instruction | Format | Description | Opcode |
|------------|--------|-------------|--------|
| BEQ | `BEQ LABEL, RS, RT` | Branch if RS == RT | 0x8 |
| BNE | `BNE LABEL, RS, RT` | Branch if RS != RT | 0x8 |
| BLT | `BLT LABEL, RS, RT` | Branch if RS < RT | 0x8 |
| JMP | `JMP LABEL` | Jump to address | 0xA |
| HALT | `HALT` | Stop execution | 0xF |

## Registers

- **R0**: Always zero (read-only)
- **R1-R6**: General-purpose registers
- **R7**: Stack pointer (convention)

## Memory Map

- **0x0000 - 0x00FF**: RAM (256 words)
- **0x0000 - 0x00FF**: ROM (256 instructions)

## Addressing Modes

1. **Register Direct**: Operands are in registers
2. **Immediate**: Operand is embedded in instruction
3. **Base + Offset**: Memory address = base register + offset

## Example Programs

### Simple Addition
```assembly
LDI R1, 5      ; Load 5 into R1
LDI R2, 3      ; Load 3 into R2
ADD R3, R1, R2 ; R3 = R1 + R2 = 8
HALT
```

### Loop
```assembly
LDI R1, 0      ; Counter = 0
LOOP:
ADD R1, R1, 1  ; Increment counter
LDI R2, 10
SUB R0, R1, R2 ; Check if counter < 10
BLT LOOP, R0, 0 ; Branch if less than
HALT
```

