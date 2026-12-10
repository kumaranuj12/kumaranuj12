601,100
602,"CopyVersion - OpexPlan Text"
562,"VIEW"
586,"Opex Plan Cube"
585,"Opex Plan Cube"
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
589,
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
pSourceVersion,"Budget"
pTargetVersion,"Forecast"
pSourceYear,"2018"
pTargetYear,"2018"
637,4
pSourceVersion,"Source Version"
pTargetVersion,"Target Version"
pSourceYear,"Source Year"
pTargetYear,"Target Year"
577,13
vFY
Versions
vCo
vCur
vFM
vSubs
vGLAccts
vBU
vPlanMeasures
vValue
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
5
1
2
3
4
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
572,177

#****Begin: Generated Statements***
#****End: Generated Statements****

###This code is for TA & DA to execute cycle panel jobs against contributor objects##
CubeLockOverride(1);
########################################################################

# updated with multi level text required month select to be removed tmk

RC = 0;

CubeName = 'Opex Plan Cube';
ViewNameSource = 'VE-' | CubeName | '-zSource' ;
ViewNameTarget =  'VE-' | CubeName | '-zLoad' ;
vCur = 'Local';


CUBESETLOGCHANGES(CubeName, 0);

#  Destroy previous views and subsets for forecast transfer 

ViewDestroy (CubeName, ViewNameTarget);
SubsetDestroy ('Versions_PM', ViewNameTarget);
SubsetDestroy ('Company', ViewNameTarget);
SubsetDestroy ('Currency_PM', ViewNameTarget);
SubsetDestroy ('Fiscal Months', ViewNameTarget);
SubsetDestroy ('Fiscal Years', ViewNameTarget);
SubsetDestroy ('SubAccounts', ViewNameTarget);
SubsetDestroy ('GL_Accounts', ViewNameTarget);
SubsetDestroy ('BusUnits', ViewNameTarget);
SubsetDestroy ('Plan Measures', ViewNameTarget);


# Create views and subsets to Zero out

SubsetCreate ('Versions_PM', ViewNameTarget);
SubsetElementInsert ( 'Versions_PM',  ViewNameTarget, pTargetVersion, 1);

#Create Company
sMDX = '{TM1SUBSETALL( [Company] )}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);


#Create currency
#sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Currency_PM] )}, 0)}';
sMDX = '{TM1SUBSETALL( [Currency_PM] )} ';
SubsetCreatebyMDX( ViewNameTarget, sMDX);


#Create Months
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Months] )}, 1,2,3,4,5,6,7)} + {TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Months] )}, 0)}, ASC)}}' ;
SubsetCreatebyMDX( ViewNameTarget, sMDX);

# create year
sMDX = '{ [Fiscal Years].[' | pTargetYear | '] }' ;
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create SubAccounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [SubAccounts] )}, 1,2,3,4,5,6,7)} + {TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [SubAccounts] )}, 0)}, ASC)}}' ;
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create GL_Accounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [GL_Accounts] )}, 1,2,3,4,5,6,7)} + {TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [GL_Accounts] )}, 0)}, ASC)}}' ;
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create BusUnits
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [BusUnits] )}, 1,2,3,4,5,6,7)} + {TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [BusUnits] )}, 0)}, ASC)} ' ;
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create Plan Measures
sMDX = ' {FILTER( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [Plan Measures] )}, 0)}, [Plan Measures].[MeasureType] = "Text")}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

ViewCreate( CubeName, ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Versions_PM', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Company', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Currency_PM', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Fiscal Months', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Fiscal Years', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'SubAccounts', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'GL_Accounts', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'BusUnits', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Plan Measures', ViewNameTarget);
ViewRowDimensionSet(CubeName, ViewNameTarget,  'Versions_PM', 1);
ViewRowDimensionSet (CubeName, ViewNameTarget, 'Company', 2);
ViewRowDimensionSet (CubeName, ViewNameTarget, 'Currency_PM', 3);
ViewRowDimensionSet(CubeName, ViewNameTarget, 'Fiscal Months',4);
ViewRowDimensionSet(CubeName, ViewNameTarget, 'Years', 5);
ViewRowDimensionSet (CubeName, ViewNameTarget, 'SubAccounts', 6);
ViewRowDimensionSet (CubeName, ViewNameTarget, 'GL_Accounts',7);
ViewRowDimensionSet (CubeName, ViewNameTarget, 'BusUnits', 8);
ViewRowDimensionSet (CubeName, ViewNameTarget, 'Plan Measures',9);

# Zero out the Target values
VIEWZEROOUT(CubeName, ViewNameTarget);

#Delete view to create source version 

ViewDestroy (CubeName, ViewNameSource);
SubsetDestroy ('Versions_PM', ViewNameSource);
SubsetDestroy ('Company', ViewNameSource);
SubsetDestroy ('Currency_PM', ViewNameSource);
SubsetDestroy ('Fiscal Months', ViewNameSource);
SubsetDestroy ('Fiscal Years', ViewNameSource);
SubsetDestroy ('SubAccounts', ViewNameSource);
SubsetDestroy ('GL_Accounts', ViewNameSource);
SubsetDestroy ('BusUnits', ViewNameSource);
SubsetDestroy ('Plan Measures', ViewNameSource);

