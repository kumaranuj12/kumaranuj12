601,100
602,"ProcessEmailWFile"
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
560,4
pSendTo
pSubject
pBody
pFilename
561,4
2
2
2
2
590,4
pSendTo,"pablo.patruno@am.jll.com"
pSubject,"File Processed from the TM1 Production server"
pBody,"TM1 Processing File - email tm1admin with any questions"
pFilename,""
637,4
pSendTo,"Input email address with a comma between addresses"
pSubject,"Input subject"
pBody,"Input text"
pFilename,"input file name"
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,41

#****Begin: Generated Statements***
#****End: Generated Statements****


###Chris Malone 111716 
#Define Constants
cFilePath = 'E:\TM1Models\';
cClientName = CellGetS('Global Control', 'Client Server Name','String');
cExportFolder = CellGetS('Global Control', 'ExportFolder','String');



if (pFileName@<>'');
	vFile = cExportFolder|pFileName;
    vSend = ''''| pSendTo | ''' ''' | pSubject | ''' ''' | pBody | ''' ''' | vFile |'''';
    
else;
	vSend = ''''| pSendTo | ''' ''' | pSubject | ''' ''' | pBody | '''';
endif;


DataSourceAsciiQuoteCharacter='';

cEnvironment = CellGetS('Global Control','TAT Environment', 'String');
if (cEnvironment@='PRD');
	vCCCFolder = 'PROD';
else;
	vCCCFolder = 'NPR';
endif;
#vFileName = 'S:\CCC\'|vCCCFolder|'\'| cClientName | '\info.mail';


#ExecuteCommand('Powershell S:\prod\email\email.ps1 '|vSend,1);
ExecuteCommand('Powershell S:\prod\email\email.ps1 '|vSend,1);


#ASciioutput(vFileName, pSendTo);
#ASciioutput(vFileName, pSubject);
#ASciioutput(vFileName, pBody);
#ASciioutput(vFileName, pFileName);
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,3

#****Begin: Generated Statements***
#****End: Generated Statements****
576,CubeAction=1511DataAction=1503CubeLogChanges=0_DeployParams={&quotdimensionConflictResolutions&quot:{}&#044&quotclass&quot:&quotDeployParams&quot&#044&quotdataAction&quot:&quotACCUMULATE&quot}_ParseParams={&quotskipRows&quot:&quot0&quot&#044&quotlocale&quot:{&quotlanguange&quot:&quoten&quot&#044&quotvariant&quot:&quot&quot&#044&quotcountry&quot:&quotUS&quot}&#044&quotdimensions&quot:[]&#044&quotmeasures&quot:[]&#044&quotnumColumns&quot:&quot0&quot&#044&quothasHeader&quot:&quotfalse&quot}_importSourceDefinition={"scriptOnlySource":{},"sourceType":"NONE","originalColumns":null,"locale":{"localeIsDefault":false,"localeCurrencySymbol":"$","languageCode":"en","languageDisplay":"English","thousandsSeparator":",","localeCode":"en_US","localeCurrencyCode":"$","localeDisplay":"English (United States)","countryDisplay":"United States","countryCode":"US","decimalSeparator":"."},"excludedColumns":[],"columns":[],"sourceTypeHasBeenChanged":false}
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
