601,100
602,"LeaseCalcs_4Currency"
562,"VIEW"
586,"Leases Cube"
585,"Leases Cube"
564,
565,"bYaz3eyyzVKNZUatVO9CD6Oy:vmn7\[M_7yC252VFb5bJ[aapdEFX9mnnt>7bo<s;lu9FTH=U@oFpABpGJPIDwVy><;mi23us_^FJ<ZlfEK>X<u0Y<JG[2L?H]7ZZvs=?CE7K[COOTmrd@9p\R\CqmNwBw5Lny<_NW=ohrghA=4LYC5meMWaCJ<pqw1k;iCscGB6KdO\"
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
589,
568,""""
570,VE-Leases Cube-zSource
571,
569,0
592,0
599,1000
560,1
pVersion
561,1
2
590,1
pVersion,""
637,1
pVersion,""
577,13
Versions_PM
Currency
MonthYear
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
1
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
VarType=33ColType=827
603,0
572,95

#****Begin: Generated Statements***
#****End: Generated Statements****

###This code is for TA & DA to execute cycle panel jobs against contributor objects##
CubeLockOverride(1);
########################################################################

# Updated with multi level text required month select to be removed tmk

CubeName = 'Leases Cube';
ViewNameSource = 'VE-' | CubeName | '-zSource' ;
Attribute='Attribute';
CUBESETLOGCHANGES(CubeName, 0);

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
SubsetElementInsert ( 'Versions_PM',  ViewNameSource, pVersion, 1);

# Create Currency
SubsetCreate ('Currency_PM', ViewNameSource);
SubsetElementInsert ( 'Currency_PM',  ViewNameSource, 'Local', 1);


# Create Fiscal Month Year
sMDX = '{ EXCEPT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Month Year] )}, 0)}, { [Fiscal Month Year].[Attribute] }) }';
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
SubsetCreate ('Leases Measures', ViewNameSource);
SubsetElementInsert ( 'Leases Measures',  ViewNameSource, 'Lease Value', 1);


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

ViewExtractSkipCalcsSet(CubeName, ViewNameSource, 1);
ViewExtractSkipZeroesSet(CubeName, ViewNameSource, 1);

# Set new views as the datasource:
    DatasourceNameForServer = CubeName;
    DatasourceCubeView = ViewNameSource;


573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,18

#****Begin: Generated Statements***
#****End: Generated Statements****

vE1Currency=CellGetS(CubeName, pVersion, Currency, Attribute, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'CompanyCurrency');
vPortfolioCurrency=CellGetS(CubeName, pVersion, Currency, Attribute, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'CostCurrency');
vMonth='M'|AttrS('Fiscal Month Year',MonthYear,'Month');
vYear=AttrS('Fiscal Month Year',ElPar('Fiscal Month Year',MonthYear,1),'YearCalendar');

IF(vE1Currency@<>vPortfolioCurrency);
	vXR=CellGetN('Currency Exchange Cube',pVersion,Company,'Opex',vE1Currency,vPortfolioCurrency,vMonth,vYear,'Rate');
ELSE;
	vXR=1;
ENDIF;

Value=Value\vXR;
CellPutN (Value, CubeName, pVersion,'Local_Portfolio', MonthYear, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, Measures);

575,18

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
