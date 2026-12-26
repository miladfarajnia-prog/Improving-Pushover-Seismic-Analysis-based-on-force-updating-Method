






# define rotational spring properties and create spring elements using "rotSpring2DModIKModel" procedure

	# rotSpring2DModIKModel creates a uniaxial material spring with a bilinear response based on Modified Ibarra Krawinkler Deterioration Model


#----------------general parameter for all sections-----------------------------------------------------------------------------------------	

 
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
  
      set sf 0.79;                  # modification factor for span lenght-0.5L

#----------------other parameter for one section-------------------------------------------------------------------------------------------	


#------------------basement----------------------------------------------------------------------------------------------------------------


#-------------------col 1

  	set th_pP_1 [expr 0.0805*$sf];	 	# plastic rot capacity for pos loading col 1
   	set th_pN_1 [expr 0.0805*$sf];	   	# plastic rot capacity for pos loading col 1
     	set th_pcP_1 0.7612;	 	# post-capping rot capacity for pos loading col 1
  	set th_pcN_1 0.7612;		# post-capping rot capacity for neg loading col 1
 
  	set a_col1 [expr ($n+1.0)*($Mycol_1*($McMy-1.0)) / ($Ks_col_base1*$th_pP_1)];	 
  	set b1 [expr ($a_col1)/(1.0+$n*(1.0-$a_col1))];
	
 	set a_col1w [expr ($n+1.0)*($Mycol_1w*($McMy-1.0)) / ($Ks_col_base1w*$th_pP_1)];	 
   	set b1w [expr ($a_col1w)/(1.0+$n*(1.0-$a_col1w))];
				       	  

#-------------------col 5

      set th_pP_5 [expr 0.0837*$sf];	 	 
   	set th_pN_5 [expr 0.0837*$sf];	   	 
     	set th_pcP_5 1.054;	 	 
  	set th_pcN_5 1.054;		 
 
   	set a_col2 [expr ($n+1.0)*($Mycol_5*($McMy-1.0)) / ($Ks_col_base2*$th_pP_5)];	 
   	set b5 [expr ($a_col2)/(1.0+$n*(1.0-$a_col2))];
	

      # col springs @ top of basement  


 	rotSpring2DModIKModel 3112 12 126 $Ks_col_base1 $b1 $b1 $Mycol_1 [expr -$Mycol_1] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;
      rotSpring2DModIKModel 3212 22 226 $Ks_col_base2 $b5 $b5 $Mycol_5 [expr -$Mycol_5] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_5 $th_pN_5 $th_pcP_5 $th_pcN_5 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3312 32 326 $Ks_col_base2 $b5 $b5 $Mycol_5 [expr -$Mycol_5] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_5 $th_pN_5 $th_pcP_5 $th_pcN_5 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3412 42 426 $Ks_col_base2 $b5 $b5 $Mycol_5 [expr -$Mycol_5] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_5 $th_pN_5 $th_pcP_5 $th_pcN_5 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3512 52 526 $Ks_col_base2 $b5 $b5 $Mycol_5 [expr -$Mycol_5] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_5 $th_pN_5 $th_pcP_5 $th_pcN_5 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3612 62 626 $Ks_col_base1w $b1w $b1w $Mycol_1w [expr -$Mycol_1w] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;



#------------------story 1 -----------------------------------------------------------------------------------------------------------------


#-------------------col 1

   	set th_pP_1 [expr 0.0924*$sf];	 	 
    	set th_pN_1 [expr 0.0924*$sf];	   	 
     	set th_pcP_1 0.7612;	 	 
   	set th_pcN_1 0.7612;		 
 
   	set a_col1 [expr ($n+1.0)*($Mycol_1*($McMy-1.0)) / ($Ks_col_first1*$th_pP_1)];	 
   	set b1 [expr ($a_col1)/(1.0+$n*(1.0-$a_col1))];
				       	  
    	set a_col1w [expr ($n+1.0)*($Mycol_1w*($McMy-1.0)) / ($Ks_col_first1w*$th_pP_1)];	 
    	set b1w [expr ($a_col1w)/(1.0+$n*(1.0-$a_col1w))];
				       	  

