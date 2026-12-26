	





      set pi [expr 2.0*asin(1.0)];					            	# Definition of pi
	set nEigenI 1;							  			# mode i = 1
	set nEigenJ 2;										# mode j = 2
	set nEigenK 3;										# mode j = 3
	set lambdaN [eigen [expr $nEigenK]];			                  # eigenvalue analysis for nEigenJ modes
	set lambdaI [lindex $lambdaN [expr 0]];				            # eigenvalue mode i = 1
	set lambdaJ [lindex $lambdaN [expr $nEigenJ-1]];	                  # eigenvalue mode j = 2
	set lambdaK [lindex $lambdaN [expr $nEigenK-1]]; 	                  # eigenvalue mode j = 3
	set w1 [expr pow($lambdaI,0.5)];					            # w1 (1st mode circular frequency)
	set w2 [expr pow($lambdaJ,0.5)];					            # w2 (2nd mode circular frequency)
	set w3 [expr pow($lambdaK,0.5)];				                  # w3 (3nd mode circular frequency)
	set T1 [expr 2.0*$pi/$w1];						            # 1st mode period of the structure
	set T2 [expr 2.0*$pi/$w2];						            # 2nd mode period of the structure
	set T3 [expr 2.0*$pi/$w3];							      # 3nd mode period of the structure
	puts "T1 = $T1 s";								      # display the first mode period in the command window
	puts "T2 = $T2 s";								      # display the second mode period in the command window
	puts "T3 = $T3 s";									# display the third mode period in the command window
 
# while 1 {}
#----------mode shapes------------------------------------------------------------------------------------------------------------------------
      
       
#------first mode

       
      set eigen1411  [nodeEigenvector 14    1 1];      # nodeEigenvector $nodetag $eigenvector $dof
      set eigen1511  [nodeEigenvector 15    1 1];
      set eigen1611  [nodeEigenvector 16    1 1];
      set eigen1711  [nodeEigenvector 17    1 1];
      set eigen1811  [nodeEigenvector 18    1 1];
      set eigen1911  [nodeEigenvector 19    1 1];
      set eigen11011 [nodeEigenvector 1100  1 1];
      set eigen11111 [nodeEigenvector 1110  1 1];
      set eigen11211 [nodeEigenvector 1120  1 1];
      set eigen11311 [nodeEigenvector 1130  1 1];
      set eigen11411 [nodeEigenvector 1140  1 1];
      set eigen11511 [nodeEigenvector 1150  1 1];
      set eigen11611 [nodeEigenvector 1160  1 1];
      set eigen11711 [nodeEigenvector 1170  1 1];
      set eigen11811 [nodeEigenvector 1180  1 1];
      set eigen11911 [nodeEigenvector 1190  1 1];
      set eigen12011 [nodeEigenvector 1200  1 1];
      set eigen12111 [nodeEigenvector 1210  1 1];
      set eigen12211 [nodeEigenvector 1220  1 1];
      set eigen12311 [nodeEigenvector 1230  1 1];


#-------2nd mode

      set eigen1421  [nodeEigenvector 14    2 1];      # nodeEigenvector $nodetag $eigenvector $dof
      set eigen1521  [nodeEigenvector 15    2 1];
      set eigen1621  [nodeEigenvector 16    2 1];
      set eigen1721  [nodeEigenvector 17    2 1];
      set eigen1821  [nodeEigenvector 18    2 1];
      set eigen1921  [nodeEigenvector 19    2 1];
      set eigen11021 [nodeEigenvector 1100  2 1];
      set eigen11121 [nodeEigenvector 1110  2 1];
      set eigen11221 [nodeEigenvector 1120  2 1];
      set eigen11321 [nodeEigenvector 1130  2 1];
      set eigen11421 [nodeEigenvector 1140  2 1];
      set eigen11521 [nodeEigenvector 1150  2 1];
      set eigen11621 [nodeEigenvector 1160  2 1];
      set eigen11721 [nodeEigenvector 1170  2 1];
      set eigen11821 [nodeEigenvector 1180  2 1];
      set eigen11921 [nodeEigenvector 1190  2 1];
      set eigen12021 [nodeEigenvector 1200  2 1];
      set eigen12121 [nodeEigenvector 1210  2 1];
      set eigen12221 [nodeEigenvector 1220  2 1];
      set eigen12321 [nodeEigenvector 1230  2 1];


