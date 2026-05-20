`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/24/2026 11:23:42 AM
// Design Name: 
// Module Name: Clk_Divider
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


module Clk_Divider(
    input clk,
    output reg [2:0] counter
);
    reg [23:0] clk_div;
    always @ (posedge(clk)) begin
    if (clk_div == 7000) begin
        clk_div = 0;
        counter = counter + 1;
    end
        else clk_div = clk_div + 1;
   end
endmodule