#-------------------col 5

      set th_pP_2 [expr 0.0961*$sf];	 	 
   	set th_pN_2 [expr 0.0961*$sf];	   	 
     	set th_pcP_2 1.054;	 	 
 	set th_pcN_2 1.054;		 
 
   	set a_col5 [expr ($n+1.0)*($Mycol_5*($McMy-1.0)) / ($Ks_col_first2*$th_pP_5)];	 
   	set b5 [expr ($a_col5)/(1.0+$n*(1.0-$a_col5))];
	
 
      # col springs @ bottom of story1  


 	rotSpring2DModIKModel 3121 12 127 $Ks_col_first1 $b1 $b1 $Mycol_1 [expr -$Mycol_1] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;
      rotSpring2DModIKModel 3221 22 227 $Ks_col_first2 $b5 $b5 $Mycol_5 [expr -$Mycol_5] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_5 $th_pN_5 $th_pcP_5 $th_pcN_5 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3321 32 327 $Ks_col_first2 $b5 $b5 $Mycol_5 [expr -$Mycol_5] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_5 $th_pN_5 $th_pcP_5 $th_pcN_5 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3421 42 427 $Ks_col_first2 $b5 $b5 $Mycol_5 [expr -$Mycol_5] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_5 $th_pN_5 $th_pcP_5 $th_pcN_5 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3521 52 527 $Ks_col_first2 $b5 $b5 $Mycol_5 [expr -$Mycol_5] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_5 $th_pN_5 $th_pcP_5 $th_pcN_5 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3621 62 627 $Ks_col_first1 $b1 $b1 $Mycol_1 [expr -$Mycol_1] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;

     # col springs @ top of story1  


 	rotSpring2DModIKModel 3122 13 136 $Ks_col_first1 $b1 $b1 $Mycol_1 [expr -$Mycol_1] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;
      rotSpring2DModIKModel 3222 23 236 $Ks_col_first2 $b5 $b5 $Mycol_5 [expr -$Mycol_5] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_5 $th_pN_5 $th_pcP_5 $th_pcN_5 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3322 33 336 $Ks_col_first2 $b5 $b5 $Mycol_5 [expr -$Mycol_5] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_5 $th_pN_5 $th_pcP_5 $th_pcN_5 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3422 43 436 $Ks_col_first2 $b5 $b5 $Mycol_5 [expr -$Mycol_5] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_5 $th_pN_5 $th_pcP_5 $th_pcN_5 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3522 53 536 $Ks_col_first2 $b5 $b5 $Mycol_5 [expr -$Mycol_5] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_5 $th_pN_5 $th_pcP_5 $th_pcN_5 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3622 63 636 $Ks_col_first1w $b1w $b1w $Mycol_1w [expr -$Mycol_1w] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;



#------------------story 2 -----------------------------------------------------------------------------------------------------------------


#-------------------col 1

   	set th_pP_1 [expr 0.0827*$sf];	 	 
    	set th_pN_1 [expr 0.0827*$sf];	   	 
     	set th_pcP_1 0.7612;	 	 
   	set th_pcN_1 0.7612;		 
 
   	set a_col1 [expr ($n+1.0)*($Mycol_1*($McMy-1.0)) / ($Ks_col_other1*$th_pP_1)];	 
   	set b1 [expr ($a_col1)/(1.0+$n*(1.0-$a_col1))];

    	set a_col1w [expr ($n+1.0)*($Mycol_1w*($McMy-1.0)) / ($Ks_col_other1w*$th_pP_1)];	 
 	set b1w [expr ($a_col1w)/(1.0+$n*(1.0-$a_col1w))];
				       	  

#-------------------col 2

      set th_pP_2 [expr 0.0787*$sf];	 	 
   	set th_pN_2 [expr 0.0787*$sf];	   	 
     	set th_pcP_2 0.5621;	 	 
 	set th_pcN_2 0.5621;		 
 
   	set a_col2 [expr ($n+1.0)*($Mycol_2*($McMy-1.0)) / ($Ks_col_other2*$th_pP_2)];	 
   	set b2 [expr ($a_col2)/(1.0+$n*(1.0-$a_col2))];

    	set a_col2w [expr ($n+1.0)*($Mycol_2w*($McMy-1.0)) / ($Ks_col_other2w*$th_pP_2)];	 
    	set b2w [expr ($a_col2w)/(1.0+$n*(1.0-$a_col2w))];

	
