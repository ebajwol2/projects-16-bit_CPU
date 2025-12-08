/**
 * Random Access Memory (RAM)
 * 
 * Data memory for storing variables and stack
 * 16-bit wide, 256 words deep
 */

module ram(
    input         clk,
    input  [7:0]  addr,          // Address
    input  [15:0] write_data,    // Data to write
    input         write_enable,  // Write enable
    output [15:0] read_data      // Read data
);

    reg [15:0] memory [0:255];
    
    integer i;
    
    // Initialize RAM to zero
    initial begin
        for (i = 0; i < 256; i = i + 1) begin
            memory[i] = 16'd0;
        end
    end
    
    // Write operation
    always @(posedge clk) begin
        if (write_enable) begin
            memory[addr] <= write_data;
        end
    end
    
    // Read operation (asynchronous)
    assign read_data = memory[addr];
    
endmodule

