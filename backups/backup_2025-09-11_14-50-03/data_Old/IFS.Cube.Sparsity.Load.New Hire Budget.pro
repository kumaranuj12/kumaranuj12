601,100
602,"IFS.Cube.Sparsity.Load.New Hire Budget"
562,"VIEW"
586,"New Hire Plan"
585,"New Hire Plan"
564,
565,"u=Fs8qRiBAxQi34Q77Cb<afmL>yr1LAagfj`EjCrNO`Fidk`A1M7z;\L?dR7AxU4EXYds58C2;tHGp0ye:goXXCa28Vk]Pz1\KbE_xyhny4_v540@cq@wqkoYon9iSZuH9CQB@TqC_zQmlndmez<A6cGzW]TL:UmuJoJE\aAmO^Uh]jLNfNfBHL8J3[A^3u\r_SVD?W8"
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
567,"	"
588,"."
589,","
568,""""
570,zTempView
571,
569,1
592,0
599,1000
560,0
561,0
590,0
637,0
577,6
vPlan
vProgram
vEmployee
NVALUE
SVALUE
VALUE_IS_STRING
578,6
2
2
2
1
2
1
579,6
1
2
3
0
0
0
580,6
0
0
0
0
0
0
581,6
0
0
0
0
0
0
582,5
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
IgnoredInputVarName=vHiringYearVarType=32ColType=1165
IgnoredInputVarName=ValueVarType=32ColType=1165
603,0
572,18

#****Begin: Generated Statements***
#****End: Generated Statements****



#===============

# Turn off Log Changes

CubeName = 'New Hire Budget Security' ;

OriginalLog= CubeGetLogChanges(CubeName);

CubeSetLogChanges(CubeName, 0);


#====================================================
573,5

#****Begin: Generated Statements***
#****End: Generated Statements****


574,14

#****Begin: Generated Statements***
#****End: Generated Statements****


#==============================================================================

# Add initiative spricity
sPlan = CellGetS( 'cGeneral Settings', 'Current Plan' , 'Value' );

sYear = CellGetS('New Hire Plan', vPlan, vProgram, vEmployee, 'Hiring Year');

CellPutN(1, CubeName, vProgram, vEmployee, sYear, 'Value');
 
575,9

#****Begin: Generated Statements***
#****End: Generated Statements****


#===================
# Return the Log Change Value to the one Before the Process

CubeSetLogChanges(CubeName, OriginalLog);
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
