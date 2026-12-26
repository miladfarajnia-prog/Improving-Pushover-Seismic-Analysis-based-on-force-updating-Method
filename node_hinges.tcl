




 set phlat511 [expr 0.0];          

      # define extra nodes for plastic hinge rotational springs
	# nodeID convention:  "xya" where x = Pier #, y = Floor #, a = location relative to beam-column joint
	# "a" convention: 2 = left; 3 = right;
	# "a" convention: 6 = below; 7 = above; 
	# column hinges at bottom of Story 1 (base)not needed because the all are pinned


#---------------column---------------------------------------------------------------------------------------------------------------------



#---------------top of basement-------------------------------------------------------------------------------------------------------------


	node 126 $Pier1 $Floor2;
	node 226 $Pier2 $Floor2;
	node 326 $Pier3 $Floor2;
	node 426 $Pier4 $Floor2;
	node 526 $Pier5 $Floor2;
 	node 626 $Pier6 $Floor2;
	node 726 $Pier7 $Floor2;	# zero-stiffness spring will be used on p-delta column



#---------------bottom of Story 1-----------------------------------------------------------------------------------------------------------


	node 127 $Pier1 $Floor2;
	node 227 $Pier2 $Floor2;
	node 327 $Pier3 $Floor2;
	node 427 $Pier4 $Floor2;
	node 527 $Pier5 $Floor2;
	node 627 $Pier6 $Floor2;
	node 727 $Pier7 $Floor2;	# zero-stiffness spring will be used on p-delta column



#---------------top of Story 1--------------------------------------------------------------------------------------------------------------

 
	node 136 $Pier1 $Floor3;
	node 236 $Pier2 $Floor3;
	node 336 $Pier3 $Floor3;
	node 436 $Pier4 $Floor3;
	node 536 $Pier5 $Floor3;
	node 636 $Pier6 $Floor3;
	node 736 $Pier7 $Floor3;	# zero-stiffness spring will be used on p-delta column



#---------------bottom of Story 2-----------------------------------------------------------------------------------------------------------


 	node 137 $Pier1 $Floor3;
	node 237 $Pier2 $Floor3;
	node 337 $Pier3 $Floor3;
	node 437 $Pier4 $Floor3;
	node 537 $Pier5 $Floor3;
	node 637 $Pier6 $Floor3;
	node 737 $Pier7 $Floor3;	# zero-stiffness spring will be used on p-delta column



#---------------top of Story 2--------------------------------------------------------------------------------------------------------------


	node 146 $Pier1 $Floor4;
	node 246 $Pier2 $Floor4;
	node 346 $Pier3 $Floor4;
	node 446 $Pier4 $Floor4;
	node 546 $Pier5 $Floor4;
	node 646 $Pier6 $Floor4;
	node 746 $Pier7 $Floor4;	# zero-stiffness spring will be used on p-delta column



#---------------bottom of Story 3-----------------------------------------------------------------------------------------------------------

 
	node 147 $Pier1 $Floor4;
	node 247 $Pier2 $Floor4;
	node 347 $Pier3 $Floor4;
	node 447 $Pier4 $Floor4;
	node 547 $Pier5 $Floor4;
	node 647 $Pier6 $Floor4;
	node 747 $Pier7 $Floor4;	# zero-stiffness spring will be used on p-delta column



#---------------top of Story 3--------------------------------------------------------------------------------------------------------------

 
	node 156 $Pier1 $Floor5;
	node 256 $Pier2 $Floor5;
	node 356 $Pier3 $Floor5;
	node 456 $Pier4 $Floor5;
	node 556 $Pier5 $Floor5;
	node 656 $Pier6 $Floor5;
	node 756 $Pier7 $Floor5;	# zero-stiffness spring will be used on p-delta column



#---------------bottom of Story 4-----------------------------------------------------------------------------------------------------------

 
	node 157 $Pier1 $Floor5;
	node 257 $Pier2 $Floor5;
	node 357 $Pier3 $Floor5;
	node 457 $Pier4 $Floor5;
	node 557 $Pier5 $Floor5;
	node 657 $Pier6 $Floor5;
	node 757 $Pier7 $Floor5;	# zero-stiffness spring will be used on p-delta column


