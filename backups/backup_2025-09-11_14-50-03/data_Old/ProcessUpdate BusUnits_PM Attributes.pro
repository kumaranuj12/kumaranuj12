601,100
602,"ProcessUpdate BusUnits_PM Attributes"
562,"VIEW"
586,"}ElementAttributes_BusUnits"
585,"}ElementAttributes_BusUnits"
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
570,VE-}ElementAttributes_BusUnits-Get
571,
569,0
592,0
599,1000
560,4
pCubeName
pDimName
pDimName2
pDimNameTo
561,4
2
2
2
2
590,4
pCubeName,"}ElementAttributes_BusUnits"
pDimName,"BusUnits"
pDimName2,"}ElementAttributes_BusUnits"
pDimNameTo,"BusUnits_PM"
637,4
pCubeName,"Cube do not change"
pDimName,"Dim1 do not change"
pDimName2,"Dim2 do not change"
pDimNameTo,"Dim target do no change"
577,6
vDim
vAttr
vValue
NVALUE
SVALUE
VALUE_IS_STRING
578,6
2
2
2
1
2
1
579,6
1
2
3
0
0
0
580,6
0
0
0
0
0
0
581,6
0
0
0
0
0
0
582,3
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,48

#****Begin: Generated Statements***
#****End: Generated Statements****

#####################################################
# This process updates the BusUnits_PM attributes
#####################################################

###Chris Malone New Code 111716
#Create Constants
cClientName = CELLGETS('Global Control', 'Client Name', 'String');
 


RowCount= 0;
CubeSetLogChanges(pCubeName, 0);


ViewNameTransfer =  'VE-'  | pCubeName | '-Get' ;

#  Destroy previous views and subsets for forecast transfer
ViewDestroy (pCubeName, ViewNameTransfer);
SubsetDestroy (pDimName, ViewNameTransfer);
SubsetDestroy (pDimName2, ViewNameTransfer);


#Create BusUnits
sMDX = '{ EXCEPT( {TM1FILTERBYLEVEL( {TM1SORT( {TM1SUBSETALL( [BusUnits] )}, ASC)}, 0)}, { [BusUnits].[NA] }) }';
SubsetCreatebyMDX( ViewNameTransfer, sMDX);


# create attributes
#sMDX= '{TM1SORT( {TM1SUBSETALL( [}ElementAttributes_BusUnits] )}, ASC)}';
sMDX= '{ EXCEPT( {TM1SORT( {TM1SUBSETALL( [}ElementAttributes_BusUnits] )}, ASC)}, { [}ElementAttributes_BusUnits].[CodeName], [}ElementAttributes_BusUnits].[Company], [}ElementAttributes_BusUnits].[DisplayName], [}ElementAttributes_BusUnits].[DisplayNameCustom], [}ElementAttributes_BusUnits].[NameCode] }) }';
SubsetCreatebyMDX( ViewNameTransfer, sMDX);


ViewCreate( pCubeName, ViewNameTransfer);
ViewSubsetAssign (pCubeName, ViewNameTransfer, pDimName, ViewNameTransfer);
ViewSubsetAssign (pCubeName, ViewNameTransfer, pDimName2, ViewNameTransfer);
ViewRowDimensionSet (pCubeName, ViewNameTransfer, pDimName, 1);
ViewColumnDimensionSet (pCubeName, ViewNameTransfer, pDimName2,1);

ViewExtractSkipCalcsSet(pCubeName, ViewNameTransfer, 0);
ViewExtractSkipZeroesSet(pCubeName, ViewNameTransfer, 0);



573,5

#****Begin: Generated Statements***
#****End: Generated Statements****


574,27

#****Begin: Generated Statements***
#****End: Generated Statements****


vCurTimestamp = NOW() ;
vCurDate = TIMST (vCurTimestamp, '\Y\m\d')  ;


IF ( DIMIX ( pDimNameTo, vDim) > 0);
ATTRPUTS(vValue, pDimNameTo, vDim, vAttr );
ATTRPUTS(vCurDate, pDimNameTo, vDim, 'LastUpdate');
ENDIF;


vPath = '..\DataSources\Exports\' | cClientName |  'BUPMUD.CSV';

IF(1=1);
IF( RowCount = 0 );
ASCIIOutput(vPath,'DimName', 'DimName2', 'Element', 'Attribute', 'Attribute txt' , 'Date' );
RowCount = RowCount + 1;
ENDIF;
    
    ASCIIOutput(vPath,pDimName, pDimname2, vDim,  vattr, vValue, vCurDate);
ENDIF;


575,16

#****Begin: Generated Statements***
#****End: Generated Statements****

CubeSetLogChanges(pCubeName, 1);

ViewNameTransfer =  'VE-'  | pCubeName | '-Get' ;

IF(1=1);
#  Destroy previous views and subsets for forecast transfer
ViewDestroy (pCubeName, ViewNameTransfer);
SubsetDestroy (pDimName, ViewNameTransfer);
SubsetDestroy (pDimName2, ViewNameTransfer);
ENDIF;


576,CubeAction=1511DataAction=1503CubeLogChanges=0_DeployParams={&quotdimensionConflictResolutions&quot:{}&#044&quotclass&quot:&quotDeployParams&quot&#044&quotdataAction&quot:&quotACCUMULATE&quot}_ParseParams={&quotskipRows&quot:&quot0&quot&#044&quotlocale&quot:{&quotlanguange&quot:&quoten&quot&#044&quotvariant&quot:&quot&quot&#044&quotcountry&quot:&quotUS&quot}&#044&quotdimensions&quot:[]&#044&quotmeasures&quot:[]&#044&quotnumColumns&quot:&quot3&quot&#044&quothasHeader&quot:&quottrue&quot}_importSourceDefinition={"sourceType":"CUBE_VIEW","originalColumns":null,"cubeViewSource":{"cubeName":"}ElementAttributes_BusUnits","originalColumns":[],"viewName":"","excludedColumns":[],"columns":[{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vDim","maxLength":0,"minLength":10,"columnName":"vDim","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":0},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vAttr","maxLength":0,"minLength":10,"columnName":"vAttr","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":1},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vValue","maxLength":0,"minLength":10,"columnName":"vValue","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":2}]},"locale":{"localeIsDefault":false,"localeCurrencySymbol":"$","languageCode":"en","languageDisplay":"English","thousandsSeparator":",","localeCode":"en_US","localeCurrencyCode":"$","localeDisplay":"English (United States)","countryDisplay":"United States","countryCode":"US","decimalSeparator":"."},"excludedColumns":[],"processName":"ProcessUpdate BusUnits_PM Attributes","columns":[{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vDim","maxLength":0,"minLength":10,"columnName":"vDim","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":0},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vAttr","maxLength":0,"minLength":10,"columnName":"vAttr","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":1},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vValue","maxLength":0,"minLength":10,"columnName":"vValue","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":2}],"sourceTypeHasBeenChanged":false}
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
