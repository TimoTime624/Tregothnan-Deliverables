`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/15/2026 06:27:37 PM
// Design Name: 
// Module Name: spi_burst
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


module spi_burst #(
    parameter CLK_DIV = 50
)(
    input  wire        clk,
    input  wire        rst,
    input  wire        start,
    input  wire        is_read,
    input  wire [7:0]  cmd,
    input  wire [63:0] tx_data,
    input  wire [3:0]  length,
    input  wire        miso,

    output reg         sclk,
    output reg         mosi,
    output reg         ss_n,
    output reg [63:0]  rx_data,
    output reg         busy,
    output reg         done
);

    reg [71:0] tx_shift;   // 8 cmd + 64 data
    reg [71:0] rx_shift;

    reg [6:0]  bit_count;  // up to 72 bits
    reg [15:0] clk_count;
    reg        phase;

    always @(posedge clk) begin
        if (rst) begin
            sclk      <= 0;
            mosi      <= 0;
            ss_n      <= 1;
            rx_data   <= 0;
            busy      <= 0;
            done      <= 0;
            tx_shift  <= 0;
            rx_shift  <= 0;
            bit_count <= 0;
            clk_count <= 0;
            phase     <= 0;
        end else begin
            done <= 0;

            if (!busy) begin
                sclk <= 0;
                ss_n <= 1;
                clk_count <= 0;
                phase <= 0;

                if (start) begin
                    busy <= 1;
                    ss_n <= 0;

                    // Pack command + data into one stream
                    tx_shift <= {cmd, tx_data};
                    rx_shift <= 0;

                    bit_count <= (length + 1) * 8; // cmd + data

                    mosi <= cmd[7];
                end
            end else begin
                if (clk_count == CLK_DIV - 1) begin
                    clk_count <= 0;

                    if (!phase) begin
                        // Rising edge: sample
                        sclk <= 1;
                        rx_shift <= {rx_shift[70:0], miso};
                        phase <= 1;
                    end else begin
                        // Falling edge: shift out
                        sclk <= 0;
                        phase <= 0;

                        bit_count <= bit_count - 1;

                        if (bit_count > 1) begin
                            tx_shift <= {tx_shift[70:0], 1'b0};
                            mosi <= tx_shift[70];
                        end else begin
                            busy <= 0;
                            ss_n <= 1;
                            done <= 1;
                            mosi <= 0;

                            // Extract ONLY data bytes (ignore first 8 bits)
                            rx_data <= rx_shift[63:0];
                        end
                    end
                end else begin
                    clk_count <= clk_count + 1;
                end
            end
        end
    end

endmodule