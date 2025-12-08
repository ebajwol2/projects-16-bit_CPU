/**
 * Program Counter (PC)
 * 
 * 16-bit program counter with increment and jump capabilities
 */

module pc(
    input         clk,
    input         rst,
    input         pc_enable,     // Enable PC update
    input         pc_jump,       // Jump signal
    input  [15:0] jump_addr,     // Jump address
    output [15:0] pc_out,        // Current PC value
    output [15:0] pc_next        // Next PC value (PC + 1)
);

    reg [15:0] counter;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            counter <= 16'd0;
        end else if (pc_enable) begin
            if (pc_jump) begin
                counter <= jump_addr;
            end else begin
                counter <= counter + 16'd1;
            end
        end
    end
    
    assign pc_out = counter;
    assign pc_next = counter + 16'd1;
    
endmodule

