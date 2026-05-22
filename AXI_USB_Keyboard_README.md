# AXI USB Keyboard IP Register Map

This IP exposes a USB HID keyboard host core to software through an AXI4-Lite slave interface. The hardware talks to a MAX3421E USB host controller over SPI, polls the keyboard interrupt endpoint, captures HID reports, converts the first detected keypress into ASCII, and makes the result available to software through memory-mapped registers.

Software should use the base address assigned to this IP in Vivado Address Editor, then add the offsets below.

#define USBKB_STATUS      0x00
#define USBKB_KEYDATA     0x04
#define USBKB_REPORT_LO   0x08
#define USBKB_REPORT_HI   0x0C
#define USBKB_REPORT_LEN  0x10
#define USBKB_DEBUG0      0x14
#define USBKB_DEBUG1      0x18
#define USBKB_CONTROL     0x1C

## Register Map

| Offset | Name | Access | Purpose |
|---:|---|---|---|
| `0x00` | `STATUS` | Read | Shows whether a new character is available and exposes USB enumeration/polling status. |
| `0x04` | `KEYDATA` | Read | Contains the decoded ASCII character and raw HID keycode for the latest new keypress. |
| `0x08` | `REPORT_LO` | Read | Lower 32 bits of the latest 64-bit HID keyboard report. |
| `0x0C` | `REPORT_HI` | Read | Upper 32 bits of the latest 64-bit HID keyboard report. |
| `0x10` | `REPORT_LEN` | Read | Number of valid bytes in the latest received report. For normal keyboard polling, this should usually be `8`. |
| `0x14` | `DEBUG0` | Read | Internal debug status: FSM state and debug stage. |
| `0x18` | `DEBUG1` | Read | Internal USB/MAX3421E debug values: last `HRSL` and last `RCVBC`. |
| `0x1C` | `CONTROL` | Write | Write bit 0 as `1` to clear the `new_char` latch after software consumes a keypress. |

## `0x00` — STATUS Register

bit 0  = new_char
bit 1  = report_valid
bit 2  = poll_active
bit 3  = cfg_set_done
bit 4  = addr_done
bit 5  = cfg_done
bit 6  = dev_done
bits 31:7 = reserved, read as 0

### Field meanings

- `new_char`: A new decoded keypress is available. Software should read `KEYDATA`, then clear this bit by writing `1` to `CONTROL[0]`.
- `report_valid`: A HID report has been received from the keyboard.
- `poll_active`: The core has completed setup and is actively polling the keyboard interrupt IN endpoint.
- `cfg_set_done`: USB `SET_CONFIGURATION` completed.
- `addr_done`: USB `SET_ADDRESS` completed.
- `cfg_done`: Configuration descriptor read completed.
- `dev_done`: Device descriptor read completed.

A healthy fully-enumerated system should eventually show `dev_done`, `cfg_done`, `addr_done`, `cfg_set_done`, and `poll_active` asserted.

## `0x04` — KEYDATA Register

bits 7:0   = new_ascii
bits 15:8  = new_keycode
bits 31:16 = reserved, read as 0

### Field meanings

- `new_ascii`: ASCII character generated from the latest new keypress.
- `new_keycode`: Raw USB HID usage ID for the latest new keypress.

Example: if the user presses `a`, then typically:

new_ascii  = 0x61
new_keycode = 0x04

## `0x08` and `0x0C` — HID Report Registers

The keyboard report is 64 bits total and is split into two 32-bit AXI registers.

REPORT_LO @ 0x08 = report_pkt[31:0]
REPORT_HI @ 0x0C = report_pkt[63:32]

The HID boot keyboard report is 8 bytes:

Byte0 = report_pkt[63:56]  Modifier keys
Byte1 = report_pkt[55:48]  Reserved
Byte2 = report_pkt[47:40]  Keycode 1
Byte3 = report_pkt[39:32]  Keycode 2
Byte4 = report_pkt[31:24]  Keycode 3
Byte5 = report_pkt[23:16]  Keycode 4
Byte6 = report_pkt[15:8]   Keycode 5
Byte7 = report_pkt[7:0]    Keycode 6

