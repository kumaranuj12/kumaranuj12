601,100
602,"CopyVersion - CopyLeasesAnalysis"
562,"VIEW"
586,"Leases Analysis Cube"
585,"Leases Analysis Cube"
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
570,VE-Leases Analysis Cube-zSource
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
pSourceVersion,"Forecast 2018 4+8"
pTargetVersion,"Forecast"
637,2
pSourceVersion,"Source Version"
pTargetVersion,"Target Version"
577,15
Versions
Currency
FM
FY
Company
SubAccounts
GL_Accounts
BusUnits
TenureID
ScaleMeasure
Measures
Value
NVALUE
SVALUE
VALUE_IS_STRING
578,15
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
2
1
579,15
1
2
4
3
5
6
7
8
9
10
11
12
0
0
0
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
582,12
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
603,0
572,192

#****Begin: Generated Statements***
#****End: Generated Statements****

####### Set variables #####

SourceCubeName = 'Leases Analysis Cube';
ViewNameSource =  'VE-' | SourceCubeName | '-zSource' ;
CubeName = 'Leases Cube';
ViewNameZero =  'VE-' | CubeName | '-zZero' ;
vSM = 'No Scale';
vRC = 0;
vFileName = 'CopyVersionValues.csv';
vOutput = '..\DataSources\Exports\' | vFileName;
DimMeasures='Leases Measures';

CUBESETLOGCHANGES(SourceCubeName, 0);
CUBESETLOGCHANGES(CubeName, 0);

##### ZeroOut View ######

ViewDestroy (CubeName, ViewNameZero);
SubsetDestroy ('Versions_PM', ViewNameZero);
SubsetDestroy ('Currency_PM', ViewNameZero);
SubsetDestroy ('Fiscal Month Year', ViewNameZero);
SubsetDestroy ('Company', ViewNameZero);
SubsetDestroy ('SubAccounts', ViewNameZero);
SubsetDestroy ('GL_Accounts', ViewNameZero);
SubsetDestroy ('BusUnits', ViewNameZero);
SubsetDestroy ('Tenure ID', ViewNameZero);
SubsetDestroy ('Leases Measures', ViewNameZero);

# Create Version
SubsetCreate ('Versions_PM', ViewNameZero);
SubsetElementInsert ( 'Versions_PM',  ViewNameZero, pTargetVersion, 1);

# Create Currency
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Currency_PM] )}, 0)}';
SubsetCreatebyMDX( ViewNameZero, sMDX);

# Create Fiscal Month Year
sMDX = '{TM1SUBSETALL( [Fiscal Month Year] )}';
SubsetCreatebyMDX( ViewNameZero, sMDX);

# Create Company
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Company] )}, 0)}';
SubsetCreatebyMDX( ViewNameZero, sMDX);

# Create SubAccounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [SubAccounts] )}, 0)}';
SubsetCreatebyMDX(ViewNameZero, sMDX);

# Create GL Accounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [GL_Accounts] )}, 0)}';
SubsetCreatebyMDX(ViewNameZero, sMDX);

# Create BusUnits
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [BusUnits] )}, 0)}';
SubsetCreatebyMDX(ViewNameZero, sMDX);

# Create Tenure ID
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Tenure ID] )}, 0)}';
SubsetCreatebyMDX(ViewNameZero, sMDX);

# Create Leases Measures
sMDX = '{ EXCEPT( {TM1SUBSETALL( [Leases Measures] )}, { [Leases Measures].[Review] }) }';
SubsetCreatebyMDX( ViewNameZero, sMDX);

ViewCreate( CubeName, ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'Versions_PM', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'Currency_PM', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'Fiscal Month Year', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'Company', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'SubAccounts', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'GL_Accounts', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'BusUnits', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'Tenure ID', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'Leases Measures', ViewNameZero);

VIEWZEROOUT(CubeName, ViewNameZero);

######## Source View #############

