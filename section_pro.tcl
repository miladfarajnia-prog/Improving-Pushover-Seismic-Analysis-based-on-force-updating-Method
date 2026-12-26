






# material properties
	set Es 21000000000.0;			# steel Young's modulus



#-----------------define column properties--------------------------------------------------------------------------------------------------
    

      set Ryc     1.1;                # Ry factor for columns
      set Ryb     1.0;                # Ry factor for beams
      set Fycol   35153481;           # Fy for column A50-kg/m2
      set Fybeam  25310506;           # Fy for beam A36-kg/m2



#-----------W14x370-------------------------------------------------------------------------------------------------------------------------

  
	set Acol_1  0.0703;	                     # cross-sectional area	 
	set Icol_1  0.002264;                	   # moment of inertia
      set zcol_1  0.0121;                          # plastic modulus about 3 axes
	set Mycol_1 [expr $Ryc*$Fycol*$zcol_1];      # yield moment=1.1*fy(=35153481kg/m2 or 50 ksi)*z
	 
	set Icol_1w  0.0008283;                	   # moment of inertia for minor axes
      set zcol_1w  0.006063;                       # plastic modulus about 2 axes
	set Mycol_1w [expr $Ryc*$Fycol*$zcol_1w];    # yield moment=1.1*fy(=35153481kg/m2 or 50 ksi)*z



#-----------W14x283-------------------------------------------------------------------------------------------------------------------------

 
	set Acol_2  0.0537;		 
	set Icol_2  0.001598;
      set zcol_2  0.008882;	 
	set Mycol_2 [expr $Ryc*$Fycol*$zcol_2];

      set Icol_2w  0.0005994;
      set zcol_2w  0.004490;	 
	set Mycol_2w [expr $Ryc*$Fycol*$zcol_2w];




#-----------W14x257-------------------------------------------------------------------------------------------------------------------------

 
 	set Acol_3  0.0488;		
	set Icol_3  0.001415;
      set zcol_3  0.007981; 	
 	set Mycol_3 [expr $Ryc*$Fycol*$zcol_3];

	set Icol_3w  0.0005369;
      set zcol_3w  0.004031; 	
 	set Mycol_3w [expr $Ryc*$Fycol*$zcol_3w];

   

#-----------W14x233-------------------------------------------------------------------------------------------------------------------------

 
	set Acol_4  0.0442;		 
	set Icol_4  0.001253;
      set zcol_4  0.007145;	 
	set Mycol_4 [expr $Ryc*$Fycol*$zcol_4];	

	set Icol_4w  0.0004787;
      set zcol_4w  0.003622;	 
	set Mycol_4w [expr $Ryc*$Fycol*$zcol_4w];


#-----------W14x500-------------------------------------------------------------------------------------------------------------------------
 

	set Acol_5  0.0948;		 
	set Icol_5  0.003417;
      set zcol_5  0.0172;	 
 	set Mycol_5 [expr $Ryc*$Fycol*$zcol_5];


	 
#-----------W14x455-------------------------------------------------------------------------------------------------------------------------

 
	set Acol_6  0.0865;		 
	set Icol_6  0.002993;
      set zcol_6  0.0153;	 
 	set Mycol_6 [expr $Ryc*$Fycol*$zcol_6];
	 



#---------beam----------------------------------------------------------------------------------------------------------------------------



#-----------W36x160 for floor 2-3-4--------------------------------------------------------------------------------------------------------

 
	set Abeam_f234  0.0303;		                  # cross-sectional area (full section properties)
	set Ibeam_f234  0.004062;  	                  # moment of inertia  (full section properties)
      set z_f234      0.0102;                         # plastic modulus about 3 axes
	set Mybeam_f234 [expr $Ryb*$Fybeam*$z_f234];	# yield moment at plastic hinge location (z*fy(36ksi or 25310506.5 kg/m2))
	 


#-----------W36x135 for floor 5-6-7-8------------------------------------------------------------------------------------------------------

 
	set Abeam_f5678  0.0256;		 
	set Ibeam_f5678  0.003247;
      set z_f5678      0.008341;	      
 	set Mybeam_f5678 [expr $Ryb*$Fybeam*$z_f5678];

	 

#-----------W30x99 for Floor 9-------------------------------------------------------------------------------------------------------------

 
	set Abeam_f9  0.0188;		 
	set Ibeam_f9  0.001661;	 
      set z_f9      0.005113;
  	set Mybeam_f9 [expr $Ryb*$Fybeam*$z_f9];	 



#-----------W27x84 for Floor 10-------------------------------------------------------------------------------------------------------------

 
	set Abeam_f10  0.016;		 
	set Ibeam_f10  0.001186;
      set z_f10      0.003998;	 
   	set Mybeam_f10 [expr $Ryb*$Fybeam*$z_f10];

	 

#-----------W24x68 for Floor 11-------------------------------------------------------------------------------------------------------------

 
	set Abeam_f11  0.013;		 
	set Ibeam_f11  0.007617;
      set z_f11      0.002901;	 
   	set Mybeam_f11 [expr $Ryb*$Fybeam*$z_f11];
	 


#------------------------------------------------------------------------------------------------------------------------------	


