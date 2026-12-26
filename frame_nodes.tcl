

# set nodal masses
  	set NodalMass1 [expr 28743.733];	# whole mass at one node on Floor 4
  	set NodalMass2 [expr 28096.390];	# whole mass at one node on Floor 5 upto 22  
  	set NodalMass3 [expr 29807.765];	# whole mass at one node on Floor 23(roof)
  	set Negligible 1e-9;	           # a very smnumber to avoid problems with zero



      # define nodes and assign masses to beam-column intersections of frame
	# command:  node nodeID xcoord ycoord -mass mass_dof1 mass_dof2 mass_dof3
	# nodeID convention:  "xy" where x = Pier # and y = Floor # 


#----------floor1---------------------------------------------------------------------------------------------------------------------------


	node 11 $Pier1 $Floor1;
	node 21 $Pier2 $Floor1;
	node 31 $Pier3 $Floor1;
	node 41 $Pier4 $Floor1;
	node 51 $Pier5 $Floor1;
	node 61 $Pier6 $Floor1;
	node 71 $Pier7 $Floor1;


#----------floor2---------------------------------------------------------------------------------------------------------------------------


	node 12 $Pier1 $Floor2; 	
      node 22 $Pier2 $Floor2;
	node 32 $Pier3 $Floor2;
	node 42 $Pier4 $Floor2;
	node 52 $Pier5 $Floor2;
	node 62 $Pier6 $Floor2;
	node 72 $Pier7 $Floor2;


#----------floor3---------------------------------------------------------------------------------------------------------------------------


	node 13 $Pier1 $Floor3; 
 	node 23 $Pier2 $Floor3;
	node 33 $Pier3 $Floor3;
	node 43 $Pier4 $Floor3;
	node 53 $Pier5 $Floor3;
	node 63 $Pier6 $Floor3;
	node 73 $Pier7 $Floor3;


#----------floor4---------------------------------------------------------------------------------------------------------------------------


	node 14 $Pier1 $Floor4 -mass $NodalMass1 $Negligible $Negligible;
	node 24 $Pier2 $Floor4;
	node 34 $Pier3 $Floor4;
	node 44 $Pier4 $Floor4;
	node 54 $Pier5 $Floor4;
	node 64 $Pier6 $Floor4;
	node 74 $Pier7 $Floor4;


#----------floor5----------------------------------------------------------------------------------------------------------------------------


	node 15 $Pier1 $Floor5 -mass $NodalMass2 $Negligible $Negligible;
	node 25 $Pier2 $Floor5;
	node 35 $Pier3 $Floor5;
	node 45 $Pier4 $Floor5;
	node 55 $Pier5 $Floor5;
	node 65 $Pier6 $Floor5;
	node 75 $Pier7 $Floor5;


#----------floor6----------------------------------------------------------------------------------------------------------------------------


	node 16 $Pier1 $Floor6 -mass $NodalMass2 $Negligible $Negligible;
	node 26 $Pier2 $Floor6;
	node 36 $Pier3 $Floor6;
	node 46 $Pier4 $Floor6;
	node 56 $Pier5 $Floor6;
	node 66 $Pier6 $Floor6;
	node 76 $Pier7 $Floor6;


#----------floor7----------------------------------------------------------------------------------------------------------------------------


	node 17 $Pier1 $Floor7 -mass $NodalMass2 $Negligible $Negligible;
	node 27 $Pier2 $Floor7;
	node 37 $Pier3 $Floor7;
	node 47 $Pier4 $Floor7;
	node 57 $Pier5 $Floor7;
	node 67 $Pier6 $Floor7;
	node 77 $Pier7 $Floor7;


#----------floor8----------------------------------------------------------------------------------------------------------------------------


	node 18 $Pier1 $Floor8 -mass $NodalMass2 $Negligible $Negligible;
	node 28 $Pier2 $Floor8;
	node 38 $Pier3 $Floor8;
	node 48 $Pier4 $Floor8;
	node 58 $Pier5 $Floor8;
	node 68 $Pier6 $Floor8;
	node 78 $Pier7 $Floor8;


#----------floor9----------------------------------------------------------------------------------------------------------------------------


	node 19 $Pier1 $Floor9 -mass $NodalMass2 $Negligible $Negligible;
	node 29 $Pier2 $Floor9;
	node 39 $Pier3 $Floor9;
	node 49 $Pier4 $Floor9;
	node 59 $Pier5 $Floor9;
	node 69 $Pier6 $Floor9;
	node 79 $Pier7 $Floor9;

#----------floor10---------------------------------------------------------------------------------------------------------------------------

#for mor than 2 number,the 0 comes at the end of the number

	node 1100 $Pier1 $Floor10 -mass $NodalMass2 $Negligible $Negligible;
	node 2100 $Pier2 $Floor10;
	node 3100 $Pier3 $Floor10;
	node 4100 $Pier4 $Floor10;
	node 5100 $Pier5 $Floor10;
	node 6100 $Pier6 $Floor10;
	node 7100 $Pier7 $Floor10;


#----------floor11---------------------------------------------------------------------------------------------------------------------------


	node 1110 $Pier1 $Floor11 -mass $NodalMass2 $Negligible $Negligible;
	node 2110 $Pier2 $Floor11;
	node 3110 $Pier3 $Floor11;
	node 4110 $Pier4 $Floor11;
	node 5110 $Pier5 $Floor11;
	node 6110 $Pier6 $Floor11;
	node 7110 $Pier7 $Floor11;


