601,100
602,"ProcessDetailAnalysisFX - Wrapper"
562,"NULL"
586,
585,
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
589,","
568,""""
570,
571,
569,0
592,0
599,1000
560,7
pVersion
pYear
pCurrency
pRestatement
pVariation
pCurrencyTo
pCo
561,7
2
2
2
2
2
2
2
590,7
pVersion,"Actuals"
pYear,"2018"
pCurrency,"No"
pRestatement,"No"
pVariation,"No"
pCurrencyTo,"USD"
pCo,"All Companies"
637,7
pVersion,"Version to Convert"
pYear,"Year to Convert"
pCurrency,"Yes/No Run Currency Conversion"
pRestatement,"Yes/No Run Restatement"
pVariation,"Yes/No Run Currency Elim Var"
pCurrencyTo,"Currency to Convert To"
pCo,"Company for Currency Load"
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,38

#****Begin: Generated Statements***
#****End: Generated Statements****

#Set Company based on parameter
vCompany = DimensionElementPrincipalName('Company', pCo);
vFMYear = CellGetN('Global Control', 'FM Years','Value');

nIndex = 1;
WHILE( nIndex <= vFMYear );

	#Execute Currency processes based on cycle panel settings 
	###Currency Conversion
	IF(pCurrency @= 'Yes');
		ExecuteProcess( 'ProcessDetailAnalysisFX - Company', 'pVersion', pVersion, 'pYear', pYear, 'pCo', vCompany, 'pCurrencyTo', pCurrencyTo, 'pExtractCalc', 'No');
	ENDIF;

	###Restatement Conversion
	IF(pRestatement @= 'Yes');
		ExecuteProcess( 'ProcessDetailAnalysisFX - Restatement', 'pVersion', pVersion, 'pYear', pYear, 'pCo', vCompany, 'pCurrencyTo', pCurrencyTo, 'pExtractCalc', 'No');
	ENDIF;

	###FX Variance Calculation
	IF(pVariation @= 'Yes');
		ExecuteProcess( 'ProcessDetailAnalysisFX - FX Variance', 'pVerSource', pVersion, 'pYear', pYear, 'pCo', vCompany, 'pCurTo',pCurrencyTo);
	ENDIF;


	#######Load Results to Opex Analysis################

	IF(pCurrency@='Yes' % pRestatement@='Yes' % pVariation@='Yes');
		ExecuteProcess( 'CopyVersion - OpexDetailAnalysis to OpexAnalysis Values', 'pSourceVersion', pVersion, 'pCompany','All Companies', 'pSourceYear', pYear,'pTargetYear',pYear,'pTargetVersion',pVersion);
	ENDIF;
	pYear = NumberToString(StringToNumber(pYear) + 1);
	nIndex = nIndex + 1;
END;

		
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,3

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
