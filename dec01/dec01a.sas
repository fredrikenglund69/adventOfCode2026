data in;

 length rad 8;

 filename _infile '/opt/sas/lagring/Lev4/it/adventOfCode/aoc2026/dec01a.txt';
 infile _infile delimiter='' end=last;

 input rad;

run;
 
/*

*/