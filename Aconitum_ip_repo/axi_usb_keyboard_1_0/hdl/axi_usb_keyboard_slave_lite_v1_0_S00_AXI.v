
`timescale 1 ns / 1 ps

	module axi_usb_keyboard_slave_lite_v1_0_S00_AXI #
	(
    parameter integer C_S_AXI_DATA_WIDTH = 32,
    parameter integer C_S_AXI_ADDR_WIDTH = 5
)
(
    // User ports
    input  wire        new_char,
    input  wire [7:0]  new_ascii,
    input  wire [7:0]  new_keycode,

    input  wire [63:0] report_pkt,
    input  wire [7:0]  report_len,
    input  wire        report_valid,

    input  wire        poll_active,
    input  wire        cfg_set_done,
    input  wire        addr_done,
    input  wire        cfg_done,
    input  wire        dev_done,

    input  wire [6:0]  core_state,
    input  wire [3:0]  dbg_stage,
    input  wire [7:0]  hrsl_last,
    input  wire [7:0]  rcvbc_last,

    output reg         char_clear,

    // AXI clock/reset
    input wire S_AXI_ACLK,
    input wire S_AXI_ARESETN,

    // AXI write address
    input wire [C_S_AXI_ADDR_WIDTH-1 : 0] S_AXI_AWADDR,
    input wire [2 : 0] S_AXI_AWPROT,
    input wire S_AXI_AWVALID,
    output wire S_AXI_AWREADY,

    // AXI write data
    input wire [C_S_AXI_DATA_WIDTH-1 : 0] S_AXI_WDATA,
    input wire [(C_S_AXI_DATA_WIDTH/8)-1 : 0] S_AXI_WSTRB,
    input wire S_AXI_WVALID,
    output wire S_AXI_WREADY,

    // AXI write response
    output wire [1 : 0] S_AXI_BRESP,
    output wire S_AXI_BVALID,
    input wire S_AXI_BREADY,

    // AXI read address
    input wire [C_S_AXI_ADDR_WIDTH-1 : 0] S_AXI_ARADDR,
    input wire [2 : 0] S_AXI_ARPROT,
    input wire S_AXI_ARVALID,
    output wire S_AXI_ARREADY,

    // AXI read data
    output wire [C_S_AXI_DATA_WIDTH-1 : 0] S_AXI_RDATA,
    output wire [1 : 0] S_AXI_RRESP,
    output wire S_AXI_RVALID,
    input wire S_AXI_RREADY
);

    reg [C_S_AXI_ADDR_WIDTH-1 : 0] axi_awaddr;
    reg axi_awready;
    reg axi_wready;
    reg [1:0] axi_bresp;
    reg axi_bvalid;

    reg [C_S_AXI_ADDR_WIDTH-1 : 0] axi_araddr;
    reg axi_arready;
    reg [C_S_AXI_DATA_WIDTH-1:0] axi_rdata;
    reg [1:0] axi_rresp;
    reg axi_rvalid;

    localparam integer ADDR_LSB = 2;
    localparam integer OPT_MEM_ADDR_BITS = 2;

    wire slv_reg_wren;
    wire slv_reg_rden;

    wire [2:0] write_addr;
    wire [2:0] read_addr;

    assign write_addr = axi_awaddr[ADDR_LSB+OPT_MEM_ADDR_BITS : ADDR_LSB];
    assign read_addr  = axi_araddr[ADDR_LSB+OPT_MEM_ADDR_BITS : ADDR_LSB];

    assign S_AXI_AWREADY = axi_awready;
    assign S_AXI_WREADY  = axi_wready;
    assign S_AXI_BRESP   = axi_bresp;
    assign S_AXI_BVALID  = axi_bvalid;
    assign S_AXI_ARREADY = axi_arready;
    assign S_AXI_RDATA   = axi_rdata;
    assign S_AXI_RRESP   = axi_rresp;
    assign S_AXI_RVALID  = axi_rvalid;

    assign slv_reg_wren = axi_wready && S_AXI_WVALID && axi_awready && S_AXI_AWVALID;
    assign slv_reg_rden = axi_arready && S_AXI_ARVALID && ~axi_rvalid;

    //--------------------------------------------------------------------------
    // Register map
    //
    // 0x00 STATUS
    //      bit0  = new_char
    //      bit1  = report_valid
    //      bit2  = poll_active
    //      bit3  = cfg_set_done
    //      bit4  = addr_done
    //      bit5  = cfg_done
    //      bit6  = dev_done
    //
    // 0x04 KEYDATA
    //      [7:0]   = new_ascii
    //      [15:8]  = new_keycode
    //
    // 0x08 REPORT_LO
    //      report_pkt[31:0]
    //
    // 0x0C REPORT_HI
    //      report_pkt[63:32]
    //
    // 0x10 REPORT_LEN
    //      [7:0] = report_len
    //
    // 0x14 DEBUG0
    //      [6:0]   = core_state
    //      [11:8]  = dbg_stage
    //
    // 0x18 DEBUG1
    //      [7:0]   = hrsl_last
    //      [15:8]  = rcvbc_last
    //
    // 0x1C CONTROL
    //      write bit0 = 1 to clear new_char
    //--------------------------------------------------------------------------

    // Write address ready
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN)
            axi_awready <= 1'b0;
        else if (!axi_awready && S_AXI_AWVALID && S_AXI_WVALID)
            axi_awready <= 1'b1;
        else
            axi_awready <= 1'b0;
    end

    // Latch write address
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN)
            axi_awaddr <= {C_S_AXI_ADDR_WIDTH{1'b0}};
        else if (!axi_awready && S_AXI_AWVALID && S_AXI_WVALID)
            axi_awaddr <= S_AXI_AWADDR;
    end

    // Write data ready
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN)
            axi_wready <= 1'b0;
        else if (!axi_wready && S_AXI_WVALID && S_AXI_AWVALID)
            axi_wready <= 1'b1;
        else
            axi_wready <= 1'b0;
    end

    // Write response
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) begin
            axi_bvalid <= 1'b0;
            axi_bresp  <= 2'b00;
        end else begin
            if (axi_awready && S_AXI_AWVALID && !axi_bvalid &&
                axi_wready && S_AXI_WVALID) begin
                axi_bvalid <= 1'b1;
                axi_bresp  <= 2'b00;
            end else if (S_AXI_BREADY && axi_bvalid) begin
                axi_bvalid <= 1'b0;
            end
        end
    end

    // CONTROL write handling
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) begin
            char_clear <= 1'b0;
        end else begin
            char_clear <= 1'b0;

            if (slv_reg_wren) begin
                case (write_addr)
                    3'h7: begin
                        if (S_AXI_WDATA[0])
                            char_clear <= 1'b1;
                    end
                    default: begin
                        char_clear <= 1'b0;
                    end
                endcase
            end
        end
    end

    // Read address ready
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) begin
            axi_arready <= 1'b0;
            axi_araddr  <= {C_S_AXI_ADDR_WIDTH{1'b0}};
        end else begin
            if (!axi_arready && S_AXI_ARVALID) begin
                axi_arready <= 1'b1;
                axi_araddr  <= S_AXI_ARADDR;
            end else begin
                axi_arready <= 1'b0;
            end
        end
    end

    // Read data valid
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) begin
            axi_rvalid <= 1'b0;
            axi_rresp  <= 2'b00;
        end else begin
            if (slv_reg_rden) begin
                axi_rvalid <= 1'b1;
                axi_rresp  <= 2'b00;
            end else if (axi_rvalid && S_AXI_RREADY) begin
                axi_rvalid <= 1'b0;
            end
        end
    end

    // Read mux
    always @(*) begin
        case (read_addr)
            3'h0: axi_rdata = {
                25'd0,
                dev_done,
                cfg_done,
                addr_done,
                cfg_set_done,
                poll_active,
                report_valid,
                new_char
            };

            3'h1: axi_rdata = {
                16'd0,
                new_keycode,
                new_ascii
            };

            3'h2: axi_rdata = report_pkt[31:0];

            3'h3: axi_rdata = report_pkt[63:32];

            3'h4: axi_rdata = {
                24'd0,
                report_len
            };

            3'h5: axi_rdata = {
                20'd0,
                dbg_stage,
                1'b0,
                core_state
            };

            3'h6: axi_rdata = {
                16'd0,
                rcvbc_last,
                hrsl_last
            };

            3'h7: axi_rdata = 32'd0;

            default: axi_rdata = 32'd0;
        endcase
    end

endmodule
