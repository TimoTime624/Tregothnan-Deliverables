`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/14/2026 12:17:23 PM
// Design Name: 
// Module Name: Bin_Counter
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


module Bin_Counter # (
    parameter MAX_COUNT = 255,
    parameter WIDTH = 8
)(
    
    input rst, clk, cen,
    output [WIDTH-1:0] val
    );
    
    reg [WIDTH-1:0] counter;
    
    always @ (posedge(clk || rst)) begin
        if (rst == 1 || (cen == 1 && counter == MAX_COUNT)) begin
            counter <= 0;
        end
        else if (cen == 1) begin
            counter <= counter + 1'b1;
        end
    end
    
    assign val = counter;    
endmodule

