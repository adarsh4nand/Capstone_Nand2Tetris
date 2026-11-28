# Capstone Project Report
## Make the Computer Draw a Box — Nand to Tetris I

**Student Name:** Adarsh Anand  
**University Roll Number:** 2501730393  
**Personal Parameter:** K = 93  
**Course:** ETCCNT301 — Nand to Tetris – I  
**School:** School of Engineering & Technology, K.R. Mangalam University

---

## 1. Objective

The objective is to integrate the Hack computer hardware, implement a two-pass Hack assembler in Python, and write a Hack assembly program that displays a black rectangle while a key is pressed. The rectangle is cleared when the key is released.

The project follows the three parts of the supplied capstone brief: hardware integration, assembler development, and the K-dependent box program.

## 2. Part A — Hack computer

The hardware implementation is organized into three HDL chips:

- **CPU.hdl:** integrates the A-register, D-register, ALU, jump logic and program counter.
- **Memory.hdl:** decodes the Hack memory address space and connects RAM, screen memory and the keyboard-mapped register.
- **Computer.hdl:** connects ROM32K, CPU and Memory into the complete Hack computer.

The K parameter does not change these general-purpose hardware components. The same CPU and memory architecture supports the K-specific application program.

The project includes HDL test scripts and comparison files. Run them in the official Hardware Simulator and capture fresh screenshots before final submission.

## 3. Part B — Two-pass Python assembler

The assembler translates Hack assembly instructions into 16-bit binary machine instructions.

### Pass 1

- Removes comments and blank lines.
- Preserves original source-line information.
- Records label declarations and their ROM addresses.
- Does not increment the ROM address for label declarations.

### Pass 2

- Translates A-instructions and C-instructions using the Hack instruction tables.
- Resolves predefined symbols and labels.
- Allocates new variables sequentially from RAM[16].
- Validates computation, destination and jump mnemonics.

### Personal feature: K mod 3 = 0

For K = 93:

\[
93 \bmod 3 = 0
\]

Therefore, the assembler exports all user-defined labels and allocated variables with their resolved addresses to `symbols.txt`. Labels are associated with ROM instruction addresses. Variables are allocated from RAM[16] upward and their RAM addresses are included in the `[VARIABLES]` section.

The generated file has two sections, `[LABELS]` and `[VARIABLES]`. Predefined symbols are not duplicated in this export. The feature can be exercised with `test_programs/SymbolTableTest.asm`.

## 4. Part C — Interactive box program

### Personal calculations

\[
K = 93, \qquad 93 \bmod 4 = 1
\]

The assignment defines the box width as:

\[
16 \times ((K \bmod 4) + 1)
= 16 \times (1 + 1)
= 32\text{ pixels}
\]

The box is 20 rows high and starts at row 93. Therefore, it occupies rows 93 through 112 inclusive and columns 0 through 31.

### Screen memory mapping

One screen row contains 32 words, and each word represents 16 horizontal pixels.

\[
\text{Starting address} = 16384 + (32 \times 93) = 19360
\]

The final row is row 112:

\[
\text{Final row start} = 16384 + (32 \times 112) = 19968
\]

Two words are written per row, so the last box word is:

\[
19968 + 1 = 19969
\]

The total box area contains 20 × 2 = 40 screen words.

### Program behaviour

1. Read the keyboard register at address 24576.
2. If the value is non-zero, set `color = -1` to draw black pixels.
3. If the value is zero, set `color = 0` to clear the box.
4. Initialize the row pointer to 19360 and the row counter to 20.
5. Write the color to two consecutive words in the current row.
6. Advance the pointer by 32 words and decrement the row counter.
7. Repeat until all 20 rows are updated, then poll the keyboard again.

The generated `Box.hack` file is assembled from `Box.asm` using the included Python assembler.

## 5. Testing and evidence

| Component | Test asset | Verification |
|---|---|---|
| CPU | `HDL/CPU.tst` | Run in Hardware Simulator |
| Memory | `HDL/MemoryRAM.tst`, `HDL/Memory.tst` | Run in Hardware Simulator |
| Computer | `HDL/ComputerAdd.tst`, `ComputerMax.tst`, `ComputerRect.tst` | Run in Hardware Simulator |
| Assembler | `test_programs/SymbolTableTest.asm` | Confirm labels and variables are written to `symbols.txt` |
| Box | `BoxTest.tst` | Run in CPU Emulator and compare with `BoxTest.cmp` |

The local Python assembler generated 38 machine instructions for `Box.asm`, exported five labels and three variables, and successfully assembled the symbol-export fixture with two labels and one variable. Official simulator results and screenshots must be captured from the student's own simulator runs.

## 6. Conclusion

The project adapts the supplied Hack computer capstone to roll number 2501730393. The personal parameter K = 93 produces a 32 × 20 pixel box at screen rows 93–112, beginning at memory address 19360 and ending at address 19969. The assembler implements the required K mod 3 = 0 symbol-table export. The final official HDL and CPU Emulator checks should be run and documented before submission.
