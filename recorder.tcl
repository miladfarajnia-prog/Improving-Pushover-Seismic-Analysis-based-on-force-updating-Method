# record drift histories
	# drift recorder command: recorder Drift -file $filename -iNode $NodeI_ID -jNode $NodeJ_ID -dof $dof -perpDirn $Record.drift.perpendicular.to.this.direction
#	recorder Drift -file $dataDir/Drift-Story1.out -iNode 11 -jNode 12 -dof 1 -perpDirn 2;
#	recorder Drift -file $dataDir/Drift-Story2.out -iNode 12 -jNode 13 -dof 1 -perpDirn 2;
#	recorder Drift -file $dataDir/Drift-Story3.out -iNode 13 -jNode 14 -dof 1 -perpDirn 2;
	recorder Drift -file $dataDir/Drift-Roof.out -iNode 12 -jNode 111 -dof 1 -perpDirn 2;

      # displacement recorder
	recorder Node -file $dataDir/disp-roof.out -node 111 -dof 1 disp;	
# record base shear reactions
	recorder Node -file $dataDir/Vbase.out -node 127 227 327 427 527 627 727 -dof 1 reaction; #11 21 31 41... for pinned support
                                                                                           #117 217 317 417...for fix support             
	
# record story 1 column forces in global coordinates 
#	recorder Element -file $dataDir/Fcolp111.out -ele 111 force;
#	recorder Element -file $dataDir/Fcol121.out -ele 121 force;
#	recorder Element -file $dataDir/Fcol131.out -ele 131 force;
#	recorder Element -file $dataDir/Fcol141.out -ele 141 force;
#	recorder Element -file $dataDir/Fcol151.out -ele 151 force;
#	recorder Element -file $dataDir/Fcol761.out -ele 761 force;
	
# record response history of all frame column springs (one file for moment, one for rotation)
#	recorder Element -file $dataDir/MRFcol-Mom-Hist.out -region 1 force;
#	recorder Element -file $dataDir/MRFcol-Rot-Hist.out -region 1 deformation;
	
# record response history of all frame beam springs (one file for moment, one for rotation)
#	recorder Element -file $dataDir/MRFbeam-Mom-Hist.out -region 2 force;
#	recorder Element -file $dataDir/MRFbeam-Rot-Hist.out -region 2 deformation;
	