#-------------------col 3

      set th_pP_3 [expr 0.0766*$sf];	 	 
   	set th_pN_3 [expr 0.0766*$sf];	   	 
     	set th_pcP_3 0.5;	 	 
 	set th_pcN_3 0.5;		 
 
   	set a_col3 [expr ($n+1.0)*($Mycol_3*($McMy-1.0)) / ($Ks_col_other3*$th_pP_3)];	 
   	set b3 [expr ($a_col3)/(1.0+$n*(1.0-$a_col3))];

 	set a_col3w [expr ($n+1.0)*($Mycol_3w*($McMy-1.0)) / ($Ks_col_other3w*$th_pP_3)];	 
    	set b3w [expr ($a_col3w)/(1.0+$n*(1.0-$a_col3w))];

	

#-------------------col 4

      set th_pP_4 [expr 0.0751*$sf];	 	 
   	set th_pN_4 [expr 0.0751*$sf];	   	 
     	set th_pcP_4 0.446;	 	 
 	set th_pcN_4 0.446;		 
 
   	set a_col4 [expr ($n+1.0)*($Mycol_4*($McMy-1.0)) / ($Ks_col_other4*$th_pP_4)];	 
   	set b4 [expr ($a_col4)/(1.0+$n*(1.0-$a_col4))];

      set a_col4w [expr ($n+1.0)*($Mycol_4w*($McMy-1.0)) / ($Ks_col_other4w*$th_pP_4)];	 
    	set b4w [expr ($a_col4w)/(1.0+$n*(1.0-$a_col4w))];




#-------------------col 5

      set th_pP_5 [expr 0.0859*$sf];	 	 
   	set th_pN_5 [expr 0.0859*$sf];	   	 
     	set th_pcP_5 1.054;	 	 
 	set th_pcN_5 1.054;		 
 
   	set a_col5 [expr ($n+1.0)*($Mycol_5*($McMy-1.0)) / ($Ks_col_other5*$th_pP_5)];	 
   	set b5 [expr ($a_col5)/(1.0+$n*(1.0-$a_col5))];

	
	
#-------------------col 6

      set th_pP_6 [expr 0.0854*$sf];	 	 
   	set th_pN_6 [expr 0.0854*$sf];	   	 
     	set th_pcP_6 0.958;	 	 
 	set th_pcN_6 0.958;		 
 
   	set a_col6 [expr ($n+1.0)*($Mycol_6*($McMy-1.0)) / ($Ks_col_other6*$th_pP_6)];	 
   	set b6 [expr ($a_col6)/(1.0+$n*(1.0-$a_col6))];
	


      # col springs @ bottom of story2  


 	rotSpring2DModIKModel 3131 13 137 $Ks_col_other1 $b1 $b1 $Mycol_1 [expr -$Mycol_1] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;
      rotSpring2DModIKModel 3231 23 237 $Ks_col_other5 $b5 $b5 $Mycol_5 [expr -$Mycol_5] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_5 $th_pN_5 $th_pcP_5 $th_pcN_5 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3331 33 337 $Ks_col_other6 $b6 $b6 $Mycol_6 [expr -$Mycol_6] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_6 $th_pN_6 $th_pcP_6 $th_pcN_6 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3431 43 437 $Ks_col_other6 $b6 $b6 $Mycol_6 [expr -$Mycol_6] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_6 $th_pN_6 $th_pcP_6 $th_pcN_6 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3531 53 537 $Ks_col_other5 $b5 $b5 $Mycol_5 [expr -$Mycol_5] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_5 $th_pN_5 $th_pcP_5 $th_pcN_5 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3631 63 637 $Ks_col_other1w $b1w $b1w $Mycol_1w [expr -$Mycol_1w] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;


     # col springs @ top of story2  


 	rotSpring2DModIKModel 3132 14 146 $Ks_col_other1 $b1 $b1 $Mycol_1 [expr -$Mycol_1] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;
      rotSpring2DModIKModel 3232 24 246 $Ks_col_other5 $b5 $b5 $Mycol_5 [expr -$Mycol_5] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_5 $th_pN_5 $th_pcP_5 $th_pcN_5 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3332 34 346 $Ks_col_other6 $b6 $b6 $Mycol_6 [expr -$Mycol_6] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_6 $th_pN_6 $th_pcP_6 $th_pcN_6 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3432 44 446 $Ks_col_other6 $b6 $b6 $Mycol_6 [expr -$Mycol_6] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_6 $th_pN_6 $th_pcP_6 $th_pcN_6 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3532 54 546 $Ks_col_other5 $b5 $b5 $Mycol_5 [expr -$Mycol_5] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_5 $th_pN_5 $th_pcP_5 $th_pcN_5 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3632 64 646 $Ks_col_other1w $b1w $b1w $Mycol_1w [expr -$Mycol_1w] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;