ViewDestroy (SourceCubeName, ViewNameSource);
SubsetDestroy ('Versions', ViewNameSource);
SubsetDestroy ('Currency', ViewNameSource);
SubsetDestroy ('Fiscal Months', ViewNameSource);
SubsetDestroy ('Fiscal Years', ViewNameSource);
SubsetDestroy ('Company', ViewNameSource);
SubsetDestroy ('SubAccounts', ViewNameSource);
SubsetDestroy ('GL_Accounts', ViewNameSource);
SubsetDestroy ('BusUnits', ViewNameSource);
SubsetDestroy ('Tenure ID', ViewNameSource);
SubsetDestroy ('Scale Measure', ViewNameSource);
SubsetDestroy ('Leases Measures', ViewNameSource);

SubsetCreate ('Versions', ViewNameSource);
SubsetElementInsert ( 'Versions',  ViewNameSource, pSourceVersion, 1);

# Create Currency
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Currency] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

# Create Fiscal Months
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Months] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

# Create Fiscal Years
SubsetCreate ('Fiscal Years', ViewNameSource);

IF(pTargetVersion@='Budget');
	cYearStart=StringToNumber(CellGetS('Global Control','Lease Budget Year','String'));
ELSEIF(pTargetVersion@='Forecast');
	cYearStart=StringToNumber(CellGetS('Global Control','Lease Forecast Year','String'));
ENDIF;

sDim = 'Fiscal Years'; 
nMax = DimSiz(sDim);
nCtr = 1;
WHILE(nCtr <= nMax);
	sEl = DIMNM(sDim,nCtr);
	sLevel= ELLEV(sDim,sEl);
	IF(sLevel=0);	
		nYear= StringToNumber(sEl);
		IF(cYearStart<=nYear);
			SubsetElementInsert( sDim,ViewNameSource,sEl,0);
		ENDIF;
	ENDIF;
	nCtr = nCtr + 1;
END;

# Create Company
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Company] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

# Create SubAccounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [SubAccounts] )}, 0)}';
SubsetCreatebyMDX(ViewNameSource, sMDX);

# Create GL Accounts
sMDX = '{TM1SUBSETALL( [GL_Accounts] )}';
SubsetCreatebyMDX(ViewNameSource, sMDX);

# Create BusUnits
sMDX = '{TM1SUBSETALL( [BusUnits] )}';
SubsetCreatebyMDX(ViewNameSource, sMDX);

# Create Tenure ID
sMDX = '{TM1SUBSETALL( [Tenure ID] )}';
SubsetCreatebyMDX(ViewNameSource, sMDX);

#Create Scale Measure
sMDX = '{ [Scale Measure].[No Scale]}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

# Create Leases Measures
sMDX = '{ EXCEPT( {TM1SUBSETALL( [Leases Measures] )}, { [Leases Measures].[Review] }) }';
SubsetCreatebyMDX( ViewNameSource, sMDX);

# Create the Source view
ViewCreate(SourceCubeName, ViewNameSource);
ViewSubsetAssign(SourceCubeName, ViewNameSource, 'Versions', ViewNameSource);
ViewSubsetAssign(SourceCubeName, ViewNameSource, 'Currency', ViewNameSource);
ViewSubsetAssign(SourceCubeName, ViewNameSource, 'Fiscal Months', ViewNameSource);
ViewSubsetAssign(SourceCubeName, ViewNameSource, 'Fiscal Years', ViewNameSource);
ViewSubsetAssign(SourceCubeName, ViewNameSource, 'Company', ViewNameSource);
ViewSubsetAssign(SourceCubeName, ViewNameSource, 'SubAccounts', ViewNameSource);
ViewSubsetAssign(SourceCubeName, ViewNameSource, 'GL_Accounts', ViewNameSource);
ViewSubsetAssign(SourceCubeName, ViewNameSource, 'BusUnits', ViewNameSource);
ViewSubsetAssign(SourceCubeName, ViewNameSource, 'Tenure ID', ViewNameSource);
ViewSubsetAssign(SourceCubeName, ViewNameSource, 'Scale Measure', ViewNameSource);
ViewSubsetAssign(SourceCubeName, ViewNameSource, 'Leases Measures', ViewNameSource);
ViewRowDimensionSet(SourceCubeName, ViewNameSource,  'Versions', 1);
ViewRowDimensionSet(SourceCubeName, ViewNameSource, 'Currency', 2);
ViewRowDimensionSet(SourceCubeName, ViewNameSource, 'Fiscal Months', 3);
ViewRowDimensionSet(SourceCubeName, ViewNameSource, 'Fiscal Years', 4);
ViewRowDimensionSet(SourceCubeName, ViewNameSource, 'Company',5);
ViewRowDimensionSet(SourceCubeName, ViewNameSource, 'SubAccounts',6);
ViewRowDimensionSet(SourceCubeName, ViewNameSource, 'GL_Accounts',7);
ViewRowDimensionSet(SourceCubeName, ViewNameSource, 'BusUnits',8);
ViewRowDimensionSet(SourceCubeName, ViewNameSource, 'Tenure ID',9);
ViewRowDimensionSet(SourceCubeName, ViewNameSource, 'Scale Measure',10);
ViewRowDimensionSet(SourceCubeName, ViewNameSource, 'Leases Measures',11);

