






# set up geometric transformations of element
	set PDeltaTransf 1;
	geomTransf PDelta $PDeltaTransf; 	# PDelta transformation

#--------------------------------------------------------------------------------------------------------------------------------- 
# define elastic column elements using "element" command
	# command: element elasticBeamColumn $eleID $iNode $jNode $A $E $I $transfID
	# eleID convention:  "1xy01" where 1 = col, x = Pier #, y = Story #

# the numbers of element changed with 01 at the end of them until to be not similar to numbers of hinges and nodes

#-------------------Columns -----------------------------------------------------------------------------------------------------


#-------------------basement 2-----------------------------------------------------------------------------------------------------
	                                                                                                                          
                                                                                                                                 
	element elasticBeamColumn  11101  11 126 $Acol_1 $Es $Icol_1mod  $PDeltaTransf;     # Pier 1
	element elasticBeamColumn  12101  21 226 $Acol_6 $Es $Icol_6mod  $PDeltaTransf;     # Pier 2
	element elasticBeamColumn  13101  31 326 $Acol_6 $Es $Icol_6mod  $PDeltaTransf;     # Pier 3
	element elasticBeamColumn  14101  41 426 $Acol_6 $Es $Icol_6mod  $PDeltaTransf;     # Pier 4
	element elasticBeamColumn  15101  51 526 $Acol_6 $Es $Icol_6mod  $PDeltaTransf;	    # Pier 5
	element elasticBeamColumn  16101  61 626 $Acol_1 $Es $Icol_1mod  $PDeltaTransf;     # Pier 6


#--------------------basement 1-----------------------------------------------------------------------------------------------


	element elasticBeamColumn  11201  127 136 $Acol_1 $Es $Icol_1mod  $PDeltaTransf;	 
	element elasticBeamColumn  12201  227 236 $Acol_6 $Es $Icol_6mod  $PDeltaTransf;	 
	element elasticBeamColumn  13201  327 336 $Acol_6 $Es $Icol_6mod  $PDeltaTransf; 
	element elasticBeamColumn  14201  427 436 $Acol_6 $Es $Icol_6mod  $PDeltaTransf; 
	element elasticBeamColumn  15201  527 536 $Acol_6 $Es $Icol_6mod  $PDeltaTransf;	 
	element elasticBeamColumn  16201  627 636 $Acol_1 $Es $Icol_1mod  $PDeltaTransf; 


#--------------------Columns Story 1-----------------------------------------------------------------------------------------------

 	 
	element elasticBeamColumn  11301  137 146 $Acol_1 $Es $Icol_1mod  $PDeltaTransf;	 
	element elasticBeamColumn  12301  237 246 $Acol_6 $Es $Icol_6mod  $PDeltaTransf;	 
	element elasticBeamColumn  13301  337 346 $Acol_6 $Es $Icol_6mod  $PDeltaTransf;	  
	element elasticBeamColumn  14301  437 446 $Acol_6 $Es $Icol_6mod  $PDeltaTransf;	
	element elasticBeamColumn  15301  537 546 $Acol_6 $Es $Icol_6mod  $PDeltaTransf;	 
	element elasticBeamColumn  16301  637 646 $Acol_1 $Es $Icol_1mod  $PDeltaTransf;	 


#--------------------Columns Story 2-----------------------------------------------------------------------------------------------

 	 
	element elasticBeamColumn  11401  147 156 $Acol_1 $Es $Icol_1mod  $PDeltaTransf; 
	element elasticBeamColumn  12401  247 256 $Acol_6 $Es $Icol_6mod  $PDeltaTransf;	 
	element elasticBeamColumn  13401  347 356 $Acol_6 $Es $Icol_6mod  $PDeltaTransf; 
	element elasticBeamColumn  14401  447 456 $Acol_6 $Es $Icol_6mod  $PDeltaTransf; 
	element elasticBeamColumn  15401  547 556 $Acol_6 $Es $Icol_6mod  $PDeltaTransf; 
	element elasticBeamColumn  16401  647 656 $Acol_2 $Es $Icol_2mod  $PDeltaTransf;	 