# calculate modified section properties to account for spring stiffness being in series with the elastic element stiffness
	set n 10.0;		# stiffness multiplier for rotational spring


#-----calculate modified moment of inertia for elastic elements----------------------------------------------------------------


#-------------column-----------------------------------------------------------------------------------------------------------


	set Icol_1mod   [expr $Icol_1*($n+1.0)/$n];
	set Icol_1modw  [expr $Icol_1w*($n+1.0)/$n];	 
	set Icol_2mod   [expr $Icol_2*($n+1.0)/$n];	
	set Icol_2modw  [expr $Icol_2w*($n+1.0)/$n];	 
	set Icol_3mod   [expr $Icol_3*($n+1.0)/$n];
	set Icol_3modw  [expr $Icol_3w*($n+1.0)/$n];
	set Icol_4mod   [expr $Icol_4*($n+1.0)/$n];
	set Icol_4modw  [expr $Icol_4w*($n+1.0)/$n];	 	 
	set Icol_5mod   [expr $Icol_5*($n+1.0)/$n];	 
	set Icol_6mod   [expr $Icol_6*($n+1.0)/$n];	 
	  

#-------------beam-----------------------------------------------------------------------------------------------------------

	set Ibeam_f234mod [expr $Ibeam_f234*($n+1.0)/$n];	 
	set Ibeam_f5678mod [expr $Ibeam_f5678*($n+1.0)/$n];	 
	set Ibeam_f9mod [expr $Ibeam_f9*($n+1.0)/$n];	
	set Ibeam_f10mod [expr $Ibeam_f10*($n+1.0)/$n];	  
	set Ibeam_f11mod [expr $Ibeam_f11*($n+1.0)/$n];	  
  


#----------------calculate modified rotational stiffness for plastic hinge springs----------------------------------------------------------



#-------------column-----------------------------------------------------------------------------------------------------------


	set Ks_col_base1    [expr $n*6.0*$Es*$Icol_1mod/$Hbasement];            # rotational stiffness of basement 
	set Ks_col_base1w   [expr $n*6.0*$Es*$Icol_1modw/$Hbasement];           # rotational stiffness of basement 
 	set Ks_col_base2    [expr $n*6.0*$Es*$Icol_5mod/$Hbasement]; 	      # rotational stiffness of basement
	set Ks_col_first1   [expr $n*6.0*$Es*$Icol_1mod/$HS1];		      # rotational stiffness of Story 1
	set Ks_col_first1w  [expr $n*6.0*$Es*$Icol_1modw/$HS1];		      # rotational stiffness of Story 1    
	set Ks_col_first2   [expr $n*6.0*$Es*$Icol_5mod/$HS1];       	      # rotational stiffness of Story 1
	set Ks_col_other1   [expr $n*6.0*$Es*$Icol_1mod/$HS2upto9];  	      # rotational stiffness of Story 2 upto 9 
	set Ks_col_other1w  [expr $n*6.0*$Es*$Icol_1modw/$HS2upto9];  	      # rotational stiffness of Story 2 upto 9 
	set Ks_col_other2   [expr $n*6.0*$Es*$Icol_2mod/$HS2upto9];	 	      # rotational stiffness of Story 2 upto 9
	set Ks_col_other2w  [expr $n*6.0*$Es*$Icol_2modw/$HS2upto9];	      # rotational stiffness of Story 2 upto 9
 	set Ks_col_other3   [expr $n*6.0*$Es*$Icol_3mod/$HS2upto9];         	# rotational stiffness of Story 2 upto 9 
 	set Ks_col_other3w  [expr $n*6.0*$Es*$Icol_3modw/$HS2upto9];         	# rotational stiffness of Story 2 upto 9 
	set Ks_col_other4   [expr $n*6.0*$Es*$Icol_4mod/$HS2upto9]; 	      # rotational stiffness of Story 2 upto9
	set Ks_col_other4w  [expr $n*6.0*$Es*$Icol_4modw/$HS2upto9]; 	      # rotational stiffness of Story 2 upto9
	set Ks_col_other5   [expr $n*6.0*$Es*$Icol_5mod/$HS2upto9];		      # rotational stiffness of Story 2 upto9
	set Ks_col_other6   [expr $n*6.0*$Es*$Icol_6mod/$HS2upto9];		      # rotational stiffness of Story 2 upto9


#-------------beam-----------------------------------------------------------------------------------------------------------


	set Ks_beam_f234  [expr $n*6.0*$Es*$Ibeam_f234mod/$WBay];		      # rotational stiffness of Floor 2-3-4 beam springs
	set Ks_beam_f5678 [expr $n*6.0*$Es*$Ibeam_f5678mod/$WBay];		      # rotational stiffness of Floor 5-6-7-8 beam springs
	set Ks_beam_f9    [expr $n*6.0*$Es*$Ibeam_f9mod/$WBay];	            # rotational stiffness of Floor 9 beam springs
	set Ks_beam_f10   [expr $n*6.0*$Es*$Ibeam_f10mod/$WBay];		      # rotational stiffness of Floor 10 beam springs
	set Ks_beam_f11   [expr $n*6.0*$Es*$Ibeam_f11mod/$WBay];		      # rotational stiffness of Floor 11 beam springs