#------------------story 3 -----------------------------------------------------------------------------------------------------------------


  
      # col springs @ bottom of story3  


 	rotSpring2DModIKModel 3141 14 147 $Ks_col_other1 $b1 $b1 $Mycol_1 [expr -$Mycol_1] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;
      rotSpring2DModIKModel 3241 24 247 $Ks_col_other6 $b6 $b6 $Mycol_6 [expr -$Mycol_6] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_6 $th_pN_6 $th_pcP_6 $th_pcN_6 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3341 34 347 $Ks_col_other6 $b6 $b6 $Mycol_6 [expr -$Mycol_6] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_6 $th_pN_6 $th_pcP_6 $th_pcN_6 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3441 44 447 $Ks_col_other6 $b6 $b6 $Mycol_6 [expr -$Mycol_6] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_6 $th_pN_6 $th_pcP_6 $th_pcN_6 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3541 54 547 $Ks_col_other6 $b6 $b6 $Mycol_6 [expr -$Mycol_6] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_6 $th_pN_6 $th_pcP_6 $th_pcN_6 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3641 64 647 $Ks_col_other1w $b1w $b1w $Mycol_1w [expr -$Mycol_1w] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;


     # col springs @ top of story3  



 	rotSpring2DModIKModel 3142 15 156 $Ks_col_other1 $b1 $b1 $Mycol_1 [expr -$Mycol_1] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;
      rotSpring2DModIKModel 3242 25 256 $Ks_col_other6 $b6 $b6 $Mycol_6 [expr -$Mycol_6] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_6 $th_pN_6 $th_pcP_6 $th_pcN_6 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3342 35 356 $Ks_col_other6 $b6 $b6 $Mycol_6 [expr -$Mycol_6] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_6 $th_pN_6 $th_pcP_6 $th_pcN_6 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3442 45 456 $Ks_col_other6 $b6 $b6 $Mycol_6 [expr -$Mycol_6] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_6 $th_pN_6 $th_pcP_6 $th_pcN_6 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3542 55 556 $Ks_col_other6 $b6 $b6 $Mycol_6 [expr -$Mycol_6] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_6 $th_pN_6 $th_pcP_6 $th_pcN_6 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3642 65 656 $Ks_col_other1w $b1w $b1w $Mycol_1w [expr -$Mycol_1w] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;


#------------------story 4 -----------------------------------------------------------------------------------------------------------------


  
      # col springs @ bottom of story4  


 	rotSpring2DModIKModel 3151 15 157 $Ks_col_other1 $b1 $b1 $Mycol_1 [expr -$Mycol_1] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;
      rotSpring2DModIKModel 3251 25 257 $Ks_col_other6 $b6 $b6 $Mycol_6 [expr -$Mycol_6] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_6 $th_pN_6 $th_pcP_6 $th_pcN_6 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3351 35 357 $Ks_col_other1 $b1 $b1 $Mycol_1 [expr -$Mycol_1] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3451 45 457 $Ks_col_other1 $b1 $b1 $Mycol_1 [expr -$Mycol_1] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3551 55 557 $Ks_col_other6 $b6 $b6 $Mycol_6 [expr -$Mycol_6] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_6 $th_pN_6 $th_pcP_6 $th_pcN_6 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3651 65 657 $Ks_col_other2w $b2w $b2w $Mycol_2w [expr -$Mycol_2w] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_2 $th_pN_2 $th_pcP_2 $th_pcN_2 $ResP $ResN $th_uP $th_uN $DP $DN;


     # col springs @ top of story4  


 	rotSpring2DModIKModel 3152 16 166 $Ks_col_other1 $b1 $b1 $Mycol_1 [expr -$Mycol_1] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;
      rotSpring2DModIKModel 3252 26 266 $Ks_col_other6 $b6 $b6 $Mycol_6 [expr -$Mycol_6] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_6 $th_pN_6 $th_pcP_6 $th_pcN_6 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3352 36 366 $Ks_col_other1 $b1 $b1 $Mycol_1 [expr -$Mycol_1] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3452 46 466 $Ks_col_other1 $b1 $b1 $Mycol_1 [expr -$Mycol_1] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3552 56 566 $Ks_col_other6 $b6 $b6 $Mycol_6 [expr -$Mycol_6] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_6 $th_pN_6 $th_pcP_6 $th_pcN_6 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3652 66 666 $Ks_col_other2w $b2w $b2w $Mycol_2w [expr -$Mycol_2w] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_2 $th_pN_2 $th_pcP_2 $th_pcN_2 $ResP $ResN $th_uP $th_uN $DP $DN;



