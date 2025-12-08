#!/usr/bin/env python3
"""
Simple Assembler for 16-bit CPU
Converts assembly code to machine code (hex format)
"""

import sys
import re

# Instruction opcodes
OPCODES = {
    'ADD': 0x0,
    'SUB': 0x0,
    'AND': 0x0,
    'OR':  0x0,
    'XOR': 0x0,
    'LDI': 0x2,  # Load immediate
    'ST':  0x6,  # Store
    'LD':  0x7,  # Load
    'BEQ': 0x8,  # Branch if equal
    'BNE': 0x8,  # Branch if not equal
    'BLT': 0x8,  # Branch if less than
    'JMP': 0xA,  # Jump
    'HALT': 0xF  # Halt
}

# ALU operation codes (for R-type instructions)
ALU_OPS = {
    'ADD': 0x0,
    'SUB': 0x1,
    'AND': 0x2,
    'OR':  0x3,
    'XOR': 0x4
}

def parse_instruction(line):
    """Parse a single instruction line"""
    line = line.strip()
    
    # Remove comments
    if ';' in line:
        line = line.split(';')[0].strip()
    
    if not line or line.startswith(';'):
        return None
    
    # Remove label if present
    if ':' in line:
        parts = line.split(':')
        label = parts[0].strip()
        line = parts[1].strip() if len(parts) > 1 else ''
        if not line:
            return None
    
    # Parse instruction
    parts = line.split()
    if not parts:
        return None
    
    mnemonic = parts[0].upper()
    args = parts[1:] if len(parts) > 1 else []
    
    # Parse arguments
    parsed_args = []
    for arg in args:
        arg = arg.replace(',', '').strip()
        if arg.startswith('R'):
            parsed_args.append(int(arg[1:]))
        elif arg.startswith('0x'):
            parsed_args.append(int(arg, 16))
        elif arg.isdigit() or (arg.startswith('-') and arg[1:].isdigit()):
            parsed_args.append(int(arg))
        else:
            # Label reference
            parsed_args.append(arg)
    
    return (mnemonic, parsed_args)

def assemble(asm_file, hex_file):
    """Assemble assembly file to hex file"""
    with open(asm_file, 'r') as f:
        lines = f.readlines()
    
    # First pass: collect labels
    labels = {}
    address = 0
    instructions = []
    
    for line in lines:
        inst = parse_instruction(line)
        if inst is None:
            # Check for label
            if ':' in line:
                label = line.split(':')[0].strip()
                labels[label] = address
            continue
        
        instructions.append((address, inst))
        address += 1
    
    # Second pass: generate machine code
    machine_code = []
    
    for addr, (mnemonic, args) in instructions:
        opcode = OPCODES.get(mnemonic, 0)
        instruction = opcode << 12
        
        if mnemonic in ['ADD', 'SUB', 'AND', 'OR', 'XOR']:
            # R-type: OPCODE(4) | RS(3) | RT(3) | RD(3) | ALU_OP(3)
            if len(args) >= 3:
                rs = args[0] & 0x7
                rt = args[1] & 0x7
                rd = args[2] & 0x7
                alu_op = ALU_OPS.get(mnemonic, 0)
                instruction = (opcode << 12) | (rs << 9) | (rt << 6) | (rd << 3) | alu_op
        
        elif mnemonic == 'LDI':
            # I-type: OPCODE(4) | RT(3) | IMM(9)
            if len(args) >= 2:
                rt = args[0] & 0x7
                imm = args[1] & 0x3F  # 6-bit immediate
                instruction = (opcode << 12) | (rt << 6) | imm
        
        elif mnemonic in ['ST', 'LD']:
            # Memory: OPCODE(4) | RS(3) | RT(3) | OFFSET(6)
            if len(args) >= 2:
                rt = args[0] & 0x7
                # Parse "offset(rs)" format
                mem_arg = args[1]
                if isinstance(mem_arg, str) and '(' in mem_arg:
                    offset_str, rs_str = mem_arg.split('(')
                    rs_str = rs_str.rstrip(')')
                    offset = int(offset_str) if offset_str else 0
                    rs = int(rs_str[1:]) if rs_str.startswith('R') else 0
                else:
                    rs = 0
                    offset = mem_arg if isinstance(mem_arg, int) else 0
                instruction = (opcode << 12) | (rs << 9) | (rt << 6) | (offset & 0x3F)
        
        elif mnemonic in ['BEQ', 'BNE', 'BLT']:
            # Branch: OPCODE(4) | RS(3) | RT(3) | OFFSET(6)
            if len(args) >= 3:
                label = args[0]
                rs = args[1] & 0x7
                rt = args[2] & 0x7
                # Calculate offset from label
                target_addr = labels.get(label, 0)
                offset = target_addr - (addr + 1)
                offset = offset & 0x3F  # 6-bit signed offset
                instruction = (opcode << 12) | (rs << 9) | (rt << 6) | offset
        
        elif mnemonic == 'JMP':
            # Jump: OPCODE(4) | ADDR(8)
            if len(args) >= 1:
                label = args[0]
                target_addr = labels.get(label, 0)
                instruction = (opcode << 12) | (target_addr & 0xFF)
        
        elif mnemonic == 'HALT':
            instruction = 0xF000
        
        machine_code.append(instruction)
    
    # Write hex file
    with open(hex_file, 'w') as f:
        for code in machine_code:
            f.write(f"{code:04X}\n")
    
    print(f"Assembled {len(machine_code)} instructions")
    print(f"Labels: {labels}")

if __name__ == '__main__':
    if len(sys.argv) < 3:
        print("Usage: python assemble.py <input.asm> <output.hex>")
        sys.exit(1)
    
    assemble(sys.argv[1], sys.argv[2])

