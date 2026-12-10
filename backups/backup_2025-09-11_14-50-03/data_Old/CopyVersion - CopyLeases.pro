601,100
602,"CopyVersion - CopyLeases"
562,"VIEW"
586,"Leases Cube"
585,"Leases Cube"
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
570,VE-Leases Cube-zSource
571,
569,0
592,0
599,1000
560,4
pSourceVersion
pTargetVersion
pCopyExt
pCopyBud
561,4
2
2
2
2
590,4
pSourceVersion,"Actuals"
pTargetVersion,"Forecast"
pCopyExt,""
pCopyBud,""
637,4
pSourceVersion,"Source Version"
pTargetVersion,"Target Version"
pCopyExt,""
pCopyBud,""
577,13
Versions_PM
Currency
Attribute
Company
SubAccounts
GL_Accounts
BusUnits
TenureID
Measures
Value
NVALUE
SVALUE
VALUE_IS_STRING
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
1
2
1
579,13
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
0
0
0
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
582,10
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
572,198

#****Begin: Generated Statements***
#****End: Generated Statements****


###This code is for TA & DA to execute cycle panel jobs against contributor objects##
CubeLockOverride(1);
########################################################################

# Updated with multi level text required month select to be removed tmk

RC = 0;

CubeName = 'Leases Cube';
ViewNameSource = 'VE-' | CubeName | '-zSource' ;
ViewNameTarget =  'VE-' | CubeName | '-zLoad' ;

CUBESETLOGCHANGES(CubeName, 0);

#  Destroy previous views and subsets for forecast transfer 

ViewDestroy (CubeName, ViewNameTarget);
SubsetDestroy ('Versions_PM', ViewNameTarget);
SubsetDestroy ('Currency_PM', ViewNameTarget);
SubsetDestroy ('Fiscal Month Year', ViewNameTarget);
SubsetDestroy ('Company', ViewNameTarget);
SubsetDestroy ('SubAccounts', ViewNameTarget);
SubsetDestroy ('GL_Accounts', ViewNameTarget);
SubsetDestroy ('BusUnits', ViewNameTarget);
SubsetDestroy ('Tenure ID', ViewNameTarget);
SubsetDestroy ('Leases Measures', ViewNameTarget);

# Create views and subsets to Zero out

SubsetCreate ('Versions_PM', ViewNameTarget);
SubsetElementInsert ( 'Versions_PM',  ViewNameTarget, pTargetVersion, 1);

# Create Currency
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Currency_PM] )}, 0)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

# Create Fiscal Month Year
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Month Year] )}, 0,1)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

# Create Company
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Company] )}, 0)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

# Create SubAccounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [SubAccounts] )}, 0)}';
SubsetCreatebyMDX(ViewNameTarget, sMDX);

# Create GL Accounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [GL_Accounts] )}, 0)}';
SubsetCreatebyMDX(ViewNameTarget, sMDX);

# Create BusUnits
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [BusUnits] )}, 0)}';
SubsetCreatebyMDX(ViewNameTarget, sMDX);

# Create Tenure ID
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Tenure ID] )}, 0)}';
SubsetCreatebyMDX(ViewNameTarget, sMDX);



# Create Leases Measures
sEx = '';
sMDXMeasure = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Leases Measures] )}, 0)}';
if (pTargetVersion@='BudgetA1' % pTargetVersion@='ForecastA1');
	if (pCopyExt@='No');
		sEx = sEx | '[Leases Measures].[ExtensionOption]';
		sSep = ',';
	endif;
	if (pCopyBud@='No');
		sEx = sEx | sSep | '[Leases Measures].[BudgetEndDate]';
	endif;

	sMDXMeasure = '{TM1FILTERBYLEVEL( { EXCEPT( {TM1SUBSETALL( [Leases Measures] )}, {' | sEx| '  }) }, 0)}';
endif;

SubsetCreatebyMDX( ViewNameTarget, sMDXMeasure);

ViewCreate( CubeName, ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Versions_PM', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Currency_PM', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Fiscal Month Year', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Company', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'SubAccounts', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'GL_Accounts', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'BusUnits', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Tenure ID', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Leases Measures', ViewNameTarget);
ViewRowDimensionSet(CubeName, ViewNameTarget,  'Versions_PM', 1);
ViewRowDimensionSet (CubeName, ViewNameTarget, 'Currency_PM', 2);
ViewRowDimensionSet (CubeName, ViewNameTarget, 'Fiscal Month Year', 3);
ViewRowDimensionSet(CubeName, ViewNameTarget, 'Company',4);
ViewRowDimensionSet(CubeName, ViewNameTarget, 'SubAccounts',5);
ViewRowDimensionSet(CubeName, ViewNameTarget, 'GL_Accounts',6);
ViewRowDimensionSet(CubeName, ViewNameTarget, 'BusUnits',7);
ViewRowDimensionSet(CubeName, ViewNameTarget, 'Tenure ID',8);
ViewRowDimensionSet (CubeName, ViewNameTarget, 'Leases Measures',9);

# Zero out the Target values
VIEWZEROOUT(CubeName, ViewNameTarget);

