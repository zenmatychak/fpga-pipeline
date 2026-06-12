`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/01/2026 03:05:36 PM
// Design Name: 
// Module Name: top_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module top_tb();
reg clk;
reg rst;

wire [7:0] out;
wire valid_out; 

top dut(
    .clk(clk),
    .rst(rst),
    .out(out),
    .valid_out(valid_out)
    );
   
always begin
    #5 clk = ~clk;
end

initial begin
    clk = 0;
    rst = 1;
    
    #20;
    rst = 0;
    
    #200;
    $finish;
end


endmodule
