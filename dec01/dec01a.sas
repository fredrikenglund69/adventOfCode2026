data in;

 length rad 8;

 filename _infile '/opt/sas/lagring/Lev4/it/adventOfCode/aoc2026/dec01a.txt';
 infile _infile delimiter='' end=last;

 input rad;

run;
 
proc sql noprint;
 create table occ as 
 select rad,count(rad) as no
 from in
 group by rad
 order by calculated no desc 
 ;
quit;

data out;
 set occ;
 retain prod;

 if _n_ = 1 then prod = rad;
 else prod = prod * rad;

 if _n_ <= 3;
run;

/* part 2 */
proc sort data=occ;
 by no;
run;

data out2;
 set occ;
 retain prod;

 if _n_ = 1 then prod = rad;
 else prod = prod * rad;

 if _n_ <= 3;
run;

/*
no comments :)
*/