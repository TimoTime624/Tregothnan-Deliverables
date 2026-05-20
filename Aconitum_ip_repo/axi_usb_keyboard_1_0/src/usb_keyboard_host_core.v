`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/26/2026 06:59:40 PM
// Design Name: 
// Module Name: usb_keyboard_host_core
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module usb_keyboard_host_core (
    input  wire        clk,
    input  wire        rst,
    input  wire [15:0] SW,

    input  wire        USB_SPI_MISO,
    input  wire        USB_INT,

    output wire        USB_SPI_CCLK,
    output wire        USB_SS_B,
    output wire        USB_SPI_MOSI,
    output reg         USB_RESET_B,

    input  wire        char_clear,
    output reg         new_char,
    output reg  [7:0]  new_ascii,
    output reg  [7:0]  new_keycode,

    output wire [7:0]  cur_key_out,
    output wire [7:0]  cur_ascii_out,
    output wire [63:0] report_pkt_out,
    output wire [7:0]  report_len_out,
    output wire        report_valid_out,

    output wire        dev_done_out,
    output wire        cfg_done_out,
    output wire        addr_done_out,
    output wire        cfg_set_done_out,
    output wire        poll_active_out,
    output wire [6:0]  state_out,
    output wire [3:0]  dbg_stage_out,
    output wire [7:0]  hrsl_last_out,
    output wire [7:0]  rcvbc_last_out,

    output wire [15:0] debug_led_bus
);

    //--------------------------------------------------------------------------
    // SPI single-register interface
    //--------------------------------------------------------------------------
    reg         start_spi = 1'b0;
    reg  [15:0] spi_data  = 16'h0000;
    wire [15:0] spi_rx_data;
    wire        spi_busy;
    wire        spi_done;

    wire reg_spi_sclk;
    wire reg_spi_mosi;
    wire reg_spi_ss_n;

    spi_master #(
        .CLK_DIV(50)
    ) u_spi (
        .clk     (clk),
        .rst     (rst),
        .start   (start_spi),
        .tx_data (spi_data),
        .miso    (USB_SPI_MISO),
        .sclk    (reg_spi_sclk),
        .mosi    (reg_spi_mosi),
        .ss_n    (reg_spi_ss_n),
        .rx_data (spi_rx_data),
        .busy    (spi_busy),
        .done    (spi_done)
    );

    //--------------------------------------------------------------------------
    // SPI burst interface
    //--------------------------------------------------------------------------
    reg         burst_start   = 1'b0;
    reg         burst_is_read = 1'b0;
    reg  [7:0]  burst_cmd     = 8'h00;
    reg  [63:0] burst_tx_data = 64'h0000_0000_0000_0000;
    reg  [3:0]  burst_len     = 4'd0;
    reg         burst_sel     = 1'b0;

    wire        burst_busy;
    wire        burst_done;
    wire [63:0] burst_rx_data;
    wire        burst_spi_sclk;
    wire        burst_spi_mosi;
    wire        burst_spi_ss_n;

    spi_burst #(
        .CLK_DIV(50)
    ) u_spi_burst (
        .clk         (clk),
        .rst         (rst),
        .start       (burst_start),
        .is_read     (burst_is_read),
        .cmd         (burst_cmd),
        .tx_data     (burst_tx_data),
        .length      (burst_len),
        .miso        (USB_SPI_MISO),
        .sclk        (burst_spi_sclk),
        .mosi        (burst_spi_mosi),
        .ss_n        (burst_spi_ss_n),
        .rx_data     (burst_rx_data),
        .busy        (burst_busy),
        .done        (burst_done)
    );

    assign USB_SPI_CCLK = burst_sel ? burst_spi_sclk : reg_spi_sclk;
    assign USB_SPI_MOSI = burst_sel ? burst_spi_mosi : reg_spi_mosi;
    assign USB_SS_B     = burst_sel ? burst_spi_ss_n : reg_spi_ss_n;

    //--------------------------------------------------------------------------
    // MAX3421E helpers
    //--------------------------------------------------------------------------
    function [7:0] max_cmd_read;
        input [4:0] reg_addr;
        begin
            max_cmd_read = {reg_addr, 1'b0, 1'b0, 1'b0};
        end
    endfunction

    function [7:0] max_cmd_write;
        input [4:0] reg_addr;
        begin
            max_cmd_write = {reg_addr, 1'b0, 1'b1, 1'b0};
        end
    endfunction

    //--------------------------------------------------------------------------
    // Register addresses
    //--------------------------------------------------------------------------
    localparam [4:0] REG_RCVFIFO   = 5'd1;
    localparam [4:0] REG_SUDFIFO   = 5'd4;
    localparam [4:0] REG_RCVBC     = 5'd6;
    localparam [4:0] REG_USBIRQ    = 5'd13;
    localparam [4:0] REG_PINCTL    = 5'd17;
    localparam [4:0] REG_REVISION  = 5'd18;
    localparam [4:0] REG_IOPINS1   = 5'd20;
    localparam [4:0] REG_HIRQ      = 5'd25;
    localparam [4:0] REG_HIEN      = 5'd26;
    localparam [4:0] REG_MODE      = 5'd27;
    localparam [4:0] REG_PERADDR   = 5'd28;
    localparam [4:0] REG_HCTL      = 5'd29;
    localparam [4:0] REG_HXFR      = 5'd30;
    localparam [4:0] REG_HRSL      = 5'd31;

    //--------------------------------------------------------------------------
    // Bit definitions
    //--------------------------------------------------------------------------
    localparam [7:0] USBIRQ_OSCOKIRQ = 8'h01;
    localparam [7:0] PINCTL_FDUPSPI  = 8'h10;
    localparam [7:0] IOPINS1_GPOUT0  = 8'h01;

    localparam [7:0] HIRQ_HXFRDNIRQ   = 8'h80;
    localparam [7:0] HIRQ_CONDETIRQ   = 8'h20;
    localparam [7:0] HIRQ_RCVDAVIRQ   = 8'h04;
    localparam [7:0] HIRQ_BUSEVENTIRQ = 8'h01;

    localparam [7:0] HIEN_HXFRDNIE    = 8'h80;
    localparam [7:0] HIEN_CONDETIE    = 8'h20;
    localparam [7:0] HIEN_RCVDAVIE    = 8'h04;
    localparam [7:0] HIEN_BUSEVENTIE  = 8'h01;

    localparam [7:0] MODE_DPPULLDN  = 8'h80;
    localparam [7:0] MODE_DMPULLDN  = 8'h40;
    localparam [7:0] MODE_SOFKAENAB = 8'h08;
    localparam [7:0] MODE_LOWSPEED  = 8'h02;
    localparam [7:0] MODE_HOST      = 8'h01;

    localparam [7:0] MODE_HOST_FS      = MODE_DPPULLDN | MODE_DMPULLDN | MODE_HOST;
    localparam [7:0] MODE_HOST_LS      = MODE_DPPULLDN | MODE_DMPULLDN | MODE_LOWSPEED | MODE_HOST;
    localparam [7:0] MODE_HOST_FS_SOF  = MODE_DPPULLDN | MODE_DMPULLDN | MODE_SOFKAENAB | MODE_HOST;
    localparam [7:0] MODE_HOST_LS_SOF  = MODE_DPPULLDN | MODE_DMPULLDN | MODE_SOFKAENAB | MODE_LOWSPEED | MODE_HOST;

    localparam [7:0] HCTL_BUSRST    = 8'h01;
    localparam [7:0] HCTL_SAMPLEBUS = 8'h02;
    localparam [7:0] HCTL_RCVTOG1   = 8'h20;

    localparam [7:0] HRSL_JSTATUS = 8'h80;
    localparam [7:0] HRSL_KSTATUS = 8'h40;
    localparam [3:0] HRSLT_OK     = 4'h0;
    localparam [3:0] HRSLT_NAK    = 4'h4;

    localparam [7:0] HXFR_SETUP_EP0 = 8'h10;
    localparam [7:0] HXFR_IN_EP0    = 8'h00;
    localparam [7:0] HXFR_IN_EP1    = 8'h01;

    localparam [7:0] USB_ADDR       = 8'h01;

    //--------------------------------------------------------------------------
    // Phase sequencing
    //--------------------------------------------------------------------------
    localparam [2:0]
        PH_DEV_DESC   = 3'd0,
        PH_CFG_DESC   = 3'd1,
        PH_SET_ADDR   = 3'd2,
        PH_SET_CFG    = 3'd3,
        PH_POLL_EP1   = 3'd4;

    //--------------------------------------------------------------------------
    // State / debug / storage
    //--------------------------------------------------------------------------
    reg [6:0]  state = 7'd0;
    reg [23:0] delay_counter = 24'd0;

    reg [7:0] iopins1_shadow = 8'h00;
    reg [7:0] mode_shadow    = MODE_HOST_FS;
    reg [7:0] peraddr_shadow = 8'h00;

    reg revision_ok    = 1'b0;
    reg attach_seen    = 1'b0;
    reg bus_reset_done = 1'b0;
    reg low_speed_sel  = 1'b0;
    reg setup_ok       = 1'b0;
    reg in_ok          = 1'b0;
    reg status_ok      = 1'b0;
    reg desc_done      = 1'b0;
    reg ep0_in_started = 1'b0;

    reg [2:0] phase        = PH_DEV_DESC;
    reg       dev_done     = 1'b0;
    reg       cfg_done     = 1'b0;
    reg       addr_done    = 1'b0;
    reg       cfg_set_done = 1'b0;
    reg       poll_active  = 1'b0;
    reg       report_valid = 1'b0;

    reg [7:0] hrsl_last  = 8'h00;
    reg [7:0] rcvbc_last = 8'h00;
    reg [3:0] in_retry_count = 4'd0;
    reg [5:0] desc_total = 6'd0;

    // Generic current-transfer capture
    reg [63:0] rx_pkt0      = 64'h0;
    reg [63:0] rx_pkt1      = 64'h0;
    reg [63:0] rx_pkt2      = 64'h0;
    reg [7:0]  rx_pkt0_len  = 8'h00;
    reg [7:0]  rx_pkt1_len  = 8'h00;
    reg [7:0]  rx_pkt2_len  = 8'h00;
    reg [2:0]  rx_pkt_count = 3'd0;

    // Device descriptor storage
    reg [63:0] desc_pkt0    = 64'h0;
    reg [63:0] desc_pkt1    = 64'h0;
    reg [7:0]  desc_byte16  = 8'h00;
    reg [7:0]  desc_byte17  = 8'h00;

    // Full configuration descriptor storage
    reg [63:0] cfg_pkt0      = 64'h0; // bytes 0..7
    reg [63:0] cfg_pkt1      = 64'h0; // bytes 8..15
    reg [63:0] cfg_pkt2      = 64'h0; // bytes 16..23
    reg [63:0] cfg_pkt3      = 64'h0; // bytes 24..31
    reg [7:0]  cfg_byte32    = 8'h00; // byte 32
    reg [7:0]  cfg_byte33    = 8'h00; // byte 33
    reg [7:0]  cfg_pkt0_len  = 8'h00;
    reg [7:0]  cfg_pkt1_len  = 8'h00;
    reg [7:0]  cfg_pkt2_len  = 8'h00;
    reg [7:0]  cfg_pkt3_len  = 8'h00;
    reg [7:0]  cfg_pkt4_len  = 8'h00;
    reg [2:0]  cfg_pkt_count = 3'd0;

    // Keyboard report
    reg [63:0] report_pkt    = 64'h0;
    reg [7:0]  report_len    = 8'h00;

    reg        pkt0_seen    = 1'b0;
    reg        pkt1_seen    = 1'b0;
    reg        pkt2_seen    = 1'b0;

    reg [3:0] dbg_stage  = 4'h0;
    reg [15:0] view_word = 16'h0000;
    reg [15:0] led_bus   = 16'h0000;

    //--------------------------------------------------------------------------
    // Simple HID keyboard to ASCII
    //--------------------------------------------------------------------------
    reg  [63:0] prev_report = 64'h0;

    function [7:0] first_key;
        input [63:0] rpt;
        begin
            if      (rpt[47:40] != 8'h00) first_key = rpt[47:40]; // byte2
            else if (rpt[39:32] != 8'h00) first_key = rpt[39:32]; // byte3
            else if (rpt[31:24] != 8'h00) first_key = rpt[31:24]; // byte4
            else if (rpt[23:16] != 8'h00) first_key = rpt[23:16]; // byte5
            else if (rpt[15:8]  != 8'h00) first_key = rpt[15:8];  // byte6
            else if (rpt[7:0]   != 8'h00) first_key = rpt[7:0];   // byte7
            else                          first_key = 8'h00;
        end
    endfunction

    function [7:0] hid_to_ascii;
        input [7:0] key;
        begin
            case (key)
                // letters
                8'h04: hid_to_ascii = "a";
                8'h05: hid_to_ascii = "b";
                8'h06: hid_to_ascii = "c";
                8'h07: hid_to_ascii = "d";
                8'h08: hid_to_ascii = "e";
                8'h09: hid_to_ascii = "f";
                8'h0A: hid_to_ascii = "g";
                8'h0B: hid_to_ascii = "h";
                8'h0C: hid_to_ascii = "i";
                8'h0D: hid_to_ascii = "j";
                8'h0E: hid_to_ascii = "k";
                8'h0F: hid_to_ascii = "l";
                8'h10: hid_to_ascii = "m";
                8'h11: hid_to_ascii = "n";
                8'h12: hid_to_ascii = "o";
                8'h13: hid_to_ascii = "p";
                8'h14: hid_to_ascii = "q";
                8'h15: hid_to_ascii = "r";
                8'h16: hid_to_ascii = "s";
                8'h17: hid_to_ascii = "t";
                8'h18: hid_to_ascii = "u";
                8'h19: hid_to_ascii = "v";
                8'h1A: hid_to_ascii = "w";
                8'h1B: hid_to_ascii = "x";
                8'h1C: hid_to_ascii = "y";
                8'h1D: hid_to_ascii = "z";

                // numbers
                8'h1E: hid_to_ascii = "1";
                8'h1F: hid_to_ascii = "2";
                8'h20: hid_to_ascii = "3";
                8'h21: hid_to_ascii = "4";
                8'h22: hid_to_ascii = "5";
                8'h23: hid_to_ascii = "6";
                8'h24: hid_to_ascii = "7";
                8'h25: hid_to_ascii = "8";
                8'h26: hid_to_ascii = "9";
                8'h27: hid_to_ascii = "0";

                // basic controls / punctuation
                8'h28: hid_to_ascii = 8'h0D; // enter, carriage return
                8'h2A: hid_to_ascii = 8'h08; // backspace
                8'h2B: hid_to_ascii = 8'h09; // tab
                8'h2C: hid_to_ascii = " ";   // space
                8'h2D: hid_to_ascii = "-";
                8'h2E: hid_to_ascii = "=";
                8'h2F: hid_to_ascii = "[";
                8'h30: hid_to_ascii = "]";
                8'h31: hid_to_ascii = "\\";
                8'h33: hid_to_ascii = ";";
                8'h34: hid_to_ascii = "'";
                8'h35: hid_to_ascii = "`";
                8'h36: hid_to_ascii = ",";
                8'h37: hid_to_ascii = ".";
                8'h38: hid_to_ascii = "/";

                default: hid_to_ascii = 8'h00;
            endcase
        end
    endfunction

    wire [7:0] cur_key   = first_key(report_pkt);
    wire [7:0] prev_key  = first_key(prev_report);
    wire [7:0] cur_ascii = hid_to_ascii(cur_key);

    assign cur_key_out      = cur_key;
    assign cur_ascii_out    = cur_ascii;
    assign report_pkt_out   = report_pkt;
    assign report_len_out   = report_len;
    assign report_valid_out = report_valid;
    assign dev_done_out     = dev_done;
    assign cfg_done_out     = cfg_done;
    assign addr_done_out    = addr_done;
    assign cfg_set_done_out = cfg_set_done;
    assign poll_active_out  = poll_active;
    assign state_out        = state;
    assign dbg_stage_out    = dbg_stage;
    assign hrsl_last_out    = hrsl_last;
    assign rcvbc_last_out   = rcvbc_last;



    //--------------------------------------------------------------------------
    // FSM states
    //--------------------------------------------------------------------------
    localparam [6:0]
        ST_RESET_ASSERT           = 7'd0,
        ST_RESET_RELEASE_WAIT     = 7'd1,
        ST_LD_WRITE_PINCTL        = 7'd2,
        ST_WRITE_PINCTL           = 7'd3,
        ST_WAIT_PINCTL            = 7'd4,
        ST_LD_READ_USBIRQ         = 7'd5,
        ST_READ_USBIRQ            = 7'd6,
        ST_WAIT_USBIRQ            = 7'd7,
        ST_LD_CLEAR_USBIRQ        = 7'd8,
        ST_WRITE_CLEAR_USBIRQ     = 7'd9,
        ST_WAIT_CLEAR_USBIRQ      = 7'd10,
        ST_LD_READ_REV            = 7'd11,
        ST_READ_REV               = 7'd12,
        ST_WAIT_REV               = 7'd13,
        ST_LD_READ_IOPINS1        = 7'd14,
        ST_READ_IOPINS1           = 7'd15,
        ST_WAIT_IOPINS1           = 7'd16,
        ST_LD_WRITE_IOPINS1       = 7'd17,
        ST_WRITE_IOPINS1          = 7'd18,
        ST_WAIT_WRITE_IOPINS1     = 7'd19,
        ST_LD_WRITE_MODE_BASE     = 7'd20,
        ST_WRITE_MODE_BASE        = 7'd21,
        ST_WAIT_MODE_BASE         = 7'd22,
        ST_LD_WRITE_HIEN          = 7'd23,
        ST_WRITE_HIEN             = 7'd24,
        ST_WAIT_HIEN              = 7'd25,
        ST_WAIT_ATTACH_POLL       = 7'd26,
        ST_WAIT_ATTACH_CHECK      = 7'd27,
        ST_LD_CLEAR_CONDET        = 7'd28,
        ST_WRITE_CLEAR_CONDET     = 7'd29,
        ST_WAIT_CLEAR_CONDET      = 7'd30,
        ST_LD_SAMPLEBUS           = 7'd31,
        ST_WRITE_SAMPLEBUS        = 7'd32,
        ST_WAIT_SAMPLEBUS         = 7'd33,
        ST_LD_READ_HRSL           = 7'd34,
        ST_READ_HRSL              = 7'd35,
        ST_WAIT_HRSL              = 7'd36,
        ST_LD_WRITE_MODE_SPEED    = 7'd37,
        ST_WRITE_MODE_SPEED       = 7'd38,
        ST_WAIT_MODE_SPEED        = 7'd39,
        ST_LD_BUSRST              = 7'd40,
        ST_WRITE_BUSRST           = 7'd41,
        ST_WAIT_BUSRST_CMD        = 7'd42,
        ST_WAIT_BUSEVENT_POLL     = 7'd43,
        ST_WAIT_BUSEVENT_CHECK    = 7'd44,
        ST_LD_CLEAR_BUSEVENT      = 7'd45,
        ST_WRITE_CLEAR_BUSEVENT   = 7'd46,
        ST_WAIT_CLEAR_BUSEVENT    = 7'd47,
        ST_LD_WRITE_MODE_RUN      = 7'd48,
        ST_WRITE_MODE_RUN         = 7'd49,
        ST_WAIT_MODE_RUN          = 7'd50,
        ST_LD_WRITE_PERADDR       = 7'd51,
        ST_WRITE_PERADDR          = 7'd52,
        ST_WAIT_PERADDR           = 7'd53,
        ST_LD_SETUP_BURST         = 7'd54,
        ST_START_SETUP_BURST      = 7'd55,
        ST_WAIT_SETUP_BURST       = 7'd56,
        ST_LD_LAUNCH_SETUP        = 7'd57,
        ST_WRITE_LAUNCH_SETUP     = 7'd58,
        ST_WAIT_LAUNCH_SETUP      = 7'd59,
        ST_WAIT_HXFR_SETUP_POLL   = 7'd60,
        ST_WAIT_HXFR_SETUP_CHECK  = 7'd61,
        ST_LD_CLEAR_HXFR_SETUP    = 7'd62,
        ST_WRITE_CLEAR_HXFR_SETUP = 7'd63,
        ST_WAIT_CLEAR_HXFR_SETUP  = 7'd64,
        ST_LD_READ_HRSL_SETUP     = 7'd65,
        ST_READ_HRSL_SETUP        = 7'd66,
        ST_WAIT_HRSL_SETUP        = 7'd67,
        ST_LD_LAUNCH_IN           = 7'd68,
        ST_WRITE_LAUNCH_IN        = 7'd69,
        ST_WAIT_LAUNCH_IN         = 7'd70,
        ST_WAIT_HXFR_IN_POLL      = 7'd71,
        ST_WAIT_HXFR_IN_CHECK     = 7'd72,
        ST_LD_CLEAR_HXFR_IN       = 7'd73,
        ST_WRITE_CLEAR_HXFR_IN    = 7'd74,
        ST_WAIT_CLEAR_HXFR_IN     = 7'd75,
        ST_LD_READ_HRSL_IN        = 7'd76,
        ST_READ_HRSL_IN           = 7'd77,
        ST_WAIT_HRSL_IN           = 7'd78,
        ST_LD_READ_RCVBC          = 7'd79,
        ST_READ_RCVBC             = 7'd80,
        ST_WAIT_RCVBC             = 7'd81,
        ST_LD_READ_FIFO_BURST     = 7'd82,
        ST_START_FIFO_BURST       = 7'd83,
        ST_WAIT_FIFO_BURST        = 7'd84,
        ST_WAIT_RCVDAV_POLL       = 7'd85,
        ST_WAIT_RCVDAV_CHECK      = 7'd86,
        ST_LD_CLEAR_RCVDAV        = 7'd87,
        ST_WRITE_CLEAR_RCVDAV     = 7'd88,
        ST_WAIT_CLEAR_RCVDAV      = 7'd89,
        ST_LD_SET_HCTL_DATA1      = 7'd90,
        ST_WRITE_SET_HCTL_DATA1   = 7'd91,
        ST_WAIT_SET_HCTL_DATA1    = 7'd92,
        ST_IDLE                   = 7'd99,
        ST_ERROR                  = 7'd100;

    assign debug_led_bus = led_bus;

    //--------------------------------------------------------------------------
    // Viewer
    //--------------------------------------------------------------------------
    always @(*) begin
        if (SW[14] == 1'b0) begin
            case (SW[3:0])
                4'h0: view_word = {desc_pkt0[63:56], desc_pkt0[55:48]};
                4'h1: view_word = {desc_pkt0[47:40], desc_pkt0[39:32]};
                4'h2: view_word = {desc_pkt0[31:24], desc_pkt0[23:16]};
                4'h3: view_word = {desc_pkt0[15:8],  desc_pkt0[7:0]};
                4'h4: view_word = {desc_pkt1[63:56], desc_pkt1[55:48]};
                4'h5: view_word = {desc_pkt1[47:40], desc_pkt1[39:32]};
                4'h6: view_word = {desc_pkt1[31:24], desc_pkt1[23:16]};
                4'h7: view_word = {desc_pkt1[15:8],  desc_pkt1[7:0]};
                4'h8: view_word = {desc_byte16, desc_byte17};
                4'h9: view_word = {rx_pkt0_len, rx_pkt1_len};
                4'hA: view_word = {rx_pkt2_len, 5'b00000, rx_pkt_count};
                4'hB: view_word = {2'b00, desc_total, 7'b0000000, desc_done};
                default: view_word = 16'h0000;
            endcase
        end else begin
            if (SW[13] == 1'b0) begin
                case (SW[3:0])
                    4'h0: view_word = {cfg_pkt0[63:56], cfg_pkt0[55:48]};
                    4'h1: view_word = {cfg_pkt0[47:40], cfg_pkt0[39:32]};
                    4'h2: view_word = {cfg_pkt0[31:24], cfg_pkt0[23:16]};
                    4'h3: view_word = {cfg_pkt0[15:8],  cfg_pkt0[7:0]};
                    4'h4: view_word = {cfg_pkt1[63:56], cfg_pkt1[55:48]};
                    4'h5: view_word = {cfg_pkt1[47:40], cfg_pkt1[39:32]};
                    4'h6: view_word = {cfg_pkt1[31:24], cfg_pkt1[23:16]};
                    4'h7: view_word = {cfg_pkt1[15:8],  cfg_pkt1[7:0]};
                    4'h8: view_word = {cfg_pkt2[63:56], cfg_pkt2[55:48]};
                    4'h9: view_word = {cfg_pkt2[47:40], cfg_pkt2[39:32]};
                    4'hA: view_word = {cfg_pkt2[31:24], cfg_pkt2[23:16]};
                    4'hB: view_word = {cfg_pkt2[15:8],  cfg_pkt2[7:0]};
                    4'hC: view_word = {cfg_pkt3[63:56], cfg_pkt3[55:48]};
                    4'hD: view_word = {cfg_pkt3[47:40], cfg_pkt3[39:32]};
                    4'hE: view_word = {cfg_pkt3[31:24], cfg_pkt3[23:16]};
                    4'hF: view_word = {cfg_pkt3[15:8],  cfg_pkt3[7:0]};
                    default: view_word = 16'h0000;
                endcase
            end else begin
                case (SW[3:0])
                    4'h0: view_word = {cfg_byte32, cfg_byte33};
                    4'h1: view_word = {cfg_pkt0_len, cfg_pkt1_len};
                    4'h2: view_word = {cfg_pkt2_len, cfg_pkt3_len};
                    4'h3: view_word = {cfg_pkt4_len, 5'b00000, cfg_pkt_count};
                    4'h4: view_word = {11'b0, poll_active, cfg_set_done, addr_done, cfg_done, dev_done};
                    4'h5: view_word = {report_pkt[63:56], report_pkt[55:48]};
                    4'h6: view_word = {report_pkt[47:40], report_pkt[39:32]};
                    4'h7: view_word = {report_pkt[31:24], report_pkt[23:16]};
                    4'h8: view_word = {report_pkt[15:8],  report_pkt[7:0]};
                    4'h9: view_word = {report_len, report_valid, addr_done, cfg_set_done, poll_active, 4'b0000};
                    4'hA: view_word = {8'h00, cur_key};
                    4'hB: view_word = {8'h00, cur_ascii};
                    default: view_word = 16'h0000;
                endcase
            end
        end
    end

    always @(*) begin
        if (SW[15]) begin
            led_bus = view_word;
        end else begin
            led_bus[3:0]   = dbg_stage;
            led_bus[7:4]   = hrsl_last[3:0];
            led_bus[8]     = pkt0_seen;
            led_bus[9]     = pkt1_seen;
            led_bus[10]    = pkt2_seen;
            led_bus[11]    = (rcvbc_last == 8'd2);
            led_bus[12]    = (rcvbc_last == 8'd8);
            led_bus[13]    = ep0_in_started;
            led_bus[14]    = phase[0];
            led_bus[15]    = phase[1];
        end
    end

    always @(posedge clk) begin
        if (rst) begin
            state           <= ST_RESET_ASSERT;
            delay_counter   <= 24'd0;
            USB_RESET_B     <= 1'b0;

            start_spi       <= 1'b0;
            spi_data        <= 16'h0000;

            burst_start     <= 1'b0;
            burst_is_read   <= 1'b0;
            burst_cmd       <= 8'h00;
            burst_tx_data   <= 64'h0;
            burst_len       <= 4'd0;
            burst_sel       <= 1'b0;

            iopins1_shadow  <= 8'h00;
            mode_shadow     <= MODE_HOST_FS;
            peraddr_shadow  <= 8'h00;

            revision_ok     <= 1'b0;
            attach_seen     <= 1'b0;
            bus_reset_done  <= 1'b0;
            low_speed_sel   <= 1'b0;
            setup_ok        <= 1'b0;
            in_ok           <= 1'b0;
            status_ok       <= 1'b0;
            desc_done       <= 1'b0;
            ep0_in_started  <= 1'b0;

            phase           <= PH_DEV_DESC;
            dev_done        <= 1'b0;
            cfg_done        <= 1'b0;
            addr_done       <= 1'b0;
            cfg_set_done    <= 1'b0;
            poll_active     <= 1'b0;
            report_valid    <= 1'b0;

            hrsl_last       <= 8'h00;
            rcvbc_last      <= 8'h00;
            in_retry_count  <= 4'd0;
            desc_total      <= 6'd0;

            rx_pkt0         <= 64'h0;
            rx_pkt1         <= 64'h0;
            rx_pkt2         <= 64'h0;
            rx_pkt0_len     <= 8'h00;
            rx_pkt1_len     <= 8'h00;
            rx_pkt2_len     <= 8'h00;
            rx_pkt_count    <= 3'd0;

            desc_pkt0       <= 64'h0;
            desc_pkt1       <= 64'h0;
            desc_byte16     <= 8'h00;
            desc_byte17     <= 8'h00;

            cfg_pkt0        <= 64'h0;
            cfg_pkt1        <= 64'h0;
            cfg_pkt2        <= 64'h0;
            cfg_pkt3        <= 64'h0;
            cfg_byte32      <= 8'h00;
            cfg_byte33      <= 8'h00;
            cfg_pkt0_len    <= 8'h00;
            cfg_pkt1_len    <= 8'h00;
            cfg_pkt2_len    <= 8'h00;
            cfg_pkt3_len    <= 8'h00;
            cfg_pkt4_len    <= 8'h00;
            cfg_pkt_count   <= 3'd0;

            report_pkt      <= 64'h0;
            report_len      <= 8'h00;

            prev_report     <= 64'h0;
            new_char        <= 1'b0;
            new_ascii       <= 8'h00;
            new_keycode     <= 8'h00;

            pkt0_seen       <= 1'b0;
            pkt1_seen       <= 1'b0;
            pkt2_seen       <= 1'b0;

            dbg_stage       <= 4'h0;
        end else begin
            start_spi   <= 1'b0;
            burst_start <= 1'b0;

            if (char_clear) begin
                new_char <= 1'b0;
            end

            case (state)
                ST_RESET_ASSERT: begin
                    revision_ok    <= 1'b0;
                    attach_seen    <= 1'b0;
                    bus_reset_done <= 1'b0;
                    low_speed_sel  <= 1'b0;
                    setup_ok       <= 1'b0;
                    in_ok          <= 1'b0;
                    status_ok      <= 1'b0;
                    desc_done      <= 1'b0;
                    ep0_in_started <= 1'b0;

                    phase          <= PH_DEV_DESC;
                    dev_done       <= 1'b0;
                    cfg_done       <= 1'b0;
                    addr_done      <= 1'b0;
                    cfg_set_done   <= 1'b0;
                    poll_active    <= 1'b0;
                    report_valid   <= 1'b0;
                    peraddr_shadow <= 8'h00;

                    in_retry_count <= 4'd0;
                    desc_total     <= 6'd0;

                    rx_pkt0        <= 64'h0;
                    rx_pkt1        <= 64'h0;
                    rx_pkt2        <= 64'h0;
                    rx_pkt0_len    <= 8'h00;
                    rx_pkt1_len    <= 8'h00;
                    rx_pkt2_len    <= 8'h00;
                    rx_pkt_count   <= 3'd0;

                    desc_pkt0      <= 64'h0;
                    desc_pkt1      <= 64'h0;
                    desc_byte16    <= 8'h00;
                    desc_byte17    <= 8'h00;

                    cfg_pkt0       <= 64'h0;
                    cfg_pkt1       <= 64'h0;
                    cfg_pkt2       <= 64'h0;
                    cfg_pkt3       <= 64'h0;
                    cfg_byte32     <= 8'h00;
                    cfg_byte33     <= 8'h00;
                    cfg_pkt0_len   <= 8'h00;
                    cfg_pkt1_len   <= 8'h00;
                    cfg_pkt2_len   <= 8'h00;
                    cfg_pkt3_len   <= 8'h00;
                    cfg_pkt4_len   <= 8'h00;
                    cfg_pkt_count  <= 3'd0;

                    report_pkt     <= 64'h0;
                    report_len     <= 8'h00;

                    prev_report    <= 64'h0;
                    new_char       <= 1'b0;
                    new_ascii      <= 8'h00;
                    new_keycode    <= 8'h00;

                    pkt0_seen      <= 1'b0;
                    pkt1_seen      <= 1'b0;
                    pkt2_seen      <= 1'b0;

                    dbg_stage      <= 4'h0;
                    USB_RESET_B    <= 1'b0;
                    burst_sel      <= 1'b0;

                    delay_counter <= delay_counter + 1'b1;
                    if (delay_counter == 24'd5_000_000) begin
                        delay_counter <= 24'd0;
                        USB_RESET_B   <= 1'b1;
                        state         <= ST_RESET_RELEASE_WAIT;
                    end
                end

                ST_RESET_RELEASE_WAIT: begin
                    burst_sel <= 1'b0;
                    delay_counter <= delay_counter + 1'b1;
                    if (delay_counter == 24'd5_000_000) begin
                        delay_counter <= 24'd0;
                        state <= ST_LD_WRITE_PINCTL;
                    end
                end

                ST_LD_WRITE_PINCTL: begin
                    burst_sel <= 1'b0;
                    spi_data <= {max_cmd_write(REG_PINCTL), PINCTL_FDUPSPI};
                    state    <= ST_WRITE_PINCTL;
                end

                ST_WRITE_PINCTL: begin
                    burst_sel <= 1'b0;
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_PINCTL;
                end

                ST_WAIT_PINCTL: begin
                    burst_sel <= 1'b0;
                    if (spi_done)
                        state <= ST_LD_READ_USBIRQ;
                end

                ST_LD_READ_USBIRQ: begin
                    burst_sel <= 1'b0;
                    spi_data <= {max_cmd_read(REG_USBIRQ), 8'h00};
                    state    <= ST_READ_USBIRQ;
                end

                ST_READ_USBIRQ: begin
                    burst_sel <= 1'b0;
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_USBIRQ;
                end

                ST_WAIT_USBIRQ: begin
                    burst_sel <= 1'b0;
                    if (spi_done) begin
                        if (spi_rx_data[7:0] & USBIRQ_OSCOKIRQ)
                            state <= ST_LD_CLEAR_USBIRQ;
                        else
                            state <= ST_LD_READ_USBIRQ;
                    end
                end

                ST_LD_CLEAR_USBIRQ: begin
                    burst_sel <= 1'b0;
                    spi_data <= {max_cmd_write(REG_USBIRQ), USBIRQ_OSCOKIRQ};
                    state    <= ST_WRITE_CLEAR_USBIRQ;
                end

                ST_WRITE_CLEAR_USBIRQ: begin
                    burst_sel <= 1'b0;
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_CLEAR_USBIRQ;
                end

                ST_WAIT_CLEAR_USBIRQ: begin
                    burst_sel <= 1'b0;
                    if (spi_done)
                        state <= ST_LD_READ_REV;
                end

                ST_LD_READ_REV: begin
                    burst_sel <= 1'b0;
                    spi_data <= {max_cmd_read(REG_REVISION), 8'h00};
                    state    <= ST_READ_REV;
                end

                ST_READ_REV: begin
                    burst_sel <= 1'b0;
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_REV;
                end

                ST_WAIT_REV: begin
                    burst_sel <= 1'b0;
                    if (spi_done) begin
                        revision_ok <= (spi_rx_data[7:0] == 8'h13);
                        if (spi_rx_data[7:0] == 8'h13)
                            state <= ST_LD_READ_IOPINS1;
                        else
                            state <= ST_LD_READ_REV;
                    end
                end

                ST_LD_READ_IOPINS1: begin
                    burst_sel <= 1'b0;
                    spi_data <= {max_cmd_read(REG_IOPINS1), 8'h00};
                    state    <= ST_READ_IOPINS1;
                end

                ST_READ_IOPINS1: begin
                    burst_sel <= 1'b0;
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_IOPINS1;
                end

                ST_WAIT_IOPINS1: begin
                    burst_sel <= 1'b0;
                    if (spi_done) begin
                        iopins1_shadow <= (spi_rx_data[7:0] | IOPINS1_GPOUT0);
                        state <= ST_LD_WRITE_IOPINS1;
                    end
                end

                ST_LD_WRITE_IOPINS1: begin
                    burst_sel <= 1'b0;
                    spi_data <= {max_cmd_write(REG_IOPINS1), iopins1_shadow};
                    state    <= ST_WRITE_IOPINS1;
                end

                ST_WRITE_IOPINS1: begin
                    burst_sel <= 1'b0;
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_WRITE_IOPINS1;
                end

                ST_WAIT_WRITE_IOPINS1: begin
                    burst_sel <= 1'b0;
                    if (spi_done)
                        state <= ST_LD_WRITE_MODE_BASE;
                end

                ST_LD_WRITE_MODE_BASE: begin
                    burst_sel   <= 1'b0;
                    mode_shadow <= MODE_HOST_FS;
                    spi_data    <= {max_cmd_write(REG_MODE), MODE_HOST_FS};
                    state       <= ST_WRITE_MODE_BASE;
                end

                ST_WRITE_MODE_BASE: begin
                    burst_sel <= 1'b0;
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_MODE_BASE;
                end

                ST_WAIT_MODE_BASE: begin
                    burst_sel <= 1'b0;
                    if (spi_done)
                        state <= ST_LD_WRITE_HIEN;
                end

                ST_LD_WRITE_HIEN: begin
                    burst_sel <= 1'b0;
                    spi_data <= {max_cmd_write(REG_HIEN),
                                 (HIEN_HXFRDNIE | HIEN_CONDETIE | HIEN_RCVDAVIE | HIEN_BUSEVENTIE)};
                    state    <= ST_WRITE_HIEN;
                end

                ST_WRITE_HIEN: begin
                    burst_sel <= 1'b0;
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_HIEN;
                end

                ST_WAIT_HIEN: begin
                    burst_sel <= 1'b0;
                    if (spi_done) begin
                        dbg_stage <= 4'h1;
                        state <= ST_WAIT_ATTACH_POLL;
                    end
                end

                ST_WAIT_ATTACH_POLL: begin
                    burst_sel <= 1'b0;
                    spi_data  <= {max_cmd_read(REG_HIRQ), 8'h00};
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_ATTACH_CHECK;
                end

                ST_WAIT_ATTACH_CHECK: begin
                    burst_sel <= 1'b0;
                    if (spi_done) begin
                        if (spi_rx_data[7:0] & HIRQ_CONDETIRQ)
                            state <= ST_LD_CLEAR_CONDET;
                        else
                            state <= ST_WAIT_ATTACH_POLL;
                    end
                end

                ST_LD_CLEAR_CONDET: begin
                    burst_sel <= 1'b0;
                    spi_data <= {max_cmd_write(REG_HIRQ), HIRQ_CONDETIRQ};
                    state    <= ST_WRITE_CLEAR_CONDET;
                end

                ST_WRITE_CLEAR_CONDET: begin
                    burst_sel <= 1'b0;
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_CLEAR_CONDET;
                end

                ST_WAIT_CLEAR_CONDET: begin
                    burst_sel <= 1'b0;
                    if (spi_done) begin
                        attach_seen <= 1'b1;
                        dbg_stage   <= 4'h2;
                        state       <= ST_LD_SAMPLEBUS;
                    end
                end

                ST_LD_SAMPLEBUS: begin
                    burst_sel <= 1'b0;
                    spi_data <= {max_cmd_write(REG_HCTL), HCTL_SAMPLEBUS};
                    state    <= ST_WRITE_SAMPLEBUS;
                end

                ST_WRITE_SAMPLEBUS: begin
                    burst_sel <= 1'b0;
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_SAMPLEBUS;
                end

                ST_WAIT_SAMPLEBUS: begin
                    burst_sel <= 1'b0;
                    if (spi_done)
                        state <= ST_LD_READ_HRSL;
                end

                ST_LD_READ_HRSL: begin
                    burst_sel <= 1'b0;
                    spi_data <= {max_cmd_read(REG_HRSL), 8'h00};
                    state    <= ST_READ_HRSL;
                end

                ST_READ_HRSL: begin
                    burst_sel <= 1'b0;
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_HRSL;
                end

                ST_WAIT_HRSL: begin
                    burst_sel <= 1'b0;
                    if (spi_done) begin
                        hrsl_last <= spi_rx_data[7:0];
                        if (spi_rx_data[7:0] & HRSL_KSTATUS) begin
                            low_speed_sel <= 1'b1;
                            mode_shadow   <= MODE_HOST_LS;
                        end else begin
                            low_speed_sel <= 1'b0;
                            mode_shadow   <= MODE_HOST_FS;
                        end
                        state <= ST_LD_WRITE_MODE_SPEED;
                    end
                end

                ST_LD_WRITE_MODE_SPEED: begin
                    burst_sel <= 1'b0;
                    spi_data <= {max_cmd_write(REG_MODE), mode_shadow};
                    state    <= ST_WRITE_MODE_SPEED;
                end

                ST_WRITE_MODE_SPEED: begin
                    burst_sel <= 1'b0;
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_MODE_SPEED;
                end

                ST_WAIT_MODE_SPEED: begin
                    burst_sel <= 1'b0;
                    if (spi_done) begin
                        dbg_stage <= 4'h3;
                        state <= ST_LD_BUSRST;
                    end
                end

                ST_LD_BUSRST: begin
                    burst_sel <= 1'b0;
                    spi_data <= {max_cmd_write(REG_HCTL), HCTL_BUSRST};
                    state    <= ST_WRITE_BUSRST;
                end

                ST_WRITE_BUSRST: begin
                    burst_sel <= 1'b0;
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_BUSRST_CMD;
                end

                ST_WAIT_BUSRST_CMD: begin
                    burst_sel <= 1'b0;
                    if (spi_done)
                        state <= ST_WAIT_BUSEVENT_POLL;
                end

                ST_WAIT_BUSEVENT_POLL: begin
                    burst_sel <= 1'b0;
                    spi_data  <= {max_cmd_read(REG_HIRQ), 8'h00};
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_BUSEVENT_CHECK;
                end

                ST_WAIT_BUSEVENT_CHECK: begin
                    burst_sel <= 1'b0;
                    if (spi_done) begin
                        if (spi_rx_data[7:0] & HIRQ_BUSEVENTIRQ)
                            state <= ST_LD_CLEAR_BUSEVENT;
                        else
                            state <= ST_WAIT_BUSEVENT_POLL;
                    end
                end

                ST_LD_CLEAR_BUSEVENT: begin
                    burst_sel <= 1'b0;
                    spi_data <= {max_cmd_write(REG_HIRQ), HIRQ_BUSEVENTIRQ};
                    state    <= ST_WRITE_CLEAR_BUSEVENT;
                end

                ST_WRITE_CLEAR_BUSEVENT: begin
                    burst_sel <= 1'b0;
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_CLEAR_BUSEVENT;
                end

                ST_WAIT_CLEAR_BUSEVENT: begin
                    burst_sel <= 1'b0;
                    if (spi_done) begin
                        bus_reset_done <= 1'b1;
                        state          <= ST_LD_WRITE_MODE_RUN;
                    end
                end

                ST_LD_WRITE_MODE_RUN: begin
                    burst_sel <= 1'b0;
                    spi_data <= {max_cmd_write(REG_MODE),
                                 low_speed_sel ? MODE_HOST_LS_SOF : MODE_HOST_FS_SOF};
                    state <= ST_WRITE_MODE_RUN;
                end

                ST_WRITE_MODE_RUN: begin
                    burst_sel <= 1'b0;
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_MODE_RUN;
                end

                ST_WAIT_MODE_RUN: begin
                    burst_sel <= 1'b0;
                    if (spi_done) begin
                        peraddr_shadow <= 8'h00;
                        state <= ST_LD_WRITE_PERADDR;
                    end
                end

                ST_LD_WRITE_PERADDR: begin
                    burst_sel <= 1'b0;
                    spi_data <= {max_cmd_write(REG_PERADDR), peraddr_shadow};
                    state    <= ST_WRITE_PERADDR;
                end

                ST_WRITE_PERADDR: begin
                    burst_sel <= 1'b0;
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_PERADDR;
                end

                ST_WAIT_PERADDR: begin
                    burst_sel <= 1'b0;
                    if (spi_done) begin
                        if (phase == PH_SET_ADDR && peraddr_shadow == USB_ADDR) begin
                            addr_done <= 1'b1;
                            phase     <= PH_SET_CFG;
                            state     <= ST_LD_SETUP_BURST;
                        end else if (phase == PH_POLL_EP1) begin
                            state <= ST_LD_LAUNCH_IN;
                        end else begin
                            in_retry_count <= 4'd0;
                            desc_total     <= 6'd0;
                            ep0_in_started <= 1'b0;
                            rx_pkt0_len    <= 8'h00;
                            rx_pkt1_len    <= 8'h00;
                            rx_pkt2_len    <= 8'h00;
                            rx_pkt_count   <= 3'd0;
                            desc_done      <= 1'b0;
                            dbg_stage      <= 4'h4;
                            state          <= ST_LD_SETUP_BURST;
                        end
                    end
                end

                ST_LD_SETUP_BURST: begin
                    burst_sel       <= 1'b0;
                    burst_is_read   <= 1'b0;
                    burst_cmd       <= max_cmd_write(REG_SUDFIFO);

                    ep0_in_started  <= 1'b0;
                    in_retry_count  <= 4'd0;
                    desc_total      <= 6'd0;
                    rx_pkt0_len     <= 8'h00;
                    rx_pkt1_len     <= 8'h00;
                    rx_pkt2_len     <= 8'h00;
                    rx_pkt_count    <= 3'd0;
                    desc_done       <= 1'b0;

                    case (phase)
                        PH_DEV_DESC: begin
                            burst_tx_data <= {
                                8'h80, 8'h06, 8'h00, 8'h01,
                                8'h00, 8'h00, 8'h12, 8'h00
                            };
                            burst_len <= 4'd8;
                            dbg_stage <= 4'h4;
                        end

                        PH_CFG_DESC: begin
                            cfg_pkt0      <= 64'h0;
                            cfg_pkt1      <= 64'h0;
                            cfg_pkt2      <= 64'h0;
                            cfg_pkt3      <= 64'h0;
                            cfg_byte32    <= 8'h00;
                            cfg_byte33    <= 8'h00;
                            cfg_pkt0_len  <= 8'h00;
                            cfg_pkt1_len  <= 8'h00;
                            cfg_pkt2_len  <= 8'h00;
                            cfg_pkt3_len  <= 8'h00;
                            cfg_pkt4_len  <= 8'h00;
                            cfg_pkt_count <= 3'd0;
                            burst_tx_data <= {
                                8'h80, 8'h06, 8'h00, 8'h02,
                                8'h00, 8'h00, 8'h22, 8'h00
                            };
                            burst_len <= 4'd8;
                            dbg_stage <= 4'hB;
                        end

                        PH_SET_ADDR: begin
                            burst_tx_data <= {
                                8'h00, 8'h05, USB_ADDR, 8'h00,
                                8'h00, 8'h00, 8'h00, 8'h00
                            };
                            burst_len <= 4'd8;
                            dbg_stage <= 4'hC;
                        end

                        PH_SET_CFG: begin
                            burst_tx_data <= {
                                8'h00, 8'h09, 8'h01, 8'h00,
                                8'h00, 8'h00, 8'h00, 8'h00
                            };
                            burst_len <= 4'd8;
                            dbg_stage <= 4'hD;
                        end

                        default: begin
                            burst_tx_data <= 64'h0;
                            burst_len <= 4'd8;
                            dbg_stage <= 4'hE;
                        end
                    endcase

                    state <= ST_START_SETUP_BURST;
                end

                ST_START_SETUP_BURST: begin
                    burst_sel   <= 1'b1;
                    burst_start <= 1'b1;
                    state       <= ST_WAIT_SETUP_BURST;
                end

                ST_WAIT_SETUP_BURST: begin
                    burst_sel <= 1'b1;
                    if (burst_done) begin
                        burst_sel <= 1'b0;
                        state <= ST_LD_LAUNCH_SETUP;
                    end
                end

                ST_LD_LAUNCH_SETUP: begin
                    burst_sel <= 1'b0;
                    spi_data <= {max_cmd_write(REG_HXFR), HXFR_SETUP_EP0};
                    state    <= ST_WRITE_LAUNCH_SETUP;
                end

                ST_WRITE_LAUNCH_SETUP: begin
                    burst_sel <= 1'b0;
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_LAUNCH_SETUP;
                end

                ST_WAIT_LAUNCH_SETUP: begin
                    burst_sel <= 1'b0;
                    if (spi_done)
                        state <= ST_WAIT_HXFR_SETUP_POLL;
                end

                ST_WAIT_HXFR_SETUP_POLL: begin
                    burst_sel <= 1'b0;
                    spi_data  <= {max_cmd_read(REG_HIRQ), 8'h00};
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_HXFR_SETUP_CHECK;
                end

                ST_WAIT_HXFR_SETUP_CHECK: begin
                    burst_sel <= 1'b0;
                    if (spi_done) begin
                        if (spi_rx_data[7:0] & HIRQ_HXFRDNIRQ)
                            state <= ST_LD_CLEAR_HXFR_SETUP;
                        else
                            state <= ST_WAIT_HXFR_SETUP_POLL;
                    end
                end

                ST_LD_CLEAR_HXFR_SETUP: begin
                    burst_sel <= 1'b0;
                    spi_data <= {max_cmd_write(REG_HIRQ), HIRQ_HXFRDNIRQ};
                    state    <= ST_WRITE_CLEAR_HXFR_SETUP;
                end

                ST_WRITE_CLEAR_HXFR_SETUP: begin
                    burst_sel <= 1'b0;
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_CLEAR_HXFR_SETUP;
                end

                ST_WAIT_CLEAR_HXFR_SETUP: begin
                    burst_sel <= 1'b0;
                    if (spi_done)
                        state <= ST_LD_READ_HRSL_SETUP;
                end

                ST_LD_READ_HRSL_SETUP: begin
                    burst_sel <= 1'b0;
                    spi_data <= {max_cmd_read(REG_HRSL), 8'h00};
                    state    <= ST_READ_HRSL_SETUP;
                end

                ST_READ_HRSL_SETUP: begin
                    burst_sel <= 1'b0;
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_HRSL_SETUP;
                end

                ST_WAIT_HRSL_SETUP: begin
                    burst_sel <= 1'b0;
                    if (spi_done) begin
                        hrsl_last <= spi_rx_data[7:0];
                        if ((spi_rx_data[7:0] & 8'h0F) == 8'h00) begin
                            setup_ok       <= 1'b1;
                            in_retry_count <= 4'd0;
                            ep0_in_started <= 1'b0;
                            state <= ST_LD_SET_HCTL_DATA1;
                        end else begin
                            dbg_stage <= 4'hF;
                            state <= ST_ERROR;
                        end
                    end
                end

                ST_LD_SET_HCTL_DATA1: begin
                    burst_sel <= 1'b0;
                    spi_data <= {max_cmd_write(REG_HCTL), HCTL_RCVTOG1};
                    state    <= ST_WRITE_SET_HCTL_DATA1;
                end

                ST_WRITE_SET_HCTL_DATA1: begin
                    burst_sel <= 1'b0;
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_SET_HCTL_DATA1;
                end

                ST_WAIT_SET_HCTL_DATA1: begin
                    burst_sel <= 1'b0;
                    if (spi_done) begin
                        ep0_in_started <= 1'b1;
                        state <= ST_LD_LAUNCH_IN;
                    end
                end

                ST_LD_LAUNCH_IN: begin
                    burst_sel <= 1'b0;
                    if (phase == PH_POLL_EP1)
                        spi_data <= {max_cmd_write(REG_HXFR), HXFR_IN_EP1};
                    else
                        spi_data <= {max_cmd_write(REG_HXFR), HXFR_IN_EP0};
                    state    <= ST_WRITE_LAUNCH_IN;
                end

                ST_WRITE_LAUNCH_IN: begin
                    burst_sel <= 1'b0;
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_LAUNCH_IN;
                end

                ST_WAIT_LAUNCH_IN: begin
                    burst_sel <= 1'b0;
                    if (spi_done) begin
                        if (phase == PH_POLL_EP1)
                            dbg_stage <= 4'h5;
                        else
                            dbg_stage <= 4'h6;
                        state <= ST_WAIT_HXFR_IN_POLL;
                    end
                end

                ST_WAIT_HXFR_IN_POLL: begin
                    burst_sel <= 1'b0;
                    spi_data  <= {max_cmd_read(REG_HIRQ), 8'h00};
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_HXFR_IN_CHECK;
                end

                ST_WAIT_HXFR_IN_CHECK: begin
                    burst_sel <= 1'b0;
                    if (spi_done) begin
                        if (spi_rx_data[7:0] & HIRQ_HXFRDNIRQ)
                            state <= ST_LD_CLEAR_HXFR_IN;
                        else
                            state <= ST_WAIT_HXFR_IN_POLL;
                    end
                end

                ST_LD_CLEAR_HXFR_IN: begin
                    burst_sel <= 1'b0;
                    spi_data <= {max_cmd_write(REG_HIRQ), HIRQ_HXFRDNIRQ};
                    state    <= ST_WRITE_CLEAR_HXFR_IN;
                end

                ST_WRITE_CLEAR_HXFR_IN: begin
                    burst_sel <= 1'b0;
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_CLEAR_HXFR_IN;
                end

                ST_WAIT_CLEAR_HXFR_IN: begin
                    burst_sel <= 1'b0;
                    if (spi_done)
                        state <= ST_LD_READ_HRSL_IN;
                end

                ST_LD_READ_HRSL_IN: begin
                    burst_sel <= 1'b0;
                    spi_data <= {max_cmd_read(REG_HRSL), 8'h00};
                    state    <= ST_READ_HRSL_IN;
                end

                ST_READ_HRSL_IN: begin
                    burst_sel <= 1'b0;
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_HRSL_IN;
                end

                ST_WAIT_HRSL_IN: begin
                    burst_sel <= 1'b0;
                    if (spi_done) begin
                        hrsl_last <= spi_rx_data[7:0];

                        if ((spi_rx_data[7:0] & 8'h0F) == HRSLT_OK) begin
                            in_ok <= 1'b1;
                            state <= ST_WAIT_RCVDAV_POLL;

                        end else if ((phase == PH_POLL_EP1) && ((spi_rx_data[7:0] & 8'h0F) == HRSLT_NAK)) begin
                            poll_active <= 1'b1;
                            state <= ST_LD_LAUNCH_IN;

                        end else begin
                            if (in_retry_count < 4'd15) begin
                                in_retry_count <= in_retry_count + 1'b1;
                                state <= ST_LD_LAUNCH_IN;
                            end else begin
                                dbg_stage <= 4'hE;
                                state <= ST_ERROR;
                            end
                        end
                    end
                end

                ST_WAIT_RCVDAV_POLL: begin
                    burst_sel <= 1'b0;
                    spi_data  <= {max_cmd_read(REG_HIRQ), 8'h00};
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_RCVDAV_CHECK;
                end

                ST_WAIT_RCVDAV_CHECK: begin
                    burst_sel <= 1'b0;
                    if (spi_done) begin
                        if (spi_rx_data[7:0] & HIRQ_RCVDAVIRQ)
                            state <= ST_LD_READ_RCVBC;
                        else
                            state <= ST_WAIT_RCVDAV_POLL;
                    end
                end

                ST_LD_READ_RCVBC: begin
                    burst_sel <= 1'b0;
                    spi_data <= {max_cmd_read(REG_RCVBC), 8'h00};
                    state    <= ST_READ_RCVBC;
                end

                ST_READ_RCVBC: begin
                    burst_sel <= 1'b0;
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_RCVBC;
                end

                ST_WAIT_RCVBC: begin
                    burst_sel <= 1'b0;
                    if (spi_done) begin
                        rcvbc_last <= spi_rx_data[7:0];

                        if (spi_rx_data[7:0] == 8'h00) begin
                            if ((phase == PH_SET_ADDR) || (phase == PH_SET_CFG))
                                state <= ST_LD_CLEAR_RCVDAV;
                            else if (phase == PH_POLL_EP1)
                                state <= ST_LD_CLEAR_RCVDAV;
                            else begin
                                dbg_stage <= 4'hC;
                                state <= ST_LD_LAUNCH_IN;
                            end
                        end else begin
                            state <= ST_LD_READ_FIFO_BURST;
                        end
                    end
                end

                ST_LD_READ_FIFO_BURST: begin
                    burst_sel     <= 1'b0;
                    burst_is_read <= 1'b1;
                    burst_cmd     <= max_cmd_read(REG_RCVFIFO);
                    burst_tx_data <= 64'h0000_0000_0000_0000;

                    if (rcvbc_last == 8'd0) begin
                        dbg_stage <= 4'hB;
                        state     <= ST_ERROR;
                    end else if (rcvbc_last <= 8'd8) begin
                        burst_len <= rcvbc_last[3:0];
                        state     <= ST_START_FIFO_BURST;
                    end else begin
                        dbg_stage <= 4'hD;
                        state     <= ST_ERROR;
                    end
                end

                ST_START_FIFO_BURST: begin
                    burst_sel   <= 1'b1;
                    burst_start <= 1'b1;
                    state       <= ST_WAIT_FIFO_BURST;
                end

                ST_WAIT_FIFO_BURST: begin
                    burst_sel <= 1'b1;
                    if (burst_done) begin
                        burst_sel <= 1'b0;

                        case (phase)
                            PH_DEV_DESC: begin
                                if (rx_pkt_count == 3'd0) begin
                                    desc_pkt0    <= burst_rx_data;
                                    rx_pkt0_len  <= rcvbc_last;
                                    desc_total   <= desc_total + rcvbc_last[5:0];
                                    rx_pkt_count <= 3'd1;
                                    pkt0_seen    <= 1'b1;
                                    dbg_stage    <= 4'h8;
                                    state        <= ST_LD_CLEAR_RCVDAV;
                                end else if (rx_pkt_count == 3'd1) begin
                                    desc_pkt1    <= burst_rx_data;
                                    rx_pkt1_len  <= rcvbc_last;
                                    desc_total   <= desc_total + rcvbc_last[5:0];
                                    rx_pkt_count <= 3'd2;
                                    pkt1_seen    <= 1'b1;
                                    dbg_stage    <= 4'h9;
                                    state        <= ST_LD_CLEAR_RCVDAV;
                                end else if (rx_pkt_count == 3'd2) begin
                                    desc_byte16  <= burst_rx_data[15:8];
                                    desc_byte17  <= burst_rx_data[7:0];
                                    rx_pkt2_len  <= rcvbc_last;
                                    desc_total   <= desc_total + rcvbc_last[5:0];
                                    rx_pkt_count <= 3'd3;
                                    pkt2_seen    <= 1'b1;
                                    dbg_stage    <= 4'hA;
                                    state        <= ST_LD_CLEAR_RCVDAV;
                                end else begin
                                    dbg_stage <= 4'hE;
                                    state     <= ST_ERROR;
                                end
                            end

                            PH_CFG_DESC: begin
                                if (cfg_pkt_count == 3'd0) begin
                                    cfg_pkt0      <= burst_rx_data;
                                    cfg_pkt0_len  <= rcvbc_last;
                                    cfg_pkt_count <= 3'd1;
                                    desc_total    <= desc_total + rcvbc_last[5:0];
                                    dbg_stage     <= 4'hB;
                                    state         <= ST_LD_CLEAR_RCVDAV;
                                end else if (cfg_pkt_count == 3'd1) begin
                                    cfg_pkt1      <= burst_rx_data;
                                    cfg_pkt1_len  <= rcvbc_last;
                                    cfg_pkt_count <= 3'd2;
                                    desc_total    <= desc_total + rcvbc_last[5:0];
                                    dbg_stage     <= 4'hB;
                                    state         <= ST_LD_CLEAR_RCVDAV;
                                end else if (cfg_pkt_count == 3'd2) begin
                                    cfg_pkt2      <= burst_rx_data;
                                    cfg_pkt2_len  <= rcvbc_last;
                                    cfg_pkt_count <= 3'd3;
                                    desc_total    <= desc_total + rcvbc_last[5:0];
                                    dbg_stage     <= 4'hB;
                                    state         <= ST_LD_CLEAR_RCVDAV;
                                end else if (cfg_pkt_count == 3'd3) begin
                                    cfg_pkt3      <= burst_rx_data;
                                    cfg_pkt3_len  <= rcvbc_last;
                                    cfg_pkt_count <= 3'd4;
                                    desc_total    <= desc_total + rcvbc_last[5:0];
                                    dbg_stage     <= 4'hB;
                                    state         <= ST_LD_CLEAR_RCVDAV;
                                end else if (cfg_pkt_count == 3'd4) begin
                                    cfg_byte32    <= burst_rx_data[15:8];
                                    cfg_byte33    <= burst_rx_data[7:0];
                                    cfg_pkt4_len  <= rcvbc_last;
                                    cfg_pkt_count <= 3'd5;
                                    desc_total    <= desc_total + rcvbc_last[5:0];
                                    dbg_stage     <= 4'hC;
                                    state         <= ST_LD_CLEAR_RCVDAV;
                                end else begin
                                    dbg_stage <= 4'hE;
                                    state     <= ST_ERROR;
                                end
                            end

                            PH_POLL_EP1: begin
                                report_pkt   <= burst_rx_data;
                                report_len   <= rcvbc_last;
                                report_valid <= 1'b1;
                                dbg_stage    <= 4'h7;
                                state        <= ST_LD_CLEAR_RCVDAV;
                            end

                            default: begin
                                dbg_stage <= 4'hE;
                                state     <= ST_ERROR;
                            end
                        endcase
                    end
                end

                ST_LD_CLEAR_RCVDAV: begin
                    burst_sel <= 1'b0;
                    spi_data <= {max_cmd_write(REG_HIRQ), HIRQ_RCVDAVIRQ};
                    state    <= ST_WRITE_CLEAR_RCVDAV;
                end

                ST_WRITE_CLEAR_RCVDAV: begin
                    burst_sel <= 1'b0;
                    start_spi <= 1'b1;
                    state     <= ST_WAIT_CLEAR_RCVDAV;
                end

                ST_WAIT_CLEAR_RCVDAV: begin
                    burst_sel <= 1'b0;
                    if (spi_done) begin
                        case (phase)
                            PH_DEV_DESC: begin
                                if ((rcvbc_last < 8'd8) || (rx_pkt_count == 3'd3)) begin
                                    dev_done  <= 1'b1;
                                    phase     <= PH_CFG_DESC;
                                    state     <= ST_LD_SETUP_BURST;
                                end else begin
                                    state <= ST_LD_LAUNCH_IN;
                                end
                            end

                            PH_CFG_DESC: begin
                                if ((rcvbc_last < 8'd8) || (cfg_pkt_count == 3'd5)) begin
                                    cfg_done       <= 1'b1;
                                    phase          <= PH_SET_ADDR;
                                    state          <= ST_LD_SETUP_BURST;
                                end else begin
                                    state <= ST_LD_LAUNCH_IN;
                                end
                            end

                            PH_SET_ADDR: begin
                                if (rcvbc_last == 8'd0) begin
                                    peraddr_shadow <= USB_ADDR;
                                    state          <= ST_LD_WRITE_PERADDR;
                                end else begin
                                    state <= ST_LD_LAUNCH_IN;
                                end
                            end

                            PH_SET_CFG: begin
                                if (rcvbc_last == 8'd0) begin
                                    cfg_set_done <= 1'b1;
                                    poll_active  <= 1'b1;
                                    phase        <= PH_POLL_EP1;
                                    state        <= ST_LD_LAUNCH_IN;
                                end else begin
                                    state <= ST_LD_LAUNCH_IN;
                                end
                            end

                            PH_POLL_EP1: begin
                                state <= ST_LD_LAUNCH_IN;
                            end

                            default: begin
                                state <= ST_ERROR;
                            end
                        endcase
                    end
                end

                ST_IDLE: begin
                    burst_sel <= 1'b0;
                    state <= ST_IDLE;
                end

                ST_ERROR: begin
                    burst_sel <= 1'b0;
                    state <= ST_ERROR;
                end

                default: begin
                    burst_sel <= 1'b0;
                    state <= ST_RESET_ASSERT;
                end
            endcase

            //--------------------------------------------------------------------------
            // Keyboard report to UART
            //
            // Sends one lowercase/basic ASCII character when a new key press appears.
            // Holding a key does not continuously retransmit because prev_report is updated.
            //--------------------------------------------------------------------------
            if (report_valid && (report_len == 8'h08) && (report_pkt != prev_report)) begin
                prev_report <= report_pkt;

                if ((cur_key != 8'h00) &&
                    (cur_key != prev_key) &&
                    (cur_ascii != 8'h00)) begin
                    new_ascii   <= cur_ascii;
                    new_keycode <= cur_key;
                    new_char    <= 1'b1;
                end
            end
        end
    end

endmodule
