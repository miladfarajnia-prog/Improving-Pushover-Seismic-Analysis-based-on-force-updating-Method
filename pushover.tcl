
#
#if {$analysisType == "pushover"} { 
#	puts "Running Pushover..."

     # assign lateral loads and create load pattern:  use ASCE 7-10 distribution
#--------------------mode shapes -------------------------------------------------------------------------------------------
  
 #    from node 13 to node 111   

 # first mode: 1,1.54,2.05,2.56,3.05,3.50,3.97,4.39,4.63 
 
 # 2nd mode:   1,1.42,1.62,1.58,1.27,0.7,-0.23,-1.33,-2.04
 
 # 3rd mode:   1,1.18,0.84,0.11,-0.76,-1.27,-1.04,0.09,1.13 
 	set dataDir Pushover-9-story-Output;   	# name of output folder
	file mkdir $dataDir;						# create output folder
      source recorder.tcl;


	set lat3 [expr $NodalMass1*1/1];	# force on each frame node in Floor 3
	set lat4 [expr $NodalMass2*1.54/1];	# force on each frame node in Floor 4
	set lat5 [expr $NodalMass2*2.05/1];	# force on each frame node in Floor 5
	set lat6 [expr $NodalMass2*2.56/1];	# force on each frame node in Floor 6
	set lat7 [expr $NodalMass2*3.05/1];	# force on each frame node in Floor 7
	set lat8 [expr $NodalMass2*3.50/1];	# force on each frame node in Floor 8
	set lat9 [expr $NodalMass2*3.97/1];	# force on each frame node in Floor 9
	set lat10 [expr $NodalMass2*4.39/1];	# force on each frame node in Floor 10
	set lat11 [expr $NodalMass3*4.63/1];	# force on each frame node in Floor 11

	pattern Plain 200 Linear {			
					load 13 $lat3 0.0 0.0;
					#load 22 $lat2 0.0 0.0;
					#load 32 $lat2 0.0 0.0;
					#load 42 $lat2 0.0 0.0;
					#load 52 $lat2 0.0 0.0;
					load 14 $lat4 0.0 0.0;
					#load 23 $lat3 0.0 0.0;
					#load 33 $lat3 0.0 0.0;
					#load 43 $lat3 0.0 0.0;
					#load 53 $lat3 0.0 0.0;
					load 15 $lat5 0.0 0.0;
					#load 24 $lat4 0.0 0.0;
					#load 34 $lat4 0.0 0.0;
					#load 44 $lat4 0.0 0.0;
					#load 54 $lat4 0.0 0.0;
					load 16 $lat6 0.0 0.0;
					load 17 $lat7 0.0 0.0;
					load 18 $lat8 0.0 0.0;
					load 19 $lat9 0.0 0.0;
					load 110 $lat10 0.0 0.0;
					load 111 $lat11 0.0 0.0;

	}
	
# display deformed shape:
	set ViewScale 3;
	DisplayModel2D DeformedShape $ViewScale ;	# display deformed shape, the scaling factor needs to be adjusted for each model

# displacement parameters
	set IDctrlNode 111;					# node where disp is read for disp control
	set IDctrlDOF 1;					# degree of freedom read for disp control (1 = x displacement)
	set Dmax $Dmax;		# maximum displacement of pushover: 10% roof drift
	set Dincr $Dincr;				# displacement increment

# analysis commands
	constraints Plain;					# how it handles boundary conditions
	numberer RCM;						# renumber dof's to minimize band-width (optimization)
	system $system;					# how to store and solve the system of equations in the analysis (large model: try UmfPack)
	test NormUnbalance $tolerance $iterations;		# tolerance, max iterations
	algorithm $algorithm;					# use Newton's solution algorithm: updates tangent stiffness at every iteration
	integrator DisplacementControl  $IDctrlNode   $IDctrlDOF $Dincr;	# use displacement-controlled analysis
	analysis Static;					# define type of analysis: static for pushover
	set Nsteps [expr int($Dmax/$Dincr)];# number of pushover analysis steps
	set ok [analyze $Nsteps];			# this will return zero if no convergence problems were encountered
	puts "Pushover complete";			# display this message in the command window
#} 	
	
##	video -file v1 -window w1 
 ##     recorder display w1
