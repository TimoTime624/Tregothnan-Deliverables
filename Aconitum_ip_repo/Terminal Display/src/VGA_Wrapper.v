`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/14/2026 12:21:25 PM
// Design Name: 
// Module Name: VGA_Wrapper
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


module VGA_Wrapper(
    input pix_clkIn, pix5_clkIn, rst, lockedIn,
    output pix_clk, pix5_clk,
    output locked,
    output hsync, vsync, vde,
    output [10:0] x_pix, y_pix
);
    
    
    VGA_Controller sync(
        .pix_clk(pix_clkIn),
        .rst(rst),
        .hsync(hsync),
        .vsync(vsync),
        .vde(vde),
        .x_pix(x_pix),
        .y_pix(y_pix)
    );
    
    assign pix_clk = pix_clkIn;
    assign pix5_clk = pix5_clkIn;
    assign locked = lockedIn;
    
endmodule
