# the run file for run analysis

wipe all;							# clear memory of past model definitions
source 3.tcl;

######### pushover part #################
### note: at first, the amount of lateral load and mode shape should be calculated.

set algorithm Newton;
#set algorithm NewtonLineSearch;
#set algorithm ModifiedNewton;
#set algorithm KrylovNewton;
#set algorithm BFGS;
#set algorithm Broyden;
#
set system BandGeneral;
#set system BandSPD;
#set system ProfileSPD;
#set system SparseGeneral;
#set system UmfPack;
#set system SparseSPD;

#set tolerance 1e-8
set tolerance 1e-2

set iterations 10000;
#set Dmax [expr 0.10*$HBuilding];		# maximum displacement of pushover: 10% roof drift
set Dmax 0.0489;		# maximum displacement of pushover: 10% roof drift
set Dincr [expr 0.00001];				# displacement increment

source pushover.tcl;

wipe all;