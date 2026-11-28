# Assembler Verification Notes — Adarsh Anand

Student: Adarsh Anand  
Roll Number: 2501730393  
K = 93; K mod 3 = 0.

The required personal feature is exporting all user-defined labels and allocated variables with their addresses to `symbols.txt`.

Run the capstone assembler:

```bash
python assembler.py Box.asm
```

Expected result: successful generation of `Box.hack` and `symbols.txt`. The box program contains five labels and allocates three variables.

Run the focused feature fixture:

```bash
python assembler.py test_programs/SymbolTableTest.asm
```

Expected result: two labels and one allocated variable are listed in `test_programs/symbols.txt`.