#---------------top of Story 4--------------------------------------------------------------------------------------------------------------


	node 166 $Pier1 $Floor6;
	node 266 $Pier2 $Floor6;
	node 366 $Pier3 $Floor6;
	node 466 $Pier4 $Floor6;
	node 566 $Pier5 $Floor6;
	node 666 $Pier6 $Floor6;
	node 766 $Pier7 $Floor6;	# zero-stiffness spring will be used on p-delta column



#---------------bottom of Story 5-----------------------------------------------------------------------------------------------------------

 
	node 167 $Pier1 $Floor6;
	node 267 $Pier2 $Floor6;
	node 367 $Pier3 $Floor6;
	node 467 $Pier4 $Floor6;
	node 567 $Pier5 $Floor6;
	node 667 $Pier6 $Floor6;
	node 767 $Pier7 $Floor6;	# zero-stiffness spring will be used on p-delta column


#---------------top of Story 5--------------------------------------------------------------------------------------------------------------

 
	node 176 $Pier1 $Floor7;
	node 276 $Pier2 $Floor7;
	node 376 $Pier3 $Floor7;
	node 476 $Pier4 $Floor7;
	node 576 $Pier5 $Floor7;
	node 676 $Pier6 $Floor7;
	node 776 $Pier7 $Floor7;	# zero-stiffness spring will be used on p-delta column



#---------------bottom of Story 6-----------------------------------------------------------------------------------------------------------

 
	node 177 $Pier1 $Floor7;
	node 277 $Pier2 $Floor7;
	node 377 $Pier3 $Floor7;
	node 477 $Pier4 $Floor7;
	node 577 $Pier5 $Floor7;
	node 677 $Pier6 $Floor7;
	node 777 $Pier7 $Floor7;	# zero-stiffness spring will be used on p-delta column



#---------------top of Story 6--------------------------------------------------------------------------------------------------------------

 
	node 186 $Pier1 $Floor8;
	node 286 $Pier2 $Floor8;
	node 386 $Pier3 $Floor8;
	node 486 $Pier4 $Floor8;
	node 586 $Pier5 $Floor8;
	node 686 $Pier6 $Floor8;
	node 786 $Pier7 $Floor8;	# zero-stiffness spring will be used on p-delta column



#---------------bottom of Story 7-----------------------------------------------------------------------------------------------------------


	node 187 $Pier1 $Floor8;
	node 287 $Pier2 $Floor8;
	node 387 $Pier3 $Floor8;
	node 487 $Pier4 $Floor8;
	node 587 $Pier5 $Floor8;
	node 687 $Pier6 $Floor8;
	node 787 $Pier7 $Floor8;	# zero-stiffness spring will be used on p-delta column


#---------------top of Story 7--------------------------------------------------------------------------------------------------------------

 
	node 196 $Pier1 $Floor9;
	node 296 $Pier2 $Floor9;
	node 396 $Pier3 $Floor9;
	node 496 $Pier4 $Floor9;
	node 596 $Pier5 $Floor9;
	node 696 $Pier6 $Floor9;
	node 796 $Pier7 $Floor9;	# zero-stiffness spring will be used on p-delta column


#---------------bottom of Story 8-----------------------------------------------------------------------------------------------------------

 
	node 197 $Pier1 $Floor9;
	node 297 $Pier2 $Floor9;
	node 397 $Pier3 $Floor9;
	node 497 $Pier4 $Floor9;
	node 597 $Pier5 $Floor9;
	node 697 $Pier6 $Floor9;
	node 797 $Pier7 $Floor9;	# zero-stiffness spring will be used on p-delta column


#---------------top of Story 8--------------------------------------------------------------------------------------------------------------

 
	node 1106 $Pier1 $Floor10;
	node 2106 $Pier2 $Floor10;
	node 3106 $Pier3 $Floor10;
	node 4106 $Pier4 $Floor10;
	node 5106 $Pier5 $Floor10;
	node 6106 $Pier6 $Floor10;
	node 7106 $Pier7 $Floor10;	# zero-stiffness spring will be used on p-delta column


#---------------bottom of Story 9-----------------------------------------------------------------------------------------------------------

 
	node 1107 $Pier1 $Floor10;
	node 2107 $Pier2 $Floor10;
	node 3107 $Pier3 $Floor10;
	node 4107 $Pier4 $Floor10;
	node 5107 $Pier5 $Floor10;
	node 6107 $Pier6 $Floor10;
	node 7107 $Pier7 $Floor10;	# zero-stiffness spring will be used on p-delta column


