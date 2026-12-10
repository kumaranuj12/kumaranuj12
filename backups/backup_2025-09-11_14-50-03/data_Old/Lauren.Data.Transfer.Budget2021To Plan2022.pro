601,100
602,"Lauren.Data.Transfer.Budget2021To Plan2022"
562,"VIEW"
586,"Payroll Budget"
585,"Payroll Budget"
564,
565,"lo67>Iwt5<[NaC5R^q[0KdI@7ZP>EI46ZOGlzoHu0A;8NzmlO_;wUxIcOcCOf3HqPrNq[d1a<=JYC;geH6Rh``6_z@OzCfT@vzJB;]sYd9zY9oYJfFOlbZiJaTvIQ=?nwhIZ;W5fudZHXreZqgXU1_cvFKJNBH\VNJdS[3er=Thp?TQL2>MzB]z1_JW`e4iDyhS]QLzE"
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
570,_SrcBud2021
571,
569,0
592,0
599,1000
560,3
pSourceVersion
pSourceYear
pTargetPlan
561,3
2
2
2
590,3
pSourceVersion,"Budget"
pSourceYear,"2021"
pTargetPlan,"Plan 2022"
637,3
pSourceVersion,"Select Source Version"
pSourceYear,"Select Source Year"
pTargetPlan,"Select Target Plan"
577,9
V1
V2
V3
V4
V6
Value
NVALUE
SVALUE
VALUE_IS_STRING
578,9
2
2
2
2
2
1
1
2
1
579,9
1
2
3
4
5
6
0
0
0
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
582,6
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=33ColType=827
603,0
572,93

#****Begin: Generated Statements***
#****End: Generated Statements****

#=================================================================================#
#	This process is created on 11th Jun 2021 by Aditya Karanjavkar - Lauren Infotech	#
#	Purpose:								#
#	This process will archive all the data of a particular Plan version to archival version.	#
#	For example "Plan 2019" will get transferred into "Plan 2019 - Approved Plan" version.	#
#	This process is created to avoid any impact of Plan update activity on the previous or	#
#	approved plan.							#
#=================================================================================#


Name = GetProcessName();

vSrcCube = 'Payroll Budget';
vSrcView = '_Source_'|Name;

IF( ViewExists( vSrcCube, vSrcView ) = 1 );
ViewDestroy( vSrcCube, vSrcView );
ENDIF;

ViewCreate( vSrcCube, vSrcView );

vDimName = 'Version';
vSubName = vSrcView;

vDimName1 = 'Year';
vSubName1 = vSrcView;

IF( SubsetExists( vDimName, vSubName ) = 1 );
SubsetDestroy( vDimName, vSubName );
ENDIF;

SubsetCreate( vDimName, vSubName );
SubsetCreate( vDimName1, vSubName1 );

SubsetElementInsert( vDimName, vSubName, pSourceVersion, 1 );
SubsetElementInsert( vDimName1, vSubName1, pSourceYear, 1 );

ViewSubsetAssign( vSrcCube, vSrcView, vDimName, vSubName );
ViewSubsetAssign( vSrcCube, vSrcView, vDimName1, vSubName1 );


ViewExtractSkipCalcsSet( vSrcCube, vSrcView, 1 );
ViewExtractSkipRuleValuesSet( vSrcCube, vSrcView, 0 );
ViewExtractSkipZeroesSet( vSrcCube, vSrcView, 1 );


DataSourceNameForServer = vSrcCube;
DataSourceNameForClient = vSrcCube;
DatasourceType = 'VIEW';
DatasourceCubeview = vSrcView;


vTrgCube = 'Payroll Plan';
vTrgView = '_Target_'|Name;

OldCubeLogChanges = CUBEGETLOGCHANGES(vTrgCube);
CUBESETLOGCHANGES(vTrgCube, 0);

IF( ViewExists( vTrgCube, vTrgView ) = 1 );
ViewDestroy( vTrgCube, vTrgView );
ENDIF;

ViewCreate( vTrgCube, vTrgView );

vDimName = 'Plan';
vSubName = vTrgView;

vDimName1 = 'mPayroll Plan';
vSubName1 = vTrgView;

IF( SubsetExists( vDimName, vSubName ) = 1 );
SubsetDestroy( vDimName, vSubName );
ENDIF;

SubsetCreate( vDimName, vSubName );
SubsetCreate( vDimName1, vSubName1 );
SubsetElementInsert( vDimName, vSubName, pTargetPlan, 1 );
SubsetElementInsert( vDimName1, vSubName1,'Government contribution to annual health insurance', 1 );

ViewSubsetAssign( vTrgCube, vTrgView, vDimName, vSubName );

ViewSubsetAssign( vTrgCube, vTrgView, vDimName1, vSubName1 );

ViewZeroOut( vTrgCube, vTrgView );





573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,8

#****Begin: Generated Statements***
#****End: Generated Statements****


NValue=CELLGETN(vSrcCube,pSourceVersion,pSourceYear,V3,V4,'Healthcare contribution');

CellPutN(NValue, vTrgCube, pTargetPlan,V3,V4,'Government contribution to annual health insurance');
575,43

#****Begin: Generated Statements***
#****End: Generated Statements****


Name = GetProcessName();

vSrcCube = 'Payroll Budget';
vSrcView = '_Source_'|Name;

ViewDestroy( vSrcCube, vSrcView );


vDimName = 'Version';
vSubName = vSrcView;

SubsetDestroy( vDimName, vSubName );

vDimName1 = 'Year';
vSubName1 = vSrcView;

SubsetDestroy( vDimName1, vSubName1 );



vTrgCube = 'Payroll Plan';
vTrgView = '_Target_'|Name;

OldCubeLogChanges = CUBEGETLOGCHANGES(vTrgCube);
CUBESETLOGCHANGES(vTrgCube, 1);

ViewDestroy( vTrgCube, vTrgView );


vDimName = 'Plan';
vSubName = vTrgView;

SubsetDestroy( vDimName, vSubName );

vDimName1 = 'mPayroll Plan';
vSubName1 = vTrgView;

SubsetDestroy( vDimName1, vSubName1 );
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
