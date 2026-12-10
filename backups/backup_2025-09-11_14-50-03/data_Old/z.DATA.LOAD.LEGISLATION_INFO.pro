601,100
602,"z.DATA.LOAD.LEGISLATION_INFO"
562,"CHARACTERDELIMITED"
586,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\legislation_info.txt"
585,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\legislation_info.txt"
564,
565,"j0\zCC<mn3aK==2FS=`WB0SI^;GFGSrhHO9AE^;bw^jdZ>99iEx;0WPYQW4CkWg0yz2_d4C:XVT`96Fiu6wuM3fpX?Jq6A:ZmR8x^M>jfsXlMMDSVJ=7?\=;nD:K1nt<x7c?K5;P@PdGdly:^EGQk@w5T@Uc5o]nW9vej6s6Z<aU_ZvsBR>mmQ[fy6>5Ke`4S4hBWRRc"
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
577,16
vDepartment
vActivity
vLegislationReference
vLAW_ITEM_NO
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
vNotes
vLegislationVersion
578,16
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
2
579,16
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
16
580,16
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
0
581,16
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
0
582,16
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
VarType=32ColType=827
603,0
572,38

#****Begin: Generated Statements***
#****End: Generated Statements****


#### cube name ####

vCubeName = 'Legislation_Information';


### view name ###

vViewName = 'Temp';


### dimensions ###

vDepartment = 'Department_LI';
vActivity ='Activity_LI
';
vLegislationReference ='Legislation refrence';
vMeasure ='m_LegislationInformation';


### View subset assign ###

      If( ViewExists(vCubeName, vViewName) <> 0);
            ViewDestroy(vCubeName, vViewName);
      EndIf;

#  Create temp view
           ViewCreate(vCubeName, vViewName) ;

VIEWSUBSETASSIGN(vCubeName,vViewName,vDepartment,'Department Legislation Information');
VIEWSUBSETASSIGN(vCubeName,vViewName,'Activity_LI','Leaf Level Activity');
VIEWSUBSETASSIGN(vCubeName,vViewName,vLegislationReference,'Legislation Reference');
VIEWSUBSETASSIGN(vCubeName,vViewName,vMeasure,'Legislation Measures');


573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,30

#****Begin: Generated Statements***
#****End: Generated Statements****

CELLPUTS(vLAW_ITEM_NO,vCubeName,vDepartment,vActivity,vLegislationReference,'LAW_ITEM_NO');

CELLPUTS(vLegislationItemName,vCubeName,vDepartment,vActivity,vLegislationReference,'Legislation Item Name');

CELLPUTS(vFixedVariable,vCubeName,vDepartment,vActivity,vLegislationReference,'Fixed / Variable');

CELLPUTS(vFeesInLegislation,vCubeName,vDepartment,vActivity,vLegislationReference,'Fees In Legislation');

CELLPUTN(vMinValue,vCubeName,vDepartment,vActivity,vLegislationReference,'Min Value');

CELLPUTN(vMaxValue,vCubeName,vDepartment,vActivity,vLegislationReference,'Max Value');

CELLPUTS(vLegislationNumber,vCubeName,vDepartment,vActivity,vLegislationReference,'Legislation Number_LI');

CELLPUTS(vLegislationYear,vCubeName,vDepartment,vActivity,vLegislationReference,'Legislation Year_LI');

CELLPUTS(vLegislationSignatureDate,vCubeName,vDepartment,vActivity,vLegislationReference,'Legislation Signatue Date_LI');

CELLPUTS(vLegislationStartDate,vCubeName,vDepartment,vActivity,vLegislationReference,'Legislation Start Date');

CELLPUTS(vLegislationEndDate,vCubeName,vDepartment,vActivity,vLegislationReference,'Legislation End Date');

CELLPUTS(vNotes,vCubeName,vDepartment,vActivity,vLegislationReference,'Notes On Legislation');

CELLPUTS(vLegislationVersion,vCubeName,vDepartment,vActivity,vLegislationReference,'Legislation version');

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
