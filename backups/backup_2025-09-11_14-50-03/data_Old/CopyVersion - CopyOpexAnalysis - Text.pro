601,100
602,"CopyVersion - CopyOpexAnalysis - Text"
562,"VIEW"
586,"Opex Analysis Cube"
585,"Opex Analysis Cube"
564,
565,"jrSZD6;XYpaod]cgPQ5g7h=SKgm?\y=R5P@T607:8J28huZqKk=oUJjGIww6zl7X58TsCN2a:xh=6;ghC=uhmqDo7mILZvzUbg\T=Nr?5^89Y2Pl]_MqNvcko?LmMn`NdErDzd@`?>>H4=bEumB>ina;Vo9S\27DQX]D\N^8Dzzp_\ZFWh1c13b=jJL1s4fh9K9nS8Fw"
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
570,VE-Opex Plan Cube-zSource
571,
569,0
592,0
599,1000
560,4
pSourceVersion
pTargetVersion
pSourceYear
pTargetYear
561,4
2
2
2
2
590,4
pSourceVersion,"Budget 2018 8+4F"
pTargetVersion,"Forecast"
pSourceYear,"2018"
pTargetYear,"2018"
637,4
pSourceVersion,"Source Version"
pTargetVersion,"Target Version"
pSourceYear,"Source Year"
pTargetYear,"Target Year"
577,14
vVer
vCo
vCur
vFM
vFY
vSub
vGLA
vBU
vSM
vPM
vValue
NVALUE
SVALUE
VALUE_IS_STRING
578,14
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
2
1
579,14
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
0
0
0
580,14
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
581,14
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
582,11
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
603,0
572,211

#****Begin: Generated Statements***
#****End: Generated Statements****

CUBESETLOGCHANGES('Opex Plan Cube', 0);

#### Set variables #####

SourceCubeName= 'Opex Analysis Cube';
CubeName = 'Opex Plan Cube';
DimMeasures = 'Analysis Measures';
ViewNameSource = 'VE-' | CubeName | '-zSource' ;
ViewNameZero =  'VE-' | CubeName | '-zZero' ;
vCur = 'Local';
RC=0;
vFileName = 'CopyVersionValues.csv';
vOutput = '..\DataSources\Exports\' | vFileName;

##### ZeroOut View ######

# delete view prior to creation
ViewDestroy (CubeName, ViewNameZero);
SubsetDestroy ('Versions_PM', ViewNameZero);
SubsetDestroy ('Company', ViewNameZero);
SubsetDestroy ('Currency_PM', ViewNameZero);
SubsetDestroy ('Fiscal Months', ViewNameZero);
SubsetDestroy ('Fiscal Years', ViewNameZero);
SubsetDestroy ('SubAccounts', ViewNameZero);
SubsetDestroy ('GL_Accounts', ViewNameZero);
SubsetDestroy ('BusUnits', ViewNameZero);
SubsetDestroy ('Plan Measures', ViewNameZero);

# Create views and subsets to Zero out

SubsetCreate ('Versions_PM', ViewNameZero);
SubsetElementInsert ( 'Versions_PM',  ViewNameZero, pTargetVersion, 1);

#Create Company
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Company] )}, 0)}';
SubsetCreatebyMDX( ViewNameZero, sMDX);

#Create currency
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Currency_PM] )}, 0)}';
SubsetCreatebyMDX( ViewNameZero, sMDX);

#Create Fiscal Months
sDim = 'Fiscal Months';
sSub= ViewNameZero;
SubsetCreate(sDim, sSub);
nMax = DIMSIZ(sDim);
nCtr = 1;
WHILE(nCtr <= nMax);
	sEl = DIMNM(sDim, nCtr);
	sLvl = ELLEV(sDim, sEl);
	IF(sLvl=0 % sEl@='Total Months');
		SubsetElementInsert( sDim, sSub, sEl, 0 );
	ENDIF;
	nCtr = nCtr + 1;
END;

# create year
sMDX = '{ [Fiscal Years].[' | pTargetYear | '] }' ;
SubsetCreatebyMDX( ViewNameZero, sMDX);

#Create SubAccounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [SubAccounts] )}, 0)}';
SubsetCreatebyMDX( ViewNameZero, sMDX);

#Create GL_Accounts
sMDX = '{TM1SUBSETALL( [GL_Accounts] )}';
SubsetCreatebyMDX( ViewNameZero, sMDX);

#Create BusUnits
sMDX = '{TM1SUBSETALL( [BusUnits] )}';
SubsetCreatebyMDX( ViewNameZero, sMDX);

