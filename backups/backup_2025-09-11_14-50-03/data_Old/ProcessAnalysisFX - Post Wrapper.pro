601,100
602,"ProcessAnalysisFX - Post Wrapper"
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
589,
568,""""
570,
571,
569,0
592,0
599,1000
560,14
pVersion
pYear
pCurrency
pRestatement
pVariation
pCurrencyTo
pPost
pFX
pYearFrom
pMonStart
pMonEnd
pVersionFrom
pCurrencyType
pCurrencyTypeTo
561,14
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
2
2
590,14
pVersion,"Actuals"
pYear,"2018"
pCurrency,"No"
pRestatement,"No"
pVariation,"No"
pCurrencyTo,"AUD"
pPost,"All Posts"
pFX,"No"
pYearFrom,"2018"
pMonStart,"Jul"
pMonEnd,"Jun"
pVersionFrom,"Budget"
pCurrencyType,"Opex"
pCurrencyTypeTo,"Opex"
637,14
pVersion,"Version to Convert"
pYear,"Year to Convert"
pCurrency,"Yes/No Run Currency Conversion"
pRestatement,"Yes/No Run Restatement"
pVariation,"Yes/No Run Currency Elim Var"
pCurrencyTo,"Currency to Convert To"
pPost,"Post for Currency Pull"
pFX,"Yes/No Run FX Update"
pYearFrom,"Year to copy from"
pMonStart,"Start Month"
pMonEnd,"End Month"
pVersionFrom,"Version to copy from"
pCurrencyType,"Currency Type From"
pCurrencyTypeTo,"Currency Type To"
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


 

IF(pCurrency @= 'Yes');
     ExecuteProcess( 'ProcessAnalysisFX - Post', 'pVersion', pVersion, 'pYear', pYear, 'pPost', pPost, 'pCurrencyTo', pCurrencyTo, 'pExtractCalc', 'No');
ENDIF;

IF(pRestatement @= 'Yes');
     ExecuteProcess( 'ProcessAnalysisFX - Restatement Post', 'pVersion', pVersion, 'pYear', pYear, 'pPost', pPost, 'pCurrencyTo', pCurrencyTo, 'pExtractCalc', 'No');
ENDIF;


IF(pVariation @= 'Yes');
     ExecuteProcess( 'ProcessAnalysisFX - Post Cur Elim Value', 'pVersion', pVersion, 'pYear', pYear, 'pPost', pPost, 'pCurrencyTo',pCurrencyTo, 'pExtractCalc', 'No');
ENDIF;


IF(pFX @= 'Yes');


dFiscalMon='Fiscal Months';

vMonStart = DimensionElementPrincipalName(dFiscalMon, pMonStart);
vMonEnd = DimensionElementPrincipalName(dFiscalMon, pMonEnd);

IF(SUBST(vMonStart,1,2)@='M0');
sMonStart=SUBST(vMonStart, 3, 1);
else;
sMonStart=SUBST(vMonStart, 2, 2);
ENDIF;

IF(SUBST(vMonEnd,1,2)@='M0');
sMonEnd=SUBST(vMonEnd, 3, 1);
else;
sMonEnd=SUBST(vMonEnd, 2, 2);
ENDIF;
  ExecuteProcess( 'CopyVersion - Fx Rates by Post', 'pSourceVersion',pVersionFrom ,'pTargetVersion',pVersion, 'pSourceYear', pYearFrom,'pTargetYear',pYear,'pMonthStart',sMonStart,'pMonthEnd',sMonEnd,'pCurrencyType',pCurrencyType,'pCurrencyTypeTo',pCurrencyTypeTo);

ENDIF;

#######Load Results to Opex Analysis################

IF(pCurrency@='Yes' % pRestatement@='Yes' % pVariation@='Yes');
ExecuteProcess( 'CopyVersion - OpexDetailAnalysis to OpexAnalysis Values', 'pSourceVersion', pVersion, 'pCompany','All Companies', 'pSourceYear', pYear,'pTargetYear',pYear,'pTargetVersion',pVersion);
ENDIF;

ASCIIOUTPUT('..\logs\System\Debug.Post.Wrapper.txt',pVersionFrom,pVersion,pYearFrom,pYear,sMonStart,sMonEnd,pCurrencyType);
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
