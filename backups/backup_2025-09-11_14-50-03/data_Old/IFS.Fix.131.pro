601,100
602,"IFS.Fix.131"
562,"NULL"
586,
585,
564,
565,"zUwJkjLLI;v<6fx9zPFQcg>=^TawCw]J;wJU[ly>EmE18d8]vd4Cv3JWch0^TLl\SXI_c]UR\X4Zoo5\>2p:M?0VhSGSD`CvZ3Up:NTgtaQZc@^iU=yqteTux5vcFM0jAkKm>3g5Vzqde4?x5<]Zp\r_t:WAL:?rlbp@^fC^^[3k_fMl6Xzl=JDNlVOdDp_RlB[kfTS\"
559,1
928,0
593,
594,
595,
597,
598,
596,
800,
801,
566,0
567,","
588,"."
589,
568,""""
570,
571,
569,0
592,0
599,1000
560,0
561,0
590,0
637,0
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,47

#****Begin: Generated Statements***
#****End: Generated Statements****



#======================================================
#  Process description
#           Process is step required to resolution for ticket 131
#           it will copy the Nationality attribute from Employee - Budget 
#           to the cubes "Payroll Actual" and "Payroll Actual Analysis"
#           for Nov 2018 and Dec 2018
#--------------------------------------------
#  Auther
#          Muhammad Eissa
#  Date
#         2019 Jan 28
#
#======================================================

sDimName = 'Employee - Budget';
sYear = '2018';

# Loop on dimension Employee - Budget 

nDimSize = DIMSIZ ( sDimName );

WHILE ( nDimSize  > 0 );

    sEmployee = DIMNM ( sDimName , nDimSize );

    IF ( ELLEV ( sDimName , sEmployee ) = 0 );

         sNationality = ATTRS ( sDimName , sEmployee , 'Nationality' );
         sProgram = ATTRS ( sDimName , sEmployee , 'Program' );

         CELLPUTS ( sNationality , 'Payroll Actual' , sEmployee , sYear , 'Nov' , 'Nationality' );
         CELLPUTS ( sNationality , 'Payroll Actual Analysis' , sProgram , sEmployee , sYear , 'Nov' , 'Nationality' );

         CELLPUTS ( sNationality , 'Payroll Actual' , sEmployee , sYear , 'Dec' , 'Nationality' );
         CELLPUTS ( sNationality , 'Payroll Actual Analysis' , sProgram , sEmployee , sYear , 'Dec' , 'Nationality' );

     ENDIF;

     nDimSize = nDimSize - 1;

END;
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,3

#****Begin: Generated Statements***
#****End: Generated Statements****
576,CubeAction=1511DataAction=1503CubeLogChanges=0
930,0
638,1
804,0
1217,0
900,
901,
902,
938,0
937,
936,
935,
934,
932,0
933,0
903,
906,
929,
907,
908,
904,0
905,0
909,0
911,
912,
913,
914,
915,
916,
917,0
918,1
919,0
920,50000
921,""
922,""
923,0
924,""
925,""
926,""
927,""