#------------------story 5 -----------------------------------------------------------------------------------------------------------------


  
      # col springs @ bottom of story5  


 	rotSpring2DModIKModel 3161 16 167 $Ks_col_other2 $b2 $b2 $Mycol_2 [expr -$Mycol_2] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_2 $th_pN_2 $th_pcP_2 $th_pcN_2 $ResP $ResN $th_uP $th_uN $DP $DN;
      rotSpring2DModIKModel 3261 26 267 $Ks_col_other1 $b1 $b1 $Mycol_1 [expr -$Mycol_1] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3361 36 367 $Ks_col_other1 $b1 $b1 $Mycol_1 [expr -$Mycol_1] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3461 46 467 $Ks_col_other1 $b1 $b1 $Mycol_1 [expr -$Mycol_1] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3561 56 567 $Ks_col_other1 $b1 $b1 $Mycol_1 [expr -$Mycol_1] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3661 66 667 $Ks_col_other2w $b2w $b2w $Mycol_2w [expr -$Mycol_2w] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_2 $th_pN_2 $th_pcP_2 $th_pcN_2 $ResP $ResN $th_uP $th_uN $DP $DN;


     # col springs @ top of story5 


 	rotSpring2DModIKModel 3162 17 176 $Ks_col_other2 $b2 $b2 $Mycol_2 [expr -$Mycol_2] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_2 $th_pN_2 $th_pcP_2 $th_pcN_2 $ResP $ResN $th_uP $th_uN $DP $DN;
      rotSpring2DModIKModel 3262 27 276 $Ks_col_other1 $b1 $b1 $Mycol_1 [expr -$Mycol_1] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3362 37 376 $Ks_col_other1 $b1 $b1 $Mycol_1 [expr -$Mycol_1] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3462 47 476 $Ks_col_other1 $b1 $b1 $Mycol_1 [expr -$Mycol_1] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3562 57 576 $Ks_col_other1 $b1 $b1 $Mycol_1 [expr -$Mycol_1] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3662 67 676 $Ks_col_other2w $b2w $b2w $Mycol_2w [expr -$Mycol_2w] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_2 $th_pN_2 $th_pcP_2 $th_pcN_2 $ResP $ResN $th_uP $th_uN $DP $DN;



#------------------story 6 -----------------------------------------------------------------------------------------------------------------


  
      # col springs @ bottom of story6  


 	rotSpring2DModIKModel 3171 17 177 $Ks_col_other2 $b2 $b2 $Mycol_2 [expr -$Mycol_2] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_2 $th_pN_2 $th_pcP_2 $th_pcN_2 $ResP $ResN $th_uP $th_uN $DP $DN;
      rotSpring2DModIKModel 3271 27 277 $Ks_col_other1 $b1 $b1 $Mycol_1 [expr -$Mycol_1] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3371 37 377 $Ks_col_other2 $b2 $b2 $Mycol_2 [expr -$Mycol_2] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_2 $th_pN_2 $th_pcP_2 $th_pcN_2 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3471 47 477 $Ks_col_other2 $b2 $b2 $Mycol_2 [expr -$Mycol_2] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_2 $th_pN_2 $th_pcP_2 $th_pcN_2 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3571 57 577 $Ks_col_other1 $b1 $b1 $Mycol_1 [expr -$Mycol_1] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3671 67 677 $Ks_col_other3w $b3w $b3w $Mycol_3w [expr -$Mycol_3w] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_3 $th_pN_3 $th_pcP_3 $th_pcN_3 $ResP $ResN $th_uP $th_uN $DP $DN;


     # col springs @ top of story6 


 	rotSpring2DModIKModel 3172 18 186 $Ks_col_other2 $b2 $b2 $Mycol_2 [expr -$Mycol_2] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_2 $th_pN_2 $th_pcP_2 $th_pcN_2 $ResP $ResN $th_uP $th_uN $DP $DN;
      rotSpring2DModIKModel 3272 28 286 $Ks_col_other1 $b1 $b1 $Mycol_1 [expr -$Mycol_1] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3372 38 386 $Ks_col_other2 $b2 $b2 $Mycol_2 [expr -$Mycol_2] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_2 $th_pN_2 $th_pcP_2 $th_pcN_2 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3472 48 486 $Ks_col_other2 $b2 $b2 $Mycol_2 [expr -$Mycol_2] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_2 $th_pN_2 $th_pcP_2 $th_pcN_2 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3572 58 586 $Ks_col_other1 $b1 $b1 $Mycol_1 [expr -$Mycol_1] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_1 $th_pN_1 $th_pcP_1 $th_pcN_1 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3672 68 686 $Ks_col_other3w $b3w $b3w $Mycol_3w [expr -$Mycol_3w] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_3 $th_pN_3 $th_pcP_3 $th_pcN_3 $ResP $ResN $th_uP $th_uN $DP $DN;