#-------3rd mode

      set eigen1431  [nodeEigenvector 14    3 1];      # nodeEigenvector $nodetag $eigenvector $dof
      set eigen1531  [nodeEigenvector 15    3 1];
      set eigen1631  [nodeEigenvector 16    3 1];
      set eigen1731  [nodeEigenvector 17    3 1];
      set eigen1831  [nodeEigenvector 18    3 1];
      set eigen1931  [nodeEigenvector 19    3 1];
      set eigen11031 [nodeEigenvector 1100  3 1];
      set eigen11131 [nodeEigenvector 1110  3 1];
      set eigen11231 [nodeEigenvector 1120  3 1];
      set eigen11331 [nodeEigenvector 1130  3 1];
      set eigen11431 [nodeEigenvector 1140  3 1];
      set eigen11531 [nodeEigenvector 1150  3 1];
      set eigen11631 [nodeEigenvector 1160  3 1];
      set eigen11731 [nodeEigenvector 1170  3 1];
      set eigen11831 [nodeEigenvector 1180  3 1];
      set eigen11931 [nodeEigenvector 1190  3 1];
      set eigen12031 [nodeEigenvector 1200  3 1];
      set eigen12131 [nodeEigenvector 1210  3 1];
      set eigen12231 [nodeEigenvector 1220  3 1];
      set eigen12331 [nodeEigenvector 1230  3 1];



