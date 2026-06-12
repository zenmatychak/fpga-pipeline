`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/01/2026 06:32:23 PM
// Design Name: 
// Module Name: pipeline3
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


module pipeline3 #(
    parameter WIDTH = 8)
(
    input clk,
    input rst,
    input [WIDTH-1:0] data_in,
    input valid_in,
    output [WIDTH-1:0] data_out,
    output valid_out
);

reg [WIDTH-1:0] stage1;
reg [WIDTH-1:0] stage2;
reg [WIDTH-1:0] stage3;
reg valid1;
reg valid2;
reg valid3;

always @(posedge clk) begin
    
    if (rst) begin
        stage1 <= 0;
        stage2 <= 0;
        stage3 <= 0;
        valid1 <= 0;
        valid2 <= 0;
        valid3 <= 0;
    end else begin
        stage1 <= data_in;
        stage2 <= stage1;
        stage3 <= stage2;
        valid1 <= valid_in;
        valid2 <= valid1;
        valid3 <= valid2;
    end
    
end

assign data_out = stage3;
assign valid_out = valid3;

endmodule
