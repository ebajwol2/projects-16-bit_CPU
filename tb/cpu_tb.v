/**
 * CPU Testbench
 * 
 * Tests the CPU by running a program and monitoring execution
 */

`timescale 1ns/1ps

module cpu_tb;

    reg clk;
    reg rst;
    wire [15:0] pc_value;
    wire [15:0] instruction;
    wire [15:0] alu_result;
    wire halted;
    
    // Instantiate CPU
    cpu dut(
        .clk(clk),
        .rst(rst),
        .pc_value(pc_value),
        .instruction(instruction),
        .alu_result(alu_result),
        .halted(halted)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 100MHz clock
    end
    
    // Test sequence
    initial begin
        $dumpfile("cpu_tb.vcd");
        $dumpvars(0, cpu_tb);
        
        // Reset
        rst = 1;
        #20;
        rst = 0;
        
        $display("=== CPU Test Started ===");
        $display("Time\tPC\tInstruction\tALU Result\tHalted");
        $display("---------------------------------------------------");
        
        // Run until halt or timeout
        #10000;
        
        if (halted) begin
            $display("\n=== CPU Halted Successfully ===");
        end else begin
            $display("\n=== Test Timeout ===");
        end
        
        $finish;
    end
    
    // Monitor execution
    always @(posedge clk) begin
        if (!rst && !halted) begin
            $display("%0t\t%h\t%h\t\t%h\t\t%b", 
                     $time, pc_value, instruction, alu_result, halted);
        end
    end
    
endmodule