#---------modal participation mass ratio----------------------------------------------------------------------------------------------


      set phi11  [expr $eigen1411/$eigen1411];
      set phi12  [expr $eigen1511/$eigen1411];     
      set phi13  [expr $eigen1611/$eigen1411];
      set phi14  [expr $eigen1711/$eigen1411];
      set phi15  [expr $eigen1811/$eigen1411];
      set phi16  [expr $eigen1911/$eigen1411];
      set phi17  [expr $eigen11011/$eigen1411];
      set phi18  [expr $eigen11111/$eigen1411];
      set phi19  [expr $eigen11211/$eigen1411];
      set phi110 [expr $eigen11311/$eigen1411];
      set phi111 [expr $eigen11411/$eigen1411];
      set phi112 [expr $eigen11511/$eigen1411];
      set phi113 [expr $eigen11611/$eigen1411];
      set phi114 [expr $eigen11711/$eigen1411];
      set phi115 [expr $eigen11811/$eigen1411];
      set phi116 [expr $eigen11911/$eigen1411];
      set phi117 [expr $eigen12011/$eigen1411];
      set phi118 [expr $eigen12111/$eigen1411];
      set phi119 [expr $eigen12211/$eigen1411];
      set phi120 [expr $eigen12311/$eigen1411];
      
 
      puts "ph11=$phi11";
      puts "ph12=$phi12";
      puts "ph13=$phi13";
      puts "ph14=$phi14";
      puts "ph15=$phi15";
      puts "ph16=$phi16";
      puts "ph17=$phi17";
      puts "ph18=$phi18";
      puts "ph19=$phi19";
      puts "ph110=$phi110";
      puts "ph111=$phi111";
      puts "ph112=$phi112";
      puts "ph113=$phi113";
      puts "ph114=$phi114";
      puts "ph115=$phi115";
      puts "ph116=$phi116";
      puts "ph117=$phi117";
      puts "ph118=$phi118";
      puts "ph119=$phi119";
      puts "ph120=$phi120";

      set phi21  [expr $eigen1421/$eigen1421];
      set phi22  [expr $eigen1521/$eigen1421];     
      set phi23  [expr $eigen1621/$eigen1421];
      set phi24  [expr $eigen1721/$eigen1421];
      set phi25  [expr $eigen1821/$eigen1421];
      set phi26  [expr $eigen1921/$eigen1421];
      set phi27  [expr $eigen11021/$eigen1421];
      set phi28  [expr $eigen11121/$eigen1421];
      set phi29  [expr $eigen11221/$eigen1421];
      set phi210 [expr $eigen11321/$eigen1421];
      set phi211 [expr $eigen11421/$eigen1421];
      set phi212 [expr $eigen11521/$eigen1421];
      set phi213 [expr $eigen11621/$eigen1421];
      set phi214 [expr $eigen11721/$eigen1421];
      set phi215 [expr $eigen11821/$eigen1421];
      set phi216 [expr $eigen11921/$eigen1421];
      set phi217 [expr $eigen12021/$eigen1421];
      set phi218 [expr $eigen12121/$eigen1421];
      set phi219 [expr $eigen12221/$eigen1421];
      set phi220 [expr $eigen12321/$eigen1421];


      puts "ph21=$phi21";
      puts "ph22=$phi22";
      puts "ph23=$phi23";
      puts "ph24=$phi24";
      puts "ph25=$phi25";
      puts "ph26=$phi26";
      puts "ph27=$phi27";
      puts "ph28=$phi28";
      puts "ph29=$phi29";
      puts "ph210=$phi210";
      puts "ph211=$phi211";
      puts "ph212=$phi212";
      puts "ph213=$phi213";
      puts "ph214=$phi214";
      puts "ph215=$phi215";
      puts "ph216=$phi216";
      puts "ph217=$phi217";
      puts "ph218=$phi218";
      puts "ph219=$phi219";
      puts "ph220=$phi220";


      set phi31  [expr $eigen1431/$eigen1431];
      set phi32  [expr $eigen1531/$eigen1431];     
      set phi33  [expr $eigen1631/$eigen1431];
      set phi34  [expr $eigen1731/$eigen1431];
      set phi35  [expr $eigen1831/$eigen1431];
      set phi36  [expr $eigen1931/$eigen1431];
      set phi37  [expr $eigen11031/$eigen1431];
      set phi38  [expr $eigen11131/$eigen1431];
      set phi39  [expr $eigen11231/$eigen1431];
      set phi310 [expr $eigen11331/$eigen1431];
      set phi311 [expr $eigen11431/$eigen1431];
      set phi312 [expr $eigen11531/$eigen1431];
      set phi313 [expr $eigen11631/$eigen1431];
      set phi314 [expr $eigen11731/$eigen1431];
      set phi315 [expr $eigen11831/$eigen1431];
      set phi316 [expr $eigen11931/$eigen1431];
      set phi317 [expr $eigen12031/$eigen1431];
      set phi318 [expr $eigen12131/$eigen1431];
      set phi319 [expr $eigen12231/$eigen1431];
      set phi320 [expr $eigen12331/$eigen1431];



      puts "ph31=$phi31";
      puts "ph32=$phi32";
      puts "ph33=$phi33";
      puts "ph34=$phi34";
      puts "ph35=$phi35";
      puts "ph36=$phi36";
      puts "ph37=$phi37";
      puts "ph38=$phi38";
      puts "ph39=$phi39";
      puts "ph310=$phi310";
      puts "ph311=$phi311";
      puts "ph312=$phi312";
      puts "ph313=$phi313";
      puts "ph314=$phi314";
      puts "ph315=$phi315";
      puts "ph316=$phi316";
      puts "ph317=$phi317";
      puts "ph318=$phi318";
      puts "ph319=$phi319";
      puts "ph320=$phi320";