#--------------------Columns Story 3-----------------------------------------------------------------------------------------------

 	 
	element elasticBeamColumn  11501  157 166 $Acol_2 $Es $Icol_2mod  $PDeltaTransf; 
	element elasticBeamColumn  12501  257 266 $Acol_6 $Es $Icol_6mod  $PDeltaTransf;	 
	element elasticBeamColumn  13501  357 366 $Acol_6 $Es $Icol_6mod  $PDeltaTransf;  
	element elasticBeamColumn  14501  457 466 $Acol_6 $Es $Icol_6mod  $PDeltaTransf;  
	element elasticBeamColumn  15501  557 566 $Acol_6 $Es $Icol_6mod  $PDeltaTransf; 
	element elasticBeamColumn  16501  657 666 $Acol_2 $Es $Icol_2mod  $PDeltaTransf; 


#--------------------Columns Story 4-----------------------------------------------------------------------------------------------

 	 
	element elasticBeamColumn  11601  167 176 $Acol_2 $Es $Icol_2mod  $PDeltaTransf; 
	element elasticBeamColumn  12601  267 276 $Acol_6 $Es $Icol_6mod  $PDeltaTransf;	 
	element elasticBeamColumn  13601  367 376 $Acol_6 $Es $Icol_6mod  $PDeltaTransf; 
	element elasticBeamColumn  14601  467 476 $Acol_6 $Es $Icol_6mod  $PDeltaTransf; 
	element elasticBeamColumn  15601  567 576 $Acol_6 $Es $Icol_6mod  $PDeltaTransf; 
	element elasticBeamColumn  16601  667 676 $Acol_2 $Es $Icol_2mod  $PDeltaTransf;	 


#--------------------Columns Story 5-----------------------------------------------------------------------------------------------

 	 
	element elasticBeamColumn  11701  177 186 $Acol_2 $Es $Icol_2mod  $PDeltaTransf; 
	element elasticBeamColumn  12701  277 286 $Acol_6 $Es $Icol_6mod  $PDeltaTransf;	 
	element elasticBeamColumn  13701  377 386 $Acol_7 $Es $Icol_7mod  $PDeltaTransf;        
	element elasticBeamColumn  14701  477 486 $Acol_7 $Es $Icol_7mod  $PDeltaTransf;        
	element elasticBeamColumn  15701  577 586 $Acol_6 $Es $Icol_6mod  $PDeltaTransf; 
	element elasticBeamColumn  16701  677 686 $Acol_3 $Es $Icol_3mod  $PDeltaTransf;	  


#--------------------Columns Story 6-----------------------------------------------------------------------------------------------

 	 
	element elasticBeamColumn  11801  187 196 $Acol_3 $Es $Icol_3mod  $PDeltaTransf; 
	element elasticBeamColumn  12801  287 296 $Acol_7 $Es $Icol_7mod  $PDeltaTransf;	 
	element elasticBeamColumn  13801  387 396 $Acol_7 $Es $Icol_7mod  $PDeltaTransf; 
	element elasticBeamColumn  14801  487 496 $Acol_7 $Es $Icol_7mod  $PDeltaTransf; 
	element elasticBeamColumn  15801  587 596 $Acol_7 $Es $Icol_7mod  $PDeltaTransf; 
	element elasticBeamColumn  16801  687 696 $Acol_3 $Es $Icol_3mod  $PDeltaTransf;	 


#--------------------Columns Story 7-----------------------------------------------------------------------------------------------

 	 
	element elasticBeamColumn  11901  197 110600 $Acol_3 $Es $Icol_3mod  $PDeltaTransf; 
	element elasticBeamColumn  12901  297 210600 $Acol_7 $Es $Icol_7mod  $PDeltaTransf;	 
	element elasticBeamColumn  13901  397 310600 $Acol_7 $Es $Icol_7mod  $PDeltaTransf;  
	element elasticBeamColumn  14901  497 410600 $Acol_7 $Es $Icol_7mod  $PDeltaTransf;  
	element elasticBeamColumn  15901  597 510600 $Acol_7 $Es $Icol_7mod  $PDeltaTransf; 
	element elasticBeamColumn  16901  697 610600 $Acol_3 $Es $Icol_3mod  $PDeltaTransf;   


