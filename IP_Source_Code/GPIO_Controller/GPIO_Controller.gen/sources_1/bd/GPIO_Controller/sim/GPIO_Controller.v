//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2024.1 (win64) Build 5076996 Wed May 22 18:37:14 MDT 2024
//Date        : Fri Mar 13 18:25:48 2026
//Host        : DESKTOP-0BFA7OC running 64-bit major release  (build 9200)
//Command     : generate_target GPIO_Controller.bd
//Design      : GPIO_Controller
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "GPIO_Controller,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=GPIO_Controller,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=3,numReposBlks=3,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=1,numPkgbdBlks=0,bdsource=USER,synth_mode=Hierarchical}" *) (* HW_HANDOFF = "GPIO_Controller.hwdef" *) 
module GPIO_Controller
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
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_0 ARADDR" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXI_0, ADDR_WIDTH 16, ARUSER_WIDTH 0, AWUSER_WIDTH 0, BUSER_WIDTH 0, CLK_DOMAIN GPIO_Controller_s_axi_aclk_0, DATA_WIDTH 32, FREQ_HZ 166666667, HAS_BRESP 1, HAS_BURST 0, HAS_CACHE 0, HAS_LOCK 0, HAS_PROT 0, HAS_QOS 0, HAS_REGION 0, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 0, INSERT_VIP 0, MAX_BURST_LENGTH 1, NUM_READ_OUTSTANDING 1, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 1, NUM_WRITE_THREADS 1, PHASE 0.0, PROTOCOL AXI4LITE, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 0, SUPPORTS_NARROW_BURST 0, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 0" *) input [8:0]S_AXI_0_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_0 ARREADY" *) output S_AXI_0_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_0 ARVALID" *) input S_AXI_0_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_0 AWADDR" *) input [8:0]S_AXI_0_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_0 AWREADY" *) output S_AXI_0_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_0 AWVALID" *) input S_AXI_0_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_0 BREADY" *) input S_AXI_0_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_0 BRESP" *) output [1:0]S_AXI_0_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_0 BVALID" *) output S_AXI_0_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_0 RDATA" *) output [31:0]S_AXI_0_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_0 RREADY" *) input S_AXI_0_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_0 RRESP" *) output [1:0]S_AXI_0_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_0 RVALID" *) output S_AXI_0_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_0 WDATA" *) input [31:0]S_AXI_0_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_0 WREADY" *) output S_AXI_0_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_0 WSTRB" *) input [3:0]S_AXI_0_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_0 WVALID" *) input S_AXI_0_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_OUTPUT_AXI_0 ARADDR" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_OUTPUT_AXI_0, ADDR_WIDTH 16, ARUSER_WIDTH 0, AWUSER_WIDTH 0, BUSER_WIDTH 0, CLK_DOMAIN GPIO_Controller_s_axi_aclk_0, DATA_WIDTH 32, FREQ_HZ 166666667, HAS_BRESP 1, HAS_BURST 0, HAS_CACHE 0, HAS_LOCK 0, HAS_PROT 1, HAS_QOS 0, HAS_REGION 0, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 0, INSERT_VIP 0, MAX_BURST_LENGTH 1, NUM_READ_OUTSTANDING 1, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 1, NUM_WRITE_THREADS 1, PHASE 0.0, PROTOCOL AXI4LITE, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 0, SUPPORTS_NARROW_BURST 0, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 0" *) input [3:0]S_OUTPUT_AXI_0_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_OUTPUT_AXI_0 ARPROT" *) input [2:0]S_OUTPUT_AXI_0_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_OUTPUT_AXI_0 ARREADY" *) output S_OUTPUT_AXI_0_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_OUTPUT_AXI_0 ARVALID" *) input S_OUTPUT_AXI_0_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_OUTPUT_AXI_0 AWADDR" *) input [3:0]S_OUTPUT_AXI_0_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_OUTPUT_AXI_0 AWPROT" *) input [2:0]S_OUTPUT_AXI_0_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_OUTPUT_AXI_0 AWREADY" *) output S_OUTPUT_AXI_0_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_OUTPUT_AXI_0 AWVALID" *) input S_OUTPUT_AXI_0_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_OUTPUT_AXI_0 BREADY" *) input S_OUTPUT_AXI_0_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_OUTPUT_AXI_0 BRESP" *) output [1:0]S_OUTPUT_AXI_0_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_OUTPUT_AXI_0 BVALID" *) output S_OUTPUT_AXI_0_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_OUTPUT_AXI_0 RDATA" *) output [31:0]S_OUTPUT_AXI_0_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_OUTPUT_AXI_0 RREADY" *) input S_OUTPUT_AXI_0_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_OUTPUT_AXI_0 RRESP" *) output [1:0]S_OUTPUT_AXI_0_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_OUTPUT_AXI_0 RVALID" *) output S_OUTPUT_AXI_0_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_OUTPUT_AXI_0 WDATA" *) input [31:0]S_OUTPUT_AXI_0_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_OUTPUT_AXI_0 WREADY" *) output S_OUTPUT_AXI_0_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_OUTPUT_AXI_0 WSTRB" *) input [3:0]S_OUTPUT_AXI_0_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_OUTPUT_AXI_0 WVALID" *) input S_OUTPUT_AXI_0_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.S_AXI_ACLK_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.S_AXI_ACLK_0, ASSOCIATED_BUSIF S_OUTPUT_AXI_0:S_AXI_0, ASSOCIATED_RESET s_axi_aresetn_0, CLK_DOMAIN GPIO_Controller_s_axi_aclk_0, FREQ_HZ 166666667, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input s_axi_aclk_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.S_AXI_ARESETN_0 RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.S_AXI_ARESETN_0, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input s_axi_aresetn_0;

  wire [3:0]BTN_1;
  wire [3:0]Debug_Selector_0_GPIO_BTN;
  wire [15:0]Debug_Selector_0_GPIO_SW;
  wire [15:0]Debug_Selector_0_LED;
  wire [5:0]Debug_Selector_0_RGB;
  wire [15:0]Output_Controller_0_LED;
  wire [5:0]Output_Controller_0_RGB;
  wire [15:0]SW_1;
  wire [8:0]S_AXI_0_1_ARADDR;
  wire S_AXI_0_1_ARREADY;
  wire S_AXI_0_1_ARVALID;
  wire [8:0]S_AXI_0_1_AWADDR;
  wire S_AXI_0_1_AWREADY;
  wire S_AXI_0_1_AWVALID;
  wire S_AXI_0_1_BREADY;
  wire [1:0]S_AXI_0_1_BRESP;
  wire S_AXI_0_1_BVALID;
  wire [31:0]S_AXI_0_1_RDATA;
  wire S_AXI_0_1_RREADY;
  wire [1:0]S_AXI_0_1_RRESP;
  wire S_AXI_0_1_RVALID;
  wire [31:0]S_AXI_0_1_WDATA;
  wire S_AXI_0_1_WREADY;
  wire [3:0]S_AXI_0_1_WSTRB;
  wire S_AXI_0_1_WVALID;
  wire [3:0]S_OUTPUT_AXI_0_1_ARADDR;
  wire [2:0]S_OUTPUT_AXI_0_1_ARPROT;
  wire S_OUTPUT_AXI_0_1_ARREADY;
  wire S_OUTPUT_AXI_0_1_ARVALID;
  wire [3:0]S_OUTPUT_AXI_0_1_AWADDR;
  wire [2:0]S_OUTPUT_AXI_0_1_AWPROT;
  wire S_OUTPUT_AXI_0_1_AWREADY;
  wire S_OUTPUT_AXI_0_1_AWVALID;
  wire S_OUTPUT_AXI_0_1_BREADY;
  wire [1:0]S_OUTPUT_AXI_0_1_BRESP;
  wire S_OUTPUT_AXI_0_1_BVALID;
  wire [31:0]S_OUTPUT_AXI_0_1_RDATA;
  wire S_OUTPUT_AXI_0_1_RREADY;
  wire [1:0]S_OUTPUT_AXI_0_1_RRESP;
  wire S_OUTPUT_AXI_0_1_RVALID;
  wire [31:0]S_OUTPUT_AXI_0_1_WDATA;
  wire S_OUTPUT_AXI_0_1_WREADY;
  wire [3:0]S_OUTPUT_AXI_0_1_WSTRB;
  wire S_OUTPUT_AXI_0_1_WVALID;
  wire s_axi_aclk_0_1;
  wire s_axi_aresetn_0_1;

  assign BTN_1 = BTN[3:0];
  assign LED[15:0] = Debug_Selector_0_LED;
  assign RGB[5:0] = Debug_Selector_0_RGB;
  assign SW_1 = SW[15:0];
  assign S_AXI_0_1_ARADDR = S_AXI_0_araddr[8:0];
  assign S_AXI_0_1_ARVALID = S_AXI_0_arvalid;
  assign S_AXI_0_1_AWADDR = S_AXI_0_awaddr[8:0];
  assign S_AXI_0_1_AWVALID = S_AXI_0_awvalid;
  assign S_AXI_0_1_BREADY = S_AXI_0_bready;
  assign S_AXI_0_1_RREADY = S_AXI_0_rready;
  assign S_AXI_0_1_WDATA = S_AXI_0_wdata[31:0];
  assign S_AXI_0_1_WSTRB = S_AXI_0_wstrb[3:0];
  assign S_AXI_0_1_WVALID = S_AXI_0_wvalid;
  assign S_AXI_0_arready = S_AXI_0_1_ARREADY;
  assign S_AXI_0_awready = S_AXI_0_1_AWREADY;
  assign S_AXI_0_bresp[1:0] = S_AXI_0_1_BRESP;
  assign S_AXI_0_bvalid = S_AXI_0_1_BVALID;
  assign S_AXI_0_rdata[31:0] = S_AXI_0_1_RDATA;
  assign S_AXI_0_rresp[1:0] = S_AXI_0_1_RRESP;
  assign S_AXI_0_rvalid = S_AXI_0_1_RVALID;
  assign S_AXI_0_wready = S_AXI_0_1_WREADY;
  assign S_OUTPUT_AXI_0_1_ARADDR = S_OUTPUT_AXI_0_araddr[3:0];
  assign S_OUTPUT_AXI_0_1_ARPROT = S_OUTPUT_AXI_0_arprot[2:0];
  assign S_OUTPUT_AXI_0_1_ARVALID = S_OUTPUT_AXI_0_arvalid;
  assign S_OUTPUT_AXI_0_1_AWADDR = S_OUTPUT_AXI_0_awaddr[3:0];
  assign S_OUTPUT_AXI_0_1_AWPROT = S_OUTPUT_AXI_0_awprot[2:0];
  assign S_OUTPUT_AXI_0_1_AWVALID = S_OUTPUT_AXI_0_awvalid;
  assign S_OUTPUT_AXI_0_1_BREADY = S_OUTPUT_AXI_0_bready;
  assign S_OUTPUT_AXI_0_1_RREADY = S_OUTPUT_AXI_0_rready;
  assign S_OUTPUT_AXI_0_1_WDATA = S_OUTPUT_AXI_0_wdata[31:0];
  assign S_OUTPUT_AXI_0_1_WSTRB = S_OUTPUT_AXI_0_wstrb[3:0];
  assign S_OUTPUT_AXI_0_1_WVALID = S_OUTPUT_AXI_0_wvalid;
  assign S_OUTPUT_AXI_0_arready = S_OUTPUT_AXI_0_1_ARREADY;
  assign S_OUTPUT_AXI_0_awready = S_OUTPUT_AXI_0_1_AWREADY;
  assign S_OUTPUT_AXI_0_bresp[1:0] = S_OUTPUT_AXI_0_1_BRESP;
  assign S_OUTPUT_AXI_0_bvalid = S_OUTPUT_AXI_0_1_BVALID;
  assign S_OUTPUT_AXI_0_rdata[31:0] = S_OUTPUT_AXI_0_1_RDATA;
  assign S_OUTPUT_AXI_0_rresp[1:0] = S_OUTPUT_AXI_0_1_RRESP;
  assign S_OUTPUT_AXI_0_rvalid = S_OUTPUT_AXI_0_1_RVALID;
  assign S_OUTPUT_AXI_0_wready = S_OUTPUT_AXI_0_1_WREADY;
  assign s_axi_aclk_0_1 = s_axi_aclk_0;
  assign s_axi_aresetn_0_1 = s_axi_aresetn_0;
  GPIO_Controller_Debug_Selector_0_0 Debug_Selector_0
       (.BTN(BTN_1),
        .GPIO_BTN(Debug_Selector_0_GPIO_BTN),
        .GPIO_SW(Debug_Selector_0_GPIO_SW),
        .I_AXI_LED(Output_Controller_0_LED),
        .I_AXI_RGB(Output_Controller_0_RGB),
        .LED(Debug_Selector_0_LED),
        .RGB(Debug_Selector_0_RGB),
        .SW(SW_1),
        .clk(s_axi_aclk_0_1),
        .rst(s_axi_aresetn_0_1));
  GPIO_Controller_Output_Controller_0_0 Output_Controller_0
       (.LED(Output_Controller_0_LED),
        .RGB(Output_Controller_0_RGB),
        .s_output_axi_aclk(s_axi_aclk_0_1),
        .s_output_axi_araddr(S_OUTPUT_AXI_0_1_ARADDR),
        .s_output_axi_aresetn(s_axi_aresetn_0_1),
        .s_output_axi_arprot(S_OUTPUT_AXI_0_1_ARPROT),
        .s_output_axi_arready(S_OUTPUT_AXI_0_1_ARREADY),
        .s_output_axi_arvalid(S_OUTPUT_AXI_0_1_ARVALID),
        .s_output_axi_awaddr(S_OUTPUT_AXI_0_1_AWADDR),
        .s_output_axi_awprot(S_OUTPUT_AXI_0_1_AWPROT),
        .s_output_axi_awready(S_OUTPUT_AXI_0_1_AWREADY),
        .s_output_axi_awvalid(S_OUTPUT_AXI_0_1_AWVALID),
        .s_output_axi_bready(S_OUTPUT_AXI_0_1_BREADY),
        .s_output_axi_bresp(S_OUTPUT_AXI_0_1_BRESP),
        .s_output_axi_bvalid(S_OUTPUT_AXI_0_1_BVALID),
        .s_output_axi_rdata(S_OUTPUT_AXI_0_1_RDATA),
        .s_output_axi_rready(S_OUTPUT_AXI_0_1_RREADY),
        .s_output_axi_rresp(S_OUTPUT_AXI_0_1_RRESP),
        .s_output_axi_rvalid(S_OUTPUT_AXI_0_1_RVALID),
        .s_output_axi_wdata(S_OUTPUT_AXI_0_1_WDATA),
        .s_output_axi_wready(S_OUTPUT_AXI_0_1_WREADY),
        .s_output_axi_wstrb(S_OUTPUT_AXI_0_1_WSTRB),
        .s_output_axi_wvalid(S_OUTPUT_AXI_0_1_WVALID));
  GPIO_Controller_axi_gpio_0_0 axi_gpio_0
       (.gpio2_io_i(Debug_Selector_0_GPIO_BTN),
        .gpio_io_i(Debug_Selector_0_GPIO_SW),
        .s_axi_aclk(s_axi_aclk_0_1),
        .s_axi_araddr(S_AXI_0_1_ARADDR),
        .s_axi_aresetn(s_axi_aresetn_0_1),
        .s_axi_arready(S_AXI_0_1_ARREADY),
        .s_axi_arvalid(S_AXI_0_1_ARVALID),
        .s_axi_awaddr(S_AXI_0_1_AWADDR),
        .s_axi_awready(S_AXI_0_1_AWREADY),
        .s_axi_awvalid(S_AXI_0_1_AWVALID),
        .s_axi_bready(S_AXI_0_1_BREADY),
        .s_axi_bresp(S_AXI_0_1_BRESP),
        .s_axi_bvalid(S_AXI_0_1_BVALID),
        .s_axi_rdata(S_AXI_0_1_RDATA),
        .s_axi_rready(S_AXI_0_1_RREADY),
        .s_axi_rresp(S_AXI_0_1_RRESP),
        .s_axi_rvalid(S_AXI_0_1_RVALID),
        .s_axi_wdata(S_AXI_0_1_WDATA),
        .s_axi_wready(S_AXI_0_1_WREADY),
        .s_axi_wstrb(S_AXI_0_1_WSTRB),
        .s_axi_wvalid(S_AXI_0_1_WVALID));
endmodule