#------------------story 7 -----------------------------------------------------------------------------------------------------------------


  
      # col springs @ bottom of story7  


 	rotSpring2DModIKModel 3181 18 187 $Ks_col_other3 $b3 $b3 $Mycol_3 [expr -$Mycol_3] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_3 $th_pN_3 $th_pcP_3 $th_pcN_3 $ResP $ResN $th_uP $th_uN $DP $DN;
      rotSpring2DModIKModel 3281 28 287 $Ks_col_other2 $b2 $b2 $Mycol_2 [expr -$Mycol_2] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_2 $th_pN_2 $th_pcP_2 $th_pcN_2 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3381 38 387 $Ks_col_other2 $b2 $b2 $Mycol_2 [expr -$Mycol_2] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_2 $th_pN_2 $th_pcP_2 $th_pcN_2 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3481 48 487 $Ks_col_other2 $b2 $b2 $Mycol_2 [expr -$Mycol_2] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_2 $th_pN_2 $th_pcP_2 $th_pcN_2 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3581 58 587 $Ks_col_other2 $b2 $b2 $Mycol_2 [expr -$Mycol_2] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_2 $th_pN_2 $th_pcP_2 $th_pcN_2 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3681 68 687 $Ks_col_other3w $b3w $b3w $Mycol_3w [expr -$Mycol_3w] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_3 $th_pN_3 $th_pcP_3 $th_pcN_3 $ResP $ResN $th_uP $th_uN $DP $DN;


     # col springs @ top of story7 


 	rotSpring2DModIKModel 3182 19 196 $Ks_col_other3 $b3 $b3 $Mycol_3 [expr -$Mycol_3] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_3 $th_pN_3 $th_pcP_3 $th_pcN_3 $ResP $ResN $th_uP $th_uN $DP $DN;
      rotSpring2DModIKModel 3282 29 296 $Ks_col_other2 $b2 $b2 $Mycol_2 [expr -$Mycol_2] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_2 $th_pN_2 $th_pcP_2 $th_pcN_2 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3382 39 396 $Ks_col_other2 $b2 $b2 $Mycol_2 [expr -$Mycol_2] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_2 $th_pN_2 $th_pcP_2 $th_pcN_2 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3482 49 496 $Ks_col_other2 $b2 $b2 $Mycol_2 [expr -$Mycol_2] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_2 $th_pN_2 $th_pcP_2 $th_pcN_2 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3582 59 596 $Ks_col_other2 $b2 $b2 $Mycol_2 [expr -$Mycol_2] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_2 $th_pN_2 $th_pcP_2 $th_pcN_2 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3682 69 696 $Ks_col_other3w $b3w $b3w $Mycol_3w [expr -$Mycol_3w] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_3 $th_pN_3 $th_pcP_3 $th_pcN_3 $ResP $ResN $th_uP $th_uN $DP $DN;


