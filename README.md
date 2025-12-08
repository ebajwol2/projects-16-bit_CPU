# 16-bit CPU — Custom HDL Processor

A complete 16-bit CPU implementation from scratch, designed and implemented in Verilog HDL. This project demonstrates fundamental computer architecture concepts including instruction set design, datapath implementation, and control unit logic.

## Overview

This project implements a fully functional 16-bit CPU with:
- Custom instruction set architecture (ISA)
- Arithmetic Logic Unit (ALU) with 10 operations
- 8-register register file
- Separate instruction (ROM) and data (RAM) memory
- Program counter with branch/jump support
- Control unit for instruction decoding
- Testbench with Tetris-like game simulation

The CPU successfully executes programs including a simple Tetris-like game that demonstrates falling blocks, scoring, and game state management.

## Project Structure

```
projects-16-bit_CPU/
├── src/              # Verilog source files
│   ├── alu.v         # Arithmetic Logic Unit
│   ├── regfile.v     # Register file
│   ├── pc.v          # Program Counter
│   ├── rom.v         # Instruction memory
│   ├── ram.v         # Data memory
│   ├── control_unit.v # Control unit
│   └── cpu.v         # Main CPU module
├── tb/               # Testbenches
│   └── cpu_tb.v      # CPU testbench
├── programs/         # Assembly programs
│   ├── tetris.asm    # Tetris-like game
│   └── program.hex   # Compiled program
├── scripts/          # Build scripts
│   └── assemble.py   # Simple assembler
├── docs/             # Documentation
│   ├── ISA.md        # Instruction set reference
│   └── ARCHITECTURE.md # Architecture details
└── Makefile          # Build automation
```

## Architecture Components

### Arithmetic Logic Unit (ALU)
Supports 10 operations:
- **Arithmetic**: ADD, SUB
- **Logical**: AND, OR, XOR, NOT
- **Shift**: SHL (shift left), SHR (shift right)
- **Comparison**: LT (less than), EQ (equal)

### Register File
- 8 general-purpose 16-bit registers (R0-R7)
- R0 is hardwired to zero (read-only)
- R7 is conventionally used as stack pointer
- 2 read ports, 1 write port

### Memory
- **ROM**: 256 words × 16 bits (instruction memory)
- **RAM**: 256 words × 16 bits (data memory)
- Harvard architecture (separate instruction/data memory)

### Control Unit
Decodes instructions and generates control signals for:
- ALU operation selection
- Register file read/write
- Memory access
- Branch and jump control

## Instruction Set

The CPU implements a RISC-like instruction set with the following instruction types:

- **R-type**: Arithmetic/logical operations (ADD, SUB, AND, OR, XOR)
- **I-type**: Immediate operations (LDI - load immediate)
- **Memory**: Load (LD) and Store (ST)
- **Control Flow**: Branch (BEQ, BNE, BLT) and Jump (JMP)
- **System**: HALT

See [docs/ISA.md](docs/ISA.md) for complete instruction set reference.

## Getting Started

### Prerequisites

- Icarus Verilog (iverilog) for simulation
- Python 3 for assembler
- Make (optional, for build automation)

### Building and Running

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd projects-16-bit_CPU
   ```

2. **Assemble the program** (optional, pre-assembled hex file included)
   ```bash
   python3 scripts/assemble.py programs/tetris.asm programs/program.hex
   ```

3. **Compile and simulate**
   ```bash
   make all
   ```
   Or manually:
   ```bash
   iverilog -o cpu_tb.vvp src/*.v tb/cpu_tb.v
   vvp cpu_tb.vvp
   ```

4. **View waveform** (optional)
   ```bash
   make view
   # or
   gtkwave cpu_tb.vcd
   ```

## Example Program

The included Tetris-like program demonstrates:
- Game state management
- Block falling mechanics
- Score tracking
- Frame-based timing
- Conditional branching
- Memory operations

```assembly
; Initialize game state
LDI R1, 5          ; Start X position at 5
LDI R2, 0          ; Start Y position at 0
LDI R4, 0          ; Score = 0
LDI R5, 0          ; Game state = running

MAIN_LOOP:
    ; Update frame counter
    ADD R6, R6, 1
    
    ; Move block down every 10 frames
    ; ... (see programs/tetris.asm for full code)
```

## Testing

The CPU is tested using a comprehensive testbench that:
- Monitors instruction execution
- Tracks program counter
- Verifies ALU operations
- Tests memory access
- Validates control flow

Run tests with:
```bash
make sim
```

## Documentation

- **[ISA.md](docs/ISA.md)**: Complete instruction set architecture reference
- **[ARCHITECTURE.md](docs/ARCHITECTURE.md)**: Detailed architecture documentation

## Design Highlights

1. **Clean Architecture**: Modular design with separate components for each major function
2. **Educational Focus**: Well-documented code suitable for learning computer architecture
3. **Functional Verification**: Successfully runs real programs (Tetris simulation)
4. **Extensible Design**: Easy to add new instructions or features

## Technical Details

- **Word Size**: 16 bits
- **Address Space**: 256 words for both instruction and data memory
- **Register Count**: 8 registers
- **Instruction Format**: Variable (R-type, I-type, memory, control)
- **Pipeline**: Simple 3-stage (Fetch, Decode, Execute)

## Tools Used

- **HDL**: Verilog
- **Simulator**: Icarus Verilog (iverilog)
- **Waveform Viewer**: GTKWave (optional)
- **Assembler**: Custom Python script

## Future Enhancements

Potential improvements:
- Interrupt handling
- Cache memory
- Advanced pipeline with hazard detection
- Additional addressing modes
- Floating-point unit
- I/O peripherals

## License

This project is for educational and portfolio purposes.

## Author

Designed and implemented as part of computer architecture coursework, inspired by the Nand2Tetris project.

---

**Note**: This CPU is designed for educational purposes and demonstrates fundamental computer architecture concepts. It is not optimized for production use.