SubsetCreate ('Versions_PM', ViewNameSource);
SubsetElementInsert ( 'Versions_PM',  ViewNameSource, pSourceVersion, 1);

#Create Company
sMDX = '{TM1SUBSETALL( [Company] )}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create currency
sMDX = '{TM1SUBSETALL( [Currency_PM] )} ';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create Months
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Months] )}, 1,2,3,4,5,6,7)} + {TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Months] )}, 0)}, ASC)}}' ;
SubsetCreatebyMDX( ViewNameSource, sMDX);

# Use Source year
SubsetCreate ('Fiscal Years', ViewNameSource);
SubsetElementInsert ( 'Fiscal Years',  ViewNameSource, pSourceYear, 1);

#Create SubAccounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [SubAccounts] )}, 1,2,3,4,5,6,7)} + {TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [SubAccounts] )}, 0)}, ASC)}}' ;
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create GL_Accounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [GL_Accounts] )}, 1,2,3,4,5,6,7)} + {TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [GL_Accounts] )}, 0)}, ASC)}}' ;
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create BusUnits
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [BusUnits] )}, 1,2,3,4,5,6,7)} + {TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [BusUnits] )}, 0)}, ASC)} ' ;
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create Plan Measures
sMDX = ' {FILTER( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [Plan Measures] )}, 0)}, [Plan Measures].[MeasureType] = "Text")}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

# Create the Source view
ViewCreate( CubeName, ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Versions_PM', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Company', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Currency_PM', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Fiscal Months', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Fiscal Years', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'SubAccounts', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'GL_Accounts', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'BusUnits', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Plan Measures', ViewNameSource);
ViewRowDimensionSet(CubeName, ViewNameSource,  'Versions_PM', 1);
ViewRowDimensionSet (CubeName, ViewNameSource, 'Company', 2);
ViewRowDimensionSet (CubeName, ViewNameSource, 'Currency_PM', 3);
ViewRowDimensionSet(CubeName, ViewNameSource, 'Fiscal Months',4);
ViewRowDimensionSet(CubeName, ViewNameSource, 'Years', 5);
ViewRowDimensionSet (CubeName, ViewNameSource, 'SubAccounts', 6);
ViewRowDimensionSet (CubeName, ViewNameSource, 'GL_Accounts',7);
ViewRowDimensionSet (CubeName, ViewNameSource, 'BusUnits', 8);
ViewRowDimensionSet (CubeName, ViewNameSource, 'Plan Measures',9);


ViewExtractSkipCalcsSet(CubeName, ViewNameSource, 0);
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


# copy from source Version to Target Version


CellPutS (vValue, CubeName, pTargetVersion, vCo, vCur, vFM, pTargetYear, vSubs, vGLAccts, vBU, vPlanMeasures);

IF ( 1 = 1 );
IF ( RC= 0);
asciioutput ( '..\datasources\exports\CopyVersionText.csv', 'TargetVersion', 'Co', 'Cur', 'FM',' TargetYear', 'Subs', 'GLAccts', 'BU', 'PlanMeasures', 'Value'  );
RC = RC+ 1;
ENDIF;
asciioutput ( '..\datasources\exports\CopyVersionText.csv', pTargetVersion, vCo, vCur, vFM, pTargetYear, vSubs, vGLAccts, vBU, vPlanMeasures, vValue  );
ENDIF;

575,32

#****Begin: Generated Statements***
#****End: Generated Statements****


CUBESETLOGCHANGES(CubeName, 1);


IF( 1 = 1);
ViewDestroy (CubeName, ViewNameSource);
SubsetDestroy ('Versions_PM', ViewNameSource);
SubsetDestroy ('Company', ViewNameSource);
SubsetDestroy ('Currency_PM', ViewNameSource);
SubsetDestroy ('Fiscal Months', ViewNameSource);
SubsetDestroy ('Fiscal Years', ViewNameSource);
SubsetDestroy ('SubAccounts', ViewNameSource);
SubsetDestroy ('GL_Accounts', ViewNameSource);
SubsetDestroy ('BusUnits', ViewNameSource);
SubsetDestroy ('Plan Measures', ViewNameSource);

ViewDestroy (CubeName, ViewNameTarget);
SubsetDestroy ('Versions_PM', ViewNameTarget);
SubsetDestroy ('Company', ViewNameTarget);
SubsetDestroy ('Currency_PM', ViewNameTarget);
SubsetDestroy ('Fiscal Months', ViewNameTarget);
SubsetDestroy ('Fiscal Years', ViewNameTarget);
SubsetDestroy ('SubAccounts', ViewNameTarget);
SubsetDestroy ('GL_Accounts', ViewNameTarget);
SubsetDestroy ('BusUnits', ViewNameTarget);
SubsetDestroy ('Plan Measures', ViewNameTarget);

ENDIF;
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
