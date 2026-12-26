# run IDA-bahrami rad

wipe all;

		
 # ground motion filename
set numberofdata 4233;
set dt 0.01;
set Dt_analysis 0.001 ;
#set algorithm Newton;
#set algorithm NewtonLineSearch;
#set algorithm ModifiedNewton;
#set algorithm KrylovNewton;
#set algorithm BFGS;
set algorithm Broyden;

#set tolerance 1e-8
set tolerance 1e-3

#set ii 24;
#set jj 28;

for {set ja 15} {$ja < 15.5} {incr ja 1} {
set x [expr $ja];
set n 4.0
if {$x==1} {
set i [expr $x/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==2} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==3} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==4} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==5} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==6} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==7} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==8} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==9} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==10} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==11} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==12} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==13} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==14} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==15} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==16} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==17} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==18} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==19} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==20} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==21} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==22} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==23} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==24} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==25} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==26} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==27} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==28} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==29} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==30} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==31} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==32} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==33} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==34} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==35} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==36} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==37} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==38} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==39} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==40} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==41} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==42} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==43} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==44} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==45} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==46} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==47} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==48} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==49} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==50} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==51} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==52} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==53} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==54} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==55} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==56} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==57} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} elseif {$x==58} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";
} elseif {$x==59} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";
} elseif {$x==60} {
set i [expr $ja/$n]
set scalefactIDA $i;
puts "i=$i";

} 
source 3.tcl;
source time_history.tcl

}
# wipe all;