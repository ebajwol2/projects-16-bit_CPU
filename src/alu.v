/**
 * 16-bit Arithmetic Logic Unit (ALU)
 * 
 * Performs arithmetic and logical operations on two 16-bit inputs.
 * Supports: ADD, SUB, AND, OR, XOR, NOT, SHL, SHR, LT, EQ
 */

module alu(
    input  [15:0] a,      // First operand
    input  [15:0] b,      // Second operand
    input  [3:0]  op,     // Operation code
    output [15:0] out,    // Result
    output        zero,   // Zero flag
    output        neg     // Negative flag
);

    reg [15:0] result;
    
    always @(*) begin
        case (op)
            4'b0000: result = a + b;           // ADD
            4'b0001: result = a - b;           // SUB
            4'b0010: result = a & b;           // AND
            4'b0011: result = a | b;           // OR
            4'b0100: result = a ^ b;           // XOR
            4'b0101: result = ~a;              // NOT
            4'b0110: result = a << 1;          // SHL (shift left)
            4'b0111: result = a >> 1;          // SHR (shift right)
            4'b1000: result = (a < b) ? 16'd1 : 16'd0;  // LT
            4'b1001: result = (a == b) ? 16'd1 : 16'd0;  // EQ
            default: result = 16'd0;
        endcase
    end
    
    assign out = result;
    assign zero = (result == 16'd0);
    assign neg = result[15];
    
endmodule

