`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/31/2026 06:40:02 PM
// Design Name: 
// Module Name: top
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
// top-level module wiring stream_source -> processing_stage -> pipeline3

module top(
    input clk,
    input rst,
    output [7:0] out,
    output valid_out
);

wire [7:0] source_data;
wire source_valid;

wire [7:0] processed_data;
wire processed_valid;

stream_source #(
    .WIDTH(8)
) source0 (
    .clk(clk),
    .rst(rst),
    .data_out(source_data),
    .valid_out(source_valid)
    );
    
  processing_stage #(
    .WIDTH(8),
    .ADD_VALUE(8'd10)
) process0 (
    .clk(clk),
    .rst(rst),
    .data_in(source_data),
    .valid_in(source_valid),
    .data_out(processed_data),
    .valid_out(processed_valid)
    );  
    

pipeline3 #(
    .WIDTH(8)
) pipe0 (
    .clk(clk),
    .rst(rst),
    .data_in(processed_data),
    .valid_in(processed_valid),
    .data_out(out),
    .valid_out(valid_out)
);

endmodule