#-----K----------------------------------------------

      set k11  [expr $NodalMass1*$phi11];
      set k12  [expr $NodalMass2*$phi12];
      set k13  [expr $NodalMass2*$phi13];
      set k14  [expr $NodalMass2*$phi14];
      set k15  [expr $NodalMass2*$phi15];
      set k16  [expr $NodalMass2*$phi16];
      set k17  [expr $NodalMass2*$phi17];
      set k18  [expr $NodalMass2*$phi18];
      set k19  [expr $NodalMass2*$phi19];
      set k110 [expr $NodalMass2*$phi110];
      set k111 [expr $NodalMass2*$phi111];
      set k112 [expr $NodalMass2*$phi112];
      set k113 [expr $NodalMass2*$phi113];
      set k114 [expr $NodalMass2*$phi114];
      set k115 [expr $NodalMass2*$phi115];
      set k116 [expr $NodalMass2*$phi116];
      set k117 [expr $NodalMass2*$phi117];
      set k118 [expr $NodalMass2*$phi118];
      set k119 [expr $NodalMass2*$phi119];
      set k120 [expr $NodalMass3*$phi120];

      set k21  [expr $NodalMass1*$phi21];
      set k22  [expr $NodalMass2*$phi22];
      set k23  [expr $NodalMass2*$phi23];
      set k24  [expr $NodalMass2*$phi24];
      set k25  [expr $NodalMass2*$phi25];
      set k26  [expr $NodalMass2*$phi26];
      set k27  [expr $NodalMass2*$phi27];
      set k28  [expr $NodalMass2*$phi28];
      set k29  [expr $NodalMass2*$phi29];
      set k210 [expr $NodalMass2*$phi210];
      set k211 [expr $NodalMass2*$phi211];
      set k212 [expr $NodalMass2*$phi212];
      set k213 [expr $NodalMass2*$phi213];
      set k214 [expr $NodalMass2*$phi214];
      set k215 [expr $NodalMass2*$phi215];
      set k216 [expr $NodalMass2*$phi216];
      set k217 [expr $NodalMass2*$phi217];
      set k218 [expr $NodalMass2*$phi218];
      set k219 [expr $NodalMass2*$phi219];
      set k220 [expr $NodalMass3*$phi220];

      set k31  [expr $NodalMass1*$phi31];
      set k32  [expr $NodalMass2*$phi32];
      set k33  [expr $NodalMass2*$phi33];
      set k34  [expr $NodalMass2*$phi34];
      set k35  [expr $NodalMass2*$phi35];
      set k36  [expr $NodalMass2*$phi36];
      set k37  [expr $NodalMass2*$phi37];
      set k38  [expr $NodalMass2*$phi38];
      set k39  [expr $NodalMass2*$phi39];
      set k310 [expr $NodalMass2*$phi310];
      set k311 [expr $NodalMass2*$phi311];
      set k312 [expr $NodalMass2*$phi312];
      set k313 [expr $NodalMass2*$phi313];
      set k314 [expr $NodalMass2*$phi314];
      set k315 [expr $NodalMass2*$phi315];
      set k316 [expr $NodalMass2*$phi316];
      set k317 [expr $NodalMass2*$phi317];
      set k318 [expr $NodalMass2*$phi318];
      set k319 [expr $NodalMass2*$phi319];
      set k320 [expr $NodalMass3*$phi320];


      set k1 [expr $k11+$k12+$k13+$k14+$k15+$k16+$k17+$k18+$k19+$k110+$k111+$k112+$k113+$k114+$k115+$k116+$k117+$k118+$k119+$k120];
      set k2 [expr $k21+$k22+$k23+$k24+$k25+$k26+$k27+$k28+$k29+$k210+$k211+$k212+$k213+$k214+$k215+$k216+$k217+$k218+$k219+$k220];
      set k3 [expr $k31+$k32+$k33+$k34+$k35+$k36+$k37+$k38+$k39+$k310+$k311+$k312+$k313+$k314+$k315+$k316+$k317+$k318+$k319+$k320];