Modifier byte bits:

bit 0 = Left Ctrl
bit 1 = Left Shift
bit 2 = Left Alt
bit 3 = Left GUI
bit 4 = Right Ctrl
bit 5 = Right Shift
bit 6 = Right Alt
bit 7 = Right GUI

The hardware currently extracts the first nonzero keycode from Byte2 through Byte7 and converts that keycode into basic ASCII.

## `0x10` — REPORT_LEN Register

bits 7:0   = report_len
bits 31:8  = reserved, read as 0

For normal HID keyboard interrupt polling, `report_len` should usually be `8`.

During enumeration or control transfers, shorter packets can occur. For software keypress polling, only treat keyboard reports as normal when `report_valid` is high and `report_len == 8`.

## `0x14` — DEBUG0 Register

bits 6:0   = core_state
bit 7      = reserved
bits 11:8  = dbg_stage
bits 31:12 = reserved

This register is mainly for debugging the USB host FSM from software.

- `core_state`: Current internal FSM state.
- `dbg_stage`: Coarse debug stage used by the LED debug output.

## `0x18` — DEBUG1 Register

bits 7:0   = hrsl_last
bits 15:8  = rcvbc_last
bits 31:16 = reserved

- `hrsl_last`: Last value read from the MAX3421E `HRSL` register.
- `rcvbc_last`: Last received byte count read from the MAX3421E `RCVBC` register.

These are useful for debugging transfer status, NAKs, receive byte counts, and USB transaction failures.

## `0x1C` — CONTROL Register

bit 0 = clear new_char when written as 1
bits 31:1 = unused

This register is write-only for normal software use.

After software reads a keypress, it should write:

Xil_Out32(BASEADDR + USBKB_CONTROL, 0x1);

This pulses `char_clear` in hardware and clears the latched `new_char` flag.

## Basic Polling Flow

Software should poll `STATUS[0]`. When `new_char` is set, read `KEYDATA`, then clear the flag.

#include "xil_io.h"
#include "xil_printf.h"
#include <stdint.h>

#define USBKB_STATUS      0x00
#define USBKB_KEYDATA     0x04
#define USBKB_CONTROL     0x1C

void usb_keyboard_poll(uint32_t baseaddr)
{
    uint32_t status = Xil_In32(baseaddr + USBKB_STATUS);

    if (status & 0x1) { // new_char
        uint32_t keydata = Xil_In32(baseaddr + USBKB_KEYDATA);

        char ascii = (char)(keydata & 0xFF);
        uint8_t keycode = (uint8_t)((keydata >> 8) & 0xFF);

        xil_printf("ascii=%c keycode=0x%02x\r\n", ascii, keycode);

        // Acknowledge/clear the keypress latch
        Xil_Out32(baseaddr + USBKB_CONTROL, 0x1);
    }
}

Typical `main()` usage:

#include "xparameters.h"
#include "xil_io.h"
#include "xil_printf.h"
#include <stdint.h>

#define USBKB_BASE        XPAR_AXI_USB_KEYBOARD_0_S00_AXI_BASEADDR

#define USBKB_STATUS      0x00
#define USBKB_KEYDATA     0x04
#define USBKB_CONTROL     0x1C

int main(void)
{
    xil_printf("AXI USB keyboard test\r\n");

    while (1) {
        uint32_t status = Xil_In32(USBKB_BASE + USBKB_STATUS);

        if (status & 0x1) {
            uint32_t keydata = Xil_In32(USBKB_BASE + USBKB_KEYDATA);

            char ascii = (char)(keydata & 0xFF);
            uint8_t keycode = (uint8_t)((keydata >> 8) & 0xFF);

            xil_printf("%c", ascii);

            Xil_Out32(USBKB_BASE + USBKB_CONTROL, 0x1);
        }
    }

    return 0;
}

