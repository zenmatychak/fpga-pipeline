`timescale 1ns / 1ps


module processing_stage #(
    parameter WIDTH = 8,
    parameter [WIDTH-1:0] ADD_VALUE = 8'd10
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
    wire [WIDTH:0] sum_ext;
    wire overflow;
    
    //add them and concatenate a leading 0: 0_value
    assign sum_ext = {1'b0,data_in} + {1'b0,ADD_VALUE};
    //if the extra top bit turns to a 1, the addition overflowed
    assign overflow = sum_ext[WIDTH];
    
    always @(posedge clk) begin
        if(rst) begin
            data_reg <= 0;
            valid_reg <= 0;
        end else begin
            if(overflow) begin
                data_reg <= {WIDTH{1'b1}};
            end else begin
                data_reg <= sum_ext[WIDTH-1:0];
            end
            valid_reg <= valid_in;
        end
    end
    
    assign data_out = data_reg;
    assign valid_out = valid_reg;
    
endmodule
