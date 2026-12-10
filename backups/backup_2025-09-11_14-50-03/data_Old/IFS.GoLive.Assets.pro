601,100
602,"IFS.GoLive.Assets"
562,"NULL"
586,
585,
564,
565,"oiqMjGcpfNUTykYaKy[h7owGG1_>7@yEGCFud5Ra:noGjn7v]8=to9_MjZWdUtQ0IvJM<3LhVVdGT;`4WNO_VyP[OG03?AKGQph[=;XyrWx0Rt^3KekpDSwHY[cVY:_n9jJhn8c;G^F`gN_ZbKNW`ec;iSaOR>KDJne75mwYpTvfbI]3paLpRZT<Bir9i0EG`0a5hm48"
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
572,57

#****Begin: Generated Statements***
#****End: Generated Statements****


#======================================================
# Process used to zero out the cubes and load actuals before go live
# and build dimensions

sY = '2018';
sYp1 = '2017';
sYp2 = '2016';
sYp3 = '2015';
sPlan = 'Plan 2019';

#=====================================
# Assets Module Plan / Budget

#======================================================
#  Build Dimension

  vResult = ExecuteProcess ( 'IFS.Dim.Build.Asset Type' );

#======================================================
# Zero Out cubes ( Expenses Allocation , Expenses Budget , Expenses Plan )

#  CubeClearData ( 'Assets Allocation' );
  
#  CubeClearData ( 'Assets Budget');

#  CubeClearData ( 'Assets Plan');


#======================================================
# Load Actual Data

#++++++++++++++++++++
#  Allocation Cube

#  No Actual history for assets
 


#+++++++++++++++++++++
#  Budget Cube

# No Actual history for assets


#+++++++++++++++++++++
#  Plan Cube

# No Actual history for assets



#========================================================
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
