601,100
602,"update_manual_actual_wrapper"
562,"NULL"
586,
585,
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
589,","
568,""""
570,
571,
569,0
592,0
599,1000
560,2
pDebug
pEmailFile
561,2
1
2
590,2
pDebug,0
pEmailFile,"Yes"
637,2
pDebug,"1 to Debug"
pEmailFile,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,54

#****Begin: Generated Statements***
#****End: Generated Statements****

vProcess = GetProcessName();
vPA = '}Processes';
AttrPutS('',vPA,vProcess,'Failure');

pIncrement = 0;
pEmail =  CellGetS('Global Control','Core Team Email','String');
cClientType =  CellGetS('Global Control','Client Model Type','String');
cClientSubAcctType = CellGetS('Global Control','Client SubAcct Type','String');
cClientName = CellGetS('Global Control', 'Client Name','String');

pZeroCube=0;
pZeroCompany ='';
pZeroBusUnits='';
pZeroGL_Accounts='';
pZeroFiscalMonths='';
pZeroFiscalYears='';
pZeroSubLedger='';
pZeroVendor='';
pEmail = CellGetS('Global Control','Core Team Email','String');
pZeroAssumptions=0;
pIncrement=0;
pVersion='Actuals';

vCheckProcess = 'update_manual_actual_check';
vZeroProcess= 'update_manual_actual_zeroout';
vLoadProcess = 'update_manual_actual';
cFileName = 'actual-manual-load.csv';

	#################### File Check
return = ExecuteProcess(vCheckProcess,'pVersion',pVersion,'cFileName',cFileName);

IF(return = ProcessExitByQuit % return = ProcessExitMinorError());
	vError = 1;
ENDIF;
####### Cube Load
IF (vError = 0);
	ExecuteProcess(vLoadProcess,'pDebug',pDebug,'pZeroCube',pZeroCube,'pZeroCompany',pZeroCompany,'pZeroBusUnits',pZeroBusUnits,'pZeroGL_Accounts',pZeroGL_Accounts,'pZeroFiscalMonths',pZeroFiscalMonths,'pZeroFiscalYears',pZeroFiscalYears,'pEmail',pEmail,'pEmailFile',pEmailFile,'pZeroAssumptions',pZeroAssumptions,'pIncrement',pIncrement,'pVersion',pVersion
	,'pFileName',cFileName);
ELSE;
	sMessage = 'The file has failed validation and has not uploaded. Please verify file content and start the file upload process again. Contact your FSL lead if you have any questions.';
	AttrPutS (sMessage,vPA,vProcess,'Failure');
	CubeSaveData('}ElementAttributes_Processes'); 
	if (pEmailFile@='Yes');
		ExecuteProcess('ProcessEmailWFile',
		'pSendTo',pEmail,
		'pSubject', cClientName| ' - actuals upload error',
		'pBody',sMessage,
		'pFileName','');
	endif;
ENDIF;
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,4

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