#Delete view to create source version 

ViewDestroy (CubeName, ViewNameSource);
SubsetDestroy ('Versions_PM', ViewNameSource);
SubsetDestroy ('Currency_PM', ViewNameSource);
SubsetDestroy ('Fiscal Month Year', ViewNameSource);
SubsetDestroy ('Company', ViewNameSource);
SubsetDestroy ('SubAccounts', ViewNameSource);
SubsetDestroy ('GL_Accounts', ViewNameSource);
SubsetDestroy ('BusUnits', ViewNameSource);
SubsetDestroy ('Tenure ID', ViewNameSource);
SubsetDestroy ('Leases Measures', ViewNameSource);

SubsetCreate ('Versions_PM', ViewNameSource);
SubsetElementInsert ( 'Versions_PM',  ViewNameSource, pSourceVersion, 1);

# Create Currency
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Currency_PM] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

# Create Fiscal Month Year
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Month Year] )}, 0,1)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

# Create Company
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Company] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

# Create SubAccounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [SubAccounts] )}, 0)}';
SubsetCreatebyMDX(ViewNameSource, sMDX);

# Create GL Accounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [GL_Accounts] )}, 0)}';
SubsetCreatebyMDX(ViewNameSource, sMDX);

# Create BusUnits
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [BusUnits] )}, 0)}';
SubsetCreatebyMDX(ViewNameSource, sMDX);

# Create Tenure ID
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Tenure ID] )}, 0)}';
SubsetCreatebyMDX(ViewNameSource, sMDX);


# Create Leases Measures
sEx = '';
sMDXMeasure = '{ EXCEPT( {TM1SUBSETALL( [Leases Measures] )}, { [Leases Measures].[Review] }) }';
if (pTargetVersion@='BudgetA1' % pTargetVersion@='ForecastA1');
	if (pCopyExt@='No');
		sEx = sEx | ',[Leases Measures].[ExtensionOption]';
	endif;
	if (pCopyBud@='No');
		sEx = sEx | ',[Leases Measures].[BudgetEndDate]';
	endif;

	sMDXMeasure = '{TM1FILTERBYLEVEL( { EXCEPT( {TM1SUBSETALL( [Leases Measures] )}, { [Leases Measures].[BlueSkyValue], [Leases Measures].[Adjustment], [Leases Measures].[Review]' | sEx | '}) }, 0)}';
endif;

SubsetCreatebyMDX( ViewNameSource, sMDXMeasure);


# Create the Source view
ViewCreate( CubeName, ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Versions_PM', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Currency_PM', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Fiscal Month Year', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Company', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'SubAccounts', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'GL_Accounts', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'BusUnits', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Tenure ID', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Leases Measures', ViewNameSource);
ViewRowDimensionSet(CubeName, ViewNameSource,  'Versions_PM', 1);
ViewRowDimensionSet (CubeName, ViewNameSource, 'Currency_PM', 2);
ViewRowDimensionSet (CubeName, ViewNameSource, 'Fiscal Month Year', 3);
ViewRowDimensionSet(CubeName, ViewNameSource, 'Company',4);
ViewRowDimensionSet(CubeName, ViewNameSource, 'SubAccounts',5);
ViewRowDimensionSet(CubeName, ViewNameSource, 'GL_Accounts',6);
ViewRowDimensionSet(CubeName, ViewNameSource, 'BusUnits',7);
ViewRowDimensionSet(CubeName, ViewNameSource, 'Tenure ID',8);
ViewRowDimensionSet (CubeName, ViewNameSource, 'Leases Measures',9);

ViewExtractSkipCalcsSet(CubeName, ViewNameSource, 0);
ViewExtractSkipZeroesSet(CubeName, ViewNameSource, 1);

# Set new views as the datasource:
    DatasourceNameForServer = CubeName;
    DatasourceCubeView = ViewNameSource;


573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,31

#****Begin: Generated Statements***
#****End: Generated Statements****

# Copy from source Version to Target Version
vMeasureType = DType('Leases Measures', Measures);
vAccountMGT = ATTRS('GL_Accounts',GL_Accounts,'Calculated');
if ((pTargetVersion@='ForecastA1' % pTargetVersion@='BudgetA1') & vAccountMGT@='Yes');
	ItemSkip;
endif;
IF (vMeasureType @='S' & CellIsUpdateable(CubeName, pTargetVersion, Currency, Attribute, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, Measures)=1);
	CellPutS (Value, CubeName, pTargetVersion,Currency, Attribute, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, Measures);
ELSEIF (vMeasureType@='N' & CellIsUpdateable(CubeName, pTargetVersion,Currency, Attribute, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, Measures)=1);
	ValueN = StringToNumber(Value);

	CellPutN (ValueN, CubeName, pTargetVersion,Currency, Attribute, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, Measures);
	if (Measures @= 'CostAmount' & (pTargetVersion@='ForecastA1' % pTargetVersion@='BudgetA1'));
		CellPutN (ValueN, CubeName, pTargetVersion,Currency, Attribute, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'CostAmountA1');
		CellPutN (ValueN, CubeName, pTargetVersion,Currency, Attribute, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'CheckCostAmount');
	endif;
