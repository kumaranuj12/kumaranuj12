601,100
602,"zTK Cleanup Users Groups"
562,"SUBSET"
586,"}Groups"
585,"}Groups"
564,
565,"sxNiFhJbsZb1RMIQIL]aIwQ;ngnvfRi4E=JNCduA`?`uIheq9jqdnWx>oel>mgic^pl0YVA3uUgYr=ti>es\vRk3SitHynq?K8ID63fE^J2iCNVGNQYuLj_nzZqQiw5H_ZRPPRs\[9WzZJMY;6=7Dm>xmDnQY2vfWXSTSh1TJ\MKVN3M5=Peji_Ol>SuR9AFif7o@zl9"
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
570,all
571,All
569,0
592,0
599,1000
560,3
pRun
pDimName
pRunDC
561,3
1
2
1
590,3
pRun,0
pDimName,"}Groups"
pRunDC,0
637,3
pRun,"Input 1 to run"
pDimName,"Do Not Change"
pRunDC,"Delete client list"
577,1
vDim
578,1
2
579,1
1
580,1
0
581,1
0
582,1
VarType=32ColType=827_UserVisible=vDim_UILabel=vDim_DataType=STRING_SourceIndex=0
603,0
572,24

#****Begin: Generated Statements***
#****End: Generated Statements****

####Chris Malone New Code 111617 for client informatoin
cClientName = CELLGETS('Global Control', 'Client Name', 'String');



IF ( 1 = pRunDC );

#Enter camid's here

#DeleteClient('CAMID("jll:u:4dd6fafdd206e74791de9422c55ebe84")');



ENDIF;






573,16

#****Begin: Generated Statements***
#****End: Generated Statements****

IF( 1 = pRun );
vPath = '..\datasources\exports\delgroups.csv' ;
vCurGrp = ATTRS( pDimName, vDim, '}TM1_DefaultDisplayValue' ) ;

IF ( DIMIX ( pDimName, vDim) > 0 ) ;
IF ( (SCAN( cClientName, vCurGrp) > 0 % SCAN('PlanOpex', vCurGrp) > 0 % SCAN('PlanComp', vCurGrp) > 0 )  & DIMIX(pDimName, vDim) > 0   )  ;
     DeleteGroup( vDim  );
ASCIIOUTPUT ( vPath, cClientName, vCurGrp, pDimName,  vDim );
ENDIF;
ENDIF;
ENDIF;

574,5

#****Begin: Generated Statements***
#****End: Generated Statements****


575,5

#****Begin: Generated Statements***
#****End: Generated Statements****


576,ReplaceEmptyValues=0_ParseParams={&quotskipRows&quot:&quot0&quot&#044&quotlocale&quot:{&quotlanguange&quot:&quoten&quot&#044&quotvariant&quot:&quot&quot&#044&quotcountry&quot:&quotUS&quot}&#044&quotdimensions&quot:[]&#044&quotmeasures&quot:[]&#044&quotnumColumns&quot:&quot1&quot&#044&quothasHeader&quot:&quotfalse&quot}_DeployParams={&quotdimensionConflictResolutions&quot:{}&#044&quotclass&quot:&quotDeployParams&quot&#044&quotdataAction&quot:&quotACCUMULATE&quot}_importSourceDefinition={"sourceType":"TM1DIMENSIONSUBSET","originalColumns":null,"tm1DimensionSubsetSource":{"dimensionCaption":"}Groups","originalColumns":[],"dimensionSubsetName":"All","excludedColumns":[],"columns":[{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vDim","maxLength":0,"minLength":10,"columnName":"vDim","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":0}],"dimensionName":"}Groups"},"locale":{"localeIsDefault":false,"localeCurrencySymbol":"$","languageCode":"en","languageDisplay":"English","thousandsSeparator":",","localeCode":"en_US","localeCurrencyCode":"$","localeDisplay":"English (United States)","countryDisplay":"United States","countryCode":"US","decimalSeparator":"."},"excludedColumns":[],"processName":"zTK Cleanup Users Groups","columns":[{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vDim","maxLength":0,"minLength":10,"columnName":"vDim","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":0}],"sourceTypeHasBeenChanged":false}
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
