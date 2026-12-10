601,100
602,"IFS.GoLive.Initiatives"
562,"NULL"
586,
585,
564,
565,"m6QG>w1MeFEnYaI5UP2ksC4xTN2UvwP\l[UMp5iGL;a\[rDtDSK@U8dNV_;558Oh;U@DTocQ^OXSiwjb1osCDdua>W^KUBu?V7GukD`i7QEgEBKFWql2EiJk^NH5VMvDCidH>RIXh^jr^7:aMPeCOgAoO3tujPh^JKt[X>17Y9ZSsEzzDFR?D0wvARU:nh1seO?@wNf4"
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
572,52

#****Begin: Generated Statements***
#****End: Generated Statements****


#======================================================
# Process used to zero out the cubes and load actuals before go live

sY     = '2018' ;
sYp1 = '2017' ; 
sYp2 = '2016' ;
sYp3 = '2015' ;
sPlan = 'Plan 2019';

#=====================================
# Initiatives Module Plan / Budget

#======================================================
# Zero Out all Initiatives cubes

  CubeClearData ( 'Initiative Department Security' );
  
  CubeClearData ( 'Initiatives Assets Budget');

  CubeClearData ( 'Initiatives Expenses Budget');

  CubeClearData ( 'Initiatives Other Payroll Budget' );

  CubeClearData ( 'Initiatives Plan' );

  CubeClearData ( 'Initiatives Projects Budget' );


#======================================================
#  Meta data update - Build Dimension

  vResult = ExecuteProcess ( 'Bedrock.Dim.AllElements.Delete' , 
                                               'pDimension' , 'Initiative' );

  vResult = ExecuteProcess ( 'IFS.Dim.Build.Initiative' );

#===============================
# Sparisty cube load

  vResult = ExecuteProcess ( 'IFS.Cube.Sparsity.Load.Initiative Department' );

#======================================================
#  Security for Metadata

  vResult = ExecuteProcess ( 'IFS.Security.Elements.Initiative' );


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
