




# title: 3-Story Steel Moment Frame with Concentrated Plasticity
# Centerline Model with Concentrated Plastic Hinges at Beam-Column Joint
# Created by:  asghar bahramirad, 2012
# Units: kgf, m, seconds


###################################################################################################
#          Set Up & Source Definition									  
###################################################################################################


	wipe all;							# clear memory of past model definitions
	model BasicBuilder -ndm 2 -ndf 3;	            # Define the model builder, ndm = #dimension, ndf = #dofs
	source DisplayModel2D.tcl;                      # procedure for displaying a 2D perspective of model
	source DisplayPlane.tcl;                        # procedure for displaying a plane in a model
	source rotSpring2DModIKModel.tcl;               # procedure for defining a rotational spring (zero-length element)
	source rotLeaningCol.tcl;                       # procedure for defining a rotational spring (zero-length element) with very small stiffness
	


###################################################################################################
#          Define Analysis Type										  
###################################################################################################
# scale factor for IDA

#  set scalefactIDA 7.5;
#
# Define type of analysis:  "pushover" = pushover
#
#	set analysisType "dynamic";
#	if {$analysisType == "pushover"} {
#		set dataDir Pushover-3-story-Output;	# name of output folder
#		file mkdir $dataDir;						# create output folder
#	}
# 	if {$analysisType == "dynamic"} {
#		set dataDir $scalefactIDA;   	# name of output folder
#		file mkdir $dataDir;  						# create output folder
#	}	
####################################################################################################
#          Define Building Geometry, Nodes, and Constraints											  
###################################################################################################


# define structure-geometry parameters and masses


source frame_geometry.tcl
source frame_nodes.tcl
source node_hinges.tcl

#----------------------------------------------------------------------------------------------------------------------------------
 	set g 9.806;			 	# acceleration due to gravity
#----------------------------------------------------------------------------------------------------------------------------------

 
# constrain beam-column joints in a floor to have the same lateral displacement using the "equalDOF" command
	# command: equalDOF $MasterNodeID $SlaveNodeID $dof1 $dof2... 

	 
      equalDOF 42 422 1 2;         #pinned connections of beam to column
      equalDOF 43 432 1 2; 
      equalDOF 44 442 1 2; 
      equalDOF 52 523 1 2; 
      equalDOF 53 533 1 2; 
      equalDOF 54 543 1 2; 

#-----------------------boundary conditions--------------------------------------------------------------------------------------------
 	 
# assign boundary condidtions 
	# command:  fix nodeID dxFixity dyFixity rzFixity
	# fixity values: 1 = constrained; 0 = unconstrained
	# fix the base of the building; pin P-delta column at base

	fix 11 1 1 1;
	fix 21 1 1 1;
	fix 31 1 1 1;
	fix 41 1 1 1;
	fix 51 1 1 1;
	fix 61 1 1 0;	# P-delta column is pinned
 
###################################################################################################
#          Define Section Properties and Elements													  
###################################################################################################


#-----------------------secction properties--------------------------------------------------------------------------------------------

source section_pro.tcl 

#------------------------element elastic-----------------------------------------------------------------------------------------------

source element_elastic.tcl
 

#--------------------------------------------------------------------------------------------------------------------------------------

 
    	DisplayModel2D NodeNumbers
 
 
###################################################################################################
#          Define Rotational Springs for Plastic Hinges												  
###################################################################################################

#------------------------column and beam springes-----------------------------------------------------------------------------------------------


source spring_col.tcl
source spring_beam.tcl

#-------------------------------------------------------------------------------------------------------------------------------------

############################################################################
#              Gravity Loads & Gravity Analysis
############################################################################


source gravity.tcl

 
############################################################################
#                       Eigenvalue Analysis                    			   
############################################################################

source eigenvalue.tcl




############################################################################
#              Recorders					                			   
############################################################################
 
#source recorder.tcl

	
#######################################################################################
#                                                                                     #
#                              Analysis Section			                              #
#                                                                                     #
#######################################################################################

############################################################################
#              Pushover Analysis                			   			   #
############################################################################
#source pushover.tcl
#source time_history.tcl


 
 
#wipe all;







