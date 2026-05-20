/******************************************************************************
* Copyright (C) 2023 Advanced Micro Devices, Inc. All Rights Reserved.
* SPDX-License-Identifier: MIT
******************************************************************************/
/*
 * helloworld.c: simple test application
 *
 * This application configures UART 16550 to baud rate 9600.
 * PS7 UART (Zynq) is not initialized by this application, since
 * bootrom/bsp configures it to baud rate 115200
 *
 * ------------------------------------------------
 * | UART TYPE   BAUD RATE                        |
 * ------------------------------------------------
 *   uartns550   9600
 *   uartlite    Configurable only in HW design
 *   ps7_uart    115200 (configured by bootrom/bsp)
 */

#include <stdio.h>
#include <string.h>
#include <stdint.h>
#include "platform.h"
#include "xil_printf.h"
#include "xparameters.h"
#include "xil_io.h"

#define COLOR     (*((volatile uint32_t *)(0x12000)))
#define CHARACTER (*((volatile uint32_t *)(0x12000 + 0x04)))
#define WRITE     (*((volatile uint32_t *)(0x12000 + 0x08)))
#define CURSOR    (*((volatile uint32_t *)(0x12000 + 0x0C)))

#define SW      (*((volatile uint32_t *)(0x10000)))
#define BTN     (*((volatile uint32_t *)(0x10000 + 0x08)))
#define LED     (*((volatile uint32_t *)(0x11000)))
#define RGB_LED (*((volatile uint32_t *)(0x11000 + 0x04)))
#define SEG     (*((volatile uint32_t *)(0x13000)))



#define USBKB_BASE        XPAR_AXI_USB_KEYBOARD_BASEADDR

#define USBKB_STATUS      0x00
#define USBKB_KEYDATA     0x04
#define USBKB_CONTROL     0x1C

// --- Terminal defines ---
#define FIRST_ROW  1
#define LAST_ROW   30
#define FIRST_COL  1
#define LAST_COL   39

// --- Tic tac toe board layout ---
// Board dividers land on col 13, col 27, row 10, row 20
// Cell cols: 0=[1..12], 1=[14..26], 2=[28..39]
// Cell rows: 0=[1..9],  1=[11..19], 2=[21..29]
#define DIV_COL_1  13
#define DIV_COL_2  27
#define DIV_ROW_1  10
#define DIV_ROW_2  20

// Top-left corner of each cell (where the X/O pattern is centered from)
static const int cell_col_start[3] = {1,  14, 28};
static const int cell_row_start[3] = {1,  11, 21};
static const int cell_col_mid[3]   = {6,  20, 33};
static const int cell_row_mid[3]   = {5,  15, 25};

// --- Mode ---
#define MODE_TERMINAL 0
#define MODE_GAME     1
static int mode = MODE_TERMINAL;

// --- Software screen buffer ---
static char screen_buffer[LAST_ROW + 1][LAST_COL + 1];
static int cur_row = FIRST_ROW;
static int cur_col = FIRST_COL;

// --- Game state ---
// board[row][col]: 0=empty, 1=X, 2=O
static int board[3][3];
static int current_player;   // 1=X, 2=O
static int selected_cell;    // 0-8, maps to board[row][col] via /3 and %3
static int game_over;

// --- Button debounce ---
static uint32_t prev_btn = 0;


// =============================================================================
// Low-level hardware helpers
// =============================================================================

static void print_data(uint32_t offset, uint32_t count){
    xil_printf("--- Memory Monitor ---\r\n");

    uint32_t *ptr = (uint32_t *)(offset);
    
    for (uint32_t i =0; i < count; i++){
        xil_printf("LMB[0x%06X] = 0x%08X\r\n", offset + (i*4), ptr[i]);
    }
}

static void HW_WriteChar(char c, int row, int col) {
    CHARACTER = (uint32_t)c;
    WRITE = (1 << 11) | ((row & 0x1F) << 6) | (col & 0x3F);
    WRITE = 0;
}

static void HW_MoveCursor(int row, int col) {
    CURSOR = ((row & 0x1F) << 6) | (col & 0x3F);
}


// =============================================================================
// Terminal functions (unchanged from before)
// =============================================================================

void ClearScreen(void) {
    for (int y = 0; y <= LAST_ROW; y++) {
        for (int x = 0; x <= LAST_COL; x++) {
            char c = (y == 0) ? '#' : ' ';
            screen_buffer[y][x] = c;
            HW_WriteChar(c, y, x);
        }
    }
    cur_row = FIRST_ROW;
    cur_col = FIRST_COL;
    screen_buffer[FIRST_ROW][0] = '>';
    HW_WriteChar('>', FIRST_ROW, 0);
    HW_MoveCursor(FIRST_ROW, FIRST_COL);
}