#--------------------Columns Story 8-----------------------------------------------------------------------------------------------

 	 
	element elasticBeamColumn  111001  110700 111600 $Acol_3 $Es $Icol_3mod  $PDeltaTransf; 
	element elasticBeamColumn  121001  210700 211600 $Acol_7 $Es $Icol_7mod  $PDeltaTransf;	 
	element elasticBeamColumn  131001  310700 311600 $Acol_7 $Es $Icol_7mod  $PDeltaTransf; 
	element elasticBeamColumn  141001  410700 411600 $Acol_7 $Es $Icol_7mod  $PDeltaTransf; 
	element elasticBeamColumn  151001  510700 511600 $Acol_7 $Es $Icol_7mod  $PDeltaTransf; 
	element elasticBeamColumn  161001  610700 611600 $Acol_3 $Es $Icol_3mod  $PDeltaTransf;	 


#--------------------Columns Story 9-----------------------------------------------------------------------------------------------

 	 
	element elasticBeamColumn  111101  111700 112600 $Acol_3 $Es $Icol_3mod  $PDeltaTransf; 
	element elasticBeamColumn  121101  211700 212600 $Acol_7 $Es $Icol_7mod  $PDeltaTransf;	 
	element elasticBeamColumn  131101  311700 312600 $Acol_7 $Es $Icol_7mod  $PDeltaTransf; 
	element elasticBeamColumn  141101  411700 412600 $Acol_7 $Es $Icol_7mod  $PDeltaTransf; 
	element elasticBeamColumn  151101  511700 512600 $Acol_7 $Es $Icol_7mod  $PDeltaTransf; 
	element elasticBeamColumn  161101  611700 612600 $Acol_3 $Es $Icol_3mod  $PDeltaTransf;


#--------------------Columns Story 10-----------------------------------------------------------------------------------------------

 	 
	element elasticBeamColumn  111201  112700 113600 $Acol_3 $Es $Icol_3mod  $PDeltaTransf; 
	element elasticBeamColumn  121201  212700 213600 $Acol_7 $Es $Icol_7mod  $PDeltaTransf;	 
	element elasticBeamColumn  131201  312700 313600 $Acol_7 $Es $Icol_7mod  $PDeltaTransf; 
	element elasticBeamColumn  141201  412700 413600 $Acol_7 $Es $Icol_7mod  $PDeltaTransf; 
	element elasticBeamColumn  151201  512700 513600 $Acol_7 $Es $Icol_7mod  $PDeltaTransf; 
	element elasticBeamColumn  161201  612700 613600 $Acol_3 $Es $Icol_3mod  $PDeltaTransf;	


#--------------------Columns Story 11-----------------------------------------------------------------------------------------------

 	 
	element elasticBeamColumn  111301  113700 114600 $Acol_3 $Es $Icol_3mod  $PDeltaTransf; 
	element elasticBeamColumn  121301  213700 214600 $Acol_7 $Es $Icol_7mod  $PDeltaTransf;	 
	element elasticBeamColumn  131301  313700 314600 $Acol_8 $Es $Icol_8mod  $PDeltaTransf; 
	element elasticBeamColumn  141301  413700 414600 $Acol_8 $Es $Icol_8mod  $PDeltaTransf; 
	element elasticBeamColumn  151301  513700 514600 $Acol_7 $Es $Icol_7mod  $PDeltaTransf; 
	element elasticBeamColumn  161301  613700 614600 $Acol_3 $Es $Icol_3mod  $PDeltaTransf;	


#--------------------Columns Story 12-----------------------------------------------------------------------------------------------

 	 
	element elasticBeamColumn  111401  114700 115600 $Acol_3 $Es $Icol_3mod  $PDeltaTransf; 
	element elasticBeamColumn  121401  214700 215600 $Acol_8 $Es $Icol_8mod  $PDeltaTransf;	 
	element elasticBeamColumn  131401  314700 315600 $Acol_8 $Es $Icol_8mod  $PDeltaTransf; 
	element elasticBeamColumn  141401  414700 415600 $Acol_8 $Es $Icol_8mod  $PDeltaTransf; 
	element elasticBeamColumn  151401  514700 515600 $Acol_8 $Es $Icol_8mod  $PDeltaTransf; 
	element elasticBeamColumn  161401  614700 615600 $Acol_3 $Es $Icol_3mod  $PDeltaTransf;	


