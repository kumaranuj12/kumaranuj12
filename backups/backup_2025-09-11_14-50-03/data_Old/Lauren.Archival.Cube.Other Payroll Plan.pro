601,100
602,"Lauren.Archival.Cube.Other Payroll Plan"
562,"VIEW"
586,"Other Payroll Plan"
585,"Other Payroll Plan"
564,
565,"m_utdUhj^FE=<abRa3ALMamYef3?U]X>e5bodzdYo]PHf;OYqzCZDdHkAWfRdQB\qyBMqxy35ds5;GSU<@5h9wSo?YyKf;vrEaNwjP644>f^r@x?Q60E93BYAvU<<T6Cyz[aXJyJlLj2MGqT^:ByBat7LpQLPKt>VU\<45AytkK\U2u[0lH6<K2Qei]tARbDO;jdN8sR"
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
570,_ArchivalSrc
571,
569,0
592,0
599,1000
560,2
pSourceVersion
pTargetVersion
561,2
2
2
590,2
pSourceVersion,"Plan 2022"
pTargetVersion,"Plan 2022 - Approved Plan"
637,2
pSourceVersion,"Select Source Version"
pTargetVersion,"Select Target  Version"
577,8
V1
V2
V3
V4
Value
NVALUE
SVALUE
VALUE_IS_STRING
578,8
2
2
2
2
2
1
2
1
579,8
1
2
3
4
5
0
0
0
580,8
0
0
0
0
0
0
0
0
581,8
0
0
0
0
0
0
0
0
582,5
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,80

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

vSrcCube = 'Other Payroll Plan';
vSrcView = '_Src_'|Name;

IF( ViewExists( vSrcCube, vSrcView ) = 1 );
ViewDestroy( vSrcCube, vSrcView );
ENDIF;

ViewCreate( vSrcCube, vSrcView );

vDimName = 'Plan';
vSubName = vSrcView;

IF( SubsetExists( vDimName, vSubName ) = 1 );
SubsetDestroy( vDimName, vSubName );
ENDIF;

SubsetCreate( vDimName, vSubName );

SubsetElementInsert( vDimName, vSubName, pSourceVersion, 1 );

ViewSubsetAssign( vSrcCube, vSrcView, vDimName, vSubName );


ViewExtractSkipCalcsSet( vSrcCube, vSrcView, 1 );
ViewExtractSkipRuleValuesSet( vSrcCube, vSrcView, 0 );
ViewExtractSkipZeroesSet( vSrcCube, vSrcView, 1 );


DataSourceNameForServer = vSrcCube;
DataSourceNameForClient = vSrcCube;
DatasourceType = 'VIEW';
DatasourceCubeview = vSrcView;



vTrgCube = 'Other Payroll Plan';
vTrgView = '_Trg_'|Name;

OldCubeLogChanges = CUBEGETLOGCHANGES(vTrgCube);
CUBESETLOGCHANGES(vTrgCube, 0);

IF( ViewExists( vTrgCube, vTrgView ) = 1 );
ViewDestroy( vTrgCube, vTrgView );
ENDIF;

ViewCreate( vTrgCube, vTrgView );

vDimName = 'Plan';
vSubName = vTrgView;

IF( SubsetExists( vDimName, vSubName ) = 1 );
SubsetDestroy( vDimName, vSubName );
ENDIF;

SubsetCreate( vDimName, vSubName );

SubsetElementInsert( vDimName, vSubName, pTargetVersion, 1 );

ViewSubsetAssign( vTrgCube, vTrgView, vDimName, vSubName );

ViewZeroOut( vTrgCube, vTrgView );



573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,6

#****Begin: Generated Statements***
#****End: Generated Statements****


if (VALUE_IS_STRING=1, CellPutS(SVALUE,vTrgCube,pTargetVersion,V2,V3,V4), CellPutN(NVALUE, vTrgCube, pTargetVersion,V2,V3,V4));
575,33

#****Begin: Generated Statements***
#****End: Generated Statements****


Name = GetProcessName();

vSrcCube = 'Other Payroll Plan';
vSrcView = '_Src_'|Name;

ViewDestroy( vSrcCube, vSrcView );


vDimName = 'Plan';
vSubName = vSrcView;

SubsetDestroy( vDimName, vSubName );



vTrgCube = 'Other Payroll Plan';
vTrgView = '_Trg_'|Name;

OldCubeLogChanges = CUBEGETLOGCHANGES(vTrgCube);
CUBESETLOGCHANGES(vTrgCube, 1);

ViewDestroy( vTrgCube, vTrgView );


vDimName = 'Plan';
vSubName = vTrgView;

SubsetDestroy( vDimName, vSubName );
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
