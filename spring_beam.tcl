      






      # define beam springs
	# Spring ID: "4xya", where 4 = beam spring, x = Bay #, y = Floor #, a = location in bay
	# "a" convention: 1 = left end, 2 = right end
	# redefine the rotations since they are not the same


#----------------general parameter for all sections-----------------------------------------------------------------------------------------	

      set sf 1.0; 


      set McMy 1.11;			# ratio of capping moment to yield moment, Mc / My
  	set LS 1000.0;			# basic strength deterioration (a very large # = no cyclic deterioration)
  	set LK 1000.0;			# unloading stiffness deterioration (a very large # = no cyclic deterioration)
  	set LA 1000.0;			# accelerated reloading stiffness deterioration (a very large # = no cyclic deterioration)
  	set LD 1000.0;			# post-capping strength deterioration (a very large # = no deterioration)
  	set cS 1.0;				# exponent for basic strength deterioration (c = 1.0 for no deterioration)
  	set cK 1.0;				# exponent for unloading stiffness deterioration (c = 1.0 for no deterioration)
  	set cA 1.0;				# exponent for accelerated reloading stiffness deterioration (c = 1.0 for no deterioration)
  	set cD 1.0;				# exponent for post-capping strength deterioration (c = 1.0 for no deterioration)
 	set ResP 0.4;			# residual strength ratio for pos loading
   	set ResN 0.4;			# residual strength ratio for neg loading
  	set th_uP 0.4;			# ultimate rot capacity for pos loading
 	set th_uN 0.4;			# ultimate rot capacity for neg loading
 	set DP 1.0;				# rate of cyclic deterioration for pos loading
 	set DN 1.0;				# rate of cyclic deterioration for neg loading
  

#----------------other parameter for one section-------------------------------------------------------------------------------------------	


#------------------floor 2-3-4 ----------------------------------------------------------------------------------------------------------------


      set th_pP_f234 [expr 0.020*$sf];	 	# plastic rot capacity for pos loading beam of floor 2,3,4
    	set th_pN_f234 [expr 0.020*$sf];	   	# plastic rot capacity for pos loading beam of floor 2,3,4
     	set th_pcP_f234 0.145;	             	# post-capping rot capacity for pos loading beam of floor 2,3,4
   	set th_pcN_f234 0.145;		            # post-capping rot capacity for neg loading beam of floor 2,3,4

 
  	set a_beamf234 [expr ($n+1.0)*($Mybeam_f234*($McMy-1.0)) / ($Ks_beam_f234*$th_pP_f234)];	 
  	set b234 [expr ($a_beamf234)/(1.0+$n*(1.0-$a_beamf234))];

	

#------------------floor 2----------------------------------------------------------------------------------------------------------------


	rotSpring2DModIKModel 4121 12 122 $Ks_beam_f234 $b234 $b234 $Mybeam_f234 [expr -$Mybeam_f234] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f234 $th_pN_f234 $th_pcP_f234 $th_pcN_f234 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4122 22 223 $Ks_beam_f234 $b234 $b234 $Mybeam_f234 [expr -$Mybeam_f234] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f234 $th_pN_f234 $th_pcP_f234 $th_pcN_f234 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4221 22 222 $Ks_beam_f234 $b234 $b234 $Mybeam_f234 [expr -$Mybeam_f234] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f234 $th_pN_f234 $th_pcP_f234 $th_pcN_f234 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4222 32 323 $Ks_beam_f234 $b234 $b234 $Mybeam_f234 [expr -$Mybeam_f234] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f234 $th_pN_f234 $th_pcP_f234 $th_pcN_f234 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4321 32 322 $Ks_beam_f234 $b234 $b234 $Mybeam_f234 [expr -$Mybeam_f234] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f234 $th_pN_f234 $th_pcP_f234 $th_pcN_f234 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4322 42 423 $Ks_beam_f234 $b234 $b234 $Mybeam_f234 [expr -$Mybeam_f234] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f234 $th_pN_f234 $th_pcP_f234 $th_pcN_f234 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4421 42 422 $Ks_beam_f234 $b234 $b234 $Mybeam_f234 [expr -$Mybeam_f234] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f234 $th_pN_f234 $th_pcP_f234 $th_pcN_f234 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4422 52 523 $Ks_beam_f234 $b234 $b234 $Mybeam_f234 [expr -$Mybeam_f234] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f234 $th_pN_f234 $th_pcP_f234 $th_pcN_f234 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4521 52 522 $Ks_beam_f234 $b234 $b234 $Mybeam_f234 [expr -$Mybeam_f234] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f234 $th_pN_f234 $th_pcP_f234 $th_pcN_f234 $ResP $ResN $th_uP $th_uN $DP $DN;

 