#Create Plan Measures
sDim='Plan Measures';
sSub= ViewNameZero;
SubsetCreate(sDim, sSub);
SubsetElementInsert( sDim, sSub, 'Assumptions', 0 );
SubsetElementInsert( sDim, sSub, 'Variance Explanations Bud to Act', 0 );
SubsetElementInsert( sDim, sSub, 'Variance Explanations Bud to Bud', 0 );
SubsetElementInsert( sDim, sSub, 'Variance Explanations Bud to FCST', 0 );
SubsetElementInsert( sDim, sSub, 'Variance Explanations FCST to Act', 0 );
SubsetElementInsert( sDim, sSub, 'Variance Explanations FCST to Bud', 0 );
SubsetElementInsert( sDim, sSub, 'Variance Explanations FCST to FCST', 0 );

ViewCreate( CubeName, ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'Versions_PM', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'Company', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'Currency_PM', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'Fiscal Months', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'Fiscal Years', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'BusUnits', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'SubAccounts', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'GL_Accounts', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'Plan Measures', ViewNameZero);

# Zero out the Target values
VIEWZEROOUT(CubeName, ViewNameZero);

##### Source View ######

# create Source view to copy from
# Delete view prior to creating the source
ViewDestroy (SourceCubeName, ViewNameSource);
SubsetDestroy ('Versions', ViewNameSource);
SubsetDestroy ('Company', ViewNameSource);
SubsetDestroy ('Currency', ViewNameSource);
SubsetDestroy ('Fiscal Months', ViewNameSource);
SubsetDestroy ('Fiscal Years', ViewNameSource);
SubsetDestroy ('SubAccounts', ViewNameSource);
SubsetDestroy ('GL_Accounts', ViewNameSource);
SubsetDestroy ('BusUnits', ViewNameSource);
SubsetDestroy ('Scale Measure', ViewNameSource);
SubsetDestroy ('Analysis Measures', ViewNameSource);

# create Versions_PM
SubsetCreate ('Versions', ViewNameSource);
SubsetElementInsert ( 'Versions',  ViewNameSource, pSourceVersion, 1);

#Create Company
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Company] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create currency
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Currency] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create Fiscal Months
sDim = 'Fiscal Months';
sSub= ViewNameSource;
SubsetCreate( sDim, sSub );
nMax = DIMSIZ(sDim);
nCtr = 1;
WHILE(nCtr <= nMax);
	sEl = DIMNM(sDim, nCtr);
	sLvl = ELLEV(sDim, sEl);
	IF(sLvl=0 % sEl@='Total Months');
		SubsetElementInsert( sDim, sSub, sEl, 0 );
	ENDIF;
	nCtr = nCtr + 1;
END;

# create year
sMDX = '{ [Fiscal Years].[' | pSourceYear | '] }' ;
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create SubAccounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [SubAccounts] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create GL_Accounts
sMDX = '{TM1SUBSETALL( [GL_Accounts] )}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create BusUnits
sMDX = '{TM1SUBSETALL( [BusUnits] )}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create Scale Measure
sMDX = '{ [Scale Measure].[No Scale]}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create Plan Measures
sDim = 'Analysis Measures';
sSub= ViewNameSource;
SubsetCreate(sDim, sSub);
SubsetElementInsert( sDim, sSub, 'Assumptions', 0 );
SubsetElementInsert( sDim, sSub, 'Variance Explanations Bud to Act', 0 );
SubsetElementInsert( sDim, sSub, 'Variance Explanations Bud to Bud', 0 );
SubsetElementInsert( sDim, sSub, 'Variance Explanations Bud to FCST', 0 );
SubsetElementInsert( sDim, sSub, 'Variance Explanations FCST to Act', 0 );
SubsetElementInsert( sDim, sSub, 'Variance Explanations FCST to Bud', 0 );
SubsetElementInsert( sDim, sSub, 'Variance Explanations FCST to FCST', 0 );