#------------------story 8 -----------------------------------------------------------------------------------------------------------------


  
      # col springs @ bottom of story8  


 	rotSpring2DModIKModel 3191 19 197 $Ks_col_other3 $b3 $b3 $Mycol_3 [expr -$Mycol_3] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_3 $th_pN_3 $th_pcP_3 $th_pcN_3 $ResP $ResN $th_uP $th_uN $DP $DN;
      rotSpring2DModIKModel 3291 29 297 $Ks_col_other2 $b2 $b2 $Mycol_2 [expr -$Mycol_2] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_2 $th_pN_2 $th_pcP_2 $th_pcN_2 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3391 39 397 $Ks_col_other3 $b3 $b3 $Mycol_3 [expr -$Mycol_3] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_3 $th_pN_3 $th_pcP_3 $th_pcN_3 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3491 49 497 $Ks_col_other3 $b3 $b3 $Mycol_3 [expr -$Mycol_3] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_3 $th_pN_3 $th_pcP_3 $th_pcN_3 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3591 59 597 $Ks_col_other2 $b2 $b2 $Mycol_2 [expr -$Mycol_2] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_2 $th_pN_2 $th_pcP_2 $th_pcN_2 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3691 69 697 $Ks_col_other4w $b4w $b4w $Mycol_4w [expr -$Mycol_4w] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_4 $th_pN_4 $th_pcP_4 $th_pcN_4 $ResP $ResN $th_uP $th_uN $DP $DN;


     # col springs @ top of story8 


 	rotSpring2DModIKModel 3192 110 1106 $Ks_col_other3 $b3 $b3 $Mycol_3 [expr -$Mycol_3] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_3 $th_pN_3 $th_pcP_3 $th_pcN_3 $ResP $ResN $th_uP $th_uN $DP $DN;
      rotSpring2DModIKModel 3292 210 2106 $Ks_col_other2 $b2 $b2 $Mycol_2 [expr -$Mycol_2] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_2 $th_pN_2 $th_pcP_2 $th_pcN_2 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3392 310 3106 $Ks_col_other3 $b3 $b3 $Mycol_3 [expr -$Mycol_3] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_3 $th_pN_3 $th_pcP_3 $th_pcN_3 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3492 410 4106 $Ks_col_other3 $b3 $b3 $Mycol_3 [expr -$Mycol_3] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_3 $th_pN_3 $th_pcP_3 $th_pcN_3 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3592 510 5106 $Ks_col_other2 $b2 $b2 $Mycol_2 [expr -$Mycol_2] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_2 $th_pN_2 $th_pcP_2 $th_pcN_2 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 3692 610 6106 $Ks_col_other4w $b4w $b4w $Mycol_4w [expr -$Mycol_4w] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_4 $th_pN_4 $th_pcP_4 $th_pcN_4 $ResP $ResN $th_uP $th_uN $DP $DN;



