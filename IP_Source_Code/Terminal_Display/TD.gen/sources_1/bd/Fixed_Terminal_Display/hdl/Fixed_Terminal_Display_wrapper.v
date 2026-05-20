//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2024.1 (win64) Build 5076996 Wed May 22 18:37:14 MDT 2024
//Date        : Sun May  3 19:29:56 2026
//Host        : DESKTOP-0BFA7OC running 64-bit major release  (build 9200)
//Command     : generate_target Fixed_Terminal_Display_wrapper.bd
//Design      : Fixed_Terminal_Display_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module Fixed_Terminal_Display_wrapper
   (HDMI_TX_tmds_clk_n,
    HDMI_TX_tmds_clk_p,
    HDMI_TX_tmds_data_n,
    HDMI_TX_tmds_data_p,
    TC_AXI_araddr,
    TC_AXI_arprot,
    TC_AXI_arready,
    TC_AXI_arvalid,
    TC_AXI_awaddr,
    TC_AXI_awprot,
    TC_AXI_awready,
    TC_AXI_awvalid,
    TC_AXI_bready,
    TC_AXI_bresp,
    TC_AXI_bvalid,
    TC_AXI_rdata,
    TC_AXI_rready,
    TC_AXI_rresp,
    TC_AXI_rvalid,
    TC_AXI_wdata,
    TC_AXI_wready,
    TC_AXI_wstrb,
    TC_AXI_wvalid,
    lockedIn,
    pix5_clkIn,
    pix_clkIn,
    rst,
    terminal_controls_axi_aclk_0,
    terminal_controls_axi_aresetn_0);
  output HDMI_TX_tmds_clk_n;
  output HDMI_TX_tmds_clk_p;
  output [2:0]HDMI_TX_tmds_data_n;
  output [2:0]HDMI_TX_tmds_data_p;
  input [3:0]TC_AXI_araddr;
  input [2:0]TC_AXI_arprot;
  output TC_AXI_arready;
  input TC_AXI_arvalid;
  input [3:0]TC_AXI_awaddr;
  input [2:0]TC_AXI_awprot;
  output TC_AXI_awready;
  input TC_AXI_awvalid;
  input TC_AXI_bready;
  output [1:0]TC_AXI_bresp;
  output TC_AXI_bvalid;
  output [31:0]TC_AXI_rdata;
  input TC_AXI_rready;
  output [1:0]TC_AXI_rresp;
  output TC_AXI_rvalid;
  input [31:0]TC_AXI_wdata;
  output TC_AXI_wready;
  input [3:0]TC_AXI_wstrb;
  input TC_AXI_wvalid;
  input lockedIn;
  input pix5_clkIn;
  input pix_clkIn;
  input rst;
  input terminal_controls_axi_aclk_0;
  input terminal_controls_axi_aresetn_0;

  wire HDMI_TX_tmds_clk_n;
  wire HDMI_TX_tmds_clk_p;
  wire [2:0]HDMI_TX_tmds_data_n;
  wire [2:0]HDMI_TX_tmds_data_p;
  wire [3:0]TC_AXI_araddr;
  wire [2:0]TC_AXI_arprot;
  wire TC_AXI_arready;
  wire TC_AXI_arvalid;
  wire [3:0]TC_AXI_awaddr;
  wire [2:0]TC_AXI_awprot;
  wire TC_AXI_awready;
  wire TC_AXI_awvalid;
  wire TC_AXI_bready;
  wire [1:0]TC_AXI_bresp;
  wire TC_AXI_bvalid;
  wire [31:0]TC_AXI_rdata;
  wire TC_AXI_rready;
  wire [1:0]TC_AXI_rresp;
  wire TC_AXI_rvalid;
  wire [31:0]TC_AXI_wdata;
  wire TC_AXI_wready;
  wire [3:0]TC_AXI_wstrb;
  wire TC_AXI_wvalid;
  wire lockedIn;
  wire pix5_clkIn;
  wire pix_clkIn;
  wire rst;
  wire terminal_controls_axi_aclk_0;
  wire terminal_controls_axi_aresetn_0;

  Fixed_Terminal_Display Fixed_Terminal_Display_i
       (.HDMI_TX_tmds_clk_n(HDMI_TX_tmds_clk_n),
        .HDMI_TX_tmds_clk_p(HDMI_TX_tmds_clk_p),
        .HDMI_TX_tmds_data_n(HDMI_TX_tmds_data_n),
        .HDMI_TX_tmds_data_p(HDMI_TX_tmds_data_p),
        .TC_AXI_araddr(TC_AXI_araddr),
        .TC_AXI_arprot(TC_AXI_arprot),
        .TC_AXI_arready(TC_AXI_arready),
        .TC_AXI_arvalid(TC_AXI_arvalid),
        .TC_AXI_awaddr(TC_AXI_awaddr),
        .TC_AXI_awprot(TC_AXI_awprot),
        .TC_AXI_awready(TC_AXI_awready),
        .TC_AXI_awvalid(TC_AXI_awvalid),
        .TC_AXI_bready(TC_AXI_bready),
        .TC_AXI_bresp(TC_AXI_bresp),
        .TC_AXI_bvalid(TC_AXI_bvalid),
        .TC_AXI_rdata(TC_AXI_rdata),
        .TC_AXI_rready(TC_AXI_rready),
        .TC_AXI_rresp(TC_AXI_rresp),
        .TC_AXI_rvalid(TC_AXI_rvalid),
        .TC_AXI_wdata(TC_AXI_wdata),
        .TC_AXI_wready(TC_AXI_wready),
        .TC_AXI_wstrb(TC_AXI_wstrb),
        .TC_AXI_wvalid(TC_AXI_wvalid),
        .lockedIn(lockedIn),
        .pix5_clkIn(pix5_clkIn),
        .pix_clkIn(pix_clkIn),
        .rst(rst),
        .terminal_controls_axi_aclk_0(terminal_controls_axi_aclk_0),
        .terminal_controls_axi_aresetn_0(terminal_controls_axi_aresetn_0));
endmodule