#----------floor12---------------------------------------------------------------------------------------------------------------------------


	node 1120 $Pier1 $Floor12 -mass $NodalMass2 $Negligible $Negligible;
	node 2120 $Pier2 $Floor12;
	node 3120 $Pier3 $Floor12;
	node 4120 $Pier4 $Floor12;
	node 5120 $Pier5 $Floor12;
	node 6120 $Pier6 $Floor12;
	node 7120 $Pier7 $Floor12;


#----------floor13---------------------------------------------------------------------------------------------------------------------------


	node 1130 $Pier1 $Floor13 -mass $NodalMass2 $Negligible $Negligible;
	node 2130 $Pier2 $Floor13;
	node 3130 $Pier3 $Floor13;
	node 4130 $Pier4 $Floor13;
	node 5130 $Pier5 $Floor13;
	node 6130 $Pier6 $Floor13;
	node 7130 $Pier7 $Floor13;


#----------floor14---------------------------------------------------------------------------------------------------------------------------


	node 1140 $Pier1 $Floor14 -mass $NodalMass2 $Negligible $Negligible;
	node 2140 $Pier2 $Floor14;
	node 3140 $Pier3 $Floor14;
	node 4140 $Pier4 $Floor14;
	node 5140 $Pier5 $Floor14;
	node 6140 $Pier6 $Floor14;
	node 7140 $Pier7 $Floor14;


#----------floor15---------------------------------------------------------------------------------------------------------------------------


	node 1150 $Pier1 $Floor15 -mass $NodalMass2 $Negligible $Negligible;
	node 2150 $Pier2 $Floor15;
	node 3150 $Pier3 $Floor15;
	node 4150 $Pier4 $Floor15;
	node 5150 $Pier5 $Floor15;
	node 6150 $Pier6 $Floor15;
	node 7150 $Pier7 $Floor15;


#----------floor16---------------------------------------------------------------------------------------------------------------------------


	node 1160 $Pier1 $Floor16 -mass $NodalMass2 $Negligible $Negligible;
	node 2160 $Pier2 $Floor16;
	node 3160 $Pier3 $Floor16;
	node 4160 $Pier4 $Floor16;
	node 5160 $Pier5 $Floor16;
	node 6160 $Pier6 $Floor16;
	node 7160 $Pier7 $Floor16;


#----------floor17---------------------------------------------------------------------------------------------------------------------------


	node 1170 $Pier1 $Floor17 -mass $NodalMass2 $Negligible $Negligible;
	node 2170 $Pier2 $Floor17;
	node 3170 $Pier3 $Floor17;
	node 4170 $Pier4 $Floor17;
	node 5170 $Pier5 $Floor17;
	node 6170 $Pier6 $Floor17;
	node 7170 $Pier7 $Floor17;


#----------floor18---------------------------------------------------------------------------------------------------------------------------


	node 1180 $Pier1 $Floor18 -mass $NodalMass2 $Negligible $Negligible;
	node 2180 $Pier2 $Floor18;
	node 3180 $Pier3 $Floor18;
	node 4180 $Pier4 $Floor18;
	node 5180 $Pier5 $Floor18;
	node 6180 $Pier6 $Floor18;
	node 7180 $Pier7 $Floor18;


#----------floor19---------------------------------------------------------------------------------------------------------------------------


	node 1190 $Pier1 $Floor19 -mass $NodalMass2 $Negligible $Negligible;
	node 2190 $Pier2 $Floor19;
	node 3190 $Pier3 $Floor19;
	node 4190 $Pier4 $Floor19;
	node 5190 $Pier5 $Floor19;
	node 6190 $Pier6 $Floor19;
	node 7190 $Pier7 $Floor19;


#----------floor20---------------------------------------------------------------------------------------------------------------------------


	node 1200 $Pier1 $Floor20 -mass $NodalMass2 $Negligible $Negligible;
	node 2200 $Pier2 $Floor20;
	node 3200 $Pier3 $Floor20;
	node 4200 $Pier4 $Floor20;
	node 5200 $Pier5 $Floor20;
	node 6200 $Pier6 $Floor20;
	node 7200 $Pier7 $Floor20;


#----------floor21---------------------------------------------------------------------------------------------------------------------------


	node 1210 $Pier1 $Floor21 -mass $NodalMass2 $Negligible $Negligible;
	node 2210 $Pier2 $Floor21;
	node 3210 $Pier3 $Floor21;
	node 4210 $Pier4 $Floor21;
	node 5210 $Pier5 $Floor21;
	node 6210 $Pier6 $Floor21;
	node 7210 $Pier7 $Floor21;


#----------floor22---------------------------------------------------------------------------------------------------------------------------


	node 1220 $Pier1 $Floor22 -mass $NodalMass2 $Negligible $Negligible;
	node 2220 $Pier2 $Floor22;
	node 3220 $Pier3 $Floor22;
	node 4220 $Pier4 $Floor22;
	node 5220 $Pier5 $Floor22;
	node 6220 $Pier6 $Floor22;
	node 7220 $Pier7 $Floor22;


#----------floor23---------------------------------------------------------------------------------------------------------------------------


	node 1230 $Pier1 $Floor23 -mass $NodalMass3 $Negligible $Negligible;
	node 2230 $Pier2 $Floor23;
	node 3230 $Pier3 $Floor23;
	node 4230 $Pier4 $Floor23;
	node 5230 $Pier5 $Floor23;
	node 6230 $Pier6 $Floor23;
	node 7230 $Pier7 $Floor23;















