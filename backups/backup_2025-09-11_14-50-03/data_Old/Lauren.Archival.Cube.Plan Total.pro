601,100
602,"Lauren.Archival.Cube.Plan Total"
562,"VIEW"
586,"Plan Total"
585,"Plan Total"
564,
565,"r>dQFpoD\^5cXukG=TaWfHr1Jcl1w^3yRyPPWJq94eChqm2jr4T7e]\XJL5:TEYrp=BaS1tWSt7c9xC@03FDa:u]m9OQ_lamZ0[`=evqHu^3Ys@^7Ai?dZu6msgFRj>1@hIm@AuYIN3fh8tzpK5]z`ngbAo[e]D>P=wO<Y7<oZi`TN2]d8A6dqkh?6<JsoxC`[Bnz:wh"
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
1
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
VarType=33ColType=827
603,0
572,101

#****Begin: Generated Statements***
#****End: Generated Statements****


#=================================================================================#
#	This process is created on 8th Jun 2021 by Aditya Karanjavkar - Lauren Infotech	#
#	Purpose:								#
#	This process will archive all the data of a particular Plan version to archival version.	#
#	For example "Plan 2019" will get transferred into "Plan 2019 - Approved Plan" version.	#
#	This process is created to avoid any impact of Plan update activity on the previous or	#
#	approved plan.							#
#=================================================================================#


Name = GetProcessName();

vSrcCube = 'Plan Total';
vSrcView = '_Src_'|Name;

IF( ViewExists( vSrcCube, vSrcView ) = 1 );
ViewDestroy( vSrcCube, vSrcView );
ENDIF;

ViewCreate( vSrcCube, vSrcView );

vDimName = 'Plan Year';
vSubName = vSrcView;

IF( SubsetExists( vDimName, vSubName ) = 1 );
SubsetDestroy( vDimName, vSubName );
ENDIF;

SubsetCreate( vDimName, vSubName );


pYear1 = StringToNumber( SUBST( pSourceVersion, 6, 4) );
pYear2 = pYear1 + 1;
pYear3 = pYear2 + 1;

SubsetElementInsert( vDimName, vSubName, NumberToString(pYear1), 1 );
SubsetElementInsert( vDimName, vSubName, NumberToString(pYear2), 2 );
SubsetElementInsert( vDimName, vSubName, NumberToString(pYear3), 3 );

TEXTOUTPUT( 'D:\TM1 Servers\AJDOF_Budget\SrcYear.txt', NumberToString(pYear1), NumberToString(pYear2), NumberToString(pYear3) );

ViewSubsetAssign( vSrcCube, vSrcView, vDimName, vSubName );


ViewExtractSkipCalcsSet( vSrcCube, vSrcView, 1 );
ViewExtractSkipRuleValuesSet( vSrcCube, vSrcView, 0 );
ViewExtractSkipZeroesSet( vSrcCube, vSrcView, 1 );


DataSourceNameForServer = vSrcCube;
DataSourceNameForClient = vSrcCube;
DatasourceType = 'VIEW';
DatasourceCubeview = vSrcView;



vTrgCube = 'Plan Total';
vTrgView = '_Trg_'|Name;

OldCubeLogChanges = CUBEGETLOGCHANGES(vTrgCube);
CUBESETLOGCHANGES(vTrgCube, 0);

IF( ViewExists( vTrgCube, vTrgView ) = 1 );
ViewDestroy( vTrgCube, vTrgView );
ENDIF;

ViewCreate( vTrgCube, vTrgView );

vDimName = 'Plan Year';
vSubName = vTrgView;

IF( SubsetExists( vDimName, vSubName ) = 1 );
SubsetDestroy( vDimName, vSubName );
ENDIF;

SubsetCreate( vDimName, vSubName );

vYear1 = StringToNumber( SUBST( pTargetVersion, 6, 4) );
vYear2 = vYear1 + 1;
vYear3 = vYear2 + 1;

pAPYear1 = NumberToString(vYear1)|' - Approved Plan';
pAPYear2 = NumberToString(vYear2)|' - Approved Plan';
pAPYear3 = NumberToString(vYear3)|' - Approved Plan';

SubsetElementInsert( vDimName, vSubName, pAPYear1, 1 );
SubsetElementInsert( vDimName, vSubName, pAPYear2, 2 );
SubsetElementInsert( vDimName, vSubName, pAPYear3, 3 );

TEXTOUTPUT( 'D:\TM1 Servers\AJDOF_Budget\TrgYear.txt', pAPYear1, pAPYear2, pAPYear3 );

ViewSubsetAssign( vTrgCube, vTrgView, vDimName, vSubName );

ViewZeroOut( vTrgCube, vTrgView );


573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,18

#****Begin: Generated Statements***
#****End: Generated Statements****






vYear1Value = CellGetN ( vSrcCube, NumberToString(pYear1), V2, V3, V4 );
vYear2Value = CellGetN ( vSrcCube, NumberToString(pYear2), V2, V3, V4 );
vYear3Value = CellGetN ( vSrcCube, NumberToString(pYear3), V2, V3, V4 );



CellPutN ( vYear1Value, vTrgCube, pAPYear1, V2, V3, V4 );
CellPutN ( vYear2Value, vTrgCube, pAPYear2, V2, V3, V4 );
CellPutN ( vYear3Value, vTrgCube, pAPYear3, V2, V3, V4 );
575,33

#****Begin: Generated Statements***
#****End: Generated Statements****


Name = GetProcessName();

vSrcCube = 'Plan Total';
vSrcView = '_Src_'|Name;

ViewDestroy( vSrcCube, vSrcView );


vDimName = 'Plan Year';
vSubName = vSrcView;

SubsetDestroy( vDimName, vSubName );



vTrgCube = 'Plan Total';
vTrgView = '_Trg_'|Name;

OldCubeLogChanges = CUBEGETLOGCHANGES(vTrgCube);
CUBESETLOGCHANGES(vTrgCube, 1);

ViewDestroy( vTrgCube, vTrgView );


vDimName = 'Plan Year';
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
