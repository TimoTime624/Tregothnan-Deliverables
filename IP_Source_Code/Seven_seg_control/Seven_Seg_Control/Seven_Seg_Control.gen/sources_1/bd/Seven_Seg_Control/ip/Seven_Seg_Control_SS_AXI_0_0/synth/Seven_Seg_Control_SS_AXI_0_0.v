// (c) Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// (c) Copyright 2022-2026 Advanced Micro Devices, Inc. All rights reserved.
// 
// This file contains confidential and proprietary information
// of AMD and is protected under U.S. and international copyright
// and other intellectual property laws.
// 
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// AMD, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND AMD HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) AMD shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or AMD had been advised of the
// possibility of the same.
// 
// CRITICAL APPLICATIONS
// AMD products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of AMD products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
// 
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
// 
// DO NOT MODIFY THIS FILE.


// IP VLNV: xilinx.com:user:SS_AXI:1.0
// IP Revision: 3

(* X_CORE_INFO = "SS_AXI,Vivado 2024.1" *)
(* CHECK_LICENSE_TYPE = "Seven_Seg_Control_SS_AXI_0_0,SS_AXI,{}" *)
(* CORE_GENERATION_INFO = "Seven_Seg_Control_SS_AXI_0_0,SS_AXI,{x_ipProduct=Vivado 2024.1,x_ipVendor=xilinx.com,x_ipLibrary=user,x_ipName=SS_AXI,x_ipVersion=1.0,x_ipCoreRevision=3,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,C_SS_AXI_DATA_WIDTH=32,C_SS_AXI_ADDR_WIDTH=4}" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module Seven_Seg_Control_SS_AXI_0_0 (
  clk,
  outsig,
  D0_AN,
  D1_AN,
  D0_SEG,
  D1_SEG,
  ss_axi_aclk,
  ss_axi_aresetn,
  ss_axi_awaddr,
  ss_axi_awprot,
  ss_axi_awvalid,
  ss_axi_awready,
  ss_axi_wdata,
  ss_axi_wstrb,
  ss_axi_wvalid,
  ss_axi_wready,
  ss_axi_bresp,
  ss_axi_bvalid,
  ss_axi_bready,
  ss_axi_araddr,
  ss_axi_arprot,
  ss_axi_arvalid,
  ss_axi_arready,
  ss_axi_rdata,
  ss_axi_rresp,
  ss_axi_rvalid,
  ss_axi_rready
);

(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN Seven_Seg_Control_CLK_100MHZ, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *)
input wire clk;
input wire [2 : 0] outsig;
output wire [3 : 0] D0_AN;
output wire [3 : 0] D1_AN;
output wire [6 : 0] D0_SEG;
output wire [6 : 0] D1_SEG;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME SS_AXI_CLK, ASSOCIATED_BUSIF SS_AXI, ASSOCIATED_RESET ss_axi_aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN Seven_Seg_Control_axi_aclk, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 SS_AXI_CLK CLK" *)
input wire ss_axi_aclk;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME SS_AXI_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 SS_AXI_RST RST" *)
input wire ss_axi_aresetn;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SS_AXI AWADDR" *)
input wire [3 : 0] ss_axi_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SS_AXI AWPROT" *)
input wire [2 : 0] ss_axi_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SS_AXI AWVALID" *)
input wire ss_axi_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SS_AXI AWREADY" *)
output wire ss_axi_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SS_AXI WDATA" *)
input wire [31 : 0] ss_axi_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SS_AXI WSTRB" *)
input wire [3 : 0] ss_axi_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SS_AXI WVALID" *)
input wire ss_axi_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SS_AXI WREADY" *)
output wire ss_axi_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SS_AXI BRESP" *)
output wire [1 : 0] ss_axi_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SS_AXI BVALID" *)
output wire ss_axi_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SS_AXI BREADY" *)
input wire ss_axi_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SS_AXI ARADDR" *)
input wire [3 : 0] ss_axi_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SS_AXI ARPROT" *)
input wire [2 : 0] ss_axi_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SS_AXI ARVALID" *)
input wire ss_axi_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SS_AXI ARREADY" *)
output wire ss_axi_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SS_AXI RDATA" *)
output wire [31 : 0] ss_axi_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SS_AXI RRESP" *)
output wire [1 : 0] ss_axi_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SS_AXI RVALID" *)
output wire ss_axi_rvalid;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME SS_AXI, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 4, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 4, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN Seven_Seg_Control_axi_aclk\
, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SS_AXI RREADY" *)
input wire ss_axi_rready;

  SS_AXI #(
    .C_SS_AXI_DATA_WIDTH(32),  // Width of S_AXI data bus
    .C_SS_AXI_ADDR_WIDTH(4)  // Width of S_AXI address bus
  ) inst (
    .clk(clk),
    .outsig(outsig),
    .D0_AN(D0_AN),
    .D1_AN(D1_AN),
    .D0_SEG(D0_SEG),
    .D1_SEG(D1_SEG),
    .ss_axi_aclk(ss_axi_aclk),
    .ss_axi_aresetn(ss_axi_aresetn),
    .ss_axi_awaddr(ss_axi_awaddr),
    .ss_axi_awprot(ss_axi_awprot),
    .ss_axi_awvalid(ss_axi_awvalid),
    .ss_axi_awready(ss_axi_awready),
    .ss_axi_wdata(ss_axi_wdata),
    .ss_axi_wstrb(ss_axi_wstrb),
    .ss_axi_wvalid(ss_axi_wvalid),
    .ss_axi_wready(ss_axi_wready),
    .ss_axi_bresp(ss_axi_bresp),
    .ss_axi_bvalid(ss_axi_bvalid),
    .ss_axi_bready(ss_axi_bready),
    .ss_axi_araddr(ss_axi_araddr),
    .ss_axi_arprot(ss_axi_arprot),
    .ss_axi_arvalid(ss_axi_arvalid),
    .ss_axi_arready(ss_axi_arready),
    .ss_axi_rdata(ss_axi_rdata),
    .ss_axi_rresp(ss_axi_rresp),
    .ss_axi_rvalid(ss_axi_rvalid),
    .ss_axi_rready(ss_axi_rready)
  );
endmodule
