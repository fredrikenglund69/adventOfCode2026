data in;
 length prog prog_tmp $1000 
		prog_val $1 
		prog_pos seq_pos no_seq no_step next_pos 8;

 input prog_tmp;
 no_v = countc(prog_tmp, "v", "i"); 
 no_b = countc(prog_tmp, "b", "i"); 
 no_g = countc(prog_tmp, "g", "i"); 
 no_y = countc(prog_tmp, "y", "i"); 
 no_o = countc(prog_tmp, "o", "i"); 
 no_r = countc(prog_tmp, "r", "i"); 

 do i = 1 to no_r;
 	prog = cats(prog,'r');
 end;
 do i = 1 to no_v;
 	prog = cats(prog,'v');
 end;
 do i = 1 to no_b;
 	prog = cats(prog,'b');
 end;
 do i = 1 to no_g;
 	prog = cats(prog,'g');
 end;
 do i = 1 to no_y;
 	prog = cats(prog,'y');
 end;
 do i = 1 to no_o;
 	prog = cats(prog,'o');
 end;


 seq = 'roygbv';
 seq_pos = 1;
 prog_pos = 1;
 no_seq=0;

 do prog_pos = 1 to length(prog);
	prog_val = substr(prog,prog_pos,1);
 	next_pos = indexc(seq,prog_val);

	no_step = next_pos - seq_pos;
	seq_pos = seq_pos + no_step;
	if no_step <= 0 then no_seq + 1;

	output;
 end;

 total_steps = no_seq * 6 + seq_pos - 1;
 put total_steps=;

 datalines;
 roggyrgyoyvyyrvyrgovrrvrgorgvrrygroyyorvgryggvrygoryoyygovrorvrvgrorgygyrvryoroorryryrgrrorvrrgrgrrvrrvgvggryoyoyvyrvrrroyrrgvorvyrrvgyggroggrrrrgyrgvgvvgvrrvrgryoogrvrrryvvgyrryorrvygrrrrrrryrorrgvoyoyyygvrrrgoyyrrrgygvoogyrvrrrygrgrooovogrryrggrvvrygygvrgrggggryrrrorygvyyrrgrrrgvyyoryvorvrgryrrrryyvrorrggryyyvrrrgovyvoogvgyorroyrvyyyvgyygorryoygrogrrrvgrvgvygovyygrvrrrrvgyyvgooryrrrryyroyorrrooogyyrrgogyvgygvoogrrvoygvvyrgvoororrvgroooovgoogrroggvvroryyyoyoyvyvvyrrvyggvoygyygoygvryyyvgyvrrgyggrryovryvyrrrrrorvrgrggvgyygogyrovrvogrvorgryrrvvgvgrvygrgyrrrvroyvovoggrgvrvrrgryrryrrggggrgvrgvyyogoygrrrygoryrvyrrryorrrrovgvrrryrorvgyygrvvggyvvygyvyyyggrvryyoorrrgvryrrvgrgvgyoryoryrogvrvyorgoggryoryrryyvrggrygvygooryggogyyggygggrrrrrvyrrgrgorgyvoryrrgrorooogrgvyrgyorvvgyoogrorrryrovogoovoogyggrgvgyygvrrvgrooygrggoovvyvrrgorrgorgryrygrrgvryrvrvrrvvrgvyrrorrorvgroorgryrrrrgvgygrrgoyggooryyrgggyoorovrygrrovgrygyoyo
 ;

run;

/*
5514 - too low

 obbvb
roygbv
vbgyor
vvvvvv
 roggyrgyoyvyyrvyrgovrrvrgorgvrrygroyyorvgryggvrygoryoyygovrorvrvgrorgygyrvryoroorryryrgrrorvrrgrgrrvrrvgvggryoyoyvyrvrrroyrrgvorvyrrvgyggroggrrrrgyrgvgvvgvrrvrgryoogrvrrryvvgyrryorrvygrrrrrrryrorrgvoyoyyygvrrrgoyyrrrgygvoogyrvrrrygrgrooovogrryrggrvvrygygvrgrggggryrrrorygvyyrrgrrrgvyyoryvorvrgryrrrryyvrorrggryyyvrrrgovyvoogvgyorroyrvyyyvgyygorryoygrogrrrvgrvgvygovyygrvrrrrvgyyvgooryrrrryyroyorrrooogyyrrgogyvgygvoogrrvoygvvyrgvoororrvgroooovgoogrroggvvroryyyoyoyvyvvyrrvyggvoygyygoygvryyyvgyvrrgyggrryovryvyrrrrrorvrgrggvgyygogyrovrvogrvorgryrrvvgvgrvygrgyrrrvroyvovoggrgvrvrrgryrryrrggggrgvrgvyyogoygrrrygoryrvyrrryorrrrovgvrrryrorvgyygrvvggyvvygyvyyyggrvryyoorrrgvryrrvgrgvgyoryoryrogvrvyorgoggryoryrryyvrggrygvygooryggogyyggygggrrrrrvyrrgrgorgyvoryrrgrorooogrgvyrgyorvvgyoogrorrryrovogoovoogyggrgvgyygvrrvgrooygrggoovvyvrrgorrgorgryrygrrgvryrvrvrrvvrgvyrrorrorvgroorgryrrrrgvgygrrgoyggooryyrgggyoorovrygrrovgrygyoyo
*/