#--------------------Columns Story 13-----------------------------------------------------------------------------------------------

 	 
	element elasticBeamColumn  111501  115700 116600 $Acol_3 $Es $Icol_3mod  $PDeltaTransf; 
	element elasticBeamColumn  121501  215700 216600 $Acol_8 $Es $Icol_8mod  $PDeltaTransf;	 
	element elasticBeamColumn  131501  315700 316600 $Acol_8 $Es $Icol_8mod  $PDeltaTransf; 
	element elasticBeamColumn  141501  415700 416600 $Acol_8 $Es $Icol_8mod  $PDeltaTransf; 
	element elasticBeamColumn  151501  515700 516600 $Acol_8 $Es $Icol_8mod  $PDeltaTransf; 
	element elasticBeamColumn  161501  615700 616600 $Acol_3 $Es $Icol_3mod  $PDeltaTransf;


#--------------------Columns Story 14-----------------------------------------------------------------------------------------------

 	 
	element elasticBeamColumn  111601  116700 117600 $Acol_3 $Es $Icol_3mod  $PDeltaTransf; 
	element elasticBeamColumn  121601  216700 217600 $Acol_8 $Es $Icol_8mod  $PDeltaTransf;	 
	element elasticBeamColumn  131601  316700 317600 $Acol_9 $Es $Icol_9mod  $PDeltaTransf; 
	element elasticBeamColumn  141601  416700 417600 $Acol_9 $Es $Icol_9mod  $PDeltaTransf; 
	element elasticBeamColumn  151601  516700 517600 $Acol_8 $Es $Icol_8mod  $PDeltaTransf; 
	element elasticBeamColumn  161601  616700 617600 $Acol_4 $Es $Icol_4mod  $PDeltaTransf;	


#--------------------Columns Story 15-----------------------------------------------------------------------------------------------

 	 
	element elasticBeamColumn  111701  117700 118600 $Acol_4 $Es $Icol_4mod  $PDeltaTransf; 
	element elasticBeamColumn  121701  217700 218600 $Acol_9 $Es $Icol_9mod  $PDeltaTransf;	 
	element elasticBeamColumn  131701  317700 318600 $Acol_9 $Es $Icol_9mod  $PDeltaTransf; 
	element elasticBeamColumn  141701  417700 418600 $Acol_9 $Es $Icol_9mod  $PDeltaTransf; 
	element elasticBeamColumn  151701  517700 518600 $Acol_9 $Es $Icol_9mod  $PDeltaTransf; 
	element elasticBeamColumn  161701  617700 618600 $Acol_4 $Es $Icol_4mod  $PDeltaTransf;	


#--------------------Columns Story 16-----------------------------------------------------------------------------------------------

 	 
	element elasticBeamColumn  111801  118700 119600 $Acol_4 $Es $Icol_4mod  $PDeltaTransf; 
	element elasticBeamColumn  121801  218700 219600 $Acol_9 $Es $Icol_9mod  $PDeltaTransf;	 
	element elasticBeamColumn  131801  318700 319600 $Acol_9 $Es $Icol_9mod  $PDeltaTransf; 
	element elasticBeamColumn  141801  418700 419600 $Acol_9 $Es $Icol_9mod  $PDeltaTransf; 
	element elasticBeamColumn  151801  518700 519600 $Acol_9 $Es $Icol_9mod  $PDeltaTransf; 
	element elasticBeamColumn  161801  618700 619600 $Acol_4 $Es $Icol_4mod  $PDeltaTransf;	


#--------------------Columns Story 17-----------------------------------------------------------------------------------------------

 	 
	element elasticBeamColumn  111901  119700 120600 $Acol_4  $Es $Icol_4mod   $PDeltaTransf; 
	element elasticBeamColumn  121901  219700 220600 $Acol_9  $Es $Icol_9mod   $PDeltaTransf;	 
	element elasticBeamColumn  131901  319700 320600 $Acol_10 $Es $Icol_10mod  $PDeltaTransf; 
	element elasticBeamColumn  141901  419700 420600 $Acol_10 $Es $Icol_10mod  $PDeltaTransf; 
	element elasticBeamColumn  151901  519700 520600 $Acol_9  $Es $Icol_9mod   $PDeltaTransf; 
	element elasticBeamColumn  161901  619700 620600 $Acol_4  $Es $Icol_4mod   $PDeltaTransf;


