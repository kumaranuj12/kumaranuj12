601,100
602,"z.Data.Load.IncomeAllocation.Budget.2021"
562,"CHARACTERDELIMITED"
586,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\IncomeBudget2021.txt"
585,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\IncomeBudget2021.txt"
564,
565,"pcyzXP4M`xeo]VrWathXbrprMV@LUAFF]PqEXzetkA5KBFGTzaA6irJ_TO7vsfAmkY1?ou:Tn3QKc0Zp=L?HKpJm\0@;uzRCHqvFw^Z0S[5;]thcl7ycMwFG\9gPEsA[<yoTFARQE]WILbXF3t`[FQ`T1IhW\:xFO;LOoWSwRM[[F_JX15t]n2<@lF[TZY_=f]V@RVXZ"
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
569,2
592,0
599,1000
560,2
pYear
pDepartment
561,2
2
2
590,2
pYear,"2021"
pDepartment,""
637,2
pYear,""
pDepartment,"0801"
577,13
vActivity
vJan
vFeb
vMar
vApr
vMay
vJun
vJul
vAug
vSep
vOct
vNov
vDec
578,13
2
2
2
2
2
2
2
2
2
2
2
2
2
579,13
2
3
4
5
6
7
8
9
10
11
12
13
14
580,13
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
0
0
581,13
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
0
0
582,15
IgnoredInputVarName=الإدارةVarType=32ColType=1165
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
IgnoredInputVarName=V15VarType=33ColType=1165
603,0
572,12

#****Begin: Generated Statements***
#****End: Generated Statements****


CubeName = 'Income Allocation';

vIncomeProgram = pDepartment | ' - 9999';
vYear = pYear;
vVersion = 'Budget';
vAllocationType = 'Accrual';
vIncomeAllocation = 'Adjustment';
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,27

#****Begin: Generated Statements***
#****End: Generated Statements****

cellputn(StringToNumber(vJan),CubeName,vIncomeProgram,vActivity,vYear,'Jan',vVersion,vAllocationType,vIncomeAllocation);

CELLPUTN(StringToNumber(vFeb),CubeName,vIncomeProgram,vActivity,vYear,'Feb',vVersion,vAllocationType,vIncomeAllocation);

CELLPUTN(StringToNumber(vMar),CubeName,vIncomeProgram,vActivity,vYear,'Mar',vVersion,vAllocationType,vIncomeAllocation);

CELLPUTN(StringToNumber(vApr),CubeName,vIncomeProgram,vActivity,vYear,'Apr',vVersion,vAllocationType,vIncomeAllocation);

CELLPUTN(StringToNumber(vMay),CubeName,vIncomeProgram,vActivity,vYear,'May',vVersion,vAllocationType,vIncomeAllocation);

CELLPUTN(StringToNumber(vJun),CubeName,vIncomeProgram,vActivity,vYear,'Jun',vVersion,vAllocationType,vIncomeAllocation);

CELLPUTN(StringToNumber(vJul),CubeName,vIncomeProgram,vActivity,vYear,'Jul',vVersion,vAllocationType,vIncomeAllocation);

CELLPUTN(StringToNumber(vAug),CubeName,vIncomeProgram,vActivity,vYear,'Aug',vVersion,vAllocationType,vIncomeAllocation);

CELLPUTN(StringToNumber(vSep),CubeName,vIncomeProgram,vActivity,vYear,'Sep',vVersion,vAllocationType,vIncomeAllocation);

CELLPUTN(StringToNumber(vOct),CubeName,vIncomeProgram,vActivity,vYear,'Oct',vVersion,vAllocationType,vIncomeAllocation);

CELLPUTN(StringToNumber(vNov),CubeName,vIncomeProgram,vActivity,vYear,'Nov',vVersion,vAllocationType,vIncomeAllocation);

CELLPUTN(StringToNumber(vDec),CubeName,vIncomeProgram,vActivity,vYear,'Dec',vVersion,vAllocationType,vIncomeAllocation);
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
