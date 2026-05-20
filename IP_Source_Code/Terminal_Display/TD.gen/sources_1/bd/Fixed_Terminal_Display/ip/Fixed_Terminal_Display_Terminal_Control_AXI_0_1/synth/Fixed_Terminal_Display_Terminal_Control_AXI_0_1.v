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


// IP VLNV: xilinx.com:user:Terminal_Control_AXI:1.0
// IP Revision: 6

(* X_CORE_INFO = "Terminal_Control_AXI,Vivado 2024.1" *)
(* CHECK_LICENSE_TYPE = "Fixed_Terminal_Display_Terminal_Control_AXI_0_1,Terminal_Control_AXI,{}" *)
(* CORE_GENERATION_INFO = "Fixed_Terminal_Display_Terminal_Control_AXI_0_1,Terminal_Control_AXI,{x_ipProduct=Vivado 2024.1,x_ipVendor=xilinx.com,x_ipLibrary=user,x_ipName=Terminal_Control_AXI,x_ipVersion=1.0,x_ipCoreRevision=6,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,C_Terminal_Controls_AXI_DATA_WIDTH=32,C_Terminal_Controls_AXI_ADDR_WIDTH=4}" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module Fixed_Terminal_Display_Terminal_Control_AXI_0_1 (
  colors,
  character,
  write_x,
  write_y,
  write_en,
  cursor_x,
  cursor_y,
  terminal_controls_axi_aclk,
  terminal_controls_axi_aresetn,
  terminal_controls_axi_awaddr,
  terminal_controls_axi_awprot,
  terminal_controls_axi_awvalid,
  terminal_controls_axi_awready,
  terminal_controls_axi_wdata,
  terminal_controls_axi_wstrb,
  terminal_controls_axi_wvalid,
  terminal_controls_axi_wready,
  terminal_controls_axi_bresp,
  terminal_controls_axi_bvalid,
  terminal_controls_axi_bready,
  terminal_controls_axi_araddr,
  terminal_controls_axi_arprot,
  terminal_controls_axi_arvalid,
  terminal_controls_axi_arready,
  terminal_controls_axi_rdata,
  terminal_controls_axi_rresp,
  terminal_controls_axi_rvalid,
  terminal_controls_axi_rready
);

output wire [23 : 0] colors;
output wire [7 : 0] character;
output wire [5 : 0] write_x;
output wire [4 : 0] write_y;
output wire write_en;
output wire [5 : 0] cursor_x;
output wire [4 : 0] cursor_y;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME Terminal_Controls_AXI_CLK, ASSOCIATED_BUSIF Terminal_Controls_AXI, ASSOCIATED_RESET terminal_controls_axi_aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN Fixed_Terminal_Display_terminal_controls_axi_aclk_0, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 Terminal_Controls_AXI_CLK CLK" *)
input wire terminal_controls_axi_aclk;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME Terminal_Controls_AXI_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 Terminal_Controls_AXI_RST RST" *)
input wire terminal_controls_axi_aresetn;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Terminal_Controls_AXI AWADDR" *)
input wire [3 : 0] terminal_controls_axi_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Terminal_Controls_AXI AWPROT" *)
input wire [2 : 0] terminal_controls_axi_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Terminal_Controls_AXI AWVALID" *)
input wire terminal_controls_axi_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Terminal_Controls_AXI AWREADY" *)
output wire terminal_controls_axi_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Terminal_Controls_AXI WDATA" *)
input wire [31 : 0] terminal_controls_axi_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Terminal_Controls_AXI WSTRB" *)
input wire [3 : 0] terminal_controls_axi_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Terminal_Controls_AXI WVALID" *)
input wire terminal_controls_axi_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Terminal_Controls_AXI WREADY" *)
output wire terminal_controls_axi_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Terminal_Controls_AXI BRESP" *)
output wire [1 : 0] terminal_controls_axi_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Terminal_Controls_AXI BVALID" *)
output wire terminal_controls_axi_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Terminal_Controls_AXI BREADY" *)
input wire terminal_controls_axi_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Terminal_Controls_AXI ARADDR" *)
input wire [3 : 0] terminal_controls_axi_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Terminal_Controls_AXI ARPROT" *)
input wire [2 : 0] terminal_controls_axi_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Terminal_Controls_AXI ARVALID" *)
input wire terminal_controls_axi_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Terminal_Controls_AXI ARREADY" *)
output wire terminal_controls_axi_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Terminal_Controls_AXI RDATA" *)
output wire [31 : 0] terminal_controls_axi_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Terminal_Controls_AXI RRESP" *)
output wire [1 : 0] terminal_controls_axi_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Terminal_Controls_AXI RVALID" *)
output wire terminal_controls_axi_rvalid;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME Terminal_Controls_AXI, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 4, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 4, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN Fixed_Termi\
nal_Display_terminal_controls_axi_aclk_0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 Terminal_Controls_AXI RREADY" *)
input wire terminal_controls_axi_rready;

  Terminal_Control_AXI #(
    .C_Terminal_Controls_AXI_DATA_WIDTH(32),  // Width of S_AXI data bus
    .C_Terminal_Controls_AXI_ADDR_WIDTH(4)  // Width of S_AXI address bus
  ) inst (
    .colors(colors),
    .character(character),
    .write_x(write_x),
    .write_y(write_y),
    .write_en(write_en),
    .cursor_x(cursor_x),
    .cursor_y(cursor_y),
    .terminal_controls_axi_aclk(terminal_controls_axi_aclk),
    .terminal_controls_axi_aresetn(terminal_controls_axi_aresetn),
    .terminal_controls_axi_awaddr(terminal_controls_axi_awaddr),
    .terminal_controls_axi_awprot(terminal_controls_axi_awprot),
    .terminal_controls_axi_awvalid(terminal_controls_axi_awvalid),
    .terminal_controls_axi_awready(terminal_controls_axi_awready),
    .terminal_controls_axi_wdata(terminal_controls_axi_wdata),
    .terminal_controls_axi_wstrb(terminal_controls_axi_wstrb),
    .terminal_controls_axi_wvalid(terminal_controls_axi_wvalid),
    .terminal_controls_axi_wready(terminal_controls_axi_wready),
    .terminal_controls_axi_bresp(terminal_controls_axi_bresp),
    .terminal_controls_axi_bvalid(terminal_controls_axi_bvalid),
    .terminal_controls_axi_bready(terminal_controls_axi_bready),
    .terminal_controls_axi_araddr(terminal_controls_axi_araddr),
    .terminal_controls_axi_arprot(terminal_controls_axi_arprot),
    .terminal_controls_axi_arvalid(terminal_controls_axi_arvalid),
    .terminal_controls_axi_arready(terminal_controls_axi_arready),
    .terminal_controls_axi_rdata(terminal_controls_axi_rdata),
    .terminal_controls_axi_rresp(terminal_controls_axi_rresp),
    .terminal_controls_axi_rvalid(terminal_controls_axi_rvalid),
    .terminal_controls_axi_rready(terminal_controls_axi_rready)
  );
endmodule