#--------------------Columns Story 18-----------------------------------------------------------------------------------------------

 	 
	element elasticBeamColumn  112001  120700 121600 $Acol_4  $Es $Icol_4mod   $PDeltaTransf; 
	element elasticBeamColumn  122001  220700 221600 $Acol_10 $Es $Icol_10mod  $PDeltaTransf;	 
	element elasticBeamColumn  132001  320700 321600 $Acol_10 $Es $Icol_10mod  $PDeltaTransf; 
	element elasticBeamColumn  142001  420700 421600 $Acol_10 $Es $Icol_10mod  $PDeltaTransf; 
	element elasticBeamColumn  152001  520700 521600 $Acol_10 $Es $Icol_10mod  $PDeltaTransf; 
	element elasticBeamColumn  162001  620700 621600 $Acol_4  $Es $Icol_4mod   $PDeltaTransf;	


#--------------------Columns Story 19-----------------------------------------------------------------------------------------------

 	 
	element elasticBeamColumn  112101  121700 122600 $Acol_4  $Es $Icol_4mod   $PDeltaTransf; 
	element elasticBeamColumn  122101  221700 222600 $Acol_10 $Es $Icol_10mod  $PDeltaTransf;	 
	element elasticBeamColumn  132101  321700 322600 $Acol_11 $Es $Icol_11mod  $PDeltaTransf; 
	element elasticBeamColumn  142101  421700 422600 $Acol_11 $Es $Icol_11mod  $PDeltaTransf; 
	element elasticBeamColumn  152101  521700 522600 $Acol_10 $Es $Icol_10mod  $PDeltaTransf; 
	element elasticBeamColumn  162101  621700 622600 $Acol_5  $Es $Icol_5mod   $PDeltaTransf;	


#--------------------Columns Story 20-----------------------------------------------------------------------------------------------

 	 
	element elasticBeamColumn  112201  122700 123600 $Acol_5  $Es $Icol_5mod   $PDeltaTransf; 
	element elasticBeamColumn  122201  222700 223600 $Acol_11 $Es $Icol_11mod  $PDeltaTransf;	 
	element elasticBeamColumn  132201  322700 323600 $Acol_11 $Es $Icol_11mod  $PDeltaTransf; 
	element elasticBeamColumn  142201  422700 423600 $Acol_11 $Es $Icol_11mod  $PDeltaTransf; 
	element elasticBeamColumn  152201  522700 523600 $Acol_11 $Es $Icol_11mod  $PDeltaTransf; 
	element elasticBeamColumn  162201  622700 623600 $Acol_5  $Es $Icol_5mod  $PDeltaTransf;				

#-----------------------------------------------------------------------------------------------------------------------------------


# define elastic beam elements
	# eleID convention:  "2xy" where 2 = beam, x = Bay #, y = Floor #


#---------------Beams floor 2---------------------------------------------------------------------------------------------------------
	

	element elasticBeamColumn  21201  122 223 $Abeam_1 $Es $Ibeam_1mod $PDeltaTransf;
	element elasticBeamColumn  22201  222 323 $Abeam_1 $Es $Ibeam_1mod $PDeltaTransf;
	element elasticBeamColumn  23201  322 423 $Abeam_1 $Es $Ibeam_1mod $PDeltaTransf;
	element elasticBeamColumn  24201  422 523 $Abeam_1 $Es $Ibeam_1mod $PDeltaTransf;
	element elasticBeamColumn  25201  522 623 $Abeam_1 $Es $Ibeam_1mod $PDeltaTransf;

#---------------Beams floor 3---------------------------------------------------------------------------------------------------------
	

	element elasticBeamColumn  21301  132 233 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  22301  232 333 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  23301  332 433 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  24301  432 533 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  25301  532 633 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;


#---------------Beams floor 4---------------------------------------------------------------------------------------------------------
	

	element elasticBeamColumn  21401  142 243 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  22401  242 343 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  23401  342 443 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  24401  442 543 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  25401  542 643 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;


#---------------Beams floor 5---------------------------------------------------------------------------------------------------------
	

	element elasticBeamColumn  21501  152 253 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  22501  252 353 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  23501  352 453 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  24501  452 553 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  25501  552 653 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;

	
	