#------------------story 9 -----------------------------------------------------------------------------------------------------------------


  
      # col springs @ bottom of story9  


 	rotSpring2DModIKModel 31101 110 1107 $Ks_col_other4 $b4 $b4 $Mycol_4 [expr -$Mycol_4] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_4 $th_pN_4 $th_pcP_4 $th_pcN_4 $ResP $ResN $th_uP $th_uN $DP $DN;
      rotSpring2DModIKModel 32101 210 2107 $Ks_col_other3 $b3 $b3 $Mycol_3 [expr -$Mycol_3] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_3 $th_pN_3 $th_pcP_3 $th_pcN_3 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 33101 310 3107 $Ks_col_other3 $b3 $b3 $Mycol_3 [expr -$Mycol_3] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_3 $th_pN_3 $th_pcP_3 $th_pcN_3 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 34101 410 4107 $Ks_col_other3 $b3 $b3 $Mycol_3 [expr -$Mycol_3] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_3 $th_pN_3 $th_pcP_3 $th_pcN_3 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 35101 510 5107 $Ks_col_other3 $b3 $b3 $Mycol_3 [expr -$Mycol_3] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_3 $th_pN_3 $th_pcP_3 $th_pcN_3 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 36101 610 6107 $Ks_col_other4w $b4w $b4w $Mycol_4w [expr -$Mycol_4w] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_4 $th_pN_4 $th_pcP_4 $th_pcN_4 $ResP $ResN $th_uP $th_uN $DP $DN;

     # col springs @ top of story9 
 

 	rotSpring2DModIKModel 31102 111 1116 $Ks_col_other4 $b4 $b4 $Mycol_4 [expr -$Mycol_4] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_4 $th_pN_4 $th_pcP_4 $th_pcN_4 $ResP $ResN $th_uP $th_uN $DP $DN;
      rotSpring2DModIKModel 32102 211 2116 $Ks_col_other3 $b3 $b3 $Mycol_3 [expr -$Mycol_3] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_3 $th_pN_3 $th_pcP_3 $th_pcN_3 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 33102 311 3116 $Ks_col_other3 $b3 $b3 $Mycol_3 [expr -$Mycol_3] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_3 $th_pN_3 $th_pcP_3 $th_pcN_3 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 34102 411 4116 $Ks_col_other3 $b3 $b3 $Mycol_3 [expr -$Mycol_3] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_3 $th_pN_3 $th_pcP_3 $th_pcN_3 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 35102 511 5116 $Ks_col_other3 $b3 $b3 $Mycol_3 [expr -$Mycol_3] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_3 $th_pN_3 $th_pcP_3 $th_pcN_3 $ResP $ResN $th_uP $th_uN $DP $DN;
 	rotSpring2DModIKModel 36102 611 6116 $Ks_col_other4w $b4w $b4w $Mycol_4w [expr -$Mycol_4w] $LS $LK $LA $LD $cS $cK $cA $cD $th_pP_4 $th_pN_4 $th_pcP_4 $th_pcN_4 $ResP $ResN $th_uP $th_uN $DP $DN;


 
	# create region for frame column springs
	# command: region $regionID -ele $ele_1_ID $ele_2_ID...
	region 1 -ele 3112 3212 3312 3412 3512 3612 3121 3221 3321 3421 3521 3621 3122 3222 3322 3422 3522 3622 3131 3231 3331 3431 3531 3631 3132 3232 3332 3432 3532 3632 3141 3241 3341 3441 3541 3641 3142 3242 3342 3442 3542 3642 3151 3251 3351 3451 3551 3651 3152 3252 3352 3352 3452 3552 3652 3161 3261 3361 3461 3561 3661 3162 3262 3362 3462 3562 3662 3171 3271 3371 3471 3571 3671 3172 3272 3372 3472 3572 3672 3181 3281 3381 3481 3581 3681 3182 3282 3382 3482 3582 3682 3191 3291 3391 3491 3591 3691 3192 3292 3392 3492 3592 3692 31101 32101 33101 34101 35101 36101 31102 32102 33102 34102 35102 36102;


#------------------p-delta column -----------------------------------------------------------------------------------------------------------------
	
      # define p-delta column spring: zero-stiffness elastic spring	
 	#Spring ID: "5xya" where 5 = leaning column spring, x = Pier #, y = Story #, a = location in story
 	# "a" convention: 1 = bottom of story, 2 = top of story
 	# rotLeaningCol ElemID ndR ndC 


 	rotLeaningCol 5702 72 726;	# top of basement
 	rotLeaningCol 5711 72 727;	# bottom of Story 1
 	rotLeaningCol 5712 73 736;	# top of Story 1
 	rotLeaningCol 5721 73 737; 	# bottom of Story 2
 	rotLeaningCol 5722 74 746; 	# top of Story 2
 	rotLeaningCol 5731 74 747; 	# bottom of Story 3
 	rotLeaningCol 5732 75 756; 	# top of Story 3
 	rotLeaningCol 5741 75 757; 	# bottom of Story 4
 	rotLeaningCol 5742 76 766; 	# top of Story 4
 	rotLeaningCol 5751 76 767; 	# bottom of Story 5
 	rotLeaningCol 5752 77 776; 	# top of Story 5
 	rotLeaningCol 5761 77 777; 	# bottom of Story 6
 	rotLeaningCol 5762 78 786; 	# top of Story 6
 	rotLeaningCol 5771 78 787; 	# bottom of Story 7
 	rotLeaningCol 5772 79 796; 	# top of Story 7
 	rotLeaningCol 5781 79 797; 	# bottom of Story 8
 	rotLeaningCol 5782 710 7106; 	# top of Story 8
 	rotLeaningCol 5791 710 7107; 	# bottom of Story 9
 	rotLeaningCol 5792 711 7116; 	# top of Story9


	
 	# create region for P-Delta column springs
 	region 3 -ele 5702 5711 5712 5721 5722 5731 5732 5741 5742 5751 5752 5761 5762 5771 5772 5781 5782 5791 5792;