static void ScrollUp(void) {
    for (int y = FIRST_ROW; y < LAST_ROW; y++)
        for (int x = 0; x <= LAST_COL; x++)
            screen_buffer[y][x] = screen_buffer[y + 1][x];
    for (int x = 0; x <= LAST_COL; x++)
        screen_buffer[LAST_ROW][x] = ' ';
    for (int y = FIRST_ROW; y <= LAST_ROW; y++)
        for (int x = 0; x <= LAST_COL; x++)
            HW_WriteChar(screen_buffer[y][x], y, x);
}

static void NewLine(void) {
    screen_buffer[cur_row][0] = ' ';
    HW_WriteChar(' ', cur_row, 0);
    if (cur_row == LAST_ROW) {
        ScrollUp();
    } else {
        cur_row++;
    }
    cur_col = FIRST_COL;
    screen_buffer[cur_row][0] = '>';
    HW_WriteChar('>', cur_row, 0);
    HW_MoveCursor(cur_row, cur_col);
}

static void WriteChar(char c) {
    if (cur_col > LAST_COL) NewLine();
    if (cur_col == FIRST_COL && c == ' ') return;
    screen_buffer[cur_row][cur_col] = c;
    HW_WriteChar(c, cur_row, cur_col);
    cur_col++;
    HW_MoveCursor(cur_row, cur_col);
}

static void WriteString(const char *s) {
    while (*s) WriteChar(*s++);
}


// =============================================================================
// Seven segment
// =============================================================================

static uint32_t pack_digits(uint8_t d[8]) {
    uint32_t m = 0;
    m |= ((uint32_t)d[0] << 16);
    m |= ((uint32_t)d[1] << 20);
    m |= ((uint32_t)d[2] << 24);
    m |= ((uint32_t)d[3] << 28);
    m |= ((uint32_t)d[4] <<  0);
    m |= ((uint32_t)d[5] <<  4);
    m |= ((uint32_t)d[6] <<  8);
    m |= ((uint32_t)d[7] << 12);
    return m;
}


// =============================================================================
// Tic tac toe drawing
// =============================================================================

// Draw the divider lines that form the grid
static void DrawGrid(void) {
    // Vertical dividers (full height)
    for (int y = FIRST_ROW; y <= LAST_ROW; y++) {
        HW_WriteChar('|', y, DIV_COL_1);
        HW_WriteChar('|', y, DIV_COL_2);
    }
    // Horizontal dividers (full width)
    for (int x = FIRST_COL; x <= LAST_COL; x++) {
        HW_WriteChar('-', DIV_ROW_1, x);
        HW_WriteChar('-', DIV_ROW_2, x);
    }
    // Intersections
    HW_WriteChar('+', DIV_ROW_1, DIV_COL_1);
    HW_WriteChar('+', DIV_ROW_1, DIV_COL_2);
    HW_WriteChar('+', DIV_ROW_2, DIV_COL_1);
    HW_WriteChar('+', DIV_ROW_2, DIV_COL_2);
}

// Clear the interior of a cell (leaves dividers intact)
static void ClearCell(int cell) {
    int br = cell / 3;
    int bc = cell % 3;
    int r0 = cell_row_start[br];
    int c0 = cell_col_start[bc];
    int r1 = (br < 2) ? (DIV_ROW_1 + (br * (DIV_ROW_2 - DIV_ROW_1)) - 1) : LAST_ROW;
    int c1 = (bc < 2) ? (DIV_COL_1 + (bc * (DIV_COL_2 - DIV_COL_1)) - 1) : LAST_COL;

    for (int y = r0; y <= r1; y++)
        for (int x = c0; x <= c1; x++)
            HW_WriteChar(' ', y, x);
}

// Draw an X in a cell using * characters
// X pattern: two diagonals meeting in the middle
static void DrawX(int cell) {
    int br = cell / 3;
    int bc = cell % 3;
    int cm = cell_col_mid[bc];
    int rm = cell_row_mid[br];

    // Two diagonal arms, 3 steps each direction from center
    for (int i = -3; i <= 3; i++) {
        HW_WriteChar('*', rm + i, cm + i);
        HW_WriteChar('*', rm + i, cm - i);
    }
}