#---------------Beams floor 6---------------------------------------------------------------------------------------------------------
	

	element elasticBeamColumn  21601  162 263 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  22601  262 363 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  23601  362 463 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  24601  462 563 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  25601  562 663 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;

	
#---------------Beams floor 7---------------------------------------------------------------------------------------------------------
	

	element elasticBeamColumn  21701  172 273 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  22701  272 373 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  23701  372 473 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  24701  472 573 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  25701  572 673 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;

	
#---------------Beams floor 8---------------------------------------------------------------------------------------------------------
	

	element elasticBeamColumn  21801  182 283 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;
	element elasticBeamColumn  22801  282 383 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;
	element elasticBeamColumn  23801  382 483 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;
	element elasticBeamColumn  24801  482 583 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;
	element elasticBeamColumn  25801  582 683 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;


#---------------Beams floor 9---------------------------------------------------------------------------------------------------------
	

	element elasticBeamColumn  21901  192 293 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;
	element elasticBeamColumn  22901  292 393 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;
	element elasticBeamColumn  23901  392 493 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;
	element elasticBeamColumn  24901  492 593 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;
	element elasticBeamColumn  25901  592 693 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;


#---------------Beams floor 10---------------------------------------------------------------------------------------------------------
	

	element elasticBeamColumn  211001  110200 210300 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;
	element elasticBeamColumn  221001  210200 310300 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;
	element elasticBeamColumn  231001  310200 410300 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;
	element elasticBeamColumn  241001  410200 510300 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;
	element elasticBeamColumn  251001  510200 610300 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;


#---------------Beams floor 11---------------------------------------------------------------------------------------------------------
	

	element elasticBeamColumn  211101  111200 211300 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;
	element elasticBeamColumn  221101  211200 311300 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;
	element elasticBeamColumn  231101  311200 411300 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;
	element elasticBeamColumn  241101  411200 511300 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;
	element elasticBeamColumn  251101  511200 611300 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;


#---------------Beams floor 12---------------------------------------------------------------------------------------------------------
	

	element elasticBeamColumn  211201  112200 212300 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;
	element elasticBeamColumn  221201  212200 312300 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;
	element elasticBeamColumn  231201  312200 412300 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;
	element elasticBeamColumn  241201  412200 512300 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;
	element elasticBeamColumn  251201  512200 612300 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;


#---------------Beams floor 13---------------------------------------------------------------------------------------------------------
	

	element elasticBeamColumn  211301  113200 213300 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;
	element elasticBeamColumn  221301  213200 313300 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;
	element elasticBeamColumn  231301  313200 413300 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;
	element elasticBeamColumn  241301  413200 513300 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;
	element elasticBeamColumn  251301  513200 613300 $Abeam_3 $Es $Ibeam_3mod $PDeltaTransf;


#---------------Beams floor 14---------------------------------------------------------------------------------------------------------
	

	element elasticBeamColumn  211401  114200 214300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  221401  214200 314300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  231401  314200 414300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  241401  414200 514300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  251401  514200 614300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;


#---------------Beams floor 15---------------------------------------------------------------------------------------------------------
	

	element elasticBeamColumn  211501  115200 215300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  221501  215200 315300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  231501  315200 415300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  241501  415200 515300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  251501  515200 615300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;


#---------------Beams floor 16---------------------------------------------------------------------------------------------------------
	

	element elasticBeamColumn  211601  116200 216300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  221601  216200 316300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  231601  316200 416300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  241601  416200 516300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  251601  516200 616300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;


#---------------Beams floor 17---------------------------------------------------------------------------------------------------------
	

	element elasticBeamColumn  211701  117200 217300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  221701  217200 317300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  231701  317200 417300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  241701  417200 517300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  251701  517200 617300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;


#---------------Beams floor 18---------------------------------------------------------------------------------------------------------
	

	element elasticBeamColumn  211801  118200 218300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  221801  218200 318300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  231801  318200 418300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  241801  418200 518300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  251801  518200 618300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;


#---------------Beams floor 19---------------------------------------------------------------------------------------------------------
	

	element elasticBeamColumn  211901  119200 219300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  221901  219200 319300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  231901  319200 419300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  241901  419200 519300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;
	element elasticBeamColumn  251901  519200 619300 $Abeam_2 $Es $Ibeam_2mod $PDeltaTransf;


