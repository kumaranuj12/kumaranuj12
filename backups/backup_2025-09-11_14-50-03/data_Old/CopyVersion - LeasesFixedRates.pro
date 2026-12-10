601,100
602,"CopyVersion - LeasesFixedRates"
562,"VIEW"
586,"Leases Fixed Rates"
585,"Leases Fixed Rates"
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
570,VE-Leases Fixed Rates-zSource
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
pSourceVersion,"Actuals"
pTargetVersion,"Forecast"
637,2
pSourceVersion,"Source Version"
pTargetVersion,"Target Version"
577,8
Versions
vTenure
vEvent
vMeasures
vValue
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
3
2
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
572,94

#****Begin: Generated Statements***
#****End: Generated Statements****

# Updated with multi level text required month select to be removed tmk

RC = 0;

CubeName = 'Leases Fixed Rates';
ViewNameSource = 'VE-' | CubeName | '-zSource' ;
ViewNameTarget =  'VE-' | CubeName | '-zLoad' ;

CUBESETLOGCHANGES(CubeName, 0);

#  Destroy previous views and subsets for forecast transfer 

ViewDestroy (CubeName, ViewNameTarget);
SubsetDestroy ('Versions_PM', ViewNameTarget);
SubsetDestroy ('Event Name', ViewNameTarget);
SubsetDestroy ('Tenure ID', ViewNameTarget);
SubsetDestroy ('Fixed Rates Measures', ViewNameTarget);

# Create views and subsets to Zero out

SubsetCreate ('Versions_PM', ViewNameTarget);
SubsetElementInsert ( 'Versions_PM',  ViewNameTarget, pTargetVersion, 1);

# Create Event Name
sMDX = '{TM1SUBSETALL( [Event Name] )}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

# Create Tenure ID
sMDX = '{TM1SUBSETALL( [Tenure ID] )} ';
SubsetCreatebyMDX(ViewNameTarget, sMDX);

# Create Extension Options Measures
sMDX=' {TM1SUBSETALL( [Fixed Rates Measures] )}';
SubsetCreatebyMDX(ViewNameTarget, sMDX);

ViewCreate( CubeName, ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Versions_PM', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Event Name', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Tenure ID', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Fixed Rates Measures', ViewNameTarget);
ViewRowDimensionSet(CubeName, ViewNameTarget,  'Versions_PM', 1);
ViewRowDimensionSet (CubeName, ViewNameTarget, 'Event Name', 2);
ViewRowDimensionSet (CubeName, ViewNameTarget, 'Tenure ID', 3);
ViewRowDimensionSet (CubeName, ViewNameTarget, 'Fixed Rates Measures',4);

# Zero out the Target values
# Zero out canceled as they intend to add manual events
#VIEWZEROOUT(CubeName, ViewNameTarget);

#Delete view to create source version 

ViewDestroy (CubeName, ViewNameSource);
SubsetDestroy ('Versions_PM', ViewNameSource);
SubsetDestroy ('Event Name', ViewNameSource);
SubsetDestroy ('Tenure ID', ViewNameSource);
SubsetDestroy ('Fixed Rates Measures', ViewNameSource);

SubsetCreate ('Versions_PM', ViewNameSource);
SubsetElementInsert ( 'Versions_PM',  ViewNameSource, pSourceVersion, 1);

# Create Event Name
sMDX = '{TM1SUBSETALL( [Event Name] )}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

# Create Tenure ID
sMDX = '{TM1SUBSETALL( [Tenure ID] )} ';
SubsetCreatebyMDX( ViewNameSource, sMDX);

# Create Fixed Rates Measures
sMDX=' {TM1SUBSETALL( [Fixed Rates Measures] )}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

# Create the Source view
ViewCreate( CubeName, ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Versions_PM', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Event Name', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Tenure ID', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Fixed Rates Measures', ViewNameSource);
ViewRowDimensionSet(CubeName, ViewNameSource,  'Versions_PM', 1);
ViewRowDimensionSet (CubeName, ViewNameSource, 'Event Name', 2);
ViewRowDimensionSet (CubeName, ViewNameSource, 'Tenure ID', 3);
ViewRowDimensionSet (CubeName, ViewNameSource, 'Fixed Rates Measures',4);

ViewExtractSkipCalcsSet(CubeName, ViewNameSource, 0);
ViewExtractSkipZeroesSet(CubeName, ViewNameSource, 1);

# Set new views as the datasource:
    DatasourceNameForServer = CubeName;
    DatasourceCubeView = ViewNameSource;

573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,23

#****Begin: Generated Statements***
#****End: Generated Statements****

# Copy from source Version to Target Version
vMeasureType = DType('Fixed Rates Measures',vMeasures);
IF (vMeasureType @='S' & CellIsUpdateable(CubeName, pTargetVersion,vEvent,vTenure, vMeasures)=1);
	CellPutS (vValue, CubeName, pTargetVersion,vEvent,vTenure, vMeasures);
ELSEIF (vMeasureType@='N' & CellIsUpdateable(CubeName,  pTargetVersion,vEvent,vTenure, vMeasures)=1);
	vValueN = StringToNumber(vValue);
	CellPutN (vValueN, CubeName, pTargetVersion,vEvent,vTenure, vMeasures);
ENDIF;

# Copy Version Log
IF (RC = 0);
	Asciioutput('..\logs\System\CopyVersion.csv', 'TargetVersion','TenureID','EventName', 'FixedRatesMeasures','Value');
	RC = RC+ 1;
ENDIF;

Asciioutput('..\logs\System\CopyVersion.csv', pTargetVersion, 'TenureID',vEvent,vMeasures, vValue);



575,18

#****Begin: Generated Statements***
#****End: Generated Statements****

CUBESETLOGCHANGES(CubeName, 1);

ViewDestroy (CubeName, ViewNameSource);
SubsetDestroy ('Versions_PM', ViewNameSource);
SubsetDestroy ('Event Name', ViewNameSource);
SubsetDestroy ('Tenure ID', ViewNameSource);
SubsetDestroy ('Fixed Rates Measures', ViewNameSource);

ViewDestroy (CubeName, ViewNameTarget);
SubsetDestroy ('Versions_PM', ViewNameTarget);
SubsetDestroy ('Event Name', ViewNameTarget);
SubsetDestroy ('Tenure ID', ViewNameTarget);
SubsetDestroy ('Fixed Rates Measures', ViewNameTarget);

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
