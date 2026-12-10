601,100
602,"ProcessEmailWFileUnassignedSUBACCTSQL"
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
560,1
pSendTo
561,1
2
590,1
pSendTo,"tm1admin@am.jll.com"
637,1
pSendTo,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,77

#****Begin: Generated Statements***
#****End: Generated Statements****

cClient = CELLGETS('Global Control', 'Client Name', 'String');
cClientServerName = CELLGETS('Global Control', 'Client Server Name', 'String');
cImportPath = CELLGETS('Global Control','Import Folder', 'String');  
cExportPath = CELLGETS('Global Control','Export Folder', 'String');  
sDateAttr = 'CreationDate';



##########Delete Files

   ASCIIDELETE ( cExportPath| 'UnassignedSubAccounts.csv');

IF(1=1);


##############################GLAccounts
IF(1=1);
################################
vSendN=0;
DimCnt1 = 1;
WHILE(DIMSIZ('SubAccounts') >=DimCnt1);
          sFileSubAcct = 'UnassignedSubAccounts.csv';
          sFullPath = cExportPath|sFileSubAcct;
          sDIM = DIMNM('SubAccounts',DimCnt1);
          sUnCount = ATTRS('SubAccounts',sDim,'UnCount');
         # sAcctType = ATTRS('SubAccounts',sDim,'AcctCategory');
           IF(sUnCount @='1');
	vSendN=1;
   ASCIIOUTPUT ( sFullPath, 'Please go to TM1 Web dimension management and update the SubAccounts '|sDim|'. This SubAccount was created on '|ATTRS('SubAccounts',sDim,sDateAttr));
          EndIf;
     DimCnt1 = DimCnt1 + 1;
END;

ENDIF;

ENDIF;



####Define String Path
sPath = cExportPath;
vEmailcmd = 'cmd /c  E:\TM1Models\sendemail\Blat -t 3';
pSendTo  = pSendTo;
sSubAcct = 'SubAccounts';
sHeader = 'Data Administrator - Please take appropriate action to update records for ';
sSubjectSubAcct = sHeader|sSubAcct;
sBodySubAcct = 'Action Required! The dimension '| sSubAcct|' contains Unassigned SubAccounts that need attention. Please log into intoTM1 web dimension management unassigned views to update.';
vSend = vEmailcmd | ' -to ' | pSendTo | ' -subject "' | sSubjectSubAcct | ' " -body "' | sBodySubAcct | '" -attacht ' | sPath|sFileSubAcct;

DataSourceAsciiQuoteCharacter='';
cClientServerName = CellGetS('Global Control', 'Client Server Name','String');
cEnvironment = CellGetS('Global Control','TAT Environment', 'String');
if (cEnvironment@='PRD');
	vCCCFolder = 'PROD';
else;
	vCCCFolder = 'NPR';
endif;
vFileName = 'S:\CCC\'|vCCCFolder|'\'| cClientServerName | '\info.mail';


if (vSendN=1);
	Sleep(4000);
	ASciioutput(vFileName, pSendTo);
	ASciioutput(vFileName, sSubjectSubAcct);
	ASciioutput(vFileName, sBodySubAcct);
	ASciioutput(vFileName, sFileSubAcct);
endif;

 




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