#---------------Beams floor 20---------------------------------------------------------------------------------------------------------
	

	element elasticBeamColumn  212001  120200 220300 $Abeam_4 $Es $Ibeam_4mod $PDeltaTransf;
	element elasticBeamColumn  222001  220200 320300 $Abeam_4 $Es $Ibeam_4mod $PDeltaTransf;
	element elasticBeamColumn  232001  320200 420300 $Abeam_4 $Es $Ibeam_4mod $PDeltaTransf;
	element elasticBeamColumn  242001  420200 520300 $Abeam_4 $Es $Ibeam_4mod $PDeltaTransf;
	element elasticBeamColumn  252001  520200 620300 $Abeam_4 $Es $Ibeam_4mod $PDeltaTransf;


#---------------Beams floor 21---------------------------------------------------------------------------------------------------------
	

	element elasticBeamColumn  212101  121200 221300 $Abeam_4 $Es $Ibeam_4mod $PDeltaTransf;
	element elasticBeamColumn  222101  221200 321300 $Abeam_4 $Es $Ibeam_4mod $PDeltaTransf;
	element elasticBeamColumn  232101  321200 421300 $Abeam_4 $Es $Ibeam_4mod $PDeltaTransf;
	element elasticBeamColumn  242101  421200 521300 $Abeam_4 $Es $Ibeam_4mod $PDeltaTransf;
	element elasticBeamColumn  252101  521200 621300 $Abeam_4 $Es $Ibeam_4mod $PDeltaTransf;


#---------------Beams floor 22---------------------------------------------------------------------------------------------------------
	

	element elasticBeamColumn  212201  122200 222300 $Abeam_5 $Es $Ibeam_5mod $PDeltaTransf;
	element elasticBeamColumn  222201  222200 322300 $Abeam_5 $Es $Ibeam_5mod $PDeltaTransf;
	element elasticBeamColumn  232201  322200 422300 $Abeam_5 $Es $Ibeam_5mod $PDeltaTransf;
	element elasticBeamColumn  242201  422200 522300 $Abeam_5 $Es $Ibeam_5mod $PDeltaTransf;
	element elasticBeamColumn  252201  522200 622300 $Abeam_5 $Es $Ibeam_5mod $PDeltaTransf;


#---------------Beams floor 23---------------------------------------------------------------------------------------------------------
	

	element elasticBeamColumn  212301  123200 223300 $Abeam_6 $Es $Ibeam_6mod $PDeltaTransf;
	element elasticBeamColumn  222301  223200 323300 $Abeam_6 $Es $Ibeam_6mod $PDeltaTransf;
	element elasticBeamColumn  232301  323200 423300 $Abeam_6 $Es $Ibeam_6mod $PDeltaTransf;
	element elasticBeamColumn  242301  423200 523300 $Abeam_6 $Es $Ibeam_6mod $PDeltaTransf;
	element elasticBeamColumn  252301  523200 623300 $Abeam_6 $Es $Ibeam_6mod $PDeltaTransf;


#---------------- p-delta columns -----------------------------------------------------------------------------------------------------

	
 	set TrussMatID 600;		 
	set Arigid 10.0;		 
	set Irigid 100.0;	 
	uniaxialMaterial Elastic $TrussMatID $Es;		 
	 

