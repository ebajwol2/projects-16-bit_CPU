/**
 * Control Unit
 * 
 * Decodes instructions and generates control signals
 * for the datapath
 */

module control_unit(
    input  [15:0] instruction,   // Current instruction
    output [3:0]  alu_op,        // ALU operation
    output        reg_write,     // Register write enable
    output        mem_write,     // Memory write enable
    output        mem_read,      // Memory read enable
    output        alu_src,       // ALU source (0=reg, 1=imm)
    output        reg_dst,       // Register destination (0=rd, 1=rt)
    output        mem_to_reg,    // Memory to register
    output        branch,        // Branch instruction
    output        jump,          // Jump instruction
    output        halt           // Halt instruction
);

    wire [3:0] opcode = instruction[15:12];
    wire [2:0] rs = instruction[11:9];
    wire [2:0] rt = instruction[8:6];
    wire [2:0] rd = instruction[5:3];
    wire [5:0] imm = instruction[5:0];
    
    // Instruction decoding
    assign alu_op = (opcode == 4'b0000 || opcode == 4'b0001) ? instruction[3:0] : 4'b0000;
    assign reg_write = (opcode == 4'b0000 || opcode == 4'b0001 || opcode == 4'b0010 || 
                        opcode == 4'b0011 || opcode == 4'b0100 || opcode == 4'b0101);
    assign mem_write = (opcode == 4'b0110);
    assign mem_read = (opcode == 4'b0111);
    assign alu_src = (opcode == 4'b0010 || opcode == 4'b0011 || opcode == 4'b0100);
    assign reg_dst = (opcode == 4'b0000 || opcode == 4'b0001);
    assign mem_to_reg = (opcode == 4'b0111);
    assign branch = (opcode == 4'b1000 || opcode == 4'b1001);
    assign jump = (opcode == 4'b1010);
    assign halt = (opcode == 4'b1111);
    
endmodule

