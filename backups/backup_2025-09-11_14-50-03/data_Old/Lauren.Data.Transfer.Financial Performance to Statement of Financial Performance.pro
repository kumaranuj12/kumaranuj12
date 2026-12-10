601,100
602,"Lauren.Data.Transfer.Financial Performance to Statement of Financial Performance"
562,"VIEW"
586,"Financial Performance"
585,"Financial Performance"
564,
565,"fJm7FKa5?lGlSAu\W4dU0NxgomEs]x\DLfCDr_]IEM5b<R@WZJz:?>BWRM@7s4dsUH9>GAh=@;;YCNfL@HVYU9sNr`x18v0O]58^hRmtS?y9ZqhymfE[_Q;umJy7^sECG3AonIb;p1OPiPMcv;rqBOaW=l?3t9XT\d5Sj4GLbch0p5eu[QL;<Ujgmy6scpuPp@hXtAAC"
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
570,All
571,
569,0
592,0
599,1000
560,0
561,0
590,0
637,0
577,9
vAccount
vPeriodYTM
vMeasure
vProgram
vYear
vData
NVALUE
SVALUE
VALUE_IS_STRING
578,9
2
2
2
2
2
1
1
2
1
579,9
3
4
5
1
2
6
0
0
0
580,9
0
0
0
0
0
0
0
0
0
581,9
0
0
0
0
0
0
0
0
0
582,6
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=33ColType=827
603,0
572,15

#****Begin: Generated Statements***
#****End: Generated Statements****



vTargetCube='Statement Of Financial Performance';

ViewZeroOut('Statement Of Financial Performance','ALL');






573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,16

#****Begin: Generated Statements***
#****End: Generated Statements****


IF ( CellIsUpdateable(vTargetCube,vProgram,vYear,vAccount,vPeriodYTM,vMeasure) = 1);

CELLPUTN(vData,vTargetCube,vProgram,vYear,vAccount,vPeriodYTM,vMeasure);

ELSE;

ITEMSKIP;

ENDIF;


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
