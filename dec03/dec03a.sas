%macro nono;

/* find out size of grid */
data _null_;;
 length row $200 a 8.;
 infile _infile delimiter='' end=last;

 input row;
 if _n_ = 1 then do;
 	a = length(row);
	put a=;
	call symput('gridsize',put(a,best.));
 end;
run;
%mend;

%macro printgrid(grid=grid);
	 /* print grid */
	 do y = 1 to &gridsize.;
	 	do x = 1 to &gridsize.;
		  put &grid{x,y} @;
		end;
		put ' ';
	 end;
	 put ' ';
%mend;

%let gridsize = 141;
filename _infile '/opt/sas/lagring/Lev4/it/adventOfCode/aoc2026/dec03.txt';

/* read grid */
data grid;
 length row $200;
 array grid{&gridsize.,&gridsize.} $1 _temporary_;

 retain grid;

 infile _infile;

 input row;
 
 /* read grid into array */
 do i = 1 to &gridsize.;
	grid{i,_n_} = substr(row,i,1);
 end;

 if _n_ = &gridsize. then do;
 	%printgrid;
	/* loop grid */
	do curry = 1 to &gridsize. - 1;
		do currx = 1 to &gridsize. - 1;

			if grid{currx,curry} = '#' then do;
				do c = 1 to &gridsize. - currx;
					if grid(currx + c, curry) = '#' then do;
						/* if square fits in grid */
						if curry+c <= &gridsize. then do;
							if grid(currx, curry + c) = '#' and grid(currx + c, curry + c) = '#' then no_squares + 1;
						end;
					end;
				end;

				put currx= curry= no_squares=;
			end;
		end;
	end;


 end;
run;


/*

 datalines;
#.#.#
.....
#.#.#
.....
#.#.#
;

5:
#.#.#
.....
#.#.#
.....
#.#.#

2:
#...#..
.......
..#...#
.......
#...#..
.......
..#...#

*/