/**
 * 16-bit CPU - Main Module
 * 
 * Integrates all components: ALU, register file, PC, ROM, RAM, and control unit
 * Implements a simple 3-stage pipeline: Fetch, Decode, Execute
 */

module cpu(
    input  clk,
    input  rst,
    output [15:0] pc_value,
    output [15:0] instruction,
    output [15:0] alu_result,
    output        halted
);

    // Internal signals
    wire [15:0] pc_out, pc_next;
    wire [15:0] rom_data;
    wire [15:0] reg_data1, reg_data2;
    wire [15:0] alu_a, alu_b, alu_out;
    wire [15:0] mem_read_data;
    wire [15:0] write_back_data;
    wire [15:0] imm_extended;
    wire [2:0]  reg_write_addr;
    wire [3:0]  alu_op;
    wire        reg_write, mem_write, mem_read;
    wire        alu_src, reg_dst, mem_to_reg;
    wire        branch, jump, halt;
    wire        alu_zero, alu_neg;
    wire        pc_jump, pc_enable;
    wire [15:0] branch_addr;
    wire        branch_taken;
    
    // Instruction fields
    wire [3:0]  opcode = rom_data[15:12];
    wire [2:0]  rs = rom_data[11:9];
    wire [2:0]  rt = rom_data[8:6];
    wire [2:0]  rd = rom_data[5:3];
    wire [5:0]  imm = rom_data[5:0];
    wire [7:0]  jump_addr = rom_data[7:0];
    
    // Sign extend immediate
    assign imm_extended = {{10{imm[5]}}, imm};
    
    // Program Counter
    pc program_counter(
        .clk(clk),
        .rst(rst),
        .pc_enable(pc_enable),
        .pc_jump(pc_jump),
        .jump_addr(branch_addr),
        .pc_out(pc_out),
        .pc_next(pc_next)
    );
    
    assign pc_value = pc_out;
    assign instruction = rom_data;
    
    // Instruction Memory (ROM)
    rom instruction_memory(
        .addr(pc_out[7:0]),
        .data(rom_data)
    );
    
    // Control Unit
    control_unit ctrl(
        .instruction(rom_data),
        .alu_op(alu_op),
        .reg_write(reg_write),
        .mem_write(mem_write),
        .mem_read(mem_read),
        .alu_src(alu_src),
        .reg_dst(reg_dst),
        .mem_to_reg(mem_to_reg),
        .branch(branch),
        .jump(jump),
        .halt(halt)
    );
    
    // Register File
    regfile registers(
        .clk(clk),
        .rst(rst),
        .read_addr1(rs),
        .read_addr2(rt),
        .write_addr(reg_write_addr),
        .write_data(write_back_data),
        .write_enable(reg_write),
        .read_data1(reg_data1),
        .read_data2(reg_data2)
    );
    
    // ALU
    assign alu_a = reg_data1;
    assign alu_b = alu_src ? imm_extended : reg_data2;
    
    alu arithmetic_logic_unit(
        .a(alu_a),
        .b(alu_b),
        .op(alu_op),
        .out(alu_out),
        .zero(alu_zero),
        .neg(alu_neg)
    );
    
    assign alu_result = alu_out;
    
    // Data Memory (RAM)
    ram data_memory(
        .clk(clk),
        .addr(alu_out[7:0]),
        .write_data(reg_data2),
        .write_enable(mem_write),
        .read_data(mem_read_data)
    );
    
    // Write-back mux
    assign write_back_data = mem_to_reg ? mem_read_data : alu_out;
    
    // Register destination mux
    assign reg_write_addr = reg_dst ? rd : rt;
    
    // Branch logic
    assign branch_taken = branch && ((opcode == 4'b1000 && alu_zero) || 
                                      (opcode == 4'b1001 && !alu_zero));
    assign branch_addr = branch_taken ? (pc_next + imm_extended) : 
                         jump ? {8'd0, jump_addr} : pc_next;
    assign pc_jump = branch_taken || jump;
    assign pc_enable = ~halt;
    
    assign halted = halt;
    
endmodule