# Create the Source view
ViewCreate( SourceCubeName, ViewNameSource);
ViewSubsetAssign (SourceCubeName, ViewNameSource, 'Versions', ViewNameSource);
ViewSubsetAssign (SourceCubeName, ViewNameSource, 'Company', ViewNameSource);
ViewSubsetAssign (SourceCubeName, ViewNameSource, 'Currency', ViewNameSource);
ViewSubsetAssign (SourceCubeName, ViewNameSource, 'Fiscal Months', ViewNameSource);
ViewSubsetAssign (SourceCubeName, ViewNameSource, 'Fiscal Years', ViewNameSource);
ViewSubsetAssign (SourceCubeName, ViewNameSource, 'BusUnits', ViewNameSource);
ViewSubsetAssign (SourceCubeName, ViewNameSource, 'SubAccounts', ViewNameSource);
ViewSubsetAssign (SourceCubeName, ViewNameSource, 'GL_Accounts', ViewNameSource);
ViewSubsetAssign (SourceCubeName, ViewNameSource, 'Scale Measure', ViewNameSource);
ViewSubsetAssign (SourceCubeName, ViewNameSource, 'Analysis Measures', ViewNameSource);
ViewRowDimensionSet(SourceCubeName, ViewNameSource,  'Versions', 1);
ViewRowDimensionSet (SourceCubeName, ViewNameSource, 'Company', 2);
ViewRowDimensionSet (SourceCubeName, ViewNameSource, 'Currency', 3);
ViewRowDimensionSet(SourceCubeName, ViewNameSource, 'Fiscal Months',4);
ViewRowDimensionSet(SourceCubeName, ViewNameSource, 'Fiscal Years', 5);
ViewRowDimensionSet (SourceCubeName, ViewNameSource, 'SubAccounts', 6);
ViewRowDimensionSet (SourceCubeName, ViewNameSource, 'GL_Accounts',7);
ViewRowDimensionSet (SourceCubeName, ViewNameSource, 'BusUnits', 8);
ViewRowDimensionSet (SourceCubeName, ViewNameSource, 'Scale Measure',9);
ViewRowDimensionSet (SourceCubeName, ViewNameSource, 'Analysis Measures',10);

ViewExtractSkipCalcsSet(SourceCubeName, ViewNameSource,0);
ViewExtractSkipZeroesSet(SourceCubeName, ViewNameSource,1);
ViewExtractSkipRuleValuesSet(SourceCubeName, ViewNameSource,1);


#### Set new views as the datasource #####

DatasourceNameForServer = SourceCubeName;
DatasourceCubeView = ViewNameSource;


573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,16

#****Begin: Generated Statements***
#****End: Generated Statements****

vCur_Co=AttrS('Company',vCo,'Currency');
IF(vCur@=vCur_Co);
	CellPutS (vValue, CubeName, pTargetVersion, vCo, 'Local', vFM, pTargetYear, vSub, vGLA, vBU, vPM);
	IF (RC= 0);
		asciioutput ( vOutput, 'TargetVersion', 'Co', 'Cur', 'FM',' TargetYear', 'Subs', 'GLAccts', 'BU', 'PlanMeasures', 'Value'  );
		RC = RC+ 1;
	ELSE;
		asciioutput ( vOutput, pTargetVersion, vCo, vCur,  vFM, pTargetYear, vSub, vGLA, vBU, vPM, vValue );
	ENDIF;
ENDIF;


575,32

#****Begin: Generated Statements***
#****End: Generated Statements****


CUBESETLOGCHANGES(CubeName, 1);

ViewDestroy (CubeName, ViewNameZero);
SubsetDestroy ('Versions_PM', ViewNameZero);
SubsetDestroy ('Company', ViewNameZero);
SubsetDestroy ('Currency_PM', ViewNameZero);
SubsetDestroy ('Fiscal Months', ViewNameZero);
SubsetDestroy ('Fiscal Years', ViewNameZero);
SubsetDestroy ('SubAccounts', ViewNameZero);
SubsetDestroy ('GL_Accounts', ViewNameZero);
SubsetDestroy ('BusUnits', ViewNameZero);
SubsetDestroy ('Plan Measures', ViewNameZero);


ViewDestroy (SourceCubeName, ViewNameSource);
SubsetDestroy ('Versions', ViewNameSource);
SubsetDestroy ('Company', ViewNameSource);
SubsetDestroy ('Currency', ViewNameSource);
SubsetDestroy ('Fiscal Months', ViewNameSource);
SubsetDestroy ('Fiscal Years', ViewNameSource);
SubsetDestroy ('SubAccounts', ViewNameSource);
SubsetDestroy ('GL_Accounts', ViewNameSource);
SubsetDestroy ('BusUnits', ViewNameSource);
SubsetDestroy ('Scale Measure', ViewNameSource);
SubsetDestroy ('Analysis Measures', ViewNameSource);


576,CubeAction=1511DataAction=1503CubeLogChanges=0
930,0
638,1
804,0
1217,1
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
