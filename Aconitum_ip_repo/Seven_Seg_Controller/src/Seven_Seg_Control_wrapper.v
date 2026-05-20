//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2024.1 (win64) Build 5076996 Wed May 22 18:37:14 MDT 2024
//Date        : Tue Mar 24 12:10:09 2026
//Host        : DESKTOP-0BFA7OC running 64-bit major release  (build 9200)
//Command     : generate_target Seven_Seg_Control_wrapper.bd
//Design      : Seven_Seg_Control_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module Seven_Seg_Control_wrapper
   (CLK_100MHZ,
    D0_AN,
    D0_SEG,
    D1_AN,
    D1_SEG,
    Seven_Seg_AXI_araddr,
    Seven_Seg_AXI_arprot,
    Seven_Seg_AXI_arready,
    Seven_Seg_AXI_arvalid,
    Seven_Seg_AXI_awaddr,
    Seven_Seg_AXI_awprot,
    Seven_Seg_AXI_awready,
    Seven_Seg_AXI_awvalid,
    Seven_Seg_AXI_bready,
    Seven_Seg_AXI_bresp,
    Seven_Seg_AXI_bvalid,
    Seven_Seg_AXI_rdata,
    Seven_Seg_AXI_rready,
    Seven_Seg_AXI_rresp,
    Seven_Seg_AXI_rvalid,
    Seven_Seg_AXI_wdata,
    Seven_Seg_AXI_wready,
    Seven_Seg_AXI_wstrb,
    Seven_Seg_AXI_wvalid,
    axi_aclk,
    axi_aresetn);
  input CLK_100MHZ;
  output [3:0]D0_AN;
  output [6:0]D0_SEG;
  output [3:0]D1_AN;
  output [6:0]D1_SEG;
  input [3:0]Seven_Seg_AXI_araddr;
  input [2:0]Seven_Seg_AXI_arprot;
  output Seven_Seg_AXI_arready;
  input Seven_Seg_AXI_arvalid;
  input [3:0]Seven_Seg_AXI_awaddr;
  input [2:0]Seven_Seg_AXI_awprot;
  output Seven_Seg_AXI_awready;
  input Seven_Seg_AXI_awvalid;
  input Seven_Seg_AXI_bready;
  output [1:0]Seven_Seg_AXI_bresp;
  output Seven_Seg_AXI_bvalid;
  output [31:0]Seven_Seg_AXI_rdata;
  input Seven_Seg_AXI_rready;
  output [1:0]Seven_Seg_AXI_rresp;
  output Seven_Seg_AXI_rvalid;
  input [31:0]Seven_Seg_AXI_wdata;
  output Seven_Seg_AXI_wready;
  input [3:0]Seven_Seg_AXI_wstrb;
  input Seven_Seg_AXI_wvalid;
  input axi_aclk;
  input axi_aresetn;

  wire CLK_100MHZ;
  wire [3:0]D0_AN;
  wire [6:0]D0_SEG;
  wire [3:0]D1_AN;
  wire [6:0]D1_SEG;
  wire [3:0]Seven_Seg_AXI_araddr;
  wire [2:0]Seven_Seg_AXI_arprot;
  wire Seven_Seg_AXI_arready;
  wire Seven_Seg_AXI_arvalid;
  wire [3:0]Seven_Seg_AXI_awaddr;
  wire [2:0]Seven_Seg_AXI_awprot;
  wire Seven_Seg_AXI_awready;
  wire Seven_Seg_AXI_awvalid;
  wire Seven_Seg_AXI_bready;
  wire [1:0]Seven_Seg_AXI_bresp;
  wire Seven_Seg_AXI_bvalid;
  wire [31:0]Seven_Seg_AXI_rdata;
  wire Seven_Seg_AXI_rready;
  wire [1:0]Seven_Seg_AXI_rresp;
  wire Seven_Seg_AXI_rvalid;
  wire [31:0]Seven_Seg_AXI_wdata;
  wire Seven_Seg_AXI_wready;
  wire [3:0]Seven_Seg_AXI_wstrb;
  wire Seven_Seg_AXI_wvalid;
  wire axi_aclk;
  wire axi_aresetn;

  Seven_Seg_Control Seven_Seg_Control_i
       (.CLK_100MHZ(CLK_100MHZ),
        .D0_AN(D0_AN),
        .D0_SEG(D0_SEG),
        .D1_AN(D1_AN),
        .D1_SEG(D1_SEG),
        .Seven_Seg_AXI_araddr(Seven_Seg_AXI_araddr),
        .Seven_Seg_AXI_arprot(Seven_Seg_AXI_arprot),
        .Seven_Seg_AXI_arready(Seven_Seg_AXI_arready),
        .Seven_Seg_AXI_arvalid(Seven_Seg_AXI_arvalid),
        .Seven_Seg_AXI_awaddr(Seven_Seg_AXI_awaddr),
        .Seven_Seg_AXI_awprot(Seven_Seg_AXI_awprot),
        .Seven_Seg_AXI_awready(Seven_Seg_AXI_awready),
        .Seven_Seg_AXI_awvalid(Seven_Seg_AXI_awvalid),
        .Seven_Seg_AXI_bready(Seven_Seg_AXI_bready),
        .Seven_Seg_AXI_bresp(Seven_Seg_AXI_bresp),
        .Seven_Seg_AXI_bvalid(Seven_Seg_AXI_bvalid),
        .Seven_Seg_AXI_rdata(Seven_Seg_AXI_rdata),
        .Seven_Seg_AXI_rready(Seven_Seg_AXI_rready),
        .Seven_Seg_AXI_rresp(Seven_Seg_AXI_rresp),
        .Seven_Seg_AXI_rvalid(Seven_Seg_AXI_rvalid),
        .Seven_Seg_AXI_wdata(Seven_Seg_AXI_wdata),
        .Seven_Seg_AXI_wready(Seven_Seg_AXI_wready),
        .Seven_Seg_AXI_wstrb(Seven_Seg_AXI_wstrb),
        .Seven_Seg_AXI_wvalid(Seven_Seg_AXI_wvalid),
        .axi_aclk(axi_aclk),
        .axi_aresetn(axi_aresetn));
endmodule
