601,100
602,"IFS.Dim.Build. Account Financial"
562,"CHARACTERDELIMITED"
586,"E:\TM1 servers\AJDOF_Budget\sourcefiles\Account Financial Space.csv"
585,"E:\TM1 servers\AJDOF_Budget\sourcefiles\Account Financial Space.csv"
564,
565,"td7G7T?cHAP;xF`;BVxSa`vuSE7t]Ci2VdTD_FWvm9:25Y?byHk6c<kX1IVxp6mq1eirkGYSbbP[KVC`3xmINqzif<S;xaKs59ob=QV0D=<lvmBg_1TpqJf`Y0P^5VsjPoqujNEn>LFgPvQj@ry\GXtRhnHV0tpuUmq=_j5N1HbA6cG@ioaBnFY>bpgWlt:1oMttP<d4"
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
570,
571,
569,1
592,0
599,1000
560,0
561,0
590,0
637,0
577,3
V1
V2
V3
578,3
2
2
2
579,3
1
2
3
580,3
0
0
0
581,3
0
0
0
582,3
VarType=32ColType=858ConsolidationDim=Account FinancialConsolidationChildVar=V2ConsolidationChildWeight=1.000000ComponentSortType=BYINPUTComponentSortSense=ASCENDING
VarType=32ColType=825VarDimension=Account FinancialVarDimAction=UpdateVarElemType=NumericVarDimElemSortType=BYINPUTVarDimElemSortSense=ASCENDING
VarType=32ColType=841AttributeDim=Account FinancialAttributeElemVar=V2AttributeAction=CreateAttributeName=AccountAttributeType=Alias
603,2
VarDimActionCode=51VarElemTypeCode=33UIDataIndex=1
AttributeActionCode=50AttributeTypeCode=24UIDataIndex=2
572,5
#****Begin: Generated Statements***
DIMENSIONSORTORDER('Account Financial','BYINPUT','ASCENDING','BYINPUT','ASCENDING');
ATTRDELETE('Account Financial','Account');
ATTRINSERT('Account Financial','','Account','A');
#****End: Generated Statements****
573,5
#****Begin: Generated Statements***
DIMENSIONELEMENTINSERT('Account Financial','',V2,'n');
DIMENSIONELEMENTINSERT('Account Financial','',V1,'c');
DIMENSIONELEMENTCOMPONENTADD('Account Financial',V1,V2,1.000000);
#****End: Generated Statements****
574,3
#****Begin: Generated Statements***
ATTRPUTS(V3,'Account Financial',V2,'Account');
#****End: Generated Statements****
575,2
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