#------------------floor 3----------------------------------------------------------------------------------------------------------------


	rotSpring2DModIKModel 4131 13 132 $Ks_beam_f234 $b234 $b234 $Mybeam_f234 [expr -$Mybeam_f234] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f234 $th_pN_f234 $th_pcP_f234 $th_pcN_f234 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4132 23 233 $Ks_beam_f234 $b234 $b234 $Mybeam_f234 [expr -$Mybeam_f234] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f234 $th_pN_f234 $th_pcP_f234 $th_pcN_f234 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4231 23 232 $Ks_beam_f234 $b234 $b234 $Mybeam_f234 [expr -$Mybeam_f234] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f234 $th_pN_f234 $th_pcP_f234 $th_pcN_f234 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4232 33 333 $Ks_beam_f234 $b234 $b234 $Mybeam_f234 [expr -$Mybeam_f234] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f234 $th_pN_f234 $th_pcP_f234 $th_pcN_f234 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4331 33 332 $Ks_beam_f234 $b234 $b234 $Mybeam_f234 [expr -$Mybeam_f234] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f234 $th_pN_f234 $th_pcP_f234 $th_pcN_f234 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4332 43 433 $Ks_beam_f234 $b234 $b234 $Mybeam_f234 [expr -$Mybeam_f234] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f234 $th_pN_f234 $th_pcP_f234 $th_pcN_f234 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4431 43 432 $Ks_beam_f234 $b234 $b234 $Mybeam_f234 [expr -$Mybeam_f234] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f234 $th_pN_f234 $th_pcP_f234 $th_pcN_f234 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4432 53 533 $Ks_beam_f234 $b234 $b234 $Mybeam_f234 [expr -$Mybeam_f234] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f234 $th_pN_f234 $th_pcP_f234 $th_pcN_f234 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4531 53 532 $Ks_beam_f234 $b234 $b234 $Mybeam_f234 [expr -$Mybeam_f234] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f234 $th_pN_f234 $th_pcP_f234 $th_pcN_f234 $ResP $ResN $th_uP $th_uN $DP $DN;
 

#------------------floor 4----------------------------------------------------------------------------------------------------------------


	rotSpring2DModIKModel 4141 14 142 $Ks_beam_f234 $b234 $b234 $Mybeam_f234 [expr -$Mybeam_f234] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f234 $th_pN_f234 $th_pcP_f234 $th_pcN_f234 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4142 24 243 $Ks_beam_f234 $b234 $b234 $Mybeam_f234 [expr -$Mybeam_f234] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f234 $th_pN_f234 $th_pcP_f234 $th_pcN_f234 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4241 24 242 $Ks_beam_f234 $b234 $b234 $Mybeam_f234 [expr -$Mybeam_f234] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f234 $th_pN_f234 $th_pcP_f234 $th_pcN_f234 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4242 34 343 $Ks_beam_f234 $b234 $b234 $Mybeam_f234 [expr -$Mybeam_f234] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f234 $th_pN_f234 $th_pcP_f234 $th_pcN_f234 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4341 34 342 $Ks_beam_f234 $b234 $b234 $Mybeam_f234 [expr -$Mybeam_f234] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f234 $th_pN_f234 $th_pcP_f234 $th_pcN_f234 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4342 44 443 $Ks_beam_f234 $b234 $b234 $Mybeam_f234 [expr -$Mybeam_f234] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f234 $th_pN_f234 $th_pcP_f234 $th_pcN_f234 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4441 44 442 $Ks_beam_f234 $b234 $b234 $Mybeam_f234 [expr -$Mybeam_f234] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f234 $th_pN_f234 $th_pcP_f234 $th_pcN_f234 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4442 54 543 $Ks_beam_f234 $b234 $b234 $Mybeam_f234 [expr -$Mybeam_f234] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f234 $th_pN_f234 $th_pcP_f234 $th_pcN_f234 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4541 54 542 $Ks_beam_f234 $b234 $b234 $Mybeam_f234 [expr -$Mybeam_f234] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f234 $th_pN_f234 $th_pcP_f234 $th_pcN_f234 $ResP $ResN $th_uP $th_uN $DP $DN;


