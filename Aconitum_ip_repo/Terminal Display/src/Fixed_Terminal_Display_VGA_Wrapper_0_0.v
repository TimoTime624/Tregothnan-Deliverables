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


// IP VLNV: xilinx.com:module_ref:VGA_Wrapper:1.0
// IP Revision: 1

(* X_CORE_INFO = "VGA_Wrapper,Vivado 2024.1" *)
(* CHECK_LICENSE_TYPE = "Fixed_Terminal_Display_VGA_Wrapper_0_0,VGA_Wrapper,{}" *)
(* CORE_GENERATION_INFO = "Fixed_Terminal_Display_VGA_Wrapper_0_0,VGA_Wrapper,{x_ipProduct=Vivado 2024.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=VGA_Wrapper,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}" *)
(* IP_DEFINITION_SOURCE = "module_ref" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module Fixed_Terminal_Display_VGA_Wrapper_0_0 (
  pix_clkIn,
  pix5_clkIn,
  rst,
  lockedIn,
  pix_clk,
  pix5_clk,
  locked,
  hsync,
  vsync,
  vde,
  x_pix,
  y_pix
);

(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME pix_clkIn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN Fixed_Terminal_Display_pix_clkIn_0, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 pix_clkIn CLK" *)
input wire pix_clkIn;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME pix5_clkIn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN Fixed_Terminal_Display_pix5_clkIn_0, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 pix5_clkIn CLK" *)
input wire pix5_clkIn;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst RST" *)
input wire rst;
input wire lockedIn;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME pix_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN Fixed_Terminal_Display_VGA_Wrapper_0_0_pix_clk, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 pix_clk CLK" *)
output wire pix_clk;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME pix5_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN Fixed_Terminal_Display_VGA_Wrapper_0_0_pix5_clk, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 pix5_clk CLK" *)
output wire pix5_clk;
output wire locked;
output wire hsync;
output wire vsync;
output wire vde;
output wire [10 : 0] x_pix;
output wire [10 : 0] y_pix;

  VGA_Wrapper inst (
    .pix_clkIn(pix_clkIn),
    .pix5_clkIn(pix5_clkIn),
    .rst(rst),
    .lockedIn(lockedIn),
    .pix_clk(pix_clk),
    .pix5_clk(pix5_clk),
    .locked(locked),
    .hsync(hsync),
    .vsync(vsync),
    .vde(vde),
    .x_pix(x_pix),
    .y_pix(y_pix)
  );
endmodule