#--------------------------------------------------------------------------------------------------------------------------------------

     
      # command: element truss $eleID $iNode $jNode $A $materialID
	# eleID convention:  6xy, 6 = truss link, x = Bay #, y = Floor #



	element truss  662 62 72 $Arigid $TrussMatID;	# Floor 2
	element truss  663 63 73 $Arigid $TrussMatID;	# Floor 3
	element truss  664 64 74 $Arigid $TrussMatID;	# Floor 4
	element truss  665 65 75 $Arigid $TrussMatID;	# Floor 5
	element truss  666 66 76 $Arigid $TrussMatID;	# Floor 6
	element truss  667 67 77 $Arigid $TrussMatID;	# Floor 7
	element truss  668 68 78 $Arigid $TrussMatID;	# Floor 8
	element truss  669 69 79 $Arigid $TrussMatID;	# Floor 9
	element truss  6610 6100 7100 $Arigid $TrussMatID;	# Floor 10
	element truss  6611 6110 7110 $Arigid $TrussMatID;	# Floor 11
	element truss  6612 6120 7120 $Arigid $TrussMatID;	# Floor 12
	element truss  6613 6130 7130 $Arigid $TrussMatID;	# Floor 13
	element truss  6614 6140 7140 $Arigid $TrussMatID;	# Floor 14
	element truss  6615 6150 7150 $Arigid $TrussMatID;	# Floor 15
	element truss  6616 6160 7160 $Arigid $TrussMatID;	# Floor 16
	element truss  6617 6170 7170 $Arigid $TrussMatID;	# Floor 17
	element truss  6618 6180 7180 $Arigid $TrussMatID;	# Floor 18
	element truss  6619 6190 7190 $Arigid $TrussMatID;	# Floor 19
	element truss  6620 6200 7200 $Arigid $TrussMatID;	# Floor 20
	element truss  6621 6210 7210 $Arigid $TrussMatID;	# Floor 21
	element truss  6622 6220 7220 $Arigid $TrussMatID;	# Floor 22
	element truss  6623 6230 7230 $Arigid $TrussMatID;	# Floor 23


#----------------------------------------------------------------------------------------------------------------------------------
	
	# p-delta columns
	# eleID convention:  7xy, 7 = p-delta columns, x = Pier #, y = Story #


	element elasticBeamColumn  771  71  726 $Arigid $Es $Irigid $PDeltaTransf;	# basement 2
	element elasticBeamColumn  772  727 736 $Arigid $Es $Irigid $PDeltaTransf;	# basemnet 1
	element elasticBeamColumn  773  737 746 $Arigid $Es $Irigid $PDeltaTransf;	# Story 1
	element elasticBeamColumn  774  747 756 $Arigid $Es $Irigid $PDeltaTransf;	# Story 2
	element elasticBeamColumn  775  757 766 $Arigid $Es $Irigid $PDeltaTransf;	# Story 3
	element elasticBeamColumn  776  767 776 $Arigid $Es $Irigid $PDeltaTransf;	# Story 4
	element elasticBeamColumn  777  777 786 $Arigid $Es $Irigid $PDeltaTransf;	# Story 5
	element elasticBeamColumn  778  787 796 $Arigid $Es $Irigid $PDeltaTransf;	# Story 6
	element elasticBeamColumn  779  797 710600 $Arigid $Es $Irigid $PDeltaTransf;	# Story 7
	element elasticBeamColumn  7710  710700 711600 $Arigid $Es $Irigid $PDeltaTransf;	# Story 8
	element elasticBeamColumn  7711  711700 712600 $Arigid $Es $Irigid $PDeltaTransf;	# Story 9
	element elasticBeamColumn  7712  712700 713600 $Arigid $Es $Irigid $PDeltaTransf;	# Story 10
	element elasticBeamColumn  7713  713700 714600 $Arigid $Es $Irigid $PDeltaTransf;	# Story 11
	element elasticBeamColumn  7714  714700 715600 $Arigid $Es $Irigid $PDeltaTransf;	# Story 12
	element elasticBeamColumn  7715  715700 716600 $Arigid $Es $Irigid $PDeltaTransf;	# Story 13
	element elasticBeamColumn  7716  716700 717600 $Arigid $Es $Irigid $PDeltaTransf;	# Story 14
	element elasticBeamColumn  7717  717700 718600 $Arigid $Es $Irigid $PDeltaTransf;	# Story 15
	element elasticBeamColumn  7718  718700 719600 $Arigid $Es $Irigid $PDeltaTransf;	# Story 16
	element elasticBeamColumn  7719  719700 720600 $Arigid $Es $Irigid $PDeltaTransf;	# Story 17
	element elasticBeamColumn  7720  720700 721600 $Arigid $Es $Irigid $PDeltaTransf;	# Story 18
	element elasticBeamColumn  7721  721700 722600 $Arigid $Es $Irigid $PDeltaTransf;	# Story 19
	element elasticBeamColumn  7722  722700 723600 $Arigid $Es $Irigid $PDeltaTransf;	# Story 20


















