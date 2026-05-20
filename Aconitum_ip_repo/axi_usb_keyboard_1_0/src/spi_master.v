`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/02/2026 11:29:29 AM
// Design Name: 
// Module Name: spi_master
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


module spi_master #(
    parameter CLK_DIV = 50
)(
    input  wire        clk,
    input  wire        rst,
    input  wire        start,
    input  wire [15:0] tx_data,
    input  wire        miso,

    output reg         sclk,
    output reg         mosi,
    output reg         ss_n,
    output reg [15:0]  rx_data,
    output reg         busy,
    output reg         done
);

    reg [15:0] tx_shift;
    reg [15:0] rx_shift;
    reg [4:0]  bit_count;
    reg [15:0] clk_count;
    reg        phase;   // 0 = setup/drive half-cycle, 1 = sample half-cycle

    always @(posedge clk) begin
        if (rst) begin
            sclk      <= 1'b0;
            mosi      <= 1'b0;
            ss_n      <= 1'b1;
            rx_data   <= 16'h0000;
            busy      <= 1'b0;
            done      <= 1'b0;
            tx_shift  <= 16'h0000;
            rx_shift  <= 16'h0000;
            bit_count <= 5'd0;
            clk_count <= 16'd0;
            phase     <= 1'b0;
        end else begin
            done <= 1'b0;

            if (!busy) begin
                sclk <= 1'b0;
                ss_n <= 1'b1;
                clk_count <= 16'd0;
                phase <= 1'b0;

                if (start) begin
                    busy      <= 1'b1;
                    ss_n      <= 1'b0;
                    tx_shift  <= tx_data;
                    rx_shift  <= 16'h0000;
                    bit_count <= 5'd16;
                    mosi      <= tx_data[15];   // present first MOSI bit before first rising edge
                    sclk      <= 1'b0;
                    phase     <= 1'b0;
                end
            end else begin
                if (clk_count == CLK_DIV - 1) begin
                    clk_count <= 16'd0;

                    if (phase == 1'b0) begin
                        // Rising edge: sample MISO
                        sclk <= 1'b1;
                        rx_shift <= {rx_shift[14:0], miso};
                        phase <= 1'b1;
                    end else begin
                        // Falling edge: prepare next MOSI bit
                        sclk <= 1'b0;
                        phase <= 1'b0;

                        bit_count <= bit_count - 1'b1;

                        if (bit_count > 1) begin
                            tx_shift <= {tx_shift[14:0], 1'b0};
                            mosi <= tx_shift[14];
                        end else begin
                            busy    <= 1'b0;
                            ss_n    <= 1'b1;
                            rx_data <= rx_shift;
                            done    <= 1'b1;
                            mosi    <= 1'b0;
                        end
                    end
                end else begin
                    clk_count <= clk_count + 1'b1;
                end
            end
        end
    end

endmodule