ViewExtractSkipCalcsSet(SourceCubeName, ViewNameSource, 0);
ViewExtractSkipZeroesSet(SourceCubeName, ViewNameSource, 1);
ViewExtractSkipRuleValuesSet(SourceCubeName, ViewNameSource,1);

# Set new views as the datasource:
DatasourceNameForServer = SourceCubeName;
DatasourceCubeView = ViewNameSource;

573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,32

#****Begin: Generated Statements***
#****End: Generated Statements****

vCur_Co=AttrS('Company',Company,'Currency');

vYearMap=AttrS('Fiscal Months', FM,'Year');
if (vYearMap@='PY');
	vYear = NUmberToString(StringToNumber(FY)-1);
endif;
vPeriod=AttrS('Fiscal Months', FM,'DisplayName')|' '|vYear;


IF(Currency@=vCur_Co);
	vMeasureType = DType('Leases Measures', Measures);
	IF (vMeasureType @='S' & CellIsUpdateable(CubeName, pTargetVersion, 'Local', vPeriod, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, Measures)=1);
		CellPutS (Value, CubeName, pTargetVersion,'Local', vPeriod, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, Measures);
	ELSEIF (vMeasureType@='N' & CellIsUpdateable(CubeName, pTargetVersion,'Local', vPeriod, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, Measures)=1);
		ValueN = StringToNumber(Value);
		CellPutN (ValueN, CubeName, pTargetVersion,'Local', vPeriod, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, Measures);
	ENDIF;

	IF (vRC = 0);
		asciioutput (vOutput, 'Version','Company','FiscalMonth','SubAccounts','GLAccounts','BusUnits','TenureID', 'LeasesMeasures','Value');
		vRC = vRC+ 1;
	ELSE;
		asciioutput (vOutput, pTargetVersion,Company,vPeriod,SubAccounts,GL_Accounts,BusUnits,TenureID,Measures,Value);
		vRC = vRC+ 1;
	ENDIF;
ENDIF;


575,30

#****Begin: Generated Statements***
#****End: Generated Statements****

CUBESETLOGCHANGES(CubeName, 1);

ViewDestroy (SourceCubeName, ViewNameSource);
SubsetDestroy ('Versions', ViewNameSource);
SubsetDestroy ('Currency', ViewNameSource);
SubsetDestroy ('Fiscal Months', ViewNameSource);
SubsetDestroy ('Fiscal Years', ViewNameSource);
SubsetDestroy ('Company', ViewNameSource);
SubsetDestroy ('SubAccounts', ViewNameSource);
SubsetDestroy ('GL_Accounts', ViewNameSource);
SubsetDestroy ('BusUnits', ViewNameSource);
SubsetDestroy ('Tenure ID', ViewNameSource);
SubsetDestroy ('Scale Measure', ViewNameSource);
SubsetDestroy ('Leases Measures', ViewNameSource);

ViewDestroy (CubeName, ViewNameZero);
SubsetDestroy ('Versions_PM', ViewNameZero);
SubsetDestroy ('Currency_PM', ViewNameZero);
SubsetDestroy ('Fiscal Month Year', ViewNameZero);
SubsetDestroy ('Company', ViewNameZero);
SubsetDestroy ('SubAccounts', ViewNameZero);
SubsetDestroy ('GL_Accounts', ViewNameZero);
SubsetDestroy ('BusUnits', ViewNameZero);
SubsetDestroy ('Tenure ID', ViewNameZero);
SubsetDestroy ('Leases Measures', ViewNameZero);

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
