601,100
602,"ProcessLoadData_Wrapper"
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
560,4
pVersion
pLedger
pCompany
pCurrency
561,4
2
2
2
2
590,4
pVersion,"Actuals"
pLedger,"AA"
pCompany,"All Companies"
pCurrency,"Local"
637,4
pVersion,""
pLedger,""
pCompany,""
pCurrency,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,19

#****Begin: Generated Statements***
#****End: Generated Statements****


#######################################Define Variables#######################################
cubGlobalControl = 'Global Control';
vServer=CELLGETS(cubGlobalControl, 'Client Server Name', 'String');
vCYear=CELLGETS(cubGlobalControl, 'E1 Calendar', 'String');
vFYear=CELLGETS(cubGlobalControl, 'Reporting Year', 'String');
vMonth=CELLGETS(cubGlobalControl, 'Reporting Actuals Month', 'String');
vEmail=CELLGETS(cubGlobalControl, 'CoreTeam Email', 'String');
vClientType=CELLGETN(cubGlobalControl, 'Client SubAcct Type', 'Value');
vLedger=pLedger;


#####################################Populate Process E1 Load Data Detail #################################################
sProcessName='ProcessLoadE1Detail';
EXECUTEPROCESS(sProcessName,'pVersion',pVersion,'pEmail',vEmail,'pSubAccount',vClientType,'pCYear',vCYear,'pFYear',vFYear,'pLedger',pLedger,'bDebug',1,'pCompany',pCompany, 'pMonthStart', '1', 'pMonthEnd','12','pCurrency',pCurrency);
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
