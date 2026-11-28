# Viva Preparation — Adarsh Anand
## Nand to Tetris Capstone | Roll No. 2501730393 | K = 93

## Personal K calculations

- Roll number: `2501730393`
- K: `93`
- K mod 3: `93 mod 3 = 0` — export labels and variables to `symbols.txt`
- K mod 4: `93 mod 4 = 1`
- Words per row: `(1 + 1) = 2`
- Box width: `2 × 16 = 32 pixels`
- Box height: `20 rows`
- Starting row: `93`
- Ending row: `112`
- Starting address: `16384 + 32 × 93 = 19360`
- Ending address: `16384 + 32 × 112 + 1 = 19969`

## Part A — Hardware

### 1. What does the CPU contain?
The Hack CPU contains an A-register, D-register, ALU and Program Counter. It decodes A-instructions and C-instructions, performs computations, writes destinations and evaluates jump conditions.

### 2. What is the role of Memory.hdl?
It decodes memory addresses and connects general-purpose RAM, memory-mapped screen and keyboard registers.

### 3. What does Computer.hdl connect?
It connects ROM32K, CPU and Memory into the complete Hack computer.

### 4. What is the keyboard address?
The keyboard register is memory-mapped at address `24576`. Zero means no key is pressed; a non-zero value means a key is pressed.

## Part B — Assembler

### 5. What is an assembler?
An assembler translates symbolic assembly instructions into binary machine instructions understood by the processor.

### 6. Why are two passes used?
The first pass records label addresses. The second pass translates instructions after label locations are known, including forward references.

### 7. How are variables allocated?
New symbols that are not numeric constants, predefined symbols or labels are allocated sequentially starting at RAM address 16.

### 8. What is your K-based assembler feature?
My K is 93, and `93 mod 3 = 0`. Therefore, the assembler exports all user-defined labels and allocated variables with their resolved addresses to `symbols.txt`.

### 9. What does symbols.txt contain?
It contains a `[LABELS]` section with each label's ROM address and a `[VARIABLES]` section with each allocated variable's RAM address. Predefined symbols are not repeated in this file.

### 10. What is a C-instruction?
A C-instruction has the form `111accccccdddjjj`. It specifies the ALU computation, destination registers and jump condition.

## Part C — Box program

### 11. How is the box width calculated?
The assignment defines width as `16 × ((K mod 4) + 1)`. For K = 93, the result is `16 × 2 = 32 pixels`, requiring two 16-bit screen words per row.

### 12. Where does the box start?
It starts at row 93 and the leftmost column. The screen address is `16384 + (32 × 93) = 19360`.

### 13. What is the final screen address?
The last row is 112. Its start address is 19968. Two words are written, so the last address is 19969.

### 14. How does the program draw the box?
When the keyboard register is non-zero, the program sets the color to `-1`, then writes it into two consecutive words for each of 20 rows.

### 15. How does the program erase the box?
When the keyboard register becomes zero, the program sets the color to `0` and repeats the same writes, clearing the 40 screen words.

### 16. Why does the row pointer increase by 32?
The Hack screen has 512 pixels per row and each word represents 16 pixels. Therefore, each screen row contains `512 / 16 = 32` words.

### 17. How can you move the box down?
Increase the starting row and recompute the address using `SCREEN + 32 × newRow`. The row counter remains 20.

### 18. How can you change the box width?
Change the number of words written per row. Each additional word adds 16 pixels. Keep the ending address and boundary tests consistent.

## Important demonstration checklist

- Show the configured name and roll number in `website/src/config/project.ts`.
- Show the K calculator output: K=93, mod 3=0, mod 4=1.
- Open `Box.asm` and explain keyboard polling and two-word row writes.
- Run `python assembler.py Box.asm` and open the generated `symbols.txt`.
- Run `Box.hack` in the official CPU Emulator and demonstrate key-down / key-up behaviour.
- Run the official HDL tests and capture fresh screenshots.
