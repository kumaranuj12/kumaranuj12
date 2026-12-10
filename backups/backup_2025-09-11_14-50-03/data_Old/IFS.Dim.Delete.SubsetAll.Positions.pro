601,100
602,"IFS.Dim.Delete.SubsetAll.Positions"
562,"NULL"
586,
585,
564,
565,"m^njTXHbCA0HXac`7@;I\>0emskqv7DhU8j1Wtvi5ei7AqoSTjk0BR?8T<jMvycOo6d6VY^zr_[iY\Or40Oa[MKmEEnw0KlFWvY4gXXce5B2q3;nNTD4Di=Y_Zg4gD84TvB09ys1>@8x:z8un;tLPw`Z2mC\rAo\Dr=hYhRTfG<a8;lAgqye\Zt:C2<H4EVvCBPG]il0"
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
572,51

#****Begin: Generated Statements***
#****End: Generated Statements****

#=======================================================
#   Process Description:
#
#   Process deletes all supsets in dimension Positions
#
#================================
#   Date: 05 May, 2018
#   Auther:
#              Muhammad Eissa
#
#======================================================



#===================
# Initializing variables

sDimName = 'Positions' ;
sSubName = '';

nDimIndex = 1;
nDimSize = DIMSIZ ( sDimName );

#==========================
# Loop on dimension elements

WHILE ( nDimSize >= nDimIndex  );

#==========================
# Get subset name to delete from
# element attribute Org

   sElName = DIMNM ( sDimName , nDimIndex );
   sSubName = ATTRS ( sDimName , sElName , 'Org' ); 

#==========================
# Delete the subset exists and
# 

  If ( SubsetExists ( sDimName , sSubName ) = 1 );
       SubsetDestroy  ( sDimName , sSubName ) ;
  EndIf;    

  nDimIndex = nDimIndex + 1;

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