ENDIF;

# Copy Version Log
IF (RC = 0);
	asciioutput ( '..\datasources\exports\CopyVersion.csv', 'TargetVersion','Company','SubAccounts','GLAccounts','BusUnits','TenureID', 'LeasesMeasures','Value');
	RC = RC+ 1;
ENDIF;
asciioutput ( '..\datasources\exports\CopyVersion.csv', pTargetVersion, Company,SubAccounts,GL_Accounts,BusUnits,TenureID,Measures, Value);



575,28

#****Begin: Generated Statements***
#****End: Generated Statements****

CUBESETLOGCHANGES(CubeName, 1);

ViewDestroy (CubeName, ViewNameSource);
SubsetDestroy ('Versions_PM', ViewNameSource);
SubsetDestroy ('Currency_PM', ViewNameSource);
SubsetDestroy ('Fiscal Month Year', ViewNameSource);
SubsetDestroy ('Company', ViewNameSource);
SubsetDestroy ('SubAccounts', ViewNameSource);
SubsetDestroy ('GL_Accounts', ViewNameSource);
SubsetDestroy ('BusUnits', ViewNameSource);
SubsetDestroy ('Tenure ID', ViewNameSource);
SubsetDestroy ('Leases Measures', ViewNameSource);

ViewDestroy (CubeName, ViewNameTarget);
SubsetDestroy ('Versions_PM', ViewNameTarget);
SubsetDestroy ('Currency_PM', ViewNameTarget);
SubsetDestroy ('Fiscal Month Year', ViewNameTarget);
SubsetDestroy ('Company', ViewNameTarget);
SubsetDestroy ('SubAccounts', ViewNameTarget);
SubsetDestroy ('GL_Accounts', ViewNameTarget);
SubsetDestroy ('BusUnits', ViewNameTarget);
SubsetDestroy ('Tenure ID', ViewNameTarget);
SubsetDestroy ('Leases Measures', ViewNameTarget);

576,CubeAction=1511DataAction=1503CubeLogChanges=0_DeployParams={&quotdimensionConflictResolutions&quot:{}&#044&quotclass&quot:&quotDeployParams&quot&#044&quotdataAction&quot:&quotACCUMULATE&quot}_ParseParams={&quotskipRows&quot:&quot0&quot&#044&quotlocale&quot:{&quotlanguange&quot:&quoten&quot&#044&quotvariant&quot:&quot&quot&#044&quotcountry&quot:&quotUS&quot}&#044&quotdimensions&quot:[]&#044&quotmeasures&quot:[]&#044&quotnumColumns&quot:&quot10&quot&#044&quothasHeader&quot:&quottrue&quot}_importSourceDefinition={"sourceType":"CUBE_VIEW","originalColumns":null,"cubeViewSource":{"cubeName":"Opex Plan Cube","originalColumns":[],"viewName":"","excludedColumns":[],"columns":[{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vFY","maxLength":0,"minLength":10,"columnName":"vFY","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":0},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vVer","maxLength":0,"minLength":10,"columnName":"vVer","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":1},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vCo","maxLength":0,"minLength":10,"columnName":"vCo","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":2},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vCur","maxLength":0,"minLength":10,"columnName":"vCur","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":3},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vBU","maxLength":0,"minLength":10,"columnName":"vBU","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":4},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vSubs","maxLength":0,"minLength":10,"columnName":"vSubs","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":5},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vGLAccts","maxLength":0,"minLength":10,"columnName":"vGLAccts","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":6},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vPlanMeasures","maxLength":0,"minLength":10,"columnName":"vPlanMeasures","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":7},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vFM","maxLength":0,"minLength":10,"columnName":"vFM","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":8},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vValue","maxLength":0,"minLength":10,"columnName":"vValue","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":9}]},"locale":{"localeIsDefault":false,"localeCurrencySymbol":"$","languageCode":"en","languageDisplay":"English","thousandsSeparator":",","localeCode":"en_US","localeCurrencyCode":"$","localeDisplay":"English (United States)","countryDisplay":"United States","countryCode":"US","decimalSeparator":"."},"excludedColumns":[],"processName":"CopyVersion - OpexPlan Text","columns":[{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vFY","maxLength":0,"minLength":10,"columnName":"vFY","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":0},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vVer","maxLength":0,"minLength":10,"columnName":"vVer","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":1},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vCo","maxLength":0,"minLength":10,"columnName":"vCo","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":2},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vCur","maxLength":0,"minLength":10,"columnName":"vCur","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":3},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vBU","maxLength":0,"minLength":10,"columnName":"vBU","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":4},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vSubs","maxLength":0,"minLength":10,"columnName":"vSubs","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":5},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vGLAccts","maxLength":0,"minLength":10,"columnName":"vGLAccts","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":6},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vPlanMeasures","maxLength":0,"minLength":10,"columnName":"vPlanMeasures","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":7},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vFM","maxLength":0,"minLength":10,"columnName":"vFM","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":8},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vValue","maxLength":0,"minLength":10,"columnName":"vValue","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":9}],"sourceTypeHasBeenChanged":false}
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
