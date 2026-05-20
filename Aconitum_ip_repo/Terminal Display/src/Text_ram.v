`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/23/2026 07:14:25 PM
// Design Name: 
// Module Name: Text_ram
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: Text_ram is used to both store characters coming in from AXI and display Characters to the screen.
// It does this through a dual-port setup. Port A is to handle writing from the AXI to the Text ram. Port B is used to read (display) a character from the text ram.
// Text_ram can do this by taking in 4 inputs + a clk signal. The "write_enable" is a 1 when we actively want to store a new character to the ram, this ensures
// we are not constitently overwriting characters. When "write_enable" is 1 we set the 8 bits stored in ram at the inputted address (addr_w) equal to the inputted 8 bits (din_w).
// While Text_ram requires a write enable to write to the ram, it is constitently being read from, without the need for a read enable. to do this, every clk cycle dout_r, which
// represent the character we currently are trying to display, is set to the 8 bits at the address (addr_r) that we are currently reading.
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module Text_ram(

    input axi_clk, pix_clk,
    
    //Port A: Write
    input write_en,
    input [10:0] addr_w, // address_write
    input [7:0] din_w, // displayIn_write
    
    //Port B: Read
    input [10:0] addr_r, // address_read
    output reg [7:0] dout_r // displayOut_read -> Character to display

    );
    
    //Can be considered the "actual" array
    //1200 locations of 8-bit data
    reg [7:0] ram [0:1199];
    
    

    //port A (write) logic
    always @(posedge axi_clk) begin
        if (write_en) ram[addr_w] <= din_w; //writes the in character to be stored to the specified address
    end
    //port B (read) logic
    always @(posedge pix_clk) begin
        dout_r <= ram[addr_r];
    end
    

    
    integer i;
    initial begin //Ensures that on startup the screen is empty and not full of random data
        for (i = 0; i < 1200; i = i + 1) begin
            ram[i] = 8'h20; //0x20 is the ASCII code for a space
        end
    end
    
   
    
    
endmodule
