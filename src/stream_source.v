`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/09/2026 09:31:06 PM
// Design Name: 
// Module Name: stream_source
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


module stream_source #(
    parameter WIDTH = 8
)(
    input clk,
    input rst,
    output [WIDTH-1:0] data_out,
    output valid_out
);

reg [WIDTH-1:0] counter;

always @(posedge clk) begin
    if (rst) begin
        counter <= 232;
    end else begin
        counter <= counter + 1;
    end
end

assign data_out = counter; 
// valid out will be low every 4th count because counter[1:0] == 2'b00
assign valid_out = (counter[1:0] != 2'b00);

endmodule
