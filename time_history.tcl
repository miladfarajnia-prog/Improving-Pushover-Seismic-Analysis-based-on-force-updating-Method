

#------Time History/Dynamic Analysis-----------------------------------------------------------------------------------------------------------  

#
#if {$analysisType == "dynamic"} { 
#	puts "Running dynamic analysis..."
#
##------------define ground motion parameters-----------------------------------------------------------------------------------------------------------------


 						            # ground motion direction (1 = x)
 		set GMdirection  1 ;	                        # ground motion filename
            			     
            set dt $dt;					            # timestep of input GM file
 		set Scalefact $scalefactIDA;			            	# ground motion scaling factor
	 	set TotalNumberOfSteps $numberofdata;	                        # number of steps in ground motion
 		set dataDir $scalefactIDA;   	# name of output folder
            file mkdir $dataDir;  						# create output folder
            source recorder.tcl;

            set GMtime [expr $dt*$TotalNumberOfSteps + 00.0];	# total time of ground motion + 10 sec of free vibration
 	 	
            set patternID 1 ;

				                  # load pattern ID
#source LibAnalysisDynamicParameters.tcl;	# constraintsHandler,DOFnumberer,system-ofequations,convergenceTest,solutionAlgorithm,integrator

#recorder plot $dataDir/Drift-Roof.out Displ 700 300 400 400 -columns 1 2; # a window to plot the nodal displacements versus time

#	while 1
#-------------display deformed shape ----------------------------------------------------------------------------------------------------
		
		set ViewScale 100;	                             # amplify display of deformed shape
		DisplayModel2D DeformedShape $ViewScale;	     # display deformed shape, the scaling factor needs to be adjusted for each model


	
#-------------Rayleigh Damping ----------------------------------------------------------------------------------------------------------

#-------------calculate damping parameters

#while 1 {}
            set xDamp 0.05;					# damping ratio
            set MpropSwitch 1.0;
            set KcurrSwitch 0.0;
            set KcommSwitch 1.0;
            set KinitSwitch 0.0;
            set alphaM [expr $MpropSwitch*$xDamp*(2.*$w1*$w2)/($w1+$w2)];	# M-prop. damping; D = alphaM*M
            set betaKcurr [expr $KcurrSwitch*2.*$xDamp/($w1+$w2)];         		# current-K;      +beatKcurr*KCurrent
            set betaKcomm [expr $KcommSwitch*2.*$xDamp/($w1+$w2)];   		# last-committed K;   +betaKcomm*KlastCommitt
            set betaKinit [expr $KinitSwitch*2.*$xDamp/($w1+$w2)];         			# initial-K;     +beatKinit*Kini
#            puts "betaKcurr $betaKcurr alphaM $alphaM betaKinit $betaKinit betaKcomm $betaKcomm"
# define damping
            rayleigh $alphaM $betaKcurr $betaKinit $betaKcomm;				# RAYLEIGH damping
            
            set GMfatt [expr $Scalefact*$g];
            

		
		set accelSeries "Series -dt $dt -filePath Elcentro-180_PGA=0.313g-dt0-01-pnt4000.txt -factor $GMfatt";
	# create load pattern: apply acceleration to all fixed nodes with UniformExcitation
		# command: pattern UniformExcitation $patternID $GMdir -accel $timeSeriesID 
		
		pattern UniformExcitation $patternID  $GMdirection -accel $accelSeries;
	# define dynamic analysis parameters
		set dt_analysis $Dt_analysis;			# timestep of analysis
		wipeAnalysis;					# destroy all components of the Analysis object, i.e. any objects created with system, numberer, constraints, integrator, algorithm, and analysis commands
		constraints Plain;				# how it handles boundary conditions
		numberer RCM;					# renumber dof's to minimize band-width (optimization)
		system UmfPack;					# how to store and solve the system of equations in the analysis
		test NormDispIncr $tolerance 1000; # type of convergence criteria with tolerance, max iterations
		algorithm $algorithm;
#		algorithm Broyden;
#		algorithm NewtonLineSearch;
		integrator Newmark 0.5 0.25;	# uses Newmark's average acceleration method to compute the time history
		analysis Transient;				# type of analysis: transient or static
		set NumSteps [expr round(($GMtime + 0.0)/$dt_analysis)];	# number of steps in analysis

	# perform the dynamic analysis and display whether analysis was successful	
		set ok [analyze $NumSteps $dt_analysis];	# ok = 0 if analysis was completed
		if {$ok == 0} {
			puts "******* Dynamic analysis complete ******";
		} else {
             set currentTime [getTime];
             puts "Total time: $GMtime";
			puts "////// Dynamic analysis did not converge ///////";
		}		
		
	# output time at end of analysis	
		set currentTime [getTime];	# get current analysis time	(after dynamic analysis)
#		puts "+++  The analysis time is: $currentTime  +++++";
		wipe all;
#}
	
