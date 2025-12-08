/**
 * Read-Only Memory (ROM)
 * 
 * Instruction memory containing the program to execute
 * 16-bit wide, 256 words deep
 */

module rom(
    input  [7:0]  addr,      // Address (8 bits = 256 instructions)
    output [15:0] data       // Instruction data
);

    reg [15:0] memory [0:255];
    
    // Initialize ROM with program
    initial begin
        // Default: NOP instructions
        for (integer i = 0; i < 256; i = i + 1) begin
            memory[i] = 16'h0000;  // NOP
        end
        
        // Load program from file if available
        $readmemh("programs/program.hex", memory);
    end
    
    assign data = memory[addr];
    
endmodule

