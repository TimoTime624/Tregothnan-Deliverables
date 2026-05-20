`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Ian Maddux
// 
// Create Date: 03/13/2026 04:34:00 PM
// Design Name: GPIO_Controller
// Module Name: Debug_Selector
// Project Name: GPIO_Controller
// Target Devices: Real Digital Urbana Board - Xilinx Spartan 7 FPGA
// Tool Versions: 2024.1
// Description: Used to allow the toggling between Hardware control of RGB/LEDs and Software Control. Defaults to Software Control (RGB/LEDs controlled through the AXI Interface) however when SW0, SW8, SW15 are on, all other switches are off, 
//              and BTN0 and BTN3 are pressed simultaneously, the RGB/LEDs will switch to hardware mode, meaning that the RGB LEDs are mapped directly to the input of the buttons and the LEDs are mapped directly to the input of the switches,
//              with no data GPIO data passing through the AXI Interface. 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module Debug_Selector(
    input clk, //Connected to AXI_CLK
    input rst, //Connected to AXI_RST
    
    input  [15:0] SW, //Input from Urbana Board
    input  [3:0] BTN, //Input from Urbana Board
    output reg [15:0] LED, //Output to Urbana Board
    output reg [5:0] RGB, //Output to Urbana Board
    
    input [15:0] I_AXI_LED, //LED Data from the AXI Bus
    input [5:0] I_AXI_RGB, //RGB Data from the AXI Bus
    output reg [15:0] GPIO_SW, //SW data to be put on the AXI Bus -- Connected to AXI_GPIO
    output reg [3:0] GPIO_BTN //BTN data to be put on the AXI Bus -- Connected to AXI_GPIO

    );
    
    reg [1:0] SEL;
	reg [1:0] state;	
	localparam Software = 2'b00, DebounceSw = 2'b01, Hardware = 2'b11, DebounceHw = 2'b10;
	
	integer slower_clk = 0;
	

    always @( posedge clk ) begin
        if (rst == 1'b0 )begin
	      state <= 0;
	      SEL <= 0;
	      slower_clk <= 0;
	    end 
	  else begin
	   if (slower_clk == 1) begin
	       slower_clk <= 0;
	       
           if (SW == 16'b1000000100000001 & BTN == 4'b1001) SEL <= 1;
           else if (SW == 16'b1000000100000001 & BTN == 64'b0110) SEL <= 0;
           else SEL <= 2;
              
           case (state)
               Software: begin // Software Mode
                   if (SEL == 1) state <= DebounceSw; // move to next state (Debounce)
                   else state <= Software;
                   
                   LED <= I_AXI_LED[15:0]; // Urbana LEDs = LED Data from AXI
                   RGB <= I_AXI_RGB[5:0]; // Urbana RGBs = RGB Data from AXI
                   GPIO_SW <= SW; // Switch Data gets passed to AXI
                   GPIO_BTN <= BTN; // BTN Data gets passed to AXI
               end
               2'b01: begin
                   if (SEL == 1) state <= Hardware; //move to next state (Debounce)
                   else state <= Software;
                   
                   LED <= I_AXI_LED[15:0]; // Urbana LEDs = LED Data from AXI
                   RGB <= I_AXI_RGB[5:0]; // Urbana RGBs = RGB Data from AXI
                   GPIO_SW <= SW; // Switch Data gets passed to AXI
                   GPIO_BTN <= BTN; // BTN Data gets passed to AXI
               end
               2'b11: begin
                   if (SEL == 0) state <= DebounceHw; //move to next state (Debounce)
                   else state <= Hardware;
                   
                   LED <= SW;// Urbana LEDs = Urbana Switches
                   
                   if (BTN[0] == 1) begin 
                    RGB [5:3] <= BTN [3:1]; // Urbana RGBs = Urbana Buttons
                    RGB [2:0] <= 3'b000;
                   end
                   else begin
                    RGB [2:0] <= BTN [3:1]; // rbana RGBs = Urbana Buttons
                    RGB [5:3] <= 3'b000; 
                   end  
               end
               2'b10: begin
                   if (SEL == 0) state <= Software; //move to next state (Debounce)
                   else state <= Hardware;
                   
                   LED <= SW;// Urbana LEDs = Urbana Switches
                   
                   if (BTN[0] == 1) begin 
                    RGB [5:3] <= BTN [3:1]; // Urbana RGBs = Urbana Buttons
                    RGB [2:0] <= 3'b000;
                   end
                   else begin
                    RGB [2:0] <= BTN [3:1]; // rbana RGBs = Urbana Buttons
                    RGB [5:3] <= 3'b000; 
                   end  
               end        
           endcase
       end
       else slower_clk <= slower_clk + 1;    
	  end
    end
    
    
    
endmodule
