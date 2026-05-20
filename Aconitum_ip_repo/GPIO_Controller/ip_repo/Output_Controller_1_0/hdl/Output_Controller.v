
`timescale 1 ns / 1 ps

	module Output_Controller #
	(
		// Users to add parameters here

		// User parameters ends
		// Do not modify the parameters beyond this line


		// Parameters of Axi Slave Bus Interface S_OUTPUT_AXI
		parameter integer C_S_OUTPUT_AXI_DATA_WIDTH	= 32,
		parameter integer C_S_OUTPUT_AXI_ADDR_WIDTH	= 4
	)
	(
		// Users to add ports here
        output wire [15:0] LED,
        output wire [5:0] RGB,
		// User ports ends
		// Do not modify the ports beyond this line


		// Ports of Axi Slave Bus Interface S_OUTPUT_AXI
		input wire  s_output_axi_aclk,
		input wire  s_output_axi_aresetn,
		input wire [C_S_OUTPUT_AXI_ADDR_WIDTH-1 : 0] s_output_axi_awaddr,
		input wire [2 : 0] s_output_axi_awprot,
		input wire  s_output_axi_awvalid,
		output wire  s_output_axi_awready,
		input wire [C_S_OUTPUT_AXI_DATA_WIDTH-1 : 0] s_output_axi_wdata,
		input wire [(C_S_OUTPUT_AXI_DATA_WIDTH/8)-1 : 0] s_output_axi_wstrb,
		input wire  s_output_axi_wvalid,
		output wire  s_output_axi_wready,
		output wire [1 : 0] s_output_axi_bresp,
		output wire  s_output_axi_bvalid,
		input wire  s_output_axi_bready,
		input wire [C_S_OUTPUT_AXI_ADDR_WIDTH-1 : 0] s_output_axi_araddr,
		input wire [2 : 0] s_output_axi_arprot,
		input wire  s_output_axi_arvalid,
		output wire  s_output_axi_arready,
		output wire [C_S_OUTPUT_AXI_DATA_WIDTH-1 : 0] s_output_axi_rdata,
		output wire [1 : 0] s_output_axi_rresp,
		output wire  s_output_axi_rvalid,
		input wire  s_output_axi_rready
	);
// Instantiation of Axi Bus Interface S_OUTPUT_AXI
	Output_Controller_slave_lite_v1_0_S_OUTPUT_AXI # ( 
		.C_S_AXI_DATA_WIDTH(C_S_OUTPUT_AXI_DATA_WIDTH),
		.C_S_AXI_ADDR_WIDTH(C_S_OUTPUT_AXI_ADDR_WIDTH)
	) Output_Controller_slave_lite_v1_0_S_OUTPUT_AXI_inst (
		.S_AXI_ACLK(s_output_axi_aclk),
		.S_AXI_ARESETN(s_output_axi_aresetn),
		.S_AXI_AWADDR(s_output_axi_awaddr),
		.S_AXI_AWPROT(s_output_axi_awprot),
		.S_AXI_AWVALID(s_output_axi_awvalid),
		.S_AXI_AWREADY(s_output_axi_awready),
		.S_AXI_WDATA(s_output_axi_wdata),
		.S_AXI_WSTRB(s_output_axi_wstrb),
		.S_AXI_WVALID(s_output_axi_wvalid),
		.S_AXI_WREADY(s_output_axi_wready),
		.S_AXI_BRESP(s_output_axi_bresp),
		.S_AXI_BVALID(s_output_axi_bvalid),
		.S_AXI_BREADY(s_output_axi_bready),
		.S_AXI_ARADDR(s_output_axi_araddr),
		.S_AXI_ARPROT(s_output_axi_arprot),
		.S_AXI_ARVALID(s_output_axi_arvalid),
		.S_AXI_ARREADY(s_output_axi_arready),
		.S_AXI_RDATA(s_output_axi_rdata),
		.S_AXI_RRESP(s_output_axi_rresp),
		.S_AXI_RVALID(s_output_axi_rvalid),
		.S_AXI_RREADY(s_output_axi_rready),
		
		.LED(LED),
		.RGB(RGB)
	);

	// Add user logic here

	// User logic ends

	endmodule
