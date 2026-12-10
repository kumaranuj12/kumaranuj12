601,100
602,"z_Data_Transfer_New Hire Plan to New Hire Budget"
562,"VIEW"
586,"New Hire Plan"
585,"New Hire Plan"
564,
565,"pPveedD2]Aft2?:qaOyVn2MA@Ov_g2I?EhAV>YZb23d6fVGHxmG:>cbdcROfW;TZRgFa@ELeny3r8^rg1U9Lzn6Z3efnSSTA?[p9J;^I`Ej=UMavsu?awDGTT`EwFClwq\Mh22ZA_WM7qLMuoE1JR?x=nTesmF=IIrDooRcPSkm5NS3t>1eUvMDj=lwmwfpRI:7YBlGw"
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
570,الترقيات
571,
569,0
592,0
599,1000
560,0
561,0
590,0
637,0
577,8
vPlan
vProgram
vEmployeeBudget
vMeasure
Value
NVALUE
SVALUE
VALUE_IS_STRING
578,8
2
2
2
2
2
1
2
1
579,8
1
2
3
4
5
0
0
0
580,8
0
0
0
0
0
0
0
0
581,8
0
0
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
VarType=32ColType=827
VarType=32ColType=827
603,0
572,7

#****Begin: Generated Statements***
#****End: Generated Statements****


vSrcCube = 'New Hire Plan';
vTrgCube = 'New Hire Budget Version';
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,103

#****Begin: Generated Statements***
#****End: Generated Statements****


vData = CellGetN(vSrcCube, 'Plan 2022', vProgram, 'Adjustment 1', 'Additional Basic' );
CellPutN( vData, vTrgCube, vProgram, 'Adjustment 1','2022', 'Budget', 'Additional Basic' );

vData = CellGetN(vSrcCube, 'Plan 2022', vProgram, 'Promotions1', 'Additional Basic' );
CellPutN( vData, vTrgCube, vProgram, 'Promotions1','2022', 'Budget', 'Additional Basic' );




vData = CellGetN(vSrcCube, 'Plan 2022', vProgram, 'Adjustment 1', 'Additional Supplementary' );
CellPutN( vData, vTrgCube, vProgram, 'Adjustment 1','2022', 'Budget', 'Additional Supplementary' );

vData = CellGetN(vSrcCube, 'Plan 2022', vProgram, 'Promotions1', 'Additional Supplementary' );
CellPutN( vData, vTrgCube, vProgram, 'Promotions1','2022', 'Budget', 'Additional Supplementary' );






vData = CellGetN(vSrcCube, 'Plan 2022', vProgram, 'Adjustment 1', 'Citizens Children Allowance' );
CellPutN( vData, vTrgCube, vProgram, 'Adjustment 1','2022', 'Budget', 'Citizens Children Allowance' );

vData = CellGetN(vSrcCube, 'Plan 2022', vProgram, 'Promotions1', 'Citizens Children Allowance' );
CellPutN( vData, vTrgCube, vProgram, 'Promotions1','2022', 'Budget', 'Citizens Children Allowance' );



vData = CellGetN(vSrcCube, 'Plan 2022', vProgram, 'Adjustment 1', 'Nature of work Allowance' );
CellPutN( vData, vTrgCube, vProgram, 'Adjustment 1','2022', 'Budget', 'Nature of work Allowance' );

vData = CellGetN(vSrcCube, 'Plan 2022', vProgram, 'Promotions1', 'Nature of work Allowance' );
CellPutN( vData, vTrgCube, vProgram, 'Promotions1','2022', 'Budget', 'Nature of work Allowance' );








vData = CellGetN(vSrcCube, 'Plan 2022', vProgram, 'Adjustment 1', 'Education level Allowance' );
CellPutN( vData, vTrgCube, vProgram, 'Adjustment 1','2022', 'Budget', 'Education level Allowance' );

vData = CellGetN(vSrcCube, 'Plan 2022', vProgram, 'Promotions1', 'Education level Allowance' );
CellPutN( vData, vTrgCube, vProgram, 'Promotions1','2022', 'Budget', 'Education level Allowance' );






vData = CellGetN(vSrcCube, 'Plan 2022', vProgram, 'Adjustment 1', 'Mobile Allowance' );
CellPutN( vData, vTrgCube, vProgram, 'Adjustment 1','2022', 'Budget', 'Mobile Allowance' );

vData = CellGetN(vSrcCube, 'Plan 2022', vProgram, 'Promotions1', 'Mobile Allowance' );
CellPutN( vData, vTrgCube, vProgram, 'Promotions1','2022', 'Budget', 'Mobile Allowance' );





vData = CellGetN(vSrcCube, 'Plan 2022', vProgram, 'Adjustment 1', 'Other Allowances' );
CellPutN( vData, vTrgCube, vProgram, 'Adjustment 1','2022', 'Budget', 'Other Allowances' );


vData = CellGetN(vSrcCube, 'Plan 2022', vProgram, 'Promotions1', 'Other Allowances' );
CellPutN( vData, vTrgCube, vProgram, 'Promotions1','2022', 'Budget', 'Other Allowances' );







vData = CellGetN(vSrcCube, 'Plan 2022', vProgram, 'Adjustment 1', 'Healthcare contribution' );
CellPutN( vData, vTrgCube, vProgram, 'Adjustment 1','2022', 'Budget', 'Healthcare contribution' );



vData = CellGetN(vSrcCube, 'Plan 2022', vProgram, 'Promotions1', 'Healthcare contribution' );
CellPutN( vData, vTrgCube, vProgram, 'Promotions1','2022', 'Budget', 'Healthcare contribution' );
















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