#------------------floor 5-6-7-8 ----------------------------------------------------------------------------------------------------------------



      set th_pP_f5678 [expr 0.019*$sf];	 	# plastic rot capacity for pos loading beam of floor 5,6,7,8
    	set th_pN_f5678 [expr 0.019*$sf];	   	# plastic rot capacity for pos loading beam of floor 5,6,7,8
     	set th_pcP_f5678 0.113;	 	            # post-capping rot capacity for pos loading beam of floor 5,6,7,8
   	set th_pcN_f5678 0.113;		            # post-capping rot capacity for neg loading beam of floor 5,6,7,8

 
  	set a_beamf5678 [expr ($n+1.0)*($Mybeam_f5678*($McMy-1.0)) / ($Ks_beam_f5678*$th_pP_f5678)];	 
  	set b5678 [expr ($a_beamf5678)/(1.0+$n*(1.0-$a_beamf5678))];



#------------------floor 5----------------------------------------------------------------------------------------------------------------



	rotSpring2DModIKModel 4151 15 152 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4152 25 253 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4251 25 252 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4252 35 353 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4351 35 352 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4352 45 453 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4451 45 452 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4452 55 553 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4551 55 552 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;



#------------------floor 6---------------------------------------------------------------------------------------------------------------



	rotSpring2DModIKModel 4161 16 162 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4162 26 263 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4261 26 262 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4262 36 363 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4361 36 362 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4362 46 463 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4461 46 462 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4462 56 563 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4561 56 562 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;



#------------------floor 7---------------------------------------------------------------------------------------------------------------



	rotSpring2DModIKModel 4171 17 172 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4172 27 273 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4271 27 272 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4272 37 373 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4371 37 372 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4372 47 473 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4471 47 472 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4472 57 573 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4571 57 572 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;



#------------------floor 8---------------------------------------------------------------------------------------------------------------



	rotSpring2DModIKModel 4181 18 182 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4182 28 283 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4281 28 282 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4282 38 383 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4381 38 382 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4382 48 483 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4481 48 482 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4482 58 583 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4581 58 582 $Ks_beam_f5678 $b5678 $b5678 $Mybeam_f5678 [expr -$Mybeam_f5678] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f5678 $th_pN_f5678 $th_pcP_f5678 $th_pcN_f5678 $ResP $ResN $th_uP $th_uN $DP $DN;



