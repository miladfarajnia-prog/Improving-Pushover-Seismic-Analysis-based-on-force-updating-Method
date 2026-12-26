



# title: 20-Story Steel Moment Frame with Concentrated Plasticity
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

#
## Define type of analysis:  "pushover" = pushover
#set analysisType "pushover";
#	if {$analysisType == "pushover"} {
#		set dataDir Pushover-20-story-Output;	# name of output folder
#		file mkdir $dataDir;						# create output folder
#	}
# 	if {$analysisType == "dynamic"} {
#		set dataDir Dynamic-20-story-Output;   	# name of output folder
#		file mkdir $dataDir;  						# create output folder
#	}	
#

###################################################################################################
#          Define Building Geometry, Nodes, and Constraints											  
###################################################################################################


# define structure-geometry parameters and masses
source frame_geometry.tcl;
# while 1 {}

#---------------------------------------------------------------------------------------------------------------------------------	 
set g 9.806;				# acceleration due to gravity
#---------------------------------------------------------------------------------------------------------------------------------


# define nodes and assign masses to beam-column intersections of frame
source frame_nodes.tcl	

# while 1 {}
#
#---------------------------------------------------------------------------------------------------------------------------------


# define extra nodes for plastic hinge rotational springs
source node_hinges.tcl

# while 1 {}

#---------------------------------------------------------------------------------------------------------------------------------


#      equalDOF 62 623 1 2 
#      equalDOF 63 633 1 2 
#      equalDOF 64 643 1 2 
#      equalDOF 65 653 1 2 
#      equalDOF 66 663 1 2 
#      equalDOF 67 673 1 2 
#      equalDOF 68 683 1 2 
#      equalDOF 69 693 1 2 
#      equalDOF 610 6103 1 2 
#      equalDOF 611 6113 1 2 
       fix 12 1 1 0
#      fix 22 1 1 0
#      fix 32 1 1 0
#      fix 42 1 1 0
#      fix 52 1 1 0
#
       fix 13 1 1 0
#      fix 62 1 1 0
#      fix 63 1 1 0
#while 1 {}
#
#
#---------------------------------------------------------------------------------------------------------------------------------
 

	#all columns are pinned at base

      fix 11 1 1 0;  
	fix 21 1 1 0;
	fix 31 1 1 0;
	fix 41 1 1 0;
	fix 51 1 1 0;
	fix 61 1 1 0;	 
	fix 71 1 1 0;	# P-delta column is pinned
#while 1 {}
#---------------------------------------------------------------------------------------------------------------------------------
  

###################################################################################################
#          Define Section Properties and Elements													  
###################################################################################################


#----------------------section proprties------------------------------------------------------------------------------------------


source section_pro.tcl

# while 1 {}
#
#-----------------------geometric transformations of element----------------------------------------------------------------------------------------------------------
#

source element_elastic.tcl
# while 1 {}

DisplayModel2D NodeNumbers




###################################################################################################
#          Define Rotational Springs for Plastic Hinges												  
###################################################################################################

#source eigenvalue.tcl


#while 1 {}

#-----------------------column spring----------------------------------------------------------------------------------------------------------

source spring_beam.tcl
source spring_col.tcl

# while 1 {}

#while 1 {}
#############################################################################
#              Gravity Loads & Gravity Analysis
#############################################################################

source gravity.tcl

#############################################################################
#                       Eigenvalue Analysis                    			   
############################################################################
source eigenvalue.tcl
#while 1 {}


#source gravity.tcl

# while 1 {}


############################################################################
#              Recorders					                			   
############################################################################

#source recorder.tcl


#######################################################################################
#                                                                                     #
#                              Analysis Section			                              #
#                                                                                     #
#######################################################################################

# while 1 {}

############################################################################
#              Pushover Analysis                			   			   #
############################################################################

#source pushover.tcl
#
#
#wipe all;
#
#
