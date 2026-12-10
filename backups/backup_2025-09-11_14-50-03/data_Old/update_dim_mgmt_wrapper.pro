601,100
602,"update_dim_mgmt_wrapper"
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
560,2
pDimension
pEmail
561,2
2
2
590,2
pDimension,""
pEmail,""
637,2
pDimension,""
pEmail,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,3

#****Begin: Generated Statements***
#****End: Generated Statements****
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,187

#****Begin: Generated Statements***
#****End: Generated Statements****


#######################################Business Units

IF(pDimension@='BusUnits');
cProcess = 'update_dim_business_units_2_hierarchy_build';
cDimName2 = '}ElementAttributes_BusUnits';
 
IF( DIMIX(cDimName2,'SH1Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','SH1','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;

IF( DIMIX(cDimName2,'AH1Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH1','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;    

IF( DIMIX(cDimName2,'AH2Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH2','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;

IF( DIMIX(cDimName2,'AH3Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH3','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;

IF( DIMIX(cDimName2,'AH4Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH4','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;

IF( DIMIX(cDimName2,'AH5Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH5','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;

IF( DIMIX(cDimName2,'AH6Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH6','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;

IF( DIMIX(cDimName2,'AH7Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH7','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;

IF( DIMIX(cDimName2,'AH8Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH8','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;

IF( DIMIX(cDimName2,'AH9Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH9','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;

IF( DIMIX(cDimName2,'AH10Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH10','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;
EndIf; 

#######################################GL_Accounts

IF(pDimension@='GL_Accounts');

cProcess = 'update_dim_accounts_2_hierarchy_build';
cDimName2 = '}ElementAttributes_GL_Accounts';

IF( DIMIX(cDimName2,'SH1Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','SH1','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;

IF( DIMIX(cDimName2,'AH1Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH1','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;    

IF( DIMIX(cDimName2,'AH2Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH2','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;

IF( DIMIX(cDimName2,'AH3Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH3','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;

IF( DIMIX(cDimName2,'AH4Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH4','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;

IF( DIMIX(cDimName2,'AH5Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH5','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;
EndIf;

#######################################SubAccounts

IF(pDimension@='SubAccounts');

cProcess = 'update_dim_sub_accounts_2_hierarchy_build';
cDimName2 = '}ElementAttributes_SubAccounts';

IF( DIMIX(cDimName2,'SH1Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','SH1','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;

IF( DIMIX(cDimName2,'AH1Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH1','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;    

IF( DIMIX(cDimName2,'AH2Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH2','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;

IF( DIMIX(cDimName2,'AH3Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH3','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;

IF( DIMIX(cDimName2,'AH4Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH4','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;

IF( DIMIX(cDimName2,'AH5Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH5','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;
EndIf;


#######################################SubLedger###################TBD

IF(pDimension@='SubLedger');

######cProcess = 'update_dim_sub_accounts_2_hierarchy_build';
cDimName2 = '}ElementAttributes_SubLedger';

IF( DIMIX(cDimName2,'SH1Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','SH1','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;

IF( DIMIX(cDimName2,'AH1Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH1','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;    

IF( DIMIX(cDimName2,'AH2Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH2','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;

IF( DIMIX(cDimName2,'AH3Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH3','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;

IF( DIMIX(cDimName2,'AH4Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH4','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;

IF( DIMIX(cDimName2,'AH5Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH5','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;
EndIf;

#######################################Vendor###################TBD

IF(pDimension@='Vendor');

######cProcess = 'update_dim_sub_accounts_2_hierarchy_build';###########################TBD
cDimName2 = '}ElementAttributes_Vendor';

IF( DIMIX(cDimName2,'SH1Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','SH1','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;

IF( DIMIX(cDimName2,'AH1Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH1','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;    

IF( DIMIX(cDimName2,'AH2Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH2','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;

IF( DIMIX(cDimName2,'AH3Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH3','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;

IF( DIMIX(cDimName2,'AH4Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH4','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;

IF( DIMIX(cDimName2,'AH5Parent1') > 0 );
ExecuteProcess(cProcess,'pHierarchy','AH5','pEmailFile','Yes','pSendTo','ChrisA.Malone@am.jll.com');
EndIf;
EndIf;
 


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
