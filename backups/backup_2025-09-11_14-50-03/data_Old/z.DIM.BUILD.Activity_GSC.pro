601,100
602,"z.DIM.BUILD.Activity_GSC"
562,"CHARACTERDELIMITED"
586,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\Activity_08062020.txt"
585,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\Activity_08062020.txt"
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
577,7
V1
V2
V3
V4
V5
V6
V7
578,7
2
2
2
2
2
2
2
579,7
1
2
3
4
5
6
7
580,7
0
0
0
0
0
0
0
581,7
0
0
0
0
0
0
0
582,9
VarType=32ColType=858ConsolidationDim=Activity_GSCConsolidationChildVar=V4ConsolidationChildWeight=1.000000ComponentSortType=BYINPUTComponentSortSense=ASCENDING
VarType=32ColType=841AttributeDim=Activity_GSCAttributeElemVar=V1AttributeAction=UpdateAttributeName=Caption AAttributeType=Alias
VarType=32ColType=841AttributeDim=Activity_GSCAttributeElemVar=V1AttributeAction=UpdateAttributeName=Caption EAttributeType=Alias
VarType=32ColType=825VarDimension=Activity_GSCVarDimAction=UpdateVarElemType=NumericVarDimElemSortType=BYHIERARCHYVarDimElemSortSense=ASCENDING
VarType=32ColType=841AttributeDim=Activity_GSCAttributeElemVar=V4AttributeAction=UpdateAttributeName=Caption AAttributeType=Alias
VarType=32ColType=841AttributeDim=Activity_GSCAttributeElemVar=V4AttributeAction=UpdateAttributeName=Caption EAttributeType=Alias
VarType=32ColType=841AttributeDim=Activity_GSCAttributeElemVar=V4AttributeAction=UpdateAttributeName=NameAttributeType=Alias
IgnoredInputVarName=V8VarType=32ColType=1165
VarName=vParentVarType=32ColType=858VarFormula=vParent='All Activity';:VarFormulaDestination=BOTHConsolidationDim=Activity_GSCConsolidationChildVar=V1ConsolidationChildWeight=1.000000ComponentSortType=BYINPUTComponentSortSense=ASCENDING
603,6
AttributeActionCode=51AttributeTypeCode=24UIDataIndex=1
AttributeActionCode=51AttributeTypeCode=24UIDataIndex=2
VarDimActionCode=51VarElemTypeCode=33UIDataIndex=3
AttributeActionCode=51AttributeTypeCode=24UIDataIndex=4
AttributeActionCode=51AttributeTypeCode=24UIDataIndex=5
AttributeActionCode=51AttributeTypeCode=24UIDataIndex=6
572,3
#****Begin: Generated Statements***
DIMENSIONSORTORDER('Activity_GSC','BYINPUT','ASCENDING','BYHIERARCHY','ASCENDING');
#****End: Generated Statements****
573,8
#****Begin: Generated Statements***
vParent='All Activity';
DIMENSIONELEMENTINSERT('Activity_GSC','',V4,'n');
DIMENSIONELEMENTINSERT('Activity_GSC','',V1,'c');
DIMENSIONELEMENTINSERT('Activity_GSC','',vParent,'c');
DIMENSIONELEMENTCOMPONENTADD('Activity_GSC',V1,V4,1.000000);
DIMENSIONELEMENTCOMPONENTADD('Activity_GSC',vParent,V1,1.000000);
#****End: Generated Statements****
574,8
#****Begin: Generated Statements***
vParent='All Activity';
ATTRPUTS(V2,'Activity_GSC',V1,'Caption A');
ATTRPUTS(V3,'Activity_GSC',V1,'Caption E');
ATTRPUTS(V5,'Activity_GSC',V4,'Caption A');
ATTRPUTS(V6,'Activity_GSC',V4,'Caption E');
ATTRPUTS(V7,'Activity_GSC',V4,'Name');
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
