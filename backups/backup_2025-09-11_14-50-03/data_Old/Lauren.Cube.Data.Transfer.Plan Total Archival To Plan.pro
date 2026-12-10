601,100
602,"Lauren.Cube.Data.Transfer.Plan Total Archival To Plan"
562,"VIEW"
586,"Plan Total"
585,"Plan Total"
564,
565,"usY9l3D`qqgC[jyB`:z5saMo9dv9FVJK1w]ed@Crj6Gbl^?H`h:v1Y^1LOA7AqqI>[dM>SZm<W2ksh_t?w<p[\2BnaBMN6VcpZYDQR9L^q7SM7=e3_M?keEPN<w<kl4<\KTDOVcMouU`o@<6GVqH4hMPI[NtYv16n8:0uzzyqH[8dk9e0otrBE5sXAZ;Y9FXLl1UNftO"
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
570,_PlanSource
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
pSourceVersion,"Plan 2019 - Approved Plan"
pTargetVersion,"Plan 2019"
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
572,106

#****Begin: Generated Statements***
#****End: Generated Statements****


#=================================================================================#
#	This process is created on 9th Jun 2021 by Aditya Karanjavkar - Lauren Infotech	#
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

pAPYear1 = NumberToString(pYear1)|' - Approved Plan';
pAPYear2 = NumberToString(pYear2)|' - Approved Plan';
pAPYear3 = NumberToString(pYear3)|' - Approved Plan';

SubsetElementInsert( vDimName, vSubName, pAPYear1, 1 );
SubsetElementInsert( vDimName, vSubName, pAPYear2, 2 );
SubsetElementInsert( vDimName, vSubName, pAPYear3, 3 );


TEXTOUTPUT( 'D:\TM1 Servers\AJDOF_Budget\SrcYear.txt', pAPYear1, pAPYear2,pAPYear3 );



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

SubsetElementInsert( vDimName, vSubName, NumberToString(vYear1), 1 );
SubsetElementInsert( vDimName, vSubName, NumberToString(vYear2), 2 );
SubsetElementInsert( vDimName, vSubName, NumberToString(vYear3), 3 );



TEXTOUTPUT( 'D:\TM1 Servers\AJDOF_Budget\TrgYear.txt', NumberToString(vYear1), NumberToString(vYear2), NumberToString(vYear3) );

ViewSubsetAssign( vTrgCube, vTrgView, vDimName, vSubName );

ViewZeroOut( vTrgCube, vTrgView );


573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,17

#****Begin: Generated Statements***
#****End: Generated Statements****



vYear1Value = CellGetN ( vSrcCube,pAPYear1, V2, V3, V4 );
vYear2Value = CellGetN ( vSrcCube, pAPYear2, V2, V3, V4 );
vYear3Value = CellGetN ( vSrcCube, pAPYear3, V2, V3, V4 );



CellPutN ( vYear1Value, vTrgCube, NumberToString(vYear1), V2, V3, V4 );
CellPutN ( vYear2Value, vTrgCube, NumberToString(vYear2), V2, V3, V4 );
CellPutN ( vYear3Value, vTrgCube, NumberToString(vYear3), V2, V3, V4 );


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
