
#Time History

source 20.TCL
set dataDir Timehistory-3-story-Output;   	# name of output folder 
file mkdir $dataDir;						# create output folder
source recorder.tcl;


	


set ViewScale 100;	                             # amplify display of deformed shape
DisplayModel2D DeformedShape $ViewScale;	     # display deformed shape, the scaling factor needs to be adjusted for each model
set patternID 3 ;
set GMdirection 1 ;
set dt 0.01 ;	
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
            
            







set accelSeries "Series -dt $dt -filePath Elcentro-180_PGA=0.313g-dt0-01-pnt4000.txt -factor $g";
	# create load pattern: apply acceleration to all fixed nodes with UniformExcitation
		# command: pattern UniformExcitation $patternID $GMdir -accel $timeSeriesID 
		
		pattern UniformExcitation $patternID  $GMdirection -accel $accelSeries;


wipeAnalysis
constraints Transformation ;                                                                     
system SparseGeneral ;   
numberer RCM ;                                                     
test EnergyIncr 1e-4 25 0 ;
algorithm ModifiedNewton ;	                                                         	
integrator Newmark 0.5 0.25 ; 
analysis Transient  ;                                              
analyze 4000 0.01 ; 

puts "End of Time History Analysis" ;





