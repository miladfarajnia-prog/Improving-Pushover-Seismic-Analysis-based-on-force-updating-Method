 


# define frame-geometry parameters for 20 story building



 	set NStories 20;						# number of stories without basement
 	set NtypeStories 19;					# number of type stories
  	set Nbasement 2;						# number of basement
 	set NBays 5;						# number of frame bays (excludes bay for P-delta column)
 	set WBay [expr 6.1];	                  	# bay width in meters 
	set HS2upto20 [expr 3.96];		            # story 2-20 height in meters 
	set HS1 [expr 5.49];		                  # story 1 height in meters 
	set Hbasement [expr 3.66];		            #basement height in meters 
	set HBuilding [expr $Hbasement*$Nbasement+$HS1+($HS2upto20)*$NtypeStories];	# height of building in meters
#puts "h=$HBuilding"
 # calculate locations of beam/column joints:
	set Pier1  0.0;		                  # leftmost column line
	set Pier2  [expr $Pier1 + $WBay];
      set Pier3  [expr $Pier2 + $WBay];
      set Pier4  [expr $Pier3 + $WBay];
      set Pier5  [expr $Pier4 + $WBay];
	set Pier6  [expr $Pier5 + $WBay];	
	set Pier7  [expr $Pier6 + $WBay];	      # P-delta column line	
#puts "x=$Pier7"
	set Floor1   0.0;		                  # basement floor
	set Floor2  [expr $Floor1  + $Hbasement];
	set Floor3  [expr $Floor2  + $Hbasement];
	set Floor4  [expr $Floor3  + $HS1];
	set Floor5  [expr $Floor4  + $HS2upto20];
	set Floor6  [expr $Floor5  + $HS2upto20];
	set Floor7  [expr $Floor6  + $HS2upto20];
	set Floor8  [expr $Floor7  + $HS2upto20];
	set Floor9  [expr $Floor8  + $HS2upto20];
	set Floor10 [expr $Floor9  + $HS2upto20];
	set Floor11 [expr $Floor10 + $HS2upto20];
	set Floor12 [expr $Floor11 + $HS2upto20];
	set Floor13 [expr $Floor12 + $HS2upto20];
	set Floor14 [expr $Floor13 + $HS2upto20];
	set Floor15 [expr $Floor14 + $HS2upto20];
	set Floor16 [expr $Floor15 + $HS2upto20];
	set Floor17 [expr $Floor16 + $HS2upto20];
	set Floor18 [expr $Floor17 + $HS2upto20];
	set Floor19 [expr $Floor18 + $HS2upto20];
	set Floor20 [expr $Floor19 + $HS2upto20];
	set Floor21 [expr $Floor20 + $HS2upto20];
	set Floor22 [expr $Floor21 + $HS2upto20];
	set Floor23 [expr $Floor22 + $HS2upto20];

#puts "h2=$Floor23";

