601,100
602,"CopyVersion - CopyWrapper"
562,"NULL"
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
589,","
568,""""
570,VE-Opex Plan Cube-zSource
571,
569,0
592,0
599,1000
560,5
pInputorAnalysis
pSourceVersion
pSourceYear
pTargetVersion
pTargetYear
561,5
2
2
2
2
2
590,5
pInputorAnalysis,""
pSourceVersion,"Budget"
pSourceYear,"Forecast"
pTargetVersion,"2019"
pTargetYear,"2019"
637,5
pInputorAnalysis,"Copy from input or analysis cube"
pSourceVersion,"SourceVersion"
pSourceYear,"SourceYear"
pTargetVersion,"Target VersionSource Year"
pTargetYear,"Target Year"
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,68

#****Begin: Generated Statements***
#****End: Generated Statements****

cClientType =  CellGetS('Global Control','Client Model Type','String');

#Errors
If (pSourceVersion@=pTargetVersion);
	vMSG = 'Process failed: source version can not be equal to target version' ;
	AttrPutS(vMSG, '}Processes', GetProcessName(), 'Failure');
	CubeSaveData('ElementAttributes_}Processes');
	ItemReject(vMSG);
endif;

IF(pInputorAnalysis@='Input');
	if (pSourceVersion@='Actuals' & (pTargetVersion@='BudgetA1' % pTargetVersion@='ForecastA1'));
		vMSG = 'Process failed: if source is actuals target can not be BudgetA1 or ForecastA1' ;
		AttrPutS(vMSG, '}Processes', GetProcessName(), 'Failure');
		CubeSaveData('ElementAttributes_}Processes');
		ItemReject(vMSG);
	endif;

	if (pSourceVersion@='Budget' & (pTargetVersion@='ForecastA1'));
		vMSG = 'Process failed: if source is Budget target can not be ForecastA1' ;
		AttrPutS(vMSG, '}Processes', GetProcessName(), 'Failure');
		CubeSaveData('ElementAttributes_}Processes');
		ItemReject(vMSG);
	endif;
	
	if (pSourceVersion@='Forecast' & (pTargetVersion@='BudgetA1'));
		vMSG = 'Process failed: if source is Forecast target can not be BudgetA1' ;
		AttrPutS(vMSG, '}Processes', GetProcessName(), 'Failure');
		CubeSaveData('ElementAttributes_}Processes');
		ItemReject(vMSG);
	endif;

	if (pSourceVersion@='Budget' % pSourceVersion@='ForecastA1');
		vMSG = 'Process failed: source can not be BudgetA1 or ForecastA1' ;
		AttrPutS(vMSG, '}Processes', GetProcessName(), 'Failure');
		CubeSaveData('ElementAttributes_}Processes');
		ItemReject(vMSG);
	endif;

endif;

IF(cClientType@='Balances');
	IF(pInputorAnalysis@='Input');
		ExecuteProcess('CopyVersion - OpexPlan Values','pSourceVersion',pSourceVersion,'pTargetVersion',pTargetVersion,'pSourceYear',pSourceYear,'pTargetYear',pTargetYear,'pMonthStart','1','pMonthEnd','12');
		ExecuteProcess('CopyVersion - OpexPlanText','pSourceVersion',pSourceVersion,'pTargetVersion',pTargetVersion,'pSourceYear',pSourceYear,'pTargetYear',pTargetYear);
	ELSEIF(pInputorAnalysis@='Analysis');
		ExecuteProcess('CopyVersion - CopyOpexAnalysis','pSourceVersion',pSourceVersion,'pTargetVersion',pTargetVersion,'pSourceYear',pSourceYear,'pTargetYear',pTargetYear);
		ExecuteProcess('CopyVersion - CopyOpexAnalysis - Text','pSourceVersion',pSourceVersion,'pTargetVersion',pTargetVersion,'pSourceYear',pSourceYear,'pTargetYear',pTargetYear);
	ENDIF;
ELSEIF(cClientType@='Detail');
	IF(pInputorAnalysis@='Input');
		ExecuteProcess('CopyVersion - OpexDetail Values','pSourceVersion',pSourceVersion,'pTargetVersion',pTargetVersion,'pSourceYear',pSourceYear,'pTargetYear',pTargetYear,'pMonthStart','1','pMonthEnd','12');
		ExecuteProcess('CopyVersion - OpexDetailText','pSourceVersion',pSourceVersion,'pTargetVersion',pTargetVersion,'pSourceYear',pSourceYear,'pTargetYear',pTargetYear);
	ELSEIF(pInputorAnalysis@='Analysis');
		ExecuteProcess('CopyVersion - CopyDetailAnalysis','pSourceVersion',pSourceVersion,'pTargetVersion',pTargetVersion,'pSourceYear',pSourceYear,'pTargetYear',pTargetYear);
		ExecuteProcess('CopyVersion - CopyDetailAnalysis - Text','pSourceVersion',pSourceVersion,'pTargetVersion',pTargetVersion,'pSourceYear',pSourceYear,'pTargetYear',pTargetYear);		
	ENDIF;

ENDIF;





573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,6

#****Begin: Generated Statements***
#****End: Generated Statements****



575,5

#****Begin: Generated Statements***
#****End: Generated Statements****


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