#------------------floor 9 ----------------------------------------------------------------------------------------------------------------



      set th_pP_f9 [expr 0.023*$sf];	 	# plastic rot capacity for pos loading beam of floor 9
    	set th_pN_f9 [expr 0.023*$sf];	   	# plastic rot capacity for pos loading beam of floor 9
     	set th_pcP_f9 0.119;	 	            # post-capping rot capacity for pos loading beam of floor 9
   	set th_pcN_f9 0.119;          		# post-capping rot capacity for neg loading beam of floor 9

 
  	set a_beamf9 [expr ($n+1.0)*($Mybeam_f9*($McMy-1.0)) / ($Ks_beam_f9*$th_pP_f9)];	 
  	set b9 [expr ($a_beamf9)/(1.0+$n*(1.0-$a_beamf9))];



	rotSpring2DModIKModel 4191 19 192 $Ks_beam_f9 $b9 $b9 $Mybeam_f9 [expr -$Mybeam_f9] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f9 $th_pN_f9 $th_pcP_f9 $th_pcN_f9 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4192 29 293 $Ks_beam_f9 $b9 $b9 $Mybeam_f9 [expr -$Mybeam_f9] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f9 $th_pN_f9 $th_pcP_f9 $th_pcN_f9 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4291 29 292 $Ks_beam_f9 $b9 $b9 $Mybeam_f9 [expr -$Mybeam_f9] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f9 $th_pN_f9 $th_pcP_f9 $th_pcN_f9 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4292 39 393 $Ks_beam_f9 $b9 $b9 $Mybeam_f9 [expr -$Mybeam_f9] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f9 $th_pN_f9 $th_pcP_f9 $th_pcN_f9 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4391 39 392 $Ks_beam_f9 $b9 $b9 $Mybeam_f9 [expr -$Mybeam_f9] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f9 $th_pN_f9 $th_pcP_f9 $th_pcN_f9 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4392 49 493 $Ks_beam_f9 $b9 $b9 $Mybeam_f9 [expr -$Mybeam_f9] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f9 $th_pN_f9 $th_pcP_f9 $th_pcN_f9 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4491 49 492 $Ks_beam_f9 $b9 $b9 $Mybeam_f9 [expr -$Mybeam_f9] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f9 $th_pN_f9 $th_pcP_f9 $th_pcN_f9 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4492 59 593 $Ks_beam_f9 $b9 $b9 $Mybeam_f9 [expr -$Mybeam_f9] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f9 $th_pN_f9 $th_pcP_f9 $th_pcN_f9 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 4591 59 592 $Ks_beam_f9 $b9 $b9 $Mybeam_f9 [expr -$Mybeam_f9] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f9 $th_pN_f9 $th_pcP_f9 $th_pcN_f9 $ResP $ResN $th_uP $th_uN $DP $DN;



#------------------floor 10 ----------------------------------------------------------------------------------------------------------------



      set th_pP_f10 [expr 0.026*$sf];	 	# plastic rot capacity for pos loading beam of floor 10
    	set th_pN_f10 [expr 0.026*$sf];	   	# plastic rot capacity for pos loading beam of floor 10
     	set th_pcP_f10 0.122;	 	# post-capping rot capacity for pos loading beam of floor 10
   	set th_pcN_f10 0.122;		# post-capping rot capacity for neg loading beam of floor 10

 
  	set a_beamf10 [expr ($n+1.0)*($Mybeam_f10*($McMy-1.0)) / ($Ks_beam_f10*$th_pP_f10)];	 
  	set b10 [expr ($a_beamf10)/(1.0+$n*(1.0-$a_beamf10))];



	rotSpring2DModIKModel 41101 110 1102 $Ks_beam_f10 $b10 $b10 $Mybeam_f10 [expr -$Mybeam_f10] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f10 $th_pN_f10 $th_pcP_f10 $th_pcN_f10 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 41102 210 2103 $Ks_beam_f10 $b10 $b10 $Mybeam_f10 [expr -$Mybeam_f10] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f10 $th_pN_f10 $th_pcP_f10 $th_pcN_f10 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 42101 210 2102 $Ks_beam_f10 $b10 $b10 $Mybeam_f10 [expr -$Mybeam_f10] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f10 $th_pN_f10 $th_pcP_f10 $th_pcN_f10 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 42102 310 3103 $Ks_beam_f10 $b10 $b10 $Mybeam_f10 [expr -$Mybeam_f10] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f10 $th_pN_f10 $th_pcP_f10 $th_pcN_f10 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 43101 310 3102 $Ks_beam_f10 $b10 $b10 $Mybeam_f10 [expr -$Mybeam_f10] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f10 $th_pN_f10 $th_pcP_f10 $th_pcN_f10 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 43102 410 4103 $Ks_beam_f10 $b10 $b10 $Mybeam_f10 [expr -$Mybeam_f10] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f10 $th_pN_f10 $th_pcP_f10 $th_pcN_f10 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 44101 410 4102 $Ks_beam_f10 $b10 $b10 $Mybeam_f10 [expr -$Mybeam_f10] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f10 $th_pN_f10 $th_pcP_f10 $th_pcN_f10 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 44102 510 5103 $Ks_beam_f10 $b10 $b10 $Mybeam_f10 [expr -$Mybeam_f10] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f10 $th_pN_f10 $th_pcP_f10 $th_pcN_f10 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 45101 510 5102 $Ks_beam_f10 $b10 $b10 $Mybeam_f10 [expr -$Mybeam_f10] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f10 $th_pN_f10 $th_pcP_f10 $th_pcN_f10 $ResP $ResN $th_uP $th_uN $DP $DN;



