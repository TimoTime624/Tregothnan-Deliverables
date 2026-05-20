
`timescale 1 ns / 1 ps

	module SS_AXI #
	(
		// Users to add parameters here

		// User parameters ends
		// Do not modify the parameters beyond this line


		// Parameters of Axi Slave Bus Interface SS_AXI
		parameter integer C_SS_AXI_DATA_WIDTH	= 32,
		parameter integer C_SS_AXI_ADDR_WIDTH	= 4
	)
	(
		// Users to add ports here
		input clk,
        input [2:0] outsig,
        output [3:0] D0_AN,
        output [3:0] D1_AN,
        output [6:0] D0_SEG,
        output [6:0] D1_SEG,

		// User ports ends
		// Do not modify the ports beyond this line


		// Ports of Axi Slave Bus Interface SS_AXI
		input wire  ss_axi_aclk,
		input wire  ss_axi_aresetn,
		input wire [C_SS_AXI_ADDR_WIDTH-1 : 0] ss_axi_awaddr,
		input wire [2 : 0] ss_axi_awprot,
		input wire  ss_axi_awvalid,
		output wire  ss_axi_awready,
		input wire [C_SS_AXI_DATA_WIDTH-1 : 0] ss_axi_wdata,
		input wire [(C_SS_AXI_DATA_WIDTH/8)-1 : 0] ss_axi_wstrb,
		input wire  ss_axi_wvalid,
		output wire  ss_axi_wready,
		output wire [1 : 0] ss_axi_bresp,
		output wire  ss_axi_bvalid,
		input wire  ss_axi_bready,
		input wire [C_SS_AXI_ADDR_WIDTH-1 : 0] ss_axi_araddr,
		input wire [2 : 0] ss_axi_arprot,
		input wire  ss_axi_arvalid,
		output wire  ss_axi_arready,
		output wire [C_SS_AXI_DATA_WIDTH-1 : 0] ss_axi_rdata,
		output wire [1 : 0] ss_axi_rresp,
		output wire  ss_axi_rvalid,
		input wire  ss_axi_rready
	);
// Instantiation of Axi Bus Interface SS_AXI
	SS_AXI_slave_lite_v1_0_SS_AXI # ( 
		.C_S_AXI_DATA_WIDTH(C_SS_AXI_DATA_WIDTH),
		.C_S_AXI_ADDR_WIDTH(C_SS_AXI_ADDR_WIDTH)
	) SS_AXI_slave_lite_v1_0_SS_AXI_inst (
		.S_AXI_ACLK(ss_axi_aclk),
		.S_AXI_ARESETN(ss_axi_aresetn),
		.S_AXI_AWADDR(ss_axi_awaddr),
		.S_AXI_AWPROT(ss_axi_awprot),
		.S_AXI_AWVALID(ss_axi_awvalid),
		.S_AXI_AWREADY(ss_axi_awready),
		.S_AXI_WDATA(ss_axi_wdata),
		.S_AXI_WSTRB(ss_axi_wstrb),
		.S_AXI_WVALID(ss_axi_wvalid),
		.S_AXI_WREADY(ss_axi_wready),
		.S_AXI_BRESP(ss_axi_bresp),
		.S_AXI_BVALID(ss_axi_bvalid),
		.S_AXI_BREADY(ss_axi_bready),
		.S_AXI_ARADDR(ss_axi_araddr),
		.S_AXI_ARPROT(ss_axi_arprot),
		.S_AXI_ARVALID(ss_axi_arvalid),
		.S_AXI_ARREADY(ss_axi_arready),
		.S_AXI_RDATA(ss_axi_rdata),
		.S_AXI_RRESP(ss_axi_rresp),
		.S_AXI_RVALID(ss_axi_rvalid),
		.S_AXI_RREADY(ss_axi_rready),
		
		//added
		.clk(clk),
		.outsig(outsig),
		.D0_AN(D0_AN),
		.D1_AN(D1_AN),
		.D0_SEG(D0_SEG),
		.D1_SEG(D1_SEG)
		
		
		
	);

	// Add user logic here

	// User logic ends

	endmodule
