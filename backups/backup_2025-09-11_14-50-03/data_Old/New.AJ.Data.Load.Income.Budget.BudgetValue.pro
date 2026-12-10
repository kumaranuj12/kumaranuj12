601,100
602,"New.AJ.Data.Load.Income.Budget.BudgetValue"
562,"CHARACTERDELIMITED"
586,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\Data Upload Income Budget_06082020.txt"
585,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\Data Upload Income Budget_06082020.txt"
564,
565,"y<ZXUfKUZUS13]vJHbe5WKuXnaZsm>Vy6UZJfYcyWrYE77_d`xJ650mG=8\TA]8Md<Xw6TWYk6[:h32R_nZpNCS]C:G>@tsjScDg;EUfT\1^K4;p5G3k?>\rXEwi>A<7\hG3foW3eIui1Hfk7Pj`lG[0aq4bMCt7qMZHTGsEfsIP:T84ZT>Bsdm:=j<uK]9=bChCXtIx"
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
560,1
pYear
561,1
2
590,1
pYear,"2023"
637,1
pYear,"Budget Year"
577,3
vActivity
vDepartment
vBudgetValue
578,3
2
2
1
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
582,5
VarType=32ColType=827
VarType=32ColType=827
VarType=33ColType=827
IgnoredInputVarName=V4VarType=33ColType=1165
IgnoredInputVarName=V5VarType=33ColType=1165
603,0
572,15

#****Begin: Generated Statements***
#****End: Generated Statements****


CubeName = 'New Income Budget';






vYear = pYear;
vVersion = 'Budget';
vMeasure = 'Budget Value';
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,12

#****Begin: Generated Statements***
#****End: Generated Statements****

vIncomeProgram =pYear|' - '|vDepartment | ' - 9999';


IF (CellIsUpdateable(CubeName,vIncomeProgram,vActivity,vYear,vVersion,vMeasure) = 1);

CELLPUTN(vBudgetValue,CubeName,vIncomeProgram,vActivity,vYear,vVersion,vMeasure);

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
