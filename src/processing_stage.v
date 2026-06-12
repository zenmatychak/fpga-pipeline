`timescale 1ns / 1ps


module processing_stage #(
    parameter WIDTH = 8,
    parameter ADD_VALUE = 8'd10
)(
    input clk,
    input rst,
    input [WIDTH-1:0] data_in,
    input valid_in,
    output [WIDTH-1:0] data_out,
    output valid_out
    );
    
    reg [WIDTH-1:0] data_reg;
    reg valid_reg;
    
    always @(posedge clk) begin
        if(rst) begin
            data_reg <= 0;
            valid_reg <= 0;
        end else begin
            data_reg <= data_in + ADD_VALUE;
            valid_reg <= valid_in;
        end
    end
    
    assign data_out = data_reg;
    assign valid_out = valid_reg;
    
endmodule
