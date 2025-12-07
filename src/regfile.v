/**
 * Register File
 * 
 * 8 general-purpose 16-bit registers (R0-R7)
 * R0 is always zero (read-only)
 * R7 is used as stack pointer
 */

module regfile(
    input         clk,
    input         rst,
    input  [2:0]  read_addr1,    // First read address
    input  [2:0]  read_addr2,    // Second read address
    input  [2:0]  write_addr,    // Write address
    input  [15:0] write_data,    // Data to write
    input         write_enable,  // Write enable
    output [15:0] read_data1,    // First read data
    output [15:0] read_data2     // Second read data
);

    reg [15:0] registers [0:7];
    
    integer i;
    
    // Initialize registers
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < 8; i = i + 1) begin
                registers[i] <= 16'd0;
            end
        end else begin
            if (write_enable && write_addr != 3'd0) begin
                registers[write_addr] <= write_data;
            end
        end
    end
    
    // Read ports (asynchronous)
    assign read_data1 = (read_addr1 == 3'd0) ? 16'd0 : registers[read_addr1];
    assign read_data2 = (read_addr2 == 3'd0) ? 16'd0 : registers[read_addr2];
    
endmodule

