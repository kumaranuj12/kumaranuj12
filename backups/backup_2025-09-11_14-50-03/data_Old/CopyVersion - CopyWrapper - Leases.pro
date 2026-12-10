601,100
602,"CopyVersion - CopyWrapper - Leases"
562,"NULL"
586,
585,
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
570,
571,
569,0
592,0
599,1000
560,5
pInputorAnalysis
pSourceVersion
pTargetVersion
pCopyExt
pCopyBud
561,5
2
2
2
2
2
590,5
pInputorAnalysis,"Input"
pSourceVersion,"Forecast"
pTargetVersion,"ForecastA1"
pCopyExt,"Yes"
pCopyBud,"No"
637,5
pInputorAnalysis,""
pSourceVersion,""
pTargetVersion,""
pCopyExt,""
pCopyBud,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,51

#****Begin: Generated Statements***
#****End: Generated Statements****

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

	if (pSourceVersion@='BudgetA1' % pSourceVersion@='ForecastA1');
		vMSG = 'Process failed: source can not be BudgetA1 or ForecastA1' ;
		AttrPutS(vMSG, '}Processes', GetProcessName(), 'Failure');
		CubeSaveData('ElementAttributes_}Processes');
		ItemReject(vMSG);
	endif;

endif;

IF(pInputorAnalysis@='Input');
	ExecuteProcess('CopyVersion - CopyLeases','pSourceVersion',pSourceVersion,'pTargetVersion',pTargetVersion, 'pCopyExt', pCopyExt, 'pCopyBud', pCopyBud);
ELSEIF(pInputorAnalysis@='Analysis');
	ExecuteProcess('CopyVersion - CopyLeasesAnalysis','pSourceVersion',pSourceVersion,'pTargetVersion',pTargetVersion);
ENDIF;



573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,6

#****Begin: Generated Statements***
#****End: Generated Statements****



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
