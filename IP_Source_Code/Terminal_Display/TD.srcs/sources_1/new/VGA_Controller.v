`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/14/2026 12:09:24 PM
// Design Name: 
// Module Name: VGA_Controller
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


module VGA_Controller(
    input pix_clk, rst,
    output hsync, vsync, vde,
    output [10:0] x_pix,
    output [10:0] y_pix
    );
    
    wire horiz_en;
    wire vert_en;
    wire [10:0] x_pix_640;
    wire [10:0] y_pix_480;
    
    Bin_Counter #(
        .MAX_COUNT(800),
        .WIDTH(10)
    )
    horiz_Cntr_640(
        .rst(rst),
        .clk(pix_clk),
        .cen(horiz_en),
        .val(x_pix_640)
    );
    
    Bin_Counter #(
        .MAX_COUNT(525),
        .WIDTH(10)
    )
    vert_Cntr_480(
        .rst(rst),
        .clk(pix_clk),
        .cen(vert_en),
        .val(y_pix_480)
    );
    
    assign horiz_en = 1'b1;
    assign vert_en = (x_pix_640 == 799);
    
    assign vde = (x_pix_640 < 640 ) && (y_pix_480 < 480) ? 1'b1 : 1'b0;
    assign hsync = (x_pix_640 >= 704 && x_pix_640 < 800) ? 1'b1 : 1'b0;
    assign vsync = (y_pix_480 >= 523 && y_pix_480 < 525) ? 1'b1 : 1'b0;
    
    assign x_pix = (rst == 1) ? 1'b0 : x_pix_640;
    assign y_pix = (rst == 1) ? 1'b0 : y_pix_480;
    
endmodule