// Draw an O in a cell using * characters
// O pattern: oval ring of * around the center
static void DrawO(int cell) {
    int br = cell / 3;
    int bc = cell % 3;
    int cm = cell_col_mid[bc];
    int rm = cell_row_mid[br];

    // Top and bottom arcs
    HW_WriteChar('*', rm - 3, cm - 1);
    HW_WriteChar('*', rm - 3, cm    );
    HW_WriteChar('*', rm - 3, cm + 1);
    HW_WriteChar('*', rm + 3, cm - 1);
    HW_WriteChar('*', rm + 3, cm    );
    HW_WriteChar('*', rm + 3, cm + 1);
    // Left and right sides
    HW_WriteChar('*', rm - 2, cm - 2);
    HW_WriteChar('*', rm - 1, cm - 3);
    HW_WriteChar('*', rm,     cm - 3);
    HW_WriteChar('*', rm + 1, cm - 3);
    HW_WriteChar('*', rm + 2, cm - 2);
    HW_WriteChar('*', rm - 2, cm + 2);
    HW_WriteChar('*', rm - 1, cm + 3);
    HW_WriteChar('*', rm,     cm + 3);
    HW_WriteChar('*', rm + 1, cm + 3);
    HW_WriteChar('*', rm + 2, cm + 2);
}

// Draw a cursor marker (small diamond of dots) to show the selected cell
static void DrawCursor(int cell, char marker) {
    int br = cell / 3;
    int bc = cell % 3;
    int cm = cell_col_mid[bc];
    int rm = cell_row_mid[br];
    // Four corner dots
    HW_WriteChar(marker, rm - 3, cm - 3);
    HW_WriteChar(marker, rm - 3, cm + 3);
    HW_WriteChar(marker, rm + 3, cm - 3);
    HW_WriteChar(marker, rm + 3, cm + 3);
}

// Redraw a cell: clear it, draw piece if any, draw cursor if selected
static void RedrawCell(int cell, int is_selected) {
    ClearCell(cell);
    int br = cell / 3;
    int bc = cell % 3;
    if (board[br][bc] == 1) DrawX(cell);
    else if (board[br][bc] == 2) DrawO(cell);
    if (is_selected && !game_over) DrawCursor(cell, '.');
}

// Redraw the whole board
static void DrawBoard(void) {
    ClearScreen();
    DrawGrid();
    for (int i = 0; i < 9; i++)
        RedrawCell(i, i == selected_cell);
}

// Write a status message on row 0 (the header bar area)
static void DrawStatus(const char *msg) {
    // Clear row 0 first
    for (int x = 0; x <= LAST_COL; x++)
        HW_WriteChar(' ', 0, x);
    int x = 0;
    while (*msg && x <= LAST_COL)
        HW_WriteChar(*msg++, 0, x++);
}


// =============================================================================
// Game logic
// =============================================================================

static void InitGame(void) {
    for (int r = 0; r < 3; r++)
        for (int c = 0; c < 3; c++)
            board[r][c] = 0;
    current_player = 1;
    selected_cell  = 0;
    game_over      = 0;
    DrawBoard();
    DrawStatus("TIC TAC TOE  BTN1=next BTN2=prev BTN3=place");
}

static int CheckWinner(void) {
    // Rows and columns
    for (int i = 0; i < 3; i++) {
        if (board[i][0] && board[i][0] == board[i][1] && board[i][1] == board[i][2])
            return board[i][0];
        if (board[0][i] && board[0][i] == board[1][i] && board[1][i] == board[2][i])
            return board[0][i];
    }
    // Diagonals
    if (board[0][0] && board[0][0] == board[1][1] && board[1][1] == board[2][2])
        return board[0][0];
    if (board[0][2] && board[0][2] == board[1][1] && board[1][1] == board[2][0])
        return board[0][2];
    return 0;
}

static int CheckDraw(void) {
    for (int r = 0; r < 3; r++)
        for (int c = 0; c < 3; c++)
            if (board[r][c] == 0) return 0;
    return 1;
}

