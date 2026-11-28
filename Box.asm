// =============================================================================
// Nand to Tetris - Capstone Project: Make the Computer Draw a Box
// Course: ETCCNT301 - Nand to Tetris - I
// University: K.R. Mangalam University
// Student Name: Adarsh Anand
// Student Roll Number: 2501730393
//
// PERSONAL PARAMETERS:
// K = 93 (last two digits of roll number)
// K mod 3 = 0 -> Export all labels and variables with addresses to symbols.txt
// K mod 4 = 1 -> 2 words per row = 32 pixels
//
// BOX SPECIFICATIONS:
// Starting row: 93
// Height: 20 rows (rows 93 through 112 inclusive)
// Width: 16 * ((93 mod 4) + 1) = 32 pixels (2 words)
// Starting screen address: 16384 + (32 * 93) = 19360
// Ending screen address: 16384 + (32 * 112) + 1 = 19969
// Horizontal alignment: left edge (columns 0..31)
//
// BEHAVIOUR:
// Any non-zero keyboard value draws the box black (-1).
// Releasing all keys clears the same area to white (0).
// =============================================================================

(MAIN_LOOP)
    @KBD
    D=M
    @KEY_PRESSED
    D;JNE

(KEY_RELEASED)
    @color
    M=0
    @DRAW_BOX
    0;JMP

(KEY_PRESSED)
    @color
    M=-1

(DRAW_BOX)
    @19360
    D=A
    @row_addr
    M=D

    @20
    D=A
    @rows_left
    M=D

(ROW_LOOP)
    @rows_left
    D=M
    @MAIN_LOOP
    D;JLE

    @color
    D=M

    // Two 16-bit words cover columns 0..31.
    @row_addr
    A=M
    M=D

    @row_addr
    A=M+1
    M=D

    // A screen row contains 32 words.
    @32
    D=A
    @row_addr
    M=D+M

    @rows_left
    M=M-1

    @ROW_LOOP
    0;JMP