## Notes for Integration

- The base address is not fixed in RTL. It is assigned in Vivado Address Editor and appears in `xparameters.h` after exporting hardware to Vitis.
- This IP uses polling, not interrupts.
- `new_char` is latched in hardware so software has time to read it.
- Software must clear `new_char` by writing `1` to `CONTROL[0]`.
- The full HID report is available for debugging or future features such as modifier handling, multi-key rollover, or special key processing.

## Debug Switch (SW) Functionality

The FPGA exposes a 16-bit switch input:

SW[15:0]

These switches control how internal debug information is displayed on the LEDs (`LD[15:0]`).

### Overview

There are two debug modes:

SW[15] = 0 → Live status view (default)
SW[15] = 1 → Manual debug (view_word) mode

## Mode 1: Live Status View (SW[15] = 0)

Displays real-time USB host activity.

### LED Mapping

LD[3:0]   = dbg_stage        (FSM stage)
LD[7:4]   = hrsl_last[3:0]   (USB transaction result)
LD[8]     = pkt0_seen
LD[9]     = pkt1_seen
LD[10]    = pkt2_seen
LD[11]    = (rcvbc_last == 2)
LD[12]    = (rcvbc_last == 8)
LD[13]    = ep0_in_started
LD[14]    = phase[0]
LD[15]    = phase[1]

### Interpretation

* `dbg_stage` → shows where you are in enumeration or polling
* `hrsl_last` → USB response (ACK, NAK, etc.)
* `LD[11]/LD[12]` → indicate packet size (control vs HID report)
* `phase` → internal FSM progression

## Mode 2: Manual Debug View (SW[15] = 1)

Displays a selectable internal value:

LD[15:0] = view_word[15:0]

This allows inspection of specific internal signals.

## Switch Controls

### SW[15] — Mode Select

0 → Live status view
1 → Manual debug mode

### SW[14:13] — Debug Page Select

SW[14:13]

Selects which internal data is shown in `view_word`.

#### Page Definitions

00 → Core State / FSM information
01 → USB transaction status (HRSL)
10 → Receive byte count / packet info (RCVBC)
11 → HID keyboard data (report + modifiers)

### SW[3:0] — Index / Sub-selection

Used within each page to select specific data such as:

* Byte index within a multi-byte value
* Sub-fields within a debug category

## Page Details

### Page 00 — Core State

Displays internal FSM state and control flow.

Used to debug:

* Enumeration progress
* Polling loop
* State transitions

### Page 01 — HRSL (Host Result)

Displays the result of the last USB transaction.

Examples:

* ACK
* NAK
* Timeout / error

Useful for debugging USB communication.

### Page 10 — RCVBC (Receive Byte Count)

Displays how many bytes were received in the last transaction.

Typical values:

* `2` → control/status packets
* `8` → HID keyboard report

Useful for confirming correct USB transfers.

### Page 11 — HID Keyboard Data

Displays decoded keyboard information from the HID report.

## HID Debug Examples

### Example 1 — Multi-Key Press (Keycodes)

SW[15] = 1
SW[14:13] = 11
SW[3:0] = 0110

Displays:

* Up to **two simultaneously pressed keycodes**

This is useful for verifying:

* Multi-key detection
* Correct parsing of the HID report

### Example 2 — Modifier Keys

SW[15] = 1
SW[14:13] = 11
SW[3:0] = 0101

Displays modifier key states:

Shift
Ctrl
Alt
Windows (GUI)

Each LED corresponds to a modifier bit from the HID report.

## Summary

SW[15]     → Mode select
SW[14:13]  → Debug page
SW[3:0]    → Data selection within page
LD[15:0]   → Displayed debug value

## Practical Usage

* Use **SW[15] = 0** for general system status
* Use **SW[15] = 1** for detailed debugging
* Use **Page 11** to inspect keyboard input
* Use **SW[3:0]** to navigate through report data