#-----M----------------------------------------------


      set M11  [expr $k11*$phi11];
      set M12  [expr $k12*$phi12];
      set M13  [expr $k13*$phi13];
      set M14  [expr $k14*$phi14];
      set M15  [expr $k15*$phi15];
      set M16  [expr $k16*$phi16];
      set M17  [expr $k17*$phi17];
      set M18  [expr $k18*$phi18];
      set M19  [expr $k19*$phi19];
      set M110 [expr $k110*$phi110];
      set M111 [expr $k111*$phi111];
      set M112 [expr $k112*$phi112];
      set M113 [expr $k113*$phi113];
      set M114 [expr $k114*$phi114];
      set M115 [expr $k115*$phi115];
      set M116 [expr $k116*$phi116];
      set M117 [expr $k117*$phi117];
      set M118 [expr $k118*$phi118];
      set M119 [expr $k119*$phi119];
      set M120 [expr $k120*$phi120];

      set M21  [expr $k21*$phi21];
      set M22  [expr $k22*$phi22];
      set M23  [expr $k23*$phi23];
      set M24  [expr $k24*$phi24];
      set M25  [expr $k25*$phi25];
      set M26  [expr $k26*$phi26];
      set M27  [expr $k27*$phi27];
      set M28  [expr $k28*$phi28];
      set M29  [expr $k29*$phi29];
      set M210 [expr $k210*$phi210];
      set M211 [expr $k211*$phi211];
      set M212 [expr $k212*$phi212];
      set M213 [expr $k213*$phi213];
      set M214 [expr $k214*$phi214];
      set M215 [expr $k215*$phi215];
      set M216 [expr $k216*$phi216];
      set M217 [expr $k217*$phi217];
      set M218 [expr $k218*$phi218];
      set M219 [expr $k219*$phi219];
      set M220 [expr $k220*$phi220];

      set M31  [expr $k31*$phi31];
      set M32  [expr $k32*$phi32];
      set M33  [expr $k33*$phi33];
      set M34  [expr $k34*$phi34];
      set M35  [expr $k35*$phi35];
      set M36  [expr $k36*$phi36];
      set M37  [expr $k37*$phi37];
      set M38  [expr $k38*$phi38];
      set M39  [expr $k39*$phi39];
      set M310 [expr $k310*$phi310];
      set M311 [expr $k311*$phi311];
      set M312 [expr $k312*$phi312];
      set M313 [expr $k313*$phi313];
      set M314 [expr $k314*$phi314];
      set M315 [expr $k315*$phi315];
      set M316 [expr $k316*$phi316];
      set M317 [expr $k317*$phi317];
      set M318 [expr $k318*$phi318];
      set M319 [expr $k319*$phi319];
      set M320 [expr $k320*$phi320];



      set M1 [expr $M11+$M12+$M13+$M14+$M15+$M16+$M17+$M18+$M19+$M110+$M111+$M112+$M113+$M114+$M115+$M116+$M117+$M118+$M119+$M120];
      set M2 [expr $M21+$M22+$M23+$M24+$M25+$M26+$M27+$M28+$M29+$M210+$M211+$M212+$M213+$M214+$M215+$M216+$M217+$M218+$M219+$M220];
      set M3 [expr $M31+$M32+$M33+$M34+$M35+$M36+$M37+$M38+$M39+$M310+$M311+$M312+$M313+$M314+$M315+$M316+$M317+$M318+$M319+$M320];


#---mode 1
       
      set totalmass [expr $NodalMass1+$NodalMass2*18+$NodalMass3];
      set massmode1 [expr $k1*$k1/$M1];
      puts "massmode1=$massmode1";

      set mode1percent [expr $massmode1/$totalmass]
      puts "mode1percent=$mode1percent";
      set gama1 [expr $k1/$M1];
      puts "gama1=$gama1";
 

#---mode 2

      set massmode2 [expr $k2*$k2/$M2];
      puts "massmode2=$massmode2";
      set mode2percent [expr $massmode2/$totalmass]
      puts "mode2percent=$mode2percent";
      set gama2 [expr $k2/$M2];
      puts "gama2=$gama2";


##---mode 3

      set massmode3 [expr $k3*$k3/$M3];
      puts "massmode3=$massmode3";
      set mode3percent [expr $massmode3/$totalmass]
      puts "mode3percent=$mode3percent";
      set gama3 [expr $k3/$M3];
      puts "gama3=$gama3";


      set allmassparticipation [expr $mode1percent+$mode2percent+$mode3percent];
      puts "all mass participation=$allmassparticipation";
      puts "totalmass=$totalmass";

