601,100
602,"z_data_transfer_Asset Allocation_Initiatives Asset Budget"
562,"VIEW"
586,"Assets Allocation"
585,"Assets Allocation"
564,
565,"igq7TFDS1aKR0c4g_yA2P`dL_Vu;;vU?b`;SukFKkTi>Mza[Ad``@12bZpAn_u7Ec8Y9i1o6_CzP?K`OwpP?1T71qrk0[rTffpCZziasHYS=XVuI;K@Wax4tXhi1b6zIwuE4A<Hh?`xv`7jr];a4uFTh3vDkZ]vOXRJ@Gh7uO8pBuV^l;w:LWvHddL7JJ89nvEGJPqw5"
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
589,","
568,""""
570,Program 0891
571,
569,0
592,0
599,1000
560,0
561,0
590,0
637,0
577,11
vVersion
vProgram
vYear
vMeasure
vAllocationType
vAccount
vMonth
Value
NVALUE
SVALUE
VALUE_IS_STRING
578,11
2
2
2
2
2
2
2
1
1
2
1
579,11
6
1
3
7
5
2
4
8
0
0
0
580,11
0
0
0
0
0
0
0
0
0
0
0
581,11
0
0
0
0
0
0
0
0
0
0
0
582,8
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=33ColType=827
603,0
572,13

#****Begin: Generated Statements***
#****End: Generated Statements****

vSrcCubeName = 'Assets Allocation';

vTrgCubeName = 'Initiatives Assets Budget';


ViewZeroOut(vTrgCubeName, 'Program 0891');



573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,11

#****Begin: Generated Statements***
#****End: Generated Statements****


vData = CellGetN(vSrcCubeName, '0601 - 0891', vAccount, vYear,  vMonth, vAllocationType, vVersion, 'Final Value' );

CellPutN(vData, vTrgCubeName, '0601 - 0891', vAccount, vVersion,  vYear,  vMonth, vAllocationType );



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
