
`timescale 1 ns / 1 ps

	module axi_usb_keyboard #
	(
    parameter integer C_S00_AXI_DATA_WIDTH = 32,
    parameter integer C_S00_AXI_ADDR_WIDTH = 5
    )
    (
    //======================================================================
    // USB / MAX3421E Physical Interface
    // These connect directly to the external USB host chip on your board
    //======================================================================
    input  wire USB_SPI_MISO,   // SPI data from MAX3421E → FPGA
    input  wire USB_INT,        // Interrupt from MAX3421E (not currently used in FSM)
    input wire [15:0] debug_sw,
    
    output wire USB_SPI_CCLK,   // SPI clock from FPGA → MAX3421E
    output wire USB_SS_B,       // SPI chip select (active low)
    output wire USB_SPI_MOSI,   // SPI data from FPGA → MAX3421E
    output wire USB_RESET_B,    // Reset line to MAX3421E (active low)

    //======================================================================
    // Optional Debug Output
    // Mirrors internal debug LED bus from the core
    // Useful for hardware debugging without AXI/software
    //======================================================================
    output wire [15:0] debug_led_bus,
    
    //======================================================================
    // AXI4-Lite Slave Interface (CPU <-> Hardware communication)
    // This is how Vitis software reads keyboard data
    //======================================================================
    input wire  s00_axi_aclk,       // AXI clock (also used as core clock)
    input wire  s00_axi_aresetn,    // Active-low reset

    input wire [C_S00_AXI_ADDR_WIDTH-1 : 0] s00_axi_awaddr,
    input wire [2 : 0] s00_axi_awprot,
    input wire  s00_axi_awvalid,
    output wire  s00_axi_awready,

    input wire [C_S00_AXI_DATA_WIDTH-1 : 0] s00_axi_wdata,
    input wire [(C_S00_AXI_DATA_WIDTH/8)-1 : 0] s00_axi_wstrb,
    input wire  s00_axi_wvalid,
    output wire  s00_axi_wready,

    output wire [1 : 0] s00_axi_bresp,
    output wire  s00_axi_bvalid,
    input wire  s00_axi_bready,

    input wire [C_S00_AXI_ADDR_WIDTH-1 : 0] s00_axi_araddr,
    input wire [2 : 0] s00_axi_arprot,
    input wire  s00_axi_arvalid,
    output wire  s00_axi_arready,

    output wire [C_S00_AXI_DATA_WIDTH-1 : 0] s00_axi_rdata,
    output wire [1 : 0] s00_axi_rresp,
    output wire  s00_axi_rvalid,
    input wire  s00_axi_rready
);

    //----------------------------------------------------------------------
    // Internal reset (active high for your core)
    //----------------------------------------------------------------------
    wire rst;
    assign rst = ~s00_axi_aresetn;

    //----------------------------------------------------------------------
    // Signals between AXI wrapper and USB keyboard core
    //----------------------------------------------------------------------

    // Control
    wire char_clear;   // AXI writes to CONTROL register → clears new_char latch

    // Keypress outputs (main thing software cares about)
    wire        new_char;     // 1 = new keypress available (latched)
    wire [7:0]  new_ascii;    // ASCII value of key
    wire [7:0]  new_keycode;  // Raw HID keycode

    // Full HID report (8 bytes)
    wire [63:0] report_pkt;
    wire [7:0]  report_len;
    wire        report_valid;

    // Enumeration / USB state tracking
    wire dev_done;
    wire cfg_done;
    wire addr_done;
    wire cfg_set_done;
    wire poll_active;

    // Debug / internal visibility
    wire [6:0] core_state;
    wire [3:0] dbg_stage;
    wire [7:0] hrsl_last;
    wire [7:0] rcvbc_last;

    //----------------------------------------------------------------------
    // USB Keyboard Host Core
    // This is your fully working FSM + SPI + HID logic
    //----------------------------------------------------------------------
    usb_keyboard_host_core u_core (
        .clk              (s00_axi_aclk),
        .rst              (rst),

        // No physical switches in AXI system → tie low
        .SW               (debug_sw),

        // USB interface
        .USB_SPI_MISO     (USB_SPI_MISO),
        .USB_INT          (USB_INT),
        .USB_SPI_CCLK     (USB_SPI_CCLK),
        .USB_SS_B         (USB_SS_B),
        .USB_SPI_MOSI     (USB_SPI_MOSI),
        .USB_RESET_B      (USB_RESET_B),

        // Control
        .char_clear       (char_clear),

        // Keypress outputs
        .new_char         (new_char),
        .new_ascii        (new_ascii),
        .new_keycode      (new_keycode),

        // HID report
        .report_pkt_out   (report_pkt),
        .report_len_out   (report_len),
        .report_valid_out (report_valid),

        // Status
        .dev_done_out     (dev_done),
        .cfg_done_out     (cfg_done),
        .addr_done_out    (addr_done),
        .cfg_set_done_out (cfg_set_done),
        .poll_active_out  (poll_active),

        // Debug
        .state_out        (core_state),
        .dbg_stage_out    (dbg_stage),
        .hrsl_last_out    (hrsl_last),
        .rcvbc_last_out   (rcvbc_last),

        .debug_led_bus    (debug_led_bus)
    );

    //----------------------------------------------------------------------
    // AXI Register Interface
    // Converts hardware signals into memory-mapped registers
    //----------------------------------------------------------------------
    axi_usb_keyboard_slave_lite_v1_0_S00_AXI # (
        .C_S_AXI_DATA_WIDTH(C_S00_AXI_DATA_WIDTH),
        .C_S_AXI_ADDR_WIDTH(C_S00_AXI_ADDR_WIDTH)
    ) usb_keyboard_axi_slave_lite_v1_0_S00_AXI_inst (
        .S_AXI_ACLK    (s00_axi_aclk),
        .S_AXI_ARESETN (s00_axi_aresetn),

        .S_AXI_AWADDR  (s00_axi_awaddr),
        .S_AXI_AWPROT  (s00_axi_awprot),
        .S_AXI_AWVALID (s00_axi_awvalid),
        .S_AXI_AWREADY (s00_axi_awready),

        .S_AXI_WDATA   (s00_axi_wdata),
        .S_AXI_WSTRB   (s00_axi_wstrb),
        .S_AXI_WVALID  (s00_axi_wvalid),
        .S_AXI_WREADY  (s00_axi_wready),

        .S_AXI_BRESP   (s00_axi_bresp),
        .S_AXI_BVALID  (s00_axi_bvalid),
        .S_AXI_BREADY  (s00_axi_bready),

        .S_AXI_ARADDR  (s00_axi_araddr),
        .S_AXI_ARPROT  (s00_axi_arprot),
        .S_AXI_ARVALID (s00_axi_arvalid),
        .S_AXI_ARREADY (s00_axi_arready),

        .S_AXI_RDATA   (s00_axi_rdata),
        .S_AXI_RRESP   (s00_axi_rresp),
        .S_AXI_RVALID  (s00_axi_rvalid),
        .S_AXI_RREADY  (s00_axi_rready),

        // Data exposed to software
        .new_char      (new_char),
        .new_ascii     (new_ascii),
        .new_keycode   (new_keycode),

        .report_pkt    (report_pkt),
        .report_len    (report_len),
        .report_valid  (report_valid),

        .poll_active   (poll_active),
        .cfg_set_done  (cfg_set_done),
        .addr_done     (addr_done),
        .cfg_done      (cfg_done),
        .dev_done      (dev_done),

        // Debug visibility
        .core_state    (core_state),
        .dbg_stage     (dbg_stage),
        .hrsl_last     (hrsl_last),
        .rcvbc_last    (rcvbc_last),

        // Control from software
        .char_clear    (char_clear)
    );

endmodule
