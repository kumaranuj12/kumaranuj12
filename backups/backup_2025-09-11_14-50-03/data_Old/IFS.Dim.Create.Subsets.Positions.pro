601,100
602,"IFS.Dim.Create.Subsets.Positions"
562,"NULL"
586,
585,
564,
565,"jWE6W>L:msawq>mVEa5rySFgii6qiGNN7VWN55_9lAOY98m@;`Y>``HONywJ1AEzySDLtmW0Qp?o@d^xKq26:hXXXlAF=r3b^>tusu5t9kb@aMNA0^oQ7YE>yvOEh60Bg_=utMkaVMu]VwFXfuNzTx521JVSq0TmfGwS6l9:bKjbD_rUQUZFTO>^:cS?7YIxIX][ocbj"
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
572,55

#****Begin: Generated Statements***
#****End: Generated Statements****

#=======================================================
#   Process Description:
#
#   Process creats a supset for each org attribute in dimension Positions
#   then it assign all elements that has the same org attribue as element
#   these subsets will be used in dynamic pick list for new hire cubes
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
# Get element name and subset name
# from the attribute

   sElName = DIMNM ( sDimName , nDimIndex );
   sSubName = ATTRS ( sDimName , sElName , 'Org' ); 

#==========================
# Create the subset if not exists and
# assign elements to it with MDX

  If ( SubsetExists ( sDimName , sSubName ) = 0 & sSubName @<> '' );
       StringMDX = '{FILTER( {TM1SUBSETALL( [Positions] )}, [Positions].[Org] = "'| sSubName |'")}' ;
       SubsetCreatebyMDX( sSubName, StringMDX );
       SubsetAliasSet ( sDimName , sSubName, 'Name' );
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
