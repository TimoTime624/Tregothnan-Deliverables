`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/14/2026 12:35:00 PM
// Design Name: 
// Module Name: Terminal_Control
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


module Terminal_Control(
    //25MHz clock
    input pixel_clk,
    input axi_clk,
    input rst,
    
    // Used to set the specific color of the text
    input [23:0] colors,
    
    // Write Logic Signals
    input [7:0] character_input,
    input [5:0] write_x, // 0 to 39
    input [4:0] write_y, // 0 to 29
    input write_en, // Pulse high to write the character_input 
    
    // Cursor Interface
    input [5:0] cursor_x,
    input [4:0] cursor_y,
    
    
    input [10:0] y_pix, //y_pix = v_count
    input [10:0] x_pix, //x_pix = h_count
    
    // Colors outputted to the HDMI block.
    output [7:0] red,
    output [7:0] green,
    output [7:0] blue,
    
    // Need to pass hsynch, vsynch, vde through this block so that we can synch it with
    // the colors as using the y_pix and x_pix data to get the specific color of the current
    // pixel will take 2 clock cycles due to retrival from the RAM and Character ROM
    input hsync_in,
    input vsync_in,
    input vde_in,
    
    // Outputted signals will be 2 clock cycles behind
    output hsync_out,
    output vsync_out,
    output vde_out
    );
    
    // --- Step 1: Get the character index from Text_ram ---
    // 640 / 16 = 40 columns -- 480 / 16 = 30 rows
    wire [5:0] col = x_pix[9:4]; // = x_pix[9:4];
    wire [4:0] row = y_pix[8:4];// = y_pix[8:4];
    wire [10:0] text_ram_addr = (row * 40) + col;
    wire [7:0] ascii_code; // This comes from the Text_ram Port B
    
    // Calculate Write Address: ( Y * 40) + X
    wire [10:0] write_addr = (write_y * 40) + write_x;
        
//    always @(posedge pixel_clk) begin
//        col = x_pix[9:4];
//        row = y_pix[8:4];
//        text_ram_addr = (row * 40) + col; 
//    end
    
    Text_ram Terminal_control_vram ( 
        .pix_clk(pixel_clk),
        .axi_clk(axi_clk),
        
        // Port A signals (writing to RAM)
        .addr_w(write_addr),
        .din_w(character_input),
        .write_en(write_en),
        
        // Port B signals (reading from RAM)
        .addr_r(text_ram_addr),
        .dout_r(ascii_code)
    );
    
    // --- Step 2: Address the char ROM ---
    wire [10:0] rom_addr = {ascii_code[6:0], 4'd15 - y_pix[3:0]};
    wire [15:0] char_row_bits;
    
    char_rom Terminal_Control_Char_ROM (
       .DO(char_row_bits),       // Output data, width defined by READ_WIDTH parameter
       .ADDR(rom_addr),          // Input address, width defined by read/write port depth
       .CLK(pixel_clk),          // 1-bit input clock
       .DI(16'h0),               // No input data needed
       .EN(1'b1),                // Always enabled
       .REGCE(1'b0),             // 1-bit input output register enable
       .RST(rst),                // reset tied to sys_rst
       .WE(2'b00)                // Read only mode
    );
    
    
    // --- Step 3: Delay signals to match 2-cycle RAM latency  + Cursor Logic---
    reg [3:0] x_pix_d1, x_pix_d2, x_pix_d3, x_pix_d4, x_pix_d5;
    reg hsync_d1, hsync_d2, hsync_d3, hsync_d4, hsync_d5;
    reg vsync_d1, vsync_d2, vsync_d3, vsync_d4, vsync_d5;
    reg vde_d1, vde_d2, vde_d3, vde_d4, vde_d5;
    reg is_cursor_d1, is_cursor_d2, is_cursor_d3, is_cursor_d4, is_cursor_d5;
    
    // Blink Counter
    reg [25:0] blink_cnt;
    always @(posedge pixel_clk) begin
        blink_cnt <= blink_cnt + 1;
    end
    
    // Delay
    always @(posedge pixel_clk) begin
        // Cycle 1 delay
        hsync_d1 <= hsync_in;
        vsync_d1 <= vsync_in;
        vde_d1 <= vde_in;
        x_pix_d1 <= x_pix[3:0]; // match the ROM data arrival
        is_cursor_d1 <= (col == cursor_x) && (row == cursor_y);
    
        // Cycle 2 delay
        hsync_d2 <= hsync_d1;
        vsync_d2 <= vsync_d1;
        vde_d2 <= vde_d1;
        is_cursor_d2 <= is_cursor_d1;
        x_pix_d2 <= x_pix_d1; // match the ROM data arrival
        
        // Cycle 3 delay
        hsync_d3 <= hsync_d2;
        vsync_d3 <= vsync_d2;
        vde_d3 <= vde_d2;
        is_cursor_d3 <= is_cursor_d2;
        x_pix_d3 <= x_pix_d2; // match the ROM data arrival
        
    
    end
    
    
    // --- Step 4: Final Pixel Output ---
    // Use the delayed x_pix to select the bit
    wire pixel_on = char_row_bits[4'd15 - x_pix_d3[3:0]];
    wire cursor_on = (is_cursor_d3) && blink_cnt[22];
    wire draw_it = cursor_on ? !pixel_on : pixel_on;
    
    // Only show color if pixel is "on" AND we are in the active video area (vde == 1)
    assign red = (vde_d3 && draw_it) ? colors[23:16] : 8'h00; //8'h00 is black
    assign green = (vde_d3 && draw_it) ? colors[15:8] : 8'h00;
    assign blue = (vde_d3 && draw_it) ? colors[7:0] : 8'h00;
    
    assign hsync_out = hsync_d3;
    assign vsync_out = vsync_d3;
    assign vde_out = vde_d3;
    
    
endmodule

