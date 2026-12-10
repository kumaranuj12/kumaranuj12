601,100
602,"Lauren.DATA.LOAD Legislation Information 16082020"
562,"CHARACTERDELIMITED"
586,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\Format Legislation Information_25102020.txt"
585,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\Format Legislation Information_25102020.txt"
564,
565,"c]na?EECM1J>BWH8GvlHVK]tw:=hs1[ynd`Nk3DSOcbnaN?S@rh^`[Wa;v7\\0PBc5aR[G2P9koq9Xn@A^[eU6\RLmZ\XszEl[zQcWtgLhFGevTV]\kmdg^8h5ED8Sq<s4o4rKOVMe]NXi?TuH<aIrA3Vm\o[]ret^q[E<[W\H:]:au2oChv:>><sHRKz=zb7wvC]2Kd"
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
577,15
vDepartmentCode
vActivity
vLegislationReference
vLawItemNo
vLegislationItemName
vFixedVariable
vFeesInLegislation
vMinValue
vMaxValue
vLegislationNumber
vLegislationYear
vLegislationSignatureDate
vLegislationStartDate
vLegislationEndDate
vNotesOnLegislation
578,15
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
2
2
2
2
2
579,15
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
13
14
15
580,15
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
0
0
581,15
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
0
0
582,15
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=33ColType=827
VarType=33ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,7

#****Begin: Generated Statements***
#****End: Generated Statements****

vCubeName = 'Legislation_Information';

ViewZeroOut(vCubeName, 'ViewZeroOut');
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,34

#****Begin: Generated Statements***
#****End: Generated Statements****


CELLPUTS(vLegislationReference,vCubeName,vDepartmentCode,vActivity,vLegislationReference,'Legislation refrence');

CELLPUTS(vLawItemNo,vCubeName,vDepartmentCode,vActivity,vLegislationReference,'LAW_ITEM_NO');

CELLPUTS(vLegislationItemName,vCubeName,vDepartmentCode,vActivity,vLegislationReference,'Legislation Item Name');

CELLPUTS(vFixedVariable,vCubeName,vDepartmentCode,vActivity,vLegislationReference,'Fixed / Variable');

#CELLPUTS(vFixedVariable,vCubeName,vDepartmentCode,vActivity,vLegislationReference,'Fixed Variable 1');

CELLPUTS(vFeesInLegislation,vCubeName,vDepartmentCode,vActivity,vLegislationReference,'Fees In Legislation');

CELLPUTN(vMinValue,vCubeName,vDepartmentCode,vActivity,vLegislationReference,'Min Value');

CELLPUTN(vMaxValue,vCubeName,vDepartmentCode,vActivity,vLegislationReference,'Max Value');

CELLPUTS(vLegislationNumber,vCubeName,vDepartmentCode,vActivity,vLegislationReference,'Legislation Number_LI');

CELLPUTS(vLegislationYear,vCubeName,vDepartmentCode,vActivity,vLegislationReference,'Legislation Year_LI');

CELLPUTS(vLegislationSignatureDate,vCubeName,vDepartmentCode,vActivity,vLegislationReference,'Legislation Signatue Date_LI');

CELLPUTS(vLegislationStartDate,vCubeName,vDepartmentCode,vActivity,vLegislationReference,'Legislation Start Date');

CELLPUTS(vLegislationEndDate,vCubeName,vDepartmentCode,vActivity,vLegislationReference,'Legislation End Date');

CELLPUTS(vNotesOnLegislation,vCubeName,vDepartmentCode,vActivity,vLegislationReference,'Notes On Legislation');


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
