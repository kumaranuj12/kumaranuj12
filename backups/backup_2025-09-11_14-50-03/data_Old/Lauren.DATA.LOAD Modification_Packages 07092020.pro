601,100
602,"Lauren.DATA.LOAD Modification_Packages 07092020"
562,"CHARACTERDELIMITED"
586,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\GSC Modification Package 25022022.txt"
585,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\GSC Modification Package 25022022.txt"
564,
565,"bRagpn75RY^D2huGi?qpc2XEJ?Dp>2aimT5]nl1[EVy<Gxv<;qAf_RvSO=pQf0Ccy<CUBD4<cd1Q4LjlXrCZNeodb<v;8PNxtpu2tgq6n:26xFIN10\GsObC\I@9ubB8P8TCd4r3@p@v0yxdKLTEl_Aqevs6\@I3W8US56tJDiyg7=zhBFx[M0^>2UJ=VjXb^r7_Rj?f"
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
577,12
vDepartmentCode
vActivity
vMotivationalPackagesCode
vMotivationalPackagesName
vLegislationNumber
vLegislationYear
vLegislationSignatueDate
vAdjustment
vTheStartDateOfThePackage
vTheEndDateOfThePackage
vPackageNotes
vPakageVersion
578,12
2
2
2
2
2
2
2
1
2
2
2
2
579,12
1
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
580,12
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
581,12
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
582,12
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=33ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,11

#****Begin: Generated Statements***
#****End: Generated Statements****

CubeName  = 'Modification_Packages';
OldCubeLogChanges = CUBEGETLOGCHANGES('Modification_Packages');
CUBESETLOGCHANGES('Modification_Packages', 0);


#ViewZeroOut(CubeName, 'ViewZeroOut');

573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,17

#****Begin: Generated Statements***
#****End: Generated Statements****


CellPutS(vMotivationalPackagesName,CubeName,vDepartmentCode,vActivity,'Pac_000001','Motivational packages name');
CellPutS(vLegislationNumber,CubeName,vDepartmentCode,vActivity,'Pac_000001','Legislation Number_MP');
CellPutS(vLegislationYear,CubeName,vDepartmentCode,vActivity,'Pac_000001','Legislation Year_MP');
CellPutS(vLegislationSignatueDate,CubeName,vDepartmentCode,vActivity,'Pac_000001','Legislation Signatue Date_MP');
CellPutN(vAdjustment,CubeName,vDepartmentCode,vActivity,'Pac_000001','Adjustment');
CellPutS(vTheStartDateOfThePackage,CubeName,vDepartmentCode,vActivity,'Pac_000001','The start date of the package');
CellPutS(vTheEndDateOfThePackage,CubeName,vDepartmentCode,vActivity,'Pac_000001','The end date of the package');
CellPutS(vPackageNotes,CubeName,vDepartmentCode,vActivity,'Pac_000001','package Notes');
CellPutS(vPakageVersion,CubeName,vDepartmentCode,vActivity,'Pac_000001','Pakage Version');



575,7

#****Begin: Generated Statements***
#****End: Generated Statements****


CUBESETLOGCHANGES('Modification_Packages', OldCubeLogChanges);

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
