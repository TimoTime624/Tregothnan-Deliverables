//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2024.1 (win64) Build 5076996 Wed May 22 18:37:14 MDT 2024
//Date        : Sun May  3 19:29:56 2026
//Host        : DESKTOP-0BFA7OC running 64-bit major release  (build 9200)
//Command     : generate_target Fixed_Terminal_Display.bd
//Design      : Fixed_Terminal_Display
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "Fixed_Terminal_Display,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=Fixed_Terminal_Display,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=4,numReposBlks=4,numNonXlnxBlks=1,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=2,numPkgbdBlks=0,bdsource=USER,da_axi4_cnt=1,da_board_cnt=2,da_microblaze_riscv_cnt=1,synth_mode=Hierarchical}" *) (* HW_HANDOFF = "Fixed_Terminal_Display.hwdef" *) 
module Fixed_Terminal_Display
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
  (* X_INTERFACE_INFO = "xilinx.com:interface:hdmi:2.0 HDMI_TX TMDS_CLK_N" *) output HDMI_TX_tmds_clk_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:hdmi:2.0 HDMI_TX TMDS_CLK_P" *) output HDMI_TX_tmds_clk_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:hdmi:2.0 HDMI_TX TMDS_DATA_N" *) output [2:0]HDMI_TX_tmds_data_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:hdmi:2.0 HDMI_TX TMDS_DATA_P" *) output [2:0]HDMI_TX_tmds_data_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 TC_AXI ARADDR" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME TC_AXI, ADDR_WIDTH 16, ARUSER_WIDTH 0, AWUSER_WIDTH 0, BUSER_WIDTH 0, CLK_DOMAIN Fixed_Terminal_Display_terminal_controls_axi_aclk_0, DATA_WIDTH 32, FREQ_HZ 100000000, HAS_BRESP 1, HAS_BURST 0, HAS_CACHE 0, HAS_LOCK 0, HAS_PROT 1, HAS_QOS 0, HAS_REGION 0, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 0, INSERT_VIP 0, MAX_BURST_LENGTH 1, NUM_READ_OUTSTANDING 1, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 1, NUM_WRITE_THREADS 1, PHASE 0.0, PROTOCOL AXI4LITE, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 0, SUPPORTS_NARROW_BURST 0, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 0" *) input [3:0]TC_AXI_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 TC_AXI ARPROT" *) input [2:0]TC_AXI_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 TC_AXI ARREADY" *) output TC_AXI_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 TC_AXI ARVALID" *) input TC_AXI_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 TC_AXI AWADDR" *) input [3:0]TC_AXI_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 TC_AXI AWPROT" *) input [2:0]TC_AXI_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 TC_AXI AWREADY" *) output TC_AXI_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 TC_AXI AWVALID" *) input TC_AXI_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 TC_AXI BREADY" *) input TC_AXI_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 TC_AXI BRESP" *) output [1:0]TC_AXI_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 TC_AXI BVALID" *) output TC_AXI_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 TC_AXI RDATA" *) output [31:0]TC_AXI_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 TC_AXI RREADY" *) input TC_AXI_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 TC_AXI RRESP" *) output [1:0]TC_AXI_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 TC_AXI RVALID" *) output TC_AXI_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 TC_AXI WDATA" *) input [31:0]TC_AXI_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 TC_AXI WREADY" *) output TC_AXI_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 TC_AXI WSTRB" *) input [3:0]TC_AXI_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 TC_AXI WVALID" *) input TC_AXI_wvalid;
  input lockedIn;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.PIX5_CLKIN CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.PIX5_CLKIN, CLK_DOMAIN Fixed_Terminal_Display_pix5_clkIn_0, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input pix5_clkIn;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.PIX_CLKIN CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.PIX_CLKIN, CLK_DOMAIN Fixed_Terminal_Display_pix_clkIn_0, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input pix_clkIn;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RST RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RST, INSERT_VIP 0, POLARITY ACTIVE_HIGH" *) input rst;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.TERMINAL_CONTROLS_AXI_ACLK_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.TERMINAL_CONTROLS_AXI_ACLK_0, ASSOCIATED_BUSIF TC_AXI, ASSOCIATED_RESET terminal_controls_axi_aresetn_0, CLK_DOMAIN Fixed_Terminal_Display_terminal_controls_axi_aclk_0, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input terminal_controls_axi_aclk_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.TERMINAL_CONTROLS_AXI_ARESETN_0 RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.TERMINAL_CONTROLS_AXI_ARESETN_0, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input terminal_controls_axi_aresetn_0;

  wire [7:0]TC_AXI_character;
  wire [23:0]TC_AXI_colors;
  wire [5:0]TC_AXI_cursor_x;
  wire [4:0]TC_AXI_cursor_y;
  wire TC_AXI_write_en;
  wire [5:0]TC_AXI_write_x;
  wire [4:0]TC_AXI_write_y;
  wire [7:0]Terminal_Control_0_blue;
  wire [7:0]Terminal_Control_0_green;
  wire Terminal_Control_0_hsync_out;
  wire [7:0]Terminal_Control_0_red;
  wire Terminal_Control_0_vde_out;
  wire Terminal_Control_0_vsync_out;
  wire [3:0]Terminal_Controls_AXI_0_1_ARADDR;
  wire [2:0]Terminal_Controls_AXI_0_1_ARPROT;
  wire Terminal_Controls_AXI_0_1_ARREADY;
  wire Terminal_Controls_AXI_0_1_ARVALID;
  wire [3:0]Terminal_Controls_AXI_0_1_AWADDR;
  wire [2:0]Terminal_Controls_AXI_0_1_AWPROT;
  wire Terminal_Controls_AXI_0_1_AWREADY;
  wire Terminal_Controls_AXI_0_1_AWVALID;
  wire Terminal_Controls_AXI_0_1_BREADY;
  wire [1:0]Terminal_Controls_AXI_0_1_BRESP;
  wire Terminal_Controls_AXI_0_1_BVALID;
  wire [31:0]Terminal_Controls_AXI_0_1_RDATA;
  wire Terminal_Controls_AXI_0_1_RREADY;
  wire [1:0]Terminal_Controls_AXI_0_1_RRESP;
  wire Terminal_Controls_AXI_0_1_RVALID;
  wire [31:0]Terminal_Controls_AXI_0_1_WDATA;
  wire Terminal_Controls_AXI_0_1_WREADY;
  wire [3:0]Terminal_Controls_AXI_0_1_WSTRB;
  wire Terminal_Controls_AXI_0_1_WVALID;
  wire VGA_Wrapper_0_hsync;
  wire VGA_Wrapper_0_locked;
  wire VGA_Wrapper_0_pix5_clk;
  wire VGA_Wrapper_0_pix_clk;
  wire VGA_Wrapper_0_vde;
  wire VGA_Wrapper_0_vsync;
  wire [10:0]VGA_Wrapper_0_x_pix;
  wire [10:0]VGA_Wrapper_0_y_pix;
  wire hdmi_tx_0_hdmi_tx_TMDS_CLK_N;
  wire hdmi_tx_0_hdmi_tx_TMDS_CLK_P;
  wire [2:0]hdmi_tx_0_hdmi_tx_TMDS_DATA_N;
  wire [2:0]hdmi_tx_0_hdmi_tx_TMDS_DATA_P;
  wire lockedIn_0_1;
  wire pix5_clkIn_0_1;
  wire pix_clkIn_0_1;
  wire rst_0_1;
  wire terminal_controls_axi_aclk_0_1;
  wire terminal_controls_axi_aresetn_0_1;

  assign HDMI_TX_tmds_clk_n = hdmi_tx_0_hdmi_tx_TMDS_CLK_N;
  assign HDMI_TX_tmds_clk_p = hdmi_tx_0_hdmi_tx_TMDS_CLK_P;
  assign HDMI_TX_tmds_data_n[2:0] = hdmi_tx_0_hdmi_tx_TMDS_DATA_N;
  assign HDMI_TX_tmds_data_p[2:0] = hdmi_tx_0_hdmi_tx_TMDS_DATA_P;
  assign TC_AXI_arready = Terminal_Controls_AXI_0_1_ARREADY;
  assign TC_AXI_awready = Terminal_Controls_AXI_0_1_AWREADY;
  assign TC_AXI_bresp[1:0] = Terminal_Controls_AXI_0_1_BRESP;
  assign TC_AXI_bvalid = Terminal_Controls_AXI_0_1_BVALID;
  assign TC_AXI_rdata[31:0] = Terminal_Controls_AXI_0_1_RDATA;
  assign TC_AXI_rresp[1:0] = Terminal_Controls_AXI_0_1_RRESP;
  assign TC_AXI_rvalid = Terminal_Controls_AXI_0_1_RVALID;
  assign TC_AXI_wready = Terminal_Controls_AXI_0_1_WREADY;
  assign Terminal_Controls_AXI_0_1_ARADDR = TC_AXI_araddr[3:0];
  assign Terminal_Controls_AXI_0_1_ARPROT = TC_AXI_arprot[2:0];
  assign Terminal_Controls_AXI_0_1_ARVALID = TC_AXI_arvalid;
  assign Terminal_Controls_AXI_0_1_AWADDR = TC_AXI_awaddr[3:0];
  assign Terminal_Controls_AXI_0_1_AWPROT = TC_AXI_awprot[2:0];
  assign Terminal_Controls_AXI_0_1_AWVALID = TC_AXI_awvalid;
  assign Terminal_Controls_AXI_0_1_BREADY = TC_AXI_bready;
  assign Terminal_Controls_AXI_0_1_RREADY = TC_AXI_rready;
  assign Terminal_Controls_AXI_0_1_WDATA = TC_AXI_wdata[31:0];
  assign Terminal_Controls_AXI_0_1_WSTRB = TC_AXI_wstrb[3:0];
  assign Terminal_Controls_AXI_0_1_WVALID = TC_AXI_wvalid;
  assign lockedIn_0_1 = lockedIn;
  assign pix5_clkIn_0_1 = pix5_clkIn;
  assign pix_clkIn_0_1 = pix_clkIn;
  assign rst_0_1 = rst;
  assign terminal_controls_axi_aclk_0_1 = terminal_controls_axi_aclk_0;
  assign terminal_controls_axi_aresetn_0_1 = terminal_controls_axi_aresetn_0;
  Fixed_Terminal_Display_Terminal_Control_0_0 TC
       (.axi_clk(terminal_controls_axi_aclk_0_1),
        .blue(Terminal_Control_0_blue),
        .character_input(TC_AXI_character),
        .colors(TC_AXI_colors),
        .cursor_x(TC_AXI_cursor_x),
        .cursor_y(TC_AXI_cursor_y),
        .green(Terminal_Control_0_green),
        .hsync_in(VGA_Wrapper_0_hsync),
        .hsync_out(Terminal_Control_0_hsync_out),
        .pixel_clk(VGA_Wrapper_0_pix_clk),
        .red(Terminal_Control_0_red),
        .rst(rst_0_1),
        .vde_in(VGA_Wrapper_0_vde),
        .vde_out(Terminal_Control_0_vde_out),
        .vsync_in(VGA_Wrapper_0_vsync),
        .vsync_out(Terminal_Control_0_vsync_out),
        .write_en(TC_AXI_write_en),
        .write_x(TC_AXI_write_x),
        .write_y(TC_AXI_write_y),
        .x_pix(VGA_Wrapper_0_x_pix),
        .y_pix(VGA_Wrapper_0_y_pix));
  Fixed_Terminal_Display_Terminal_Control_AXI_0_1 TC_AXI
       (.character(TC_AXI_character),
        .colors(TC_AXI_colors),
        .cursor_x(TC_AXI_cursor_x),
        .cursor_y(TC_AXI_cursor_y),
        .terminal_controls_axi_aclk(terminal_controls_axi_aclk_0_1),
        .terminal_controls_axi_araddr(Terminal_Controls_AXI_0_1_ARADDR),
        .terminal_controls_axi_aresetn(terminal_controls_axi_aresetn_0_1),
        .terminal_controls_axi_arprot(Terminal_Controls_AXI_0_1_ARPROT),
        .terminal_controls_axi_arready(Terminal_Controls_AXI_0_1_ARREADY),
        .terminal_controls_axi_arvalid(Terminal_Controls_AXI_0_1_ARVALID),
        .terminal_controls_axi_awaddr(Terminal_Controls_AXI_0_1_AWADDR),
        .terminal_controls_axi_awprot(Terminal_Controls_AXI_0_1_AWPROT),
        .terminal_controls_axi_awready(Terminal_Controls_AXI_0_1_AWREADY),
        .terminal_controls_axi_awvalid(Terminal_Controls_AXI_0_1_AWVALID),
        .terminal_controls_axi_bready(Terminal_Controls_AXI_0_1_BREADY),
        .terminal_controls_axi_bresp(Terminal_Controls_AXI_0_1_BRESP),
        .terminal_controls_axi_bvalid(Terminal_Controls_AXI_0_1_BVALID),
        .terminal_controls_axi_rdata(Terminal_Controls_AXI_0_1_RDATA),
        .terminal_controls_axi_rready(Terminal_Controls_AXI_0_1_RREADY),
        .terminal_controls_axi_rresp(Terminal_Controls_AXI_0_1_RRESP),
        .terminal_controls_axi_rvalid(Terminal_Controls_AXI_0_1_RVALID),
        .terminal_controls_axi_wdata(Terminal_Controls_AXI_0_1_WDATA),
        .terminal_controls_axi_wready(Terminal_Controls_AXI_0_1_WREADY),
        .terminal_controls_axi_wstrb(Terminal_Controls_AXI_0_1_WSTRB),
        .terminal_controls_axi_wvalid(Terminal_Controls_AXI_0_1_WVALID),
        .write_en(TC_AXI_write_en),
        .write_x(TC_AXI_write_x),
        .write_y(TC_AXI_write_y));
  Fixed_Terminal_Display_VGA_Wrapper_0_0 VGA_Wrapper_0
       (.hsync(VGA_Wrapper_0_hsync),
        .locked(VGA_Wrapper_0_locked),
        .lockedIn(lockedIn_0_1),
        .pix5_clk(VGA_Wrapper_0_pix5_clk),
        .pix5_clkIn(pix5_clkIn_0_1),
        .pix_clk(VGA_Wrapper_0_pix_clk),
        .pix_clkIn(pix_clkIn_0_1),
        .rst(rst_0_1),
        .vde(VGA_Wrapper_0_vde),
        .vsync(VGA_Wrapper_0_vsync),
        .x_pix(VGA_Wrapper_0_x_pix),
        .y_pix(VGA_Wrapper_0_y_pix));
  Fixed_Terminal_Display_hdmi_tx_0_0 hdmi_tx_0
       (.TMDS_CLK_N(hdmi_tx_0_hdmi_tx_TMDS_CLK_N),
        .TMDS_CLK_P(hdmi_tx_0_hdmi_tx_TMDS_CLK_P),
        .TMDS_DATA_N(hdmi_tx_0_hdmi_tx_TMDS_DATA_N),
        .TMDS_DATA_P(hdmi_tx_0_hdmi_tx_TMDS_DATA_P),
        .blue(Terminal_Control_0_blue),
        .green(Terminal_Control_0_green),
        .hsync(Terminal_Control_0_hsync_out),
        .pix_clk(VGA_Wrapper_0_pix_clk),
        .pix_clk_locked(VGA_Wrapper_0_locked),
        .pix_clkx5(VGA_Wrapper_0_pix5_clk),
        .red(Terminal_Control_0_red),
        .rst(rst_0_1),
        .vde(Terminal_Control_0_vde_out),
        .vsync(Terminal_Control_0_vsync_out));
endmodule
