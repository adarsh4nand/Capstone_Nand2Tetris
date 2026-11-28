# Nand to Tetris Capstone — Make the Computer Draw a Box

**Student:** Adarsh Anand  
**University Roll Number:** 2501730393  
**Personal parameter:** K = 93  
**Course:** Nand to Tetris – I (ETCCNT301)  
**University:** K.R. Mangalam University

## 1. Project overview

This project implements the three parts of the capstone assignment:

1. **Hack computer hardware:** CPU, Memory and Computer HDL integration.
2. **Two-pass Hack assembler:** translates `.asm` source into 16-bit `.hack` machine instructions, resolves labels and allocates variables from RAM[16].
3. **Interactive box program:** polls the keyboard-mapped register and draws a black rectangle while a key is held; it clears the rectangle when the key is released.

The HDL architecture is independent of K. The box geometry and the assembler's additional feature are derived from K = 93.

## 2. Personal K calculations

| Parameter | Calculation | Result |
|---|---|---:|
| K | Last two digits of 2501730393 | **93** |
| K mod 3 | 93 mod 3 | **0** |
| K mod 4 | 93 mod 4 | **1** |
| Words per row | (K mod 4) + 1 | **2** |
| Box width | 16 × 2 | **32 pixels** |
| Box height | Assignment requirement | **20 rows** |
| First row | K | **93** |
| Last row | K + 19 | **112** |
| Starting screen address | 16384 + 32 × 93 | **19360** |
| Last row start | 16384 + 32 × 112 | **19968** |
| Ending address | 19968 + 1 | **19969** |

The box occupies rows 93–112 and columns 0–31. Each row writes two consecutive screen words. The screen row stride remains 32 words. The complete box uses 20 × 2 = 40 screen words.

## 3. K-dependent assembler requirement

Since **93 mod 3 = 0**, the assembler saves all user-defined labels and allocated variables with their resolved addresses in `symbols.txt`.

The generated file contains two sections:

- `[LABELS]`: each assembly label and its ROM instruction address.
- `[VARIABLES]`: each allocated variable and its RAM address, starting at RAM[16].

Predefined symbols such as `SP`, `SCREEN` and `KBD` are used by the assembler but are not repeated in this user-defined symbol export.

To exercise this feature, run:

```bash
python assembler.py test_programs/SymbolTableTest.asm
```

The command creates `test_programs/SymbolTableTest.hack` and `test_programs/symbols.txt`. The normal capstone command creates `Box.hack` and the project-root `symbols.txt`.

## 4. Repository structure

```text
Adarsh_Anand_2501730393_Capstone/
├── HDL/                         # CPU, Memory, Computer HDL and test assets
├── test_programs/               # Add, Max, Rect, Pong and symbol-export test
├── evidence/
│   ├── assembler/
│   ├── box/
│   └── hdl/
├── website/                     # Next.js interactive capstone website
│   └── src/
│       ├── app/                 # Home, Part A/B/C and submission pages
│       ├── components/
│       ├── config/project.ts    # Student name and roll number
│       └── lib/                 # K calculator, assembler and CPU emulator
├── assembler.py                 # Python two-pass assembler
├── Box.asm                      # K=93 interactive box program
├── Box.hack                     # Generated machine code
├── symbols.txt                  # Exported labels and variables
├── BoxTest.tst                  # CPU Emulator test script
├── BoxTest.cmp                  # Expected memory output
├── PROJECT_REPORT.md
├── VIVA_PREPARATION.md
└── README.md
```

## 5. Run the assembler

Python 3.8+ is sufficient; the assembler uses only the Python standard library.

```bash
python assembler.py Box.asm
```

This creates `Box.hack` and `symbols.txt` next to the source file.

To assemble benchmark programs:

```bash
python assembler.py test_programs/Add.asm
python assembler.py test_programs/Max.asm
python assembler.py test_programs/Rect.asm
python assembler.py test_programs/Pong.asm
```

To check the K=93 symbol-export feature:

```bash
python assembler.py test_programs/SymbolTableTest.asm
```

Open `symbols.txt` to inspect the exported label and variable addresses. When assembling the test fixture, its symbol file is saved inside `test_programs/`.

## 6. Run and test the interactive box

1. Assemble the source: `python assembler.py Box.asm`.
2. Open the official Nand2Tetris CPU Emulator.
3. Load `Box.hack`.
4. Run the program.
5. Hold any key: a 32 × 20 black box should appear at rows 93–112, columns 0–31.
6. Release the key: the same screen region should be cleared.

The screen start address is 19360. The last row begins at 19968, and the final written word is 19969. `BoxTest.tst` and `BoxTest.cmp` are included for CPU Emulator testing; run them in the official emulator and capture fresh screenshots before submission.

## 7. Run the website

```bash
cd website
npm install
npm run dev
```

Open the local Next.js development URL shown in the terminal. Student identity is configured in `src/config/project.ts`. The K calculator derives the box geometry from the configured roll number. The Part B assembler includes a downloadable `symbols.txt` export. The website uses a red background theme as requested.

## 8. Verification summary

| Check | Result / status |
|---|---|
| Python syntax check | Passed |
| `Box.asm` assembly | Passed — 38 machine instructions |
| Symbol export for `Box.asm` | Passed — 5 labels and 3 variables exported |
| `SymbolTableTest.asm` | Passed — 2 labels and 1 variable exported |
| Official HDL simulator tests | Must be run in the student's Hardware Simulator |
| CPU Emulator box test | Must be run in the official CPU Emulator |
| Website production build | Run `npm run build` before deployment/submission |

The HDL and CPU Emulator assets are included, but their execution has not been independently confirmed in this generated copy. Capture fresh simulator screenshots before claiming those tests as passed.

## 9. Required software and tools

- Python 3.8+
- Java runtime (for official Nand2Tetris tools)
- Nand2Tetris Hardware Simulator and CPU Emulator
- Node.js 18+ and npm (for the website)
