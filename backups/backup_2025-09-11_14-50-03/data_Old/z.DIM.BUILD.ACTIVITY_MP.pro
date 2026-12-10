601,100
602,"z.DIM.BUILD.ACTIVITY_MP"
562,"CHARACTERDELIMITED"
586,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\Activity_MP_08062020.txt"
585,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\Activity_MP_08062020.txt"
564,
565,"vodFP`[9]FzNE2kN<ijEp@asIaHU1HGQSFsf`@xu0[r^]b5M`q3L][4s@K<o07@h6B57a?wC=kyU_d0sy;dh_iU0`G8[WUx[t]I^a@QK\Q8nG7S:tfNv8_ytKh9mmt4eO0@zuQ^Q`Ym7M0Xzd12pPfw9wFJl2Wy_Ib_OPwep`m4N@3rIo0`KjOP:zqdPenU<UvFFdLs9"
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
570,
571,
569,1
592,0
599,1000
560,0
561,0
590,0
637,0
577,9
V1
V2
V3
V4
V5
V6
V7
V8
V9
578,9
2
2
2
2
2
2
2
2
2
579,9
1
2
3
4
5
6
7
8
9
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
582,11
VarType=32ColType=858ConsolidationDim=Activity_MPConsolidationChildVar=V4ConsolidationChildWeight=1.000000ComponentSortType=BYINPUTComponentSortSense=ASCENDING
VarType=32ColType=841AttributeDim=Activity_MPAttributeElemVar=V1AttributeAction=UpdateAttributeName=Caption AAttributeType=Alias
VarType=32ColType=841AttributeDim=Activity_MPAttributeElemVar=V1AttributeAction=UpdateAttributeName=Caption EAttributeType=Alias
VarType=32ColType=858ConsolidationDim=Activity_MPConsolidationChildVar=VNewConsolidationChildWeight=1.000000ComponentSortType=BYINPUTComponentSortSense=ASCENDING
VarType=32ColType=841AttributeDim=Activity_MPAttributeElemVar=V4AttributeAction=UpdateAttributeName=Caption AAttributeType=Alias
VarType=32ColType=841AttributeDim=Activity_MPAttributeElemVar=V4AttributeAction=UpdateAttributeName=Caption EAttributeType=Alias
VarType=32ColType=841AttributeDim=Activity_MPAttributeElemVar=V4AttributeAction=UpdateAttributeName=NameAttributeType=Alias
VarType=32ColType=841AttributeDim=Activity_MPAttributeElemVar=VNewAttributeAction=UpdateAttributeName=NameAttributeType=Alias
VarType=32ColType=827
VarName=VNewVarType=32ColType=825VarFormula=VNew=V4 | '-' |V9;:VarFormulaDestination=BOTHVarDimension=Activity_MPVarDimAction=UpdateVarElemType=NumericVarDimElemSortType=BYHIERARCHYVarDimElemSortSense=ASCENDING
VarName=vParentVarType=32ColType=858VarFormula=vParent='All Activity';:VarFormulaDestination=BOTHConsolidationDim=Activity_MPConsolidationChildVar=V1ConsolidationChildWeight=1.000000ComponentSortType=BYINPUTComponentSortSense=ASCENDING
603,7
AttributeActionCode=51AttributeTypeCode=24UIDataIndex=1
AttributeActionCode=51AttributeTypeCode=24UIDataIndex=2
AttributeActionCode=51AttributeTypeCode=24UIDataIndex=4
AttributeActionCode=51AttributeTypeCode=24UIDataIndex=5
AttributeActionCode=51AttributeTypeCode=24UIDataIndex=6
AttributeActionCode=51AttributeTypeCode=24UIDataIndex=7
VarDimActionCode=51VarElemTypeCode=33UIDataIndex=9
572,3
#****Begin: Generated Statements***
DIMENSIONSORTORDER('Activity_MP','BYINPUT','ASCENDING','BYHIERARCHY','ASCENDING');
#****End: Generated Statements****
573,11
#****Begin: Generated Statements***
VNew=V4 | '-' |V9;
vParent='All Activity';
DIMENSIONELEMENTINSERT('Activity_MP','',VNew,'n');
DIMENSIONELEMENTINSERT('Activity_MP','',V1,'c');
DIMENSIONELEMENTINSERT('Activity_MP','',V4,'c');
DIMENSIONELEMENTINSERT('Activity_MP','',vParent,'c');
DIMENSIONELEMENTCOMPONENTADD('Activity_MP',V1,V4,1.000000);
DIMENSIONELEMENTCOMPONENTADD('Activity_MP',V4,VNew,1.000000);
DIMENSIONELEMENTCOMPONENTADD('Activity_MP',vParent,V1,1.000000);
#****End: Generated Statements****
574,10
#****Begin: Generated Statements***
VNew=V4 | '-' |V9;
vParent='All Activity';
ATTRPUTS(V2,'Activity_MP',V1,'Caption A');
ATTRPUTS(V3,'Activity_MP',V1,'Caption E');
ATTRPUTS(V5,'Activity_MP',V4,'Caption A');
ATTRPUTS(V6,'Activity_MP',V4,'Caption E');
ATTRPUTS(V7,'Activity_MP',V4,'Name');
ATTRPUTS(V8,'Activity_MP',VNew,'Name');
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
