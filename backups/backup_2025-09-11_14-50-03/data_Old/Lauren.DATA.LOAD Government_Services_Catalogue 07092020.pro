601,100
602,"Lauren.DATA.LOAD Government_Services_Catalogue 07092020"
562,"CHARACTERDELIMITED"
586,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\Format Government_Services_Catalogue_25102020.txt"
585,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\Format Government_Services_Catalogue_25102020.txt"
564,
565,"rHpVo]I9wlK2U8_fzPawBT;V:jH?B\Ta_fW0mc2f=gXo7F81?[6PQxmj]W:9b7K0>Wuv;\[zCK\9B6Rr`;9jiB<jcJ\f0jTMSPRnd^_xsj3;8VmxypMW3Gw3ts:nfUvkh<?`xU^g`_VWG^aJ4\YdFCIg197k;_CTMn6EZFs=L3zovr[qH?9ALgOl6@IBjK=Bc`Wojm[7"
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
577,45
vDepartmentCode
vCostCenter
vSubServiceCode
vActivity
vOrganisationCode
vMainCode
vSubCode
vEnglishName
vArabicName
vAjmanPayCode
vFinanceMemoLineId
vDepartmentReference
vAccountNumber
vAccountName
vStartDate
vEndDate
vTaxCode
vPreviousFees
vProgramCode
vProgramName
vSectorClassification
vEconomicClassification
vPricingCategory
vCollectionPeriodical
vGovernmentNaturalState
vStatus
vBenificiaryType
vSourceOfRevenue
vServiceRequestType
vAchieveGainsForCustomers
vHowToProvideTheService
vNotes
vEffetcsAndDriversOfActivity
vSeasonalityOfActivity
vSeasonalActivityPeriods
vSeasonalActivityPeriods2
vActivityPredictionMethod
vStandardCostM_DirectCost
vStandardCost_IndirectCost
vNumberOfTraditionalProcedures
vNumberOfElectronicProcedures
vTimeSpentOnActivityM
vUtilityFactor
vNotesOnCosting
V45
578,45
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
1
1
2
2
2
2
2
1
579,45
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
17
18
19
20
21
22
23
24
25
26
27
28
29
30
31
32
33
34
35
36
37
38
39
40
41
42
43
44
45
580,45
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
581,45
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
582,45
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
VarType=33ColType=827
VarType=33ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=33ColType=827
603,0
572,10

#****Begin: Generated Statements***
#****End: Generated Statements****


vCubeName = 'Government_Services_Catalogue';
CubeSetLogChanges (vCubeName, 0 );


ViewZeroOut(vCubeName, 'ViewZeroOut');
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,82

#****Begin: Generated Statements***
#****End: Generated Statements****

CELLPUTS(vOrganisationCode,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Organization Code');

CELLPUTS(vMainCode,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Main Code');

CELLPUTS(vSubCode,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Sub Code');

CELLPUTS(vEnglishName,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'English Name');

CELLPUTS(vArabicName,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Arabic Name');

CELLPUTS(vAjmanPayCode,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Ajman Pay Code');

CELLPUTS(vFinanceMemoLineId,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Finance Memo Line ID');

CELLPUTS(vDepartmentReference,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Department Refrence');

CELLPUTS(vAccountNumber,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Account Number');

CELLPUTS(vAccountName,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Account Name');

CELLPUTS(vStartDate,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Start Date');

CELLPUTS(vEndDate,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'End date');

CELLPUTS(vTaxCode,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'TAX Code');

CELLPUTS(vPreviousFees,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Previous Fees');

CELLPUTS(vProgramCode,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Program Code');

CELLPUTS(vProgramName,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Program Name');

CELLPUTS(vSectorClassification,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Sector Classification');

CELLPUTS(vEconomicClassification,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Economic classification');

CELLPUTS(vPricingCategory,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Pricing Category');

CELLPUTS(vCollectionPeriodical,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Collection Periodical');

CELLPUTS(vGovernmentNaturalState,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Government Natural State');

CELLPUTS(vStatus,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Status');

CELLPUTS(vBenificiaryType,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Beneficiary Type');

CELLPUTS(vSourceOfRevenue,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Source Of Revenue');

CELLPUTS(vServiceRequestType,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Service Request Type');

CELLPUTS(vAchieveGainsForCustomers,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Achieve Gains For Customers');

CELLPUTS(vHowToProvideTheService,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'How To Provide The Service');

CELLPUTS(vNotes,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Notes');

CELLPUTS(vEffetcsAndDriversOfActivity,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Effects and drivers of activity');

CELLPUTS(vSeasonalityOfActivity,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Seasonality of activity');

CELLPUTS(vSeasonalActivityPeriods,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Seasonal activity periods');

CELLPUTS(vActivityPredictionMethod,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Activity prediction method');

CELLPUTN(vStandardCostM_DirectCost,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Standard cost_M_direct costs');

CELLPUTN(vStandardCost_IndirectCost,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Standard cost_M_indirect costs');

CELLPUTS(vNumberOfTraditionalProcedures,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Number of traditional procedures');

CELLPUTS(vNumberOfElectronicProcedures,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Number of electronic procedures');

CELLPUTS(vTimeSpentOnActivityM,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Time spent on activity_M');

CELLPUTS(vUtilityFactor,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Utility factor');

CELLPUTS(vNotesOnCosting,vCubeName,vDepartmentCode,vCostCenter,vSubServiceCode,vActivity,'Notes on costing');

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
