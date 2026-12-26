






      # apply gravity loads

	#command: pattern PatternType $PatternID TimeSeriesType

	pattern Plain 101 Constant {


#----------------load on frame columns -------------------------------------------------------------------------------------------------		


		# point loads on frame column nodes

 
#
            set p16_f2to22    -13395.60;        #the gravity load on pier1 and 6 on floor 2 to 22
            set p34_f2to22    -26798.40;        #the gravity load on pier 2 to 5 on floor 2 to 22
            set p16_f23       -12093.25;        #the gravity load on pier1 and 6 on floor 11
            set p34_f23       -24186.50;        #the gravity load on pier 2 to 5 on floor 11

            set floor2to22weight   [expr $p16_f2to22*2+$p34_f2to22*2];             #all weight of floor 2 to 22-kg
            set floor23weight      [expr $p16_f23*2+$p34_f23*2];                       #all weight of floor 23-kg

#		set P_F2 [expr 0.5*(-1.0*$Floor2Weight-$P_PD2)];	# load on each frame node in Floor 2
#		set P_F3 [expr 0.5*(-1.0*$Floor3Weight-$P_PD3)];	# load on each frame node in Floor 3



#-----------------Floor 2 loads---------------------------------------------------------------------------------------------------------


		load 12 0.0 $p16_f2to22   0.0;
		load 22 0.0 0.0           0.0;	
		load 32 0.0 $p34_f2to22 0.0;	
		load 42 0.0 $p34_f2to22 0.0;	
		load 52 0.0 0.0           0.0;	
		load 62 0.0 $p16_f2to22   0.0;	


#-----------------Floor 3 loads---------------------------------------------------------------------------------------------------------


		load 13 0.0 $p16_f2to22   0.0;
		load 23 0.0 0.0           0.0;	
		load 33 0.0 $p34_f2to22 0.0;	
		load 43 0.0 $p34_f2to22 0.0;	
		load 53 0.0 0.0           0.0;
		load 63 0.0 $p16_f2to22   0.0;	


#-----------------Floor 4 loads---------------------------------------------------------------------------------------------------------
	

            load 14 0.0 $p16_f2to22   0.0;
		load 24 0.0 0.0           0.0;	
		load 34 0.0 $p34_f2to22 0.0;	
		load 44 0.0 $p34_f2to22 0.0;	
		load 54 0.0 0.0           0.0;
		load 64 0.0 $p16_f2to22   0.0;	


#-----------------Floor 5 loads---------------------------------------------------------------------------------------------------------
	

            load 15 0.0 $p16_f2to22   0.0;
		load 25 0.0 0.0           0.0;	
		load 35 0.0 $p34_f2to22 0.0;	
		load 45 0.0 $p34_f2to22 0.0;	
		load 55 0.0 0.0           0.0;
		load 65 0.0 $p16_f2to22   0.0;

	
#-----------------Floor 6 loads---------------------------------------------------------------------------------------------------------
	

            load 16 0.0 $p16_f2to22   0.0;
		load 26 0.0 0.0           0.0;	
		load 36 0.0 $p34_f2to22 0.0;	
		load 46 0.0 $p34_f2to22 0.0;	
		load 56 0.0 0.0           0.0;
		load 66 0.0 $p16_f2to22   0.0;


#-----------------Floor 7 loads---------------------------------------------------------------------------------------------------------
	

            load 17 0.0 $p16_f2to22   0.0;
		load 27 0.0 0.0           0.0;	
		load 37 0.0 $p34_f2to22 0.0;	
		load 47 0.0 $p34_f2to22 0.0;	
		load 57 0.0 0.0           0.0;
		load 67 0.0 $p16_f2to22   0.0;


#-----------------Floor 8 loads---------------------------------------------------------------------------------------------------------
	

            load 18 0.0 $p16_f2to22   0.0;
		load 28 0.0 0.0           0.0;	
		load 38 0.0 $p34_f2to22 0.0;	
		load 48 0.0 $p34_f2to22 0.0;	
		load 58 0.0 0.0           0.0;
		load 68 0.0 $p16_f2to22   0.0;


#-----------------Floor 9 loads---------------------------------------------------------------------------------------------------------
	

            load 19 0.0 $p16_f2to22   0.0;
		load 29 0.0 0.0           0.0;	
		load 39 0.0 $p34_f2to22 0.0;	
		load 49 0.0 $p34_f2to22 0.0;	
		load 59 0.0 0.0           0.0;
		load 69 0.0 $p16_f2to22   0.0;


#-----------------Floor 10 loads---------------------------------------------------------------------------------------------------------
	

            load 1100 0.0 $p16_f2to22   0.0;
		load 2100 0.0 0.0           0.0;	
		load 3100 0.0 $p34_f2to22 0.0;	
		load 4100 0.0 $p34_f2to22 0.0;	
		load 5100 0.0 0.0           0.0;
		load 6100 0.0 $p16_f2to22   0.0;


#-----------------Floor 11 loads---------------------------------------------------------------------------------------------------------
	

            load 1110 0.0 $p16_f2to22   0.0;
		load 2110 0.0 0.0           0.0;	
		load 3110 0.0 $p34_f2to22 0.0;	
		load 4110 0.0 $p34_f2to22 0.0;	
		load 5110 0.0 0.0           0.0;
		load 6110 0.0 $p16_f2to22   0.0;


#-----------------Floor 12 loads---------------------------------------------------------------------------------------------------------
	

		load 1120 0.0 $p16_f2to22 0.0;	
		load 2120 0.0 0.0           0.0;	
		load 3120 0.0 $p34_f2to22 0.0;	
		load 4120 0.0 $p34_f2to22 0.0;	
		load 5120 0.0 0.0           0.0;
		load 6120 0.0 $p16_f2to22   0.0;


#-----------------Floor 13 loads---------------------------------------------------------------------------------------------------------
	

            load 1130 0.0 $p16_f2to22   0.0;
		load 2130 0.0 0.0           0.0;	
		load 3130 0.0 $p34_f2to22 0.0;	
		load 4130 0.0 $p34_f2to22 0.0;	
		load 5130 0.0 0.0           0.0;
		load 6130 0.0 $p16_f2to22   0.0;


#-----------------Floor 14 loads---------------------------------------------------------------------------------------------------------
	

            load 1140 0.0 $p16_f2to22   0.0;
		load 2140 0.0 0.0           0.0;	
		load 3140 0.0 $p34_f2to22 0.0;	
		load 4140 0.0 $p34_f2to22 0.0;	
		load 5140 0.0 0.0           0.0;
		load 6140 0.0 $p16_f2to22   0.0;


#-----------------Floor 15 loads---------------------------------------------------------------------------------------------------------
	

            load 1150 0.0 $p16_f2to22   0.0;
		load 2150 0.0 0.0           0.0;	
		load 3150 0.0 $p34_f2to22 0.0;	
		load 4150 0.0 $p34_f2to22 0.0;	
		load 5150 0.0 0.0           0.0;
		load 6150 0.0 $p16_f2to22   0.0;


#-----------------Floor 16 loads---------------------------------------------------------------------------------------------------------
	

            load 1160 0.0 $p16_f2to22   0.0;
		load 2160 0.0 0.0           0.0;	
		load 3160 0.0 $p34_f2to22 0.0;	
		load 4160 0.0 $p34_f2to22 0.0;	
		load 5160 0.0 0.0           0.0;
		load 6160 0.0 $p16_f2to22   0.0;


#-----------------Floor 17 loads---------------------------------------------------------------------------------------------------------
	

            load 1170 0.0 $p16_f2to22   0.0;
		load 2170 0.0 0.0           0.0;	
		load 3170 0.0 $p34_f2to22 0.0;	
		load 4170 0.0 $p34_f2to22 0.0;	
		load 5170 0.0 0.0           0.0;
		load 6170 0.0 $p16_f2to22   0.0;


#-----------------Floor 18 loads---------------------------------------------------------------------------------------------------------
	

            load 1180 0.0 $p16_f2to22   0.0;
		load 2180 0.0 0.0           0.0;	
		load 3180 0.0 $p34_f2to22 0.0;	
		load 4180 0.0 $p34_f2to22 0.0;	
		load 5180 0.0 0.0           0.0;
		load 6180 0.0 $p16_f2to22   0.0;


#-----------------Floor 19 loads---------------------------------------------------------------------------------------------------------
	

            load 1190 0.0 $p16_f2to22   0.0;
		load 2190 0.0 0.0           0.0;	
		load 3190 0.0 $p34_f2to22 0.0;	
		load 4190 0.0 $p34_f2to22 0.0;	
		load 5190 0.0 0.0           0.0;
		load 6190 0.0 $p16_f2to22   0.0;


#-----------------Floor 20 loads---------------------------------------------------------------------------------------------------------
	

            load 1200 0.0 $p16_f2to22   0.0;
		load 2200 0.0 0.0           0.0;	
		load 3200 0.0 $p34_f2to22 0.0;	
		load 4200 0.0 $p34_f2to22 0.0;	
		load 5200 0.0 0.0           0.0;
		load 6200 0.0 $p16_f2to22   0.0;


#-----------------Floor 21 loads---------------------------------------------------------------------------------------------------------
	

            load 1210 0.0 $p16_f2to22   0.0;
		load 2210 0.0 0.0           0.0;	
		load 3210 0.0 $p34_f2to22 0.0;	
		load 4210 0.0 $p34_f2to22 0.0;	
		load 5210 0.0 0.0           0.0;
		load 6210 0.0 $p16_f2to22   0.0;


#-----------------Floor 22 loads---------------------------------------------------------------------------------------------------------
	

            load 1220 0.0 $p16_f2to22   0.0;
		load 2220 0.0 0.0           0.0;	
		load 3220 0.0 $p34_f2to22 0.0;	
		load 4220 0.0 $p34_f2to22 0.0;	
		load 5220 0.0 0.0           0.0;
		load 6220 0.0 $p16_f2to22   0.0;


#-----------------Floor 23 loads---------------------------------------------------------------------------------------------------------
	

            load 1230 0.0 $p16_f23   0.0;
		load 2230 0.0 0.0        0.0;	
		load 3230 0.0 $p34_f23 0.0;	
		load 4230 0.0 $p34_f23 0.0;	
		load 5230 0.0 0.0        0.0;
		load 6230 0.0 $p16_f23   0.0;


#----------------load on leaning column ------------------------------------------------------------------------------------------------		
		
   
            # point loads on leaning column nodes
		# command: load node Fx Fy Mz

		set P_PD2 [expr 0*$floor2to22weight]; 	# Floor 2 to 22 - load on p-delta column joint
 		set P_PD23 [expr 0*$floor23weight];  	# Floor 23- load on p-delta column joint
 


		load 72  0.0 $P_PD2 0.0;		# Floor 2
		load 73  0.0 $P_PD2 0.0;		# Floor 3
		load 74  0.0 $P_PD2 0.0;		# Floor 4
		load 75  0.0 $P_PD2 0.0;		# Floor 5
		load 76  0.0 $P_PD2 0.0;		# Floor 6
		load 77  0.0 $P_PD2 0.0;		# Floor 7
		load 78  0.0 $P_PD2 0.0;		# Floor 8
		load 79  0.0 $P_PD2 0.0;		# Floor 9
		load 7100 0.0 $P_PD2 0.0; 		# Floor 10
		load 7110 0.0 $P_PD2 0.0; 		# Floor 11
		load 7120 0.0 $P_PD2 0.0; 		# Floor 12
		load 7130 0.0 $P_PD2 0.0; 		# Floor 13
		load 7140 0.0 $P_PD2 0.0; 		# Floor 14
		load 7150 0.0 $P_PD2 0.0; 		# Floor 15
		load 7160 0.0 $P_PD2 0.0; 		# Floor 16
		load 7170 0.0 $P_PD2 0.0; 		# Floor 17
		load 7180 0.0 $P_PD2 0.0; 		# Floor 18
		load 7190 0.0 $P_PD2 0.0; 		# Floor 19
		load 7200 0.0 $P_PD2 0.0; 		# Floor 20
		load 7210 0.0 $P_PD2 0.0; 		# Floor 21
		load 7220 0.0 $P_PD2 0.0; 		# Floor 22
		load 7230 0.0 $P_PD23 0.0; 		# Floor 23


 
   }

# Gravity-analysis: load-controlled static analysis
	set Tol 1.0e-2;							# convergence tolerance for test
	constraints Plain;						# how it handles boundary conditions
	numberer RCM;							# renumber dof's to minimize band-width (optimization)
	system BandGeneral;						# how to store and solve the system of equations in the analysis (large model: try UmfPack)
	test NormDispIncr $Tol 6;				# determine if convergence has been achieved at the end of an iteration step
	algorithm Newton;						# use Newton's solution algorithm: updates tangent stiffness at every iteration
	set NstepGravity 10;					# apply gravity in 10 steps
	set DGravity [expr 1.0/$NstepGravity];	# load increment
	integrator LoadControl $DGravity;		# determine the next time step for an analysis
	analysis Static;						# define type of analysis static or transient
	analyze $NstepGravity;					# apply gravity

	# maintain constant gravity loads and reset time to zero
	loadConst -time 0.0
	puts "Model Built"