#------------------floor 11 ----------------------------------------------------------------------------------------------------------------



      set th_pP_f11 [expr 0.030*$sf];	 	# plastic rot capacity for pos loading beam of floor 11
    	set th_pN_f11 [expr 0.030*$sf];	   	# plastic rot capacity for pos loading beam of floor 11
     	set th_pcP_f11 0.129;	 	# post-capping rot capacity for pos loading beam of floor 11
   	set th_pcN_f11 0.129;		# post-capping rot capacity for neg loading beam of floor 11

 
  	set a_beamf11 [expr ($n+1.0)*($Mybeam_f11*($McMy-1.0)) / ($Ks_beam_f11*$th_pP_f11)];	 
  	set b11 [expr ($a_beamf11)/(1.0+$n*(1.0-$a_beamf11))];



	rotSpring2DModIKModel 41111 111 1112 $Ks_beam_f11 $b11 $b11 $Mybeam_f11 [expr -$Mybeam_f11] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f11 $th_pN_f11 $th_pcP_f11 $th_pcN_f11 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 41112 211 2113 $Ks_beam_f11 $b11 $b11 $Mybeam_f11 [expr -$Mybeam_f11] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f11 $th_pN_f11 $th_pcP_f11 $th_pcN_f11 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 42111 211 2112 $Ks_beam_f11 $b11 $b11 $Mybeam_f11 [expr -$Mybeam_f11] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f11 $th_pN_f11 $th_pcP_f11 $th_pcN_f11 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 42112 311 3113 $Ks_beam_f11 $b11 $b11 $Mybeam_f11 [expr -$Mybeam_f11] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f11 $th_pN_f11 $th_pcP_f11 $th_pcN_f11 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 43111 311 3112 $Ks_beam_f11 $b11 $b11 $Mybeam_f11 [expr -$Mybeam_f11] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f11 $th_pN_f11 $th_pcP_f11 $th_pcN_f11 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 43112 411 4113 $Ks_beam_f11 $b11 $b11 $Mybeam_f11 [expr -$Mybeam_f11] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f11 $th_pN_f11 $th_pcP_f11 $th_pcN_f11 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 44111 411 4112 $Ks_beam_f11 $b11 $b11 $Mybeam_f11 [expr -$Mybeam_f11] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f11 $th_pN_f11 $th_pcP_f11 $th_pcN_f11 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 44112 511 5113 $Ks_beam_f11 $b11 $b11 $Mybeam_f11 [expr -$Mybeam_f11] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f11 $th_pN_f11 $th_pcP_f11 $th_pcN_f11 $ResP $ResN $th_uP $th_uN $DP $DN;
	rotSpring2DModIKModel 45111 511 5112 $Ks_beam_f11 $b11 $b11 $Mybeam_f11 [expr -$Mybeam_f11] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_f11 $th_pN_f11 $th_pcP_f11 $th_pcN_f11 $ResP $ResN $th_uP $th_uN $DP $DN;

 

	
	# create region for beam springs
	region 2 -ele 4121 4122 4221 4222 4321 4322 4421 4422 4521 4131 4132 4231 4232 4331 4332 4431 4432 4531 4141 4142 4241 4242 4341 4342 4441 4442 4541 4151 4152 4251 4252 4351 4352 4451 4452 4551 4161 4162 4261 4262 4361 4362 4461 4462 4561 4171 4172 4271 4272 4371 4372 4471 4472 4571 4181 4182 4281 4282 4381 4382 4481 4482 4581 4191 4192 4291 4292 4391 4392 4491 4492 4591 41101 41102 42101 42102 43101 43102 44101 44102 45101 41111 41112 42111 42112 43111 43112 44111 44112 45111;
	
