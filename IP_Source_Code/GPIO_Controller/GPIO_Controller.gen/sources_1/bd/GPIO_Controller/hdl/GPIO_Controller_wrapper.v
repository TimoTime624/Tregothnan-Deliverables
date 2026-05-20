//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2024.1 (win64) Build 5076996 Wed May 22 18:37:14 MDT 2024
//Date        : Fri Mar 13 18:25:48 2026
//Host        : DESKTOP-0BFA7OC running 64-bit major release  (build 9200)
//Command     : generate_target GPIO_Controller_wrapper.bd
//Design      : GPIO_Controller_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module GPIO_Controller_wrapper
   (BTN,
    LED,
    RGB,
    SW,
    S_AXI_0_araddr,
    S_AXI_0_arready,
    S_AXI_0_arvalid,
    S_AXI_0_awaddr,
    S_AXI_0_awready,
    S_AXI_0_awvalid,
    S_AXI_0_bready,
    S_AXI_0_bresp,
    S_AXI_0_bvalid,
    S_AXI_0_rdata,
    S_AXI_0_rready,
    S_AXI_0_rresp,
    S_AXI_0_rvalid,
    S_AXI_0_wdata,
    S_AXI_0_wready,
    S_AXI_0_wstrb,
    S_AXI_0_wvalid,
    S_OUTPUT_AXI_0_araddr,
    S_OUTPUT_AXI_0_arprot,
    S_OUTPUT_AXI_0_arready,
    S_OUTPUT_AXI_0_arvalid,
    S_OUTPUT_AXI_0_awaddr,
    S_OUTPUT_AXI_0_awprot,
    S_OUTPUT_AXI_0_awready,
    S_OUTPUT_AXI_0_awvalid,
    S_OUTPUT_AXI_0_bready,
    S_OUTPUT_AXI_0_bresp,
    S_OUTPUT_AXI_0_bvalid,
    S_OUTPUT_AXI_0_rdata,
    S_OUTPUT_AXI_0_rready,
    S_OUTPUT_AXI_0_rresp,
    S_OUTPUT_AXI_0_rvalid,
    S_OUTPUT_AXI_0_wdata,
    S_OUTPUT_AXI_0_wready,
    S_OUTPUT_AXI_0_wstrb,
    S_OUTPUT_AXI_0_wvalid,
    s_axi_aclk_0,
    s_axi_aresetn_0);
  input [3:0]BTN;
  output [15:0]LED;
  output [5:0]RGB;
  input [15:0]SW;
  input [8:0]S_AXI_0_araddr;
  output S_AXI_0_arready;
  input S_AXI_0_arvalid;
  input [8:0]S_AXI_0_awaddr;
  output S_AXI_0_awready;
  input S_AXI_0_awvalid;
  input S_AXI_0_bready;
  output [1:0]S_AXI_0_bresp;
  output S_AXI_0_bvalid;
  output [31:0]S_AXI_0_rdata;
  input S_AXI_0_rready;
  output [1:0]S_AXI_0_rresp;
  output S_AXI_0_rvalid;
  input [31:0]S_AXI_0_wdata;
  output S_AXI_0_wready;
  input [3:0]S_AXI_0_wstrb;
  input S_AXI_0_wvalid;
  input [3:0]S_OUTPUT_AXI_0_araddr;
  input [2:0]S_OUTPUT_AXI_0_arprot;
  output S_OUTPUT_AXI_0_arready;
  input S_OUTPUT_AXI_0_arvalid;
  input [3:0]S_OUTPUT_AXI_0_awaddr;
  input [2:0]S_OUTPUT_AXI_0_awprot;
  output S_OUTPUT_AXI_0_awready;
  input S_OUTPUT_AXI_0_awvalid;
  input S_OUTPUT_AXI_0_bready;
  output [1:0]S_OUTPUT_AXI_0_bresp;
  output S_OUTPUT_AXI_0_bvalid;
  output [31:0]S_OUTPUT_AXI_0_rdata;
  input S_OUTPUT_AXI_0_rready;
  output [1:0]S_OUTPUT_AXI_0_rresp;
  output S_OUTPUT_AXI_0_rvalid;
  input [31:0]S_OUTPUT_AXI_0_wdata;
  output S_OUTPUT_AXI_0_wready;
  input [3:0]S_OUTPUT_AXI_0_wstrb;
  input S_OUTPUT_AXI_0_wvalid;
  input s_axi_aclk_0;
  input s_axi_aresetn_0;

  wire [3:0]BTN;
  wire [15:0]LED;
  wire [5:0]RGB;
  wire [15:0]SW;
  wire [8:0]S_AXI_0_araddr;
  wire S_AXI_0_arready;
  wire S_AXI_0_arvalid;
  wire [8:0]S_AXI_0_awaddr;
  wire S_AXI_0_awready;
  wire S_AXI_0_awvalid;
  wire S_AXI_0_bready;
  wire [1:0]S_AXI_0_bresp;
  wire S_AXI_0_bvalid;
  wire [31:0]S_AXI_0_rdata;
  wire S_AXI_0_rready;
  wire [1:0]S_AXI_0_rresp;
  wire S_AXI_0_rvalid;
  wire [31:0]S_AXI_0_wdata;
  wire S_AXI_0_wready;
  wire [3:0]S_AXI_0_wstrb;
  wire S_AXI_0_wvalid;
  wire [3:0]S_OUTPUT_AXI_0_araddr;
  wire [2:0]S_OUTPUT_AXI_0_arprot;
  wire S_OUTPUT_AXI_0_arready;
  wire S_OUTPUT_AXI_0_arvalid;
  wire [3:0]S_OUTPUT_AXI_0_awaddr;
  wire [2:0]S_OUTPUT_AXI_0_awprot;
  wire S_OUTPUT_AXI_0_awready;
  wire S_OUTPUT_AXI_0_awvalid;
  wire S_OUTPUT_AXI_0_bready;
  wire [1:0]S_OUTPUT_AXI_0_bresp;
  wire S_OUTPUT_AXI_0_bvalid;
  wire [31:0]S_OUTPUT_AXI_0_rdata;
  wire S_OUTPUT_AXI_0_rready;
  wire [1:0]S_OUTPUT_AXI_0_rresp;
  wire S_OUTPUT_AXI_0_rvalid;
  wire [31:0]S_OUTPUT_AXI_0_wdata;
  wire S_OUTPUT_AXI_0_wready;
  wire [3:0]S_OUTPUT_AXI_0_wstrb;
  wire S_OUTPUT_AXI_0_wvalid;
  wire s_axi_aclk_0;
  wire s_axi_aresetn_0;

  GPIO_Controller GPIO_Controller_i
       (.BTN(BTN),
        .LED(LED),
        .RGB(RGB),
        .SW(SW),
        .S_AXI_0_araddr(S_AXI_0_araddr),
        .S_AXI_0_arready(S_AXI_0_arready),
        .S_AXI_0_arvalid(S_AXI_0_arvalid),
        .S_AXI_0_awaddr(S_AXI_0_awaddr),
        .S_AXI_0_awready(S_AXI_0_awready),
        .S_AXI_0_awvalid(S_AXI_0_awvalid),
        .S_AXI_0_bready(S_AXI_0_bready),
        .S_AXI_0_bresp(S_AXI_0_bresp),
        .S_AXI_0_bvalid(S_AXI_0_bvalid),
        .S_AXI_0_rdata(S_AXI_0_rdata),
        .S_AXI_0_rready(S_AXI_0_rready),
        .S_AXI_0_rresp(S_AXI_0_rresp),
        .S_AXI_0_rvalid(S_AXI_0_rvalid),
        .S_AXI_0_wdata(S_AXI_0_wdata),
        .S_AXI_0_wready(S_AXI_0_wready),
        .S_AXI_0_wstrb(S_AXI_0_wstrb),
        .S_AXI_0_wvalid(S_AXI_0_wvalid),
        .S_OUTPUT_AXI_0_araddr(S_OUTPUT_AXI_0_araddr),
        .S_OUTPUT_AXI_0_arprot(S_OUTPUT_AXI_0_arprot),
        .S_OUTPUT_AXI_0_arready(S_OUTPUT_AXI_0_arready),
        .S_OUTPUT_AXI_0_arvalid(S_OUTPUT_AXI_0_arvalid),
        .S_OUTPUT_AXI_0_awaddr(S_OUTPUT_AXI_0_awaddr),
        .S_OUTPUT_AXI_0_awprot(S_OUTPUT_AXI_0_awprot),
        .S_OUTPUT_AXI_0_awready(S_OUTPUT_AXI_0_awready),
        .S_OUTPUT_AXI_0_awvalid(S_OUTPUT_AXI_0_awvalid),
        .S_OUTPUT_AXI_0_bready(S_OUTPUT_AXI_0_bready),
        .S_OUTPUT_AXI_0_bresp(S_OUTPUT_AXI_0_bresp),
        .S_OUTPUT_AXI_0_bvalid(S_OUTPUT_AXI_0_bvalid),
        .S_OUTPUT_AXI_0_rdata(S_OUTPUT_AXI_0_rdata),
        .S_OUTPUT_AXI_0_rready(S_OUTPUT_AXI_0_rready),
        .S_OUTPUT_AXI_0_rresp(S_OUTPUT_AXI_0_rresp),
        .S_OUTPUT_AXI_0_rvalid(S_OUTPUT_AXI_0_rvalid),
        .S_OUTPUT_AXI_0_wdata(S_OUTPUT_AXI_0_wdata),
        .S_OUTPUT_AXI_0_wready(S_OUTPUT_AXI_0_wready),
        .S_OUTPUT_AXI_0_wstrb(S_OUTPUT_AXI_0_wstrb),
        .S_OUTPUT_AXI_0_wvalid(S_OUTPUT_AXI_0_wvalid),
        .s_axi_aclk_0(s_axi_aclk_0),
        .s_axi_aresetn_0(s_axi_aresetn_0));
endmodule
