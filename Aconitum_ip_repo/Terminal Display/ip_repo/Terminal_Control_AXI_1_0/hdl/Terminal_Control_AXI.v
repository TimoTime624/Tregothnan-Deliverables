
`timescale 1 ns / 1 ps

	module Terminal_Control_AXI #
	(
		// Users to add parameters here

		// User parameters ends
		// Do not modify the parameters beyond this line


		// Parameters of Axi Slave Bus Interface Terminal_Controls_AXI
		parameter integer C_Terminal_Controls_AXI_DATA_WIDTH	= 32,
		parameter integer C_Terminal_Controls_AXI_ADDR_WIDTH	= 4
	)
	(
		// Users to add ports here
		output [23:0] colors,
		output [7:0] character,
		output [5:0] write_x,
		output [4:0] write_y,
		output write_en,
		output [5:0] cursor_x,
		output [4:0] cursor_y,

		// User ports ends
		// Do not modify the ports beyond this line


		// Ports of Axi Slave Bus Interface Terminal_Controls_AXI
		input wire  terminal_controls_axi_aclk,
		input wire  terminal_controls_axi_aresetn,
		input wire [C_Terminal_Controls_AXI_ADDR_WIDTH-1 : 0] terminal_controls_axi_awaddr,
		input wire [2 : 0] terminal_controls_axi_awprot,
		input wire  terminal_controls_axi_awvalid,
		output wire  terminal_controls_axi_awready,
		input wire [C_Terminal_Controls_AXI_DATA_WIDTH-1 : 0] terminal_controls_axi_wdata,
		input wire [(C_Terminal_Controls_AXI_DATA_WIDTH/8)-1 : 0] terminal_controls_axi_wstrb,
		input wire  terminal_controls_axi_wvalid,
		output wire  terminal_controls_axi_wready,
		output wire [1 : 0] terminal_controls_axi_bresp,
		output wire  terminal_controls_axi_bvalid,
		input wire  terminal_controls_axi_bready,
		input wire [C_Terminal_Controls_AXI_ADDR_WIDTH-1 : 0] terminal_controls_axi_araddr,
		input wire [2 : 0] terminal_controls_axi_arprot,
		input wire  terminal_controls_axi_arvalid,
		output wire  terminal_controls_axi_arready,
		output wire [C_Terminal_Controls_AXI_DATA_WIDTH-1 : 0] terminal_controls_axi_rdata,
		output wire [1 : 0] terminal_controls_axi_rresp,
		output wire  terminal_controls_axi_rvalid,
		input wire  terminal_controls_axi_rready
	);
// Instantiation of Axi Bus Interface Terminal_Controls_AXI
	Terminal_Control_AXI_slave_lite_v1_0_Terminal_Controls_AXI # ( 
		.C_S_AXI_DATA_WIDTH(C_Terminal_Controls_AXI_DATA_WIDTH),
		.C_S_AXI_ADDR_WIDTH(C_Terminal_Controls_AXI_ADDR_WIDTH)
	) Terminal_Control_AXI_slave_lite_v1_0_Terminal_Controls_AXI_inst (
		.S_AXI_ACLK(terminal_controls_axi_aclk),
		.S_AXI_ARESETN(terminal_controls_axi_aresetn),
		.S_AXI_AWADDR(terminal_controls_axi_awaddr),
		.S_AXI_AWPROT(terminal_controls_axi_awprot),
		.S_AXI_AWVALID(terminal_controls_axi_awvalid),
		.S_AXI_AWREADY(terminal_controls_axi_awready),
		.S_AXI_WDATA(terminal_controls_axi_wdata),
		.S_AXI_WSTRB(terminal_controls_axi_wstrb),
		.S_AXI_WVALID(terminal_controls_axi_wvalid),
		.S_AXI_WREADY(terminal_controls_axi_wready),
		.S_AXI_BRESP(terminal_controls_axi_bresp),
		.S_AXI_BVALID(terminal_controls_axi_bvalid),
		.S_AXI_BREADY(terminal_controls_axi_bready),
		.S_AXI_ARADDR(terminal_controls_axi_araddr),
		.S_AXI_ARPROT(terminal_controls_axi_arprot),
		.S_AXI_ARVALID(terminal_controls_axi_arvalid),
		.S_AXI_ARREADY(terminal_controls_axi_arready),
		.S_AXI_RDATA(terminal_controls_axi_rdata),
		.S_AXI_RRESP(terminal_controls_axi_rresp),
		.S_AXI_RVALID(terminal_controls_axi_rvalid),
		.S_AXI_RREADY(terminal_controls_axi_rready),
		
		// Added signals
		.colors(colors),
		.character(character),
		.write_x(write_x),
		.write_y(write_y),
		.write_en(write_en),
		.cursor_x(cursor_x),
		.cursor_y(cursor_y)
	);

	// Add user logic here

	// User logic ends

	endmodule