static void HandleGameInput(uint32_t btn) {
    // Only act on a rising edge (button just pressed, not held)
    uint32_t rising = btn & ~prev_btn;
    if (!rising) return;

    if (game_over) return;

    // BTN1: cycle forward
    if (rising & 0x2) {
        int old = selected_cell;
        selected_cell = (selected_cell + 1) % 9;
        RedrawCell(old, 0);
        RedrawCell(selected_cell, 1);
    }

    // BTN2: cycle backward
    if (rising & 0x4) {
        int old = selected_cell;
        selected_cell = (selected_cell + 8) % 9;  // +8 mod 9 = -1 mod 9
        RedrawCell(old, 0);
        RedrawCell(selected_cell, 1);
    }

    // BTN3: place piece
    if (rising & 0x8) {
        int br = selected_cell / 3;
        int bc = selected_cell % 3;
        if (board[br][bc] != 0) return;  // cell already taken

        board[br][bc] = current_player;
        RedrawCell(selected_cell, 1);

        int winner = CheckWinner();
        if (winner) {
            game_over = 1;
            DrawCursor(selected_cell, ' ');  // remove cursor marker
            DrawStatus(winner == 1 ? "X WINS!  Flip SW15 to reset." 
                                   : "O WINS!  Flip SW15 to reset.");
        } else if (CheckDraw()) {
            game_over = 1;
            DrawCursor(selected_cell, ' ');
            DrawStatus("DRAW!  Flip SW15 to reset.");
        } else {
            current_player = (current_player == 1) ? 2 : 1;
            DrawStatus(current_player == 1 
                ? "X's turn   BTN1=next BTN2=prev BTN3=place"
                : "O's turn   BTN1=next BTN2=prev BTN3=place");
        }
    }
}


// =============================================================================
// Main
// =============================================================================

int main(void) {
    init_platform();
    print("Terminal started\n\r");
    cleanup_platform();

    //const char test_input[] = "Hello! Welcome to the terminal. Flip SW15 and press BTN0 to play tic tac toe.";
    const char test_input[] = "Fixed Terminal Display Test!";
    int input_index = 0;
    int input_len   = (int)strlen(test_input);

    uint32_t loop_counter = 0;
    unsigned int flipflop = 0x8000;
    int led_timer = 0;
    uint8_t seg_digits[8] = {0};

    uint32_t prev_sw = 0;

    COLOR = 0x00FF00;
    ClearScreen();
    uint32_t temp  = 0;

    while (1) {
        loop_counter++;

        // --- Seven segment ---
        uint32_t n = loop_counter;
        for (int k = 7; k >= 0; k--) {
            seg_digits[k] = (uint8_t)(n % 10U);
            n /= 10U;
        }
        SEG = pack_digits(seg_digits);

        //--- LED heartbeat ---
        if (++led_timer >= 1000) {
            led_timer = 0;
            flipflop = (flipflop == 0x8000) ? 0x4000 : 0x8000;
        }

        uint32_t sw  = SW;
        uint32_t btn = BTN;

        LED = (sw) | flipflop;
        RGB_LED = (btn & 0x1) ? ((btn >> 1) << 3) : (btn >> 1);

        // --- Mode switch: SW15 armed, BTN0 rising edge confirms ---
        int sw15 = (sw >> 15) & 0x1;
        uint32_t btn0_rising = (btn & 0x1) & ~(prev_btn & 0x1);

        if (sw15 && btn0_rising) {
            if (mode == MODE_TERMINAL) {
                mode = MODE_GAME;
                InitGame();
            } else {
                // SW15 going low while in game mode resets — but here BTN0
                // while SW15 still high just switches back to terminal
                mode = MODE_TERMINAL;
                ClearScreen();
                WriteString("Returned to terminal.");
                NewLine();
            }
        }

        // --- Game reset: SW15 flipped off while in game ---
        int sw15_falling = ((prev_sw >> 15) & 0x1) && !sw15;
        if (sw15_falling && mode == MODE_GAME) {
            mode = MODE_TERMINAL;
            ClearScreen();
            WriteString("Game over. Back to terminal.");
            NewLine();
        }

        // --- Mode-specific input ---
        if (mode == MODE_GAME) {
            HandleGameInput(btn);
        } else {
            //Terminal: consume one test character per iteration
            //For USB to screen comment this block and uncomment "WriteChar" in the if(status & 0x1)
            if (input_index < input_len) {
                WriteChar(test_input[input_index++]);
                
            }

            //Prints USB to UART
            uint32_t status = Xil_In32(USBKB_BASE + USBKB_STATUS);

            if (status & 0x1){
                
                uint32_t keydata = Xil_In32(USBKB_BASE + USBKB_KEYDATA);

                char ascii = (char)(keydata & 0xFF);
                // WriteChar(ascii);
                xil_printf("%c", ascii);

                Xil_Out32(USBKB_BASE + USBKB_CONTROL, 0x1);


            }

        }

        prev_btn = btn;
        prev_sw  = sw;

        for (volatile uint32_t wait = 0; wait < 5000; wait++) { }
    }

    return 0;
}