#---------------top of Story 9--------------------------------------------------------------------------------------------------------------

 
	node 1116 $Pier1 $Floor11;
	node 2116 $Pier2 $Floor11;
	node 3116 $Pier3 $Floor11;
	node 4116 $Pier4 $Floor11;
	node 5116 $Pier5 $Floor11;
	node 6116 $Pier6 $Floor11;
	node 7116 $Pier7 $Floor11;	# zero-stiffness spring will be used on p-delta column



#---------------beam-----------------------------------------------------------------------------------------------------------------------


#---------------floor2-----------------------------------------------------------------------------------------------------------------------


	node 122 [expr $Pier1 + $phlat511] $Floor2;
	node 223 [expr $Pier2 - $phlat511] $Floor2;
	node 222 [expr $Pier2 + $phlat511] $Floor2;
	node 323 [expr $Pier3 - $phlat511] $Floor2;
	node 322 [expr $Pier3 + $phlat511] $Floor2;
	node 423 [expr $Pier4 - $phlat511] $Floor2;
 	node 422 [expr $Pier4 + $phlat511] $Floor2;     
 	node 523 [expr $Pier5 - $phlat511] $Floor2;     
 	node 522 [expr $Pier5 + $phlat511] $Floor2;     
 	node 623 [expr $Pier6 - $phlat511] $Floor2; 


    
#---------------floor3-----------------------------------------------------------------------------------------------------------------------
 	 
 
	node 132 [expr $Pier1 + $phlat511] $Floor3;
	node 233 [expr $Pier2 - $phlat511] $Floor3;
	node 232 [expr $Pier2 + $phlat511] $Floor3;
	node 333 [expr $Pier3 - $phlat511] $Floor3;
	node 332 [expr $Pier3 + $phlat511] $Floor3;
	node 433 [expr $Pier4 - $phlat511] $Floor3;
	node 432 [expr $Pier4 + $phlat511] $Floor3;     
	node 533 [expr $Pier5 - $phlat511] $Floor3;     
	node 532 [expr $Pier5 + $phlat511] $Floor3;
     	node 633 [expr $Pier6 - $phlat511] $Floor3;



#---------------floor4-----------------------------------------------------------------------------------------------------------------------

 
	node 142 [expr $Pier1 + $phlat511] $Floor4;
	node 243 [expr $Pier2 - $phlat511] $Floor4;
	node 242 [expr $Pier2 + $phlat511] $Floor4;
	node 343 [expr $Pier3 - $phlat511] $Floor4;
	node 342 [expr $Pier3 + $phlat511] $Floor4;
	node 443 [expr $Pier4 - $phlat511] $Floor4;
	node 442 [expr $Pier4 + $phlat511] $Floor4;     
	node 543 [expr $Pier5 - $phlat511] $Floor4;     
	node 542 [expr $Pier5 + $phlat511] $Floor4;     
	node 643 [expr $Pier6 - $phlat511] $Floor4;  



#---------------floor5-----------------------------------------------------------------------------------------------------------------------

 
	node 152 [expr $Pier1 + $phlat511] $Floor5;
	node 253 [expr $Pier2 - $phlat511] $Floor5;
	node 252 [expr $Pier2 + $phlat511] $Floor5;
	node 353 [expr $Pier3 - $phlat511] $Floor5;
	node 352 [expr $Pier3 + $phlat511] $Floor5;
	node 453 [expr $Pier4 - $phlat511] $Floor5;
	node 452 [expr $Pier4 + $phlat511] $Floor5;     
	node 553 [expr $Pier5 - $phlat511] $Floor5;     
	node 552 [expr $Pier5 + $phlat511] $Floor5;     
	node 653 [expr $Pier6 - $phlat511] $Floor5;  



#---------------floor6-----------------------------------------------------------------------------------------------------------------------


	node 162 [expr $Pier1 + $phlat511] $Floor6;
	node 263 [expr $Pier2 - $phlat511] $Floor6;
	node 262 [expr $Pier2 + $phlat511] $Floor6;
	node 363 [expr $Pier3 - $phlat511] $Floor6;
	node 362 [expr $Pier3 + $phlat511] $Floor6;
	node 463 [expr $Pier4 - $phlat511] $Floor6;
	node 462 [expr $Pier4 + $phlat511] $Floor6;     
	node 563 [expr $Pier5 - $phlat511] $Floor6;     
	node 562 [expr $Pier5 + $phlat511] $Floor6;     
	node 663 [expr $Pier6 - $phlat511] $Floor6;



#---------------floor7-----------------------------------------------------------------------------------------------------------------------
 

	node 172 [expr $Pier1 + $phlat511] $Floor7;
	node 273 [expr $Pier2 - $phlat511] $Floor7;
	node 272 [expr $Pier2 + $phlat511] $Floor7;
	node 373 [expr $Pier3 - $phlat511] $Floor7;
	node 372 [expr $Pier3 + $phlat511] $Floor7;
	node 473 [expr $Pier4 - $phlat511] $Floor7;
	node 472 [expr $Pier4 + $phlat511] $Floor7;     
	node 573 [expr $Pier5 - $phlat511] $Floor7;     
	node 572 [expr $Pier5 + $phlat511] $Floor7;     
	node 673 [expr $Pier6 - $phlat511] $Floor7; 



#---------------floor8-----------------------------------------------------------------------------------------------------------------------


	node 182 [expr $Pier1 + $phlat511] $Floor8;
	node 283 [expr $Pier2 - $phlat511] $Floor8;
	node 282 [expr $Pier2 + $phlat511] $Floor8;
	node 383 [expr $Pier3 - $phlat511] $Floor8;
	node 382 [expr $Pier3 + $phlat511] $Floor8;
	node 483 [expr $Pier4 - $phlat511] $Floor8;
	node 482 [expr $Pier4 + $phlat511] $Floor8;     
	node 583 [expr $Pier5 - $phlat511] $Floor8;     
	node 582 [expr $Pier5 + $phlat511] $Floor8;     
	node 683 [expr $Pier6 - $phlat511] $Floor8; 



#---------------floor9-----------------------------------------------------------------------------------------------------------------------


	node 192 [expr $Pier1 + $phlat511] $Floor9;
	node 293 [expr $Pier2 - $phlat511] $Floor9;
	node 292 [expr $Pier2 + $phlat511] $Floor9;
	node 393 [expr $Pier3 - $phlat511] $Floor9;
	node 392 [expr $Pier3 + $phlat511] $Floor9;
	node 493 [expr $Pier4 - $phlat511] $Floor9;
	node 492 [expr $Pier4 + $phlat511] $Floor9;     
	node 593 [expr $Pier5 - $phlat511] $Floor9;     
	node 592 [expr $Pier5 + $phlat511] $Floor9;     
	node 693 [expr $Pier6 - $phlat511] $Floor9;



#---------------floor10-----------------------------------------------------------------------------------------------------------------------

 
	node 1102 [expr $Pier1 + $phlat511] $Floor10;
	node 2103 [expr $Pier2 - $phlat511] $Floor10;
	node 2102 [expr $Pier2 + $phlat511] $Floor10;
	node 3103 [expr $Pier3 - $phlat511] $Floor10;
	node 3102 [expr $Pier3 + $phlat511] $Floor10;
	node 4103 [expr $Pier4 - $phlat511] $Floor10;
	node 4102 [expr $Pier4 + $phlat511] $Floor10;     
	node 5103 [expr $Pier5 - $phlat511] $Floor10;     
	node 5102 [expr $Pier5 + $phlat511] $Floor10;     
	node 6103 [expr $Pier6 - $phlat511] $Floor10; 



#---------------floor11-----------------------------------------------------------------------------------------------------------------------


	node 1112 [expr $Pier1 + $phlat511] $Floor11;
	node 2113 [expr $Pier2 - $phlat511] $Floor11;
	node 2112 [expr $Pier2 + $phlat511] $Floor11;
	node 3113 [expr $Pier3 - $phlat511] $Floor11;
	node 3112 [expr $Pier3 + $phlat511] $Floor11;
	node 4113 [expr $Pier4 - $phlat511] $Floor11;
	node 4112 [expr $Pier4 + $phlat511] $Floor11;     
	node 5113 [expr $Pier5 - $phlat511] $Floor11;     
	node 5112 [expr $Pier5 + $phlat511] $Floor11;     
	node 6113 [expr $Pier6 - $phlat511] $Floor11; 



