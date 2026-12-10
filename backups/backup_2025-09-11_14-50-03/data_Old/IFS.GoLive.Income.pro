601,100
602,"IFS.GoLive.Income"
562,"NULL"
586,
585,
564,
565,"roYgWui_nCSf3a`7lcaOuxOhvs[TexvAkD[LnGb2=0bQ[y9IckVyzRtlrwzNmQk0pPOAO_v5GfRc1SOXOV?a[`SitNFKeoGQn?evDuetJAyklZ9;_KJPocg^Nwpiv?=<_nN0x?4y_DXHa1Te7TL\@MnriFAIGq:QtI:JHcIYYv=dX>yUUAYJ>7FUwm`_wvo66blc_s0P"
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
572,82

#****Begin: Generated Statements***
#****End: Generated Statements****


#======================================================
# Process used to zero out the cubes and load actuals before go live

sY = '2018';
sYp1 = '2017';
sYp2 = '2016';
sYp3 = '2015';
sPlan = 'Plan 2019';

#=====================================
# Income Module Plan / Budget

#======================================================
# Zero Out cubes ( Income Allocation , Income Budget , Income Plan , Income Program Activity Security )

#  CubeClearData ( 'Income Allocation' );
  
#  CubeClearData ( 'Income Budget');

#  CubeClearData ( 'Income Plan');

#  CubeClearData ( 'Income Program Activity Security' );

#======================================================
#  Metadata update - Build Dimension

  vResult = ExecuteProcess ( 'IFS.Dim.Build.Activity Debug' );

#======================================================
#  Sparisty Process

  vResult = ExecuteProcess ( 'IFS.Cube.Sparsity.Load. Income Program Activity' );

#======================================================
# Load Actual Data

#++++++++++++++++++++
#  Allocation Cube

#  Run the process for 2018, 2017. 2016, 2015
 

vResult =  ExecuteProcess ( 'IFS.Cube.Data.Load.Actual.Income Allocation' ,
                               'pYear' , sY );

vResult =  ExecuteProcess ( 'IFS.Cube.Data.Load.Actual.Income Allocation' ,
                               'pYear' , sYp1 );

vResult =  ExecuteProcess ( 'IFS.Cube.Data.Load.Actual.Income Allocation' ,
                               'pYear' , sYp2 );

vResult =  ExecuteProcess ( 'IFS.Cube.Data.Load.Actual.Income Allocation' ,
                               'pYear' , sYp3 );

#+++++++++++++++++++++
#  Budget Cube

# Run the process once

vResult =  ExecuteProcess ( 'IFS.Cube.Data.Copy.Actual.Income Budget' ,
                               'pYear' , sY );

#+++++++++++++++++++++
#  Plan Cube

# Run the process once

vResult =  ExecuteProcess ( 'IFS.Cube.Data.Load.Actual.Income Plan' ,
                               'pPlan' , sPlan );


#========================================================
#  Security for Metadata

  vResult = ExecuteProcess ( 'IFS.Security.Elements.Activity' );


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
