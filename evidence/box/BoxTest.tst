// CPU Emulator automated test script for Box.hack
// Student: Adarsh Anand | Roll No: 2501730393 | K = 93
// Box: rows 93..112, columns 0..31 (2 words per row)

load Box.hack,
output-file BoxTest.out,
compare-to BoxTest.cmp,
output-list RAM[24576]%D2.5.2 RAM[19391]%D2.5.2 RAM[19360]%D2.5.2 RAM[19393]%D2.5.2 RAM[19394]%D2.5.2 RAM[19968]%D2.5.2 RAM[20001]%D2.5.2 RAM[19969]%D2.5.2 RAM[20003]%D2.5.2;

set RAM[24576] 0;
repeat 1600 { ticktock; }
output;

set RAM[24576] 75;
repeat 1600 { ticktock; }
output;

set RAM[24576] 0;
repeat 1600 { ticktock; }
output;

set RAM[24576] 89;
repeat 1600 { ticktock; }
output;
