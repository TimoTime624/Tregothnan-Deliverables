//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2024.1 (win64) Build 5076996 Wed May 22 18:37:14 MDT 2024
//Date        : Tue Mar 24 12:10:09 2026
//Host        : DESKTOP-0BFA7OC running 64-bit major release  (build 9200)
//Command     : generate_target Seven_Seg_Control.bd
//Design      : Seven_Seg_Control
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "Seven_Seg_Control,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=Seven_Seg_Control,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=2,numReposBlks=2,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=1,numPkgbdBlks=0,bdsource=USER,synth_mode=Hierarchical}" *) (* HW_HANDOFF = "Seven_Seg_Control.hwdef" *) 
module Seven_Seg_Control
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
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_100MHZ CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_100MHZ, CLK_DOMAIN Seven_Seg_Control_CLK_100MHZ, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input CLK_100MHZ;
  output [3:0]D0_AN;
  output [6:0]D0_SEG;
  output [3:0]D1_AN;
  output [6:0]D1_SEG;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Seven_Seg_AXI ARADDR" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME Seven_Seg_AXI, ADDR_WIDTH 16, ARUSER_WIDTH 0, AWUSER_WIDTH 0, BUSER_WIDTH 0, CLK_DOMAIN Seven_Seg_Control_axi_aclk, DATA_WIDTH 32, FREQ_HZ 100000000, HAS_BRESP 1, HAS_BURST 0, HAS_CACHE 0, HAS_LOCK 0, HAS_PROT 1, HAS_QOS 0, HAS_REGION 0, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 0, INSERT_VIP 0, MAX_BURST_LENGTH 1, NUM_READ_OUTSTANDING 1, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 1, NUM_WRITE_THREADS 1, PHASE 0.0, PROTOCOL AXI4LITE, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 0, SUPPORTS_NARROW_BURST 0, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 0" *) input [3:0]Seven_Seg_AXI_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Seven_Seg_AXI ARPROT" *) input [2:0]Seven_Seg_AXI_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Seven_Seg_AXI ARREADY" *) output Seven_Seg_AXI_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Seven_Seg_AXI ARVALID" *) input Seven_Seg_AXI_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Seven_Seg_AXI AWADDR" *) input [3:0]Seven_Seg_AXI_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Seven_Seg_AXI AWPROT" *) input [2:0]Seven_Seg_AXI_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Seven_Seg_AXI AWREADY" *) output Seven_Seg_AXI_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Seven_Seg_AXI AWVALID" *) input Seven_Seg_AXI_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Seven_Seg_AXI BREADY" *) input Seven_Seg_AXI_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Seven_Seg_AXI BRESP" *) output [1:0]Seven_Seg_AXI_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Seven_Seg_AXI BVALID" *) output Seven_Seg_AXI_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Seven_Seg_AXI RDATA" *) output [31:0]Seven_Seg_AXI_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Seven_Seg_AXI RREADY" *) input Seven_Seg_AXI_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Seven_Seg_AXI RRESP" *) output [1:0]Seven_Seg_AXI_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Seven_Seg_AXI RVALID" *) output Seven_Seg_AXI_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Seven_Seg_AXI WDATA" *) input [31:0]Seven_Seg_AXI_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Seven_Seg_AXI WREADY" *) output Seven_Seg_AXI_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Seven_Seg_AXI WSTRB" *) input [3:0]Seven_Seg_AXI_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Seven_Seg_AXI WVALID" *) input Seven_Seg_AXI_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.AXI_ACLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.AXI_ACLK, ASSOCIATED_BUSIF Seven_Seg_AXI, ASSOCIATED_RESET axi_aresetn, CLK_DOMAIN Seven_Seg_Control_axi_aclk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input axi_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.AXI_ARESETN RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.AXI_ARESETN, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input axi_aresetn;

  wire [2:0]Clk_Divider_0_counter;
  wire [3:0]SS_AXI_0_D0_AN;
  wire [6:0]SS_AXI_0_D0_SEG;
  wire [3:0]SS_AXI_0_D1_AN;
  wire [6:0]SS_AXI_0_D1_SEG;
  wire [3:0]Seven_Seg_AXI_1_ARADDR;
  wire [2:0]Seven_Seg_AXI_1_ARPROT;
  wire Seven_Seg_AXI_1_ARREADY;
  wire Seven_Seg_AXI_1_ARVALID;
  wire [3:0]Seven_Seg_AXI_1_AWADDR;
  wire [2:0]Seven_Seg_AXI_1_AWPROT;
  wire Seven_Seg_AXI_1_AWREADY;
  wire Seven_Seg_AXI_1_AWVALID;
  wire Seven_Seg_AXI_1_BREADY;
  wire [1:0]Seven_Seg_AXI_1_BRESP;
  wire Seven_Seg_AXI_1_BVALID;
  wire [31:0]Seven_Seg_AXI_1_RDATA;
  wire Seven_Seg_AXI_1_RREADY;
  wire [1:0]Seven_Seg_AXI_1_RRESP;
  wire Seven_Seg_AXI_1_RVALID;
  wire [31:0]Seven_Seg_AXI_1_WDATA;
  wire Seven_Seg_AXI_1_WREADY;
  wire [3:0]Seven_Seg_AXI_1_WSTRB;
  wire Seven_Seg_AXI_1_WVALID;
  wire axi_aclk_1;
  wire axi_aresetn_1;
  wire clk_0_1;

  assign D0_AN[3:0] = SS_AXI_0_D0_AN;
  assign D0_SEG[6:0] = SS_AXI_0_D0_SEG;
  assign D1_AN[3:0] = SS_AXI_0_D1_AN;
  assign D1_SEG[6:0] = SS_AXI_0_D1_SEG;
  assign Seven_Seg_AXI_1_ARADDR = Seven_Seg_AXI_araddr[3:0];
  assign Seven_Seg_AXI_1_ARPROT = Seven_Seg_AXI_arprot[2:0];
  assign Seven_Seg_AXI_1_ARVALID = Seven_Seg_AXI_arvalid;
  assign Seven_Seg_AXI_1_AWADDR = Seven_Seg_AXI_awaddr[3:0];
  assign Seven_Seg_AXI_1_AWPROT = Seven_Seg_AXI_awprot[2:0];
  assign Seven_Seg_AXI_1_AWVALID = Seven_Seg_AXI_awvalid;
  assign Seven_Seg_AXI_1_BREADY = Seven_Seg_AXI_bready;
  assign Seven_Seg_AXI_1_RREADY = Seven_Seg_AXI_rready;
  assign Seven_Seg_AXI_1_WDATA = Seven_Seg_AXI_wdata[31:0];
  assign Seven_Seg_AXI_1_WSTRB = Seven_Seg_AXI_wstrb[3:0];
  assign Seven_Seg_AXI_1_WVALID = Seven_Seg_AXI_wvalid;
  assign Seven_Seg_AXI_arready = Seven_Seg_AXI_1_ARREADY;
  assign Seven_Seg_AXI_awready = Seven_Seg_AXI_1_AWREADY;
  assign Seven_Seg_AXI_bresp[1:0] = Seven_Seg_AXI_1_BRESP;
  assign Seven_Seg_AXI_bvalid = Seven_Seg_AXI_1_BVALID;
  assign Seven_Seg_AXI_rdata[31:0] = Seven_Seg_AXI_1_RDATA;
  assign Seven_Seg_AXI_rresp[1:0] = Seven_Seg_AXI_1_RRESP;
  assign Seven_Seg_AXI_rvalid = Seven_Seg_AXI_1_RVALID;
  assign Seven_Seg_AXI_wready = Seven_Seg_AXI_1_WREADY;
  assign axi_aclk_1 = axi_aclk;
  assign axi_aresetn_1 = axi_aresetn;
  assign clk_0_1 = CLK_100MHZ;
  Seven_Seg_Control_Clk_Divider_0_1 Clk_Divider_0
       (.clk(clk_0_1),
        .counter(Clk_Divider_0_counter));
  Seven_Seg_Control_SS_AXI_0_0 SS_AXI_0
       (.D0_AN(SS_AXI_0_D0_AN),
        .D0_SEG(SS_AXI_0_D0_SEG),
        .D1_AN(SS_AXI_0_D1_AN),
        .D1_SEG(SS_AXI_0_D1_SEG),
        .clk(clk_0_1),
        .outsig(Clk_Divider_0_counter),
        .ss_axi_aclk(axi_aclk_1),
        .ss_axi_araddr(Seven_Seg_AXI_1_ARADDR),
        .ss_axi_aresetn(axi_aresetn_1),
        .ss_axi_arprot(Seven_Seg_AXI_1_ARPROT),
        .ss_axi_arready(Seven_Seg_AXI_1_ARREADY),
        .ss_axi_arvalid(Seven_Seg_AXI_1_ARVALID),
        .ss_axi_awaddr(Seven_Seg_AXI_1_AWADDR),
        .ss_axi_awprot(Seven_Seg_AXI_1_AWPROT),
        .ss_axi_awready(Seven_Seg_AXI_1_AWREADY),
        .ss_axi_awvalid(Seven_Seg_AXI_1_AWVALID),
        .ss_axi_bready(Seven_Seg_AXI_1_BREADY),
        .ss_axi_bresp(Seven_Seg_AXI_1_BRESP),
        .ss_axi_bvalid(Seven_Seg_AXI_1_BVALID),
        .ss_axi_rdata(Seven_Seg_AXI_1_RDATA),
        .ss_axi_rready(Seven_Seg_AXI_1_RREADY),
        .ss_axi_rresp(Seven_Seg_AXI_1_RRESP),
        .ss_axi_rvalid(Seven_Seg_AXI_1_RVALID),
        .ss_axi_wdata(Seven_Seg_AXI_1_WDATA),
        .ss_axi_wready(Seven_Seg_AXI_1_WREADY),
        .ss_axi_wstrb(Seven_Seg_AXI_1_WSTRB),
        .ss_axi_wvalid(Seven_Seg_AXI_1_WVALID));
endmodule
