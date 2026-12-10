601,100
602,"update_TAT_environment"
562,"CHARACTERDELIMITED"
586,"\\USVDCVMPADEVA1\e$\TM1Models\Admin\Configs\Environment.txt"
585,"\\USVDCVMPADEVA1\e$\TM1Models\Admin\Configs\Environment.txt"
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
560,0
561,0
590,0
637,0
577,1
TATenvironment
578,1
2
579,1
1
580,1
0
581,1
0
582,1
VarType=32ColType=827
603,0
572,37

#****Begin: Generated Statements***
#****End: Generated Statements****

# The purpose of the process is to automatically change the TAT Environment in the Global Control cube to match the one in which the server is started.

######################################################### Constants
cImportPath = '..\..\Admin\Configs\'; 
cFileName = 'Environment.txt';
sFullPath = cImportPath|cFileName;

cPA = '}Processes';
cProcessName = GetProcessName();
cTimeStamp = TimST(Now,'\Y\m\d\h\i\s');
sRandomInt = NumbertoString( INT( RAND() * 1000));
cDebugFile  = GetProcessErrorFileDirectory|cProcessName|'.'|cTimeStamp|'.txt';

sDateAttr = 'CreationDate';
sDateAdd = TimST(Now,'\M\D\Y'); 

######################################################### Check to make sure file path exists
IF( FileExists ( sFullPath ) = 0);
	nError = 1;
	sMessage = 'TAT Environment Location or File does not exist: Please review';
	AsciiOutput (cDebugFile, sMessage );
	AttrPutS (sMessage,cPA,cProcessName,'Failure');
	CubeSaveData('}ElementAttributes_Processes');
	DataSourceType = 'NULL';
	ProcessQuit();
	ItemReject (sMessage);
EndIf;



DataSourceNameForServer = sFullPath;

DimensionElementInsert('Global Control Items','', 'PRD Core Team Email', 'N');
573,5

#****Begin: Generated Statements***
#****End: Generated Statements****

	
574,28

#****Begin: Generated Statements***
#****End: Generated Statements****

vMail = CellGetS('Global Control','Core Team Email','String');
vProdMail = CellGetS('Global Control','PRD Core Team Email','String');
if (vMail @<>'TM1Admin@am.jll.com');
	CellPutS(vMail,'Global Control','PRD Core Team Email','String');
endif;

IF (TATenvironment@='DEV' % TATenvironment@='TST' % TATenvironment@='PRD');
	CellPutS(TATenvironment,'Global Control','TAT Environment','String');
	IF(TATenvironment@<>'PRD');
		CellPutS('TM1Admin@am.jll.com','Global Control','Core Team Email','String');
	elseif (vProdMail@<>'');
		CellPutS(vProdMail,'Global Control','Core Team Email','String');	
	ENDIF;
ELSE;
	nError = 1;
	sMessage = 'TAT Environment value is invalid. Expected DEV, TST or PRD. Please correct.';
	AsciiOutput (cDebugFile, sMessage);
	AttrPutS (sMessage,cPA,cProcessName,'Failure');
	CubeSaveData('}ElementAttributes_Processes');
	DataSourceType = 'NULL';
	ProcessQuit();
	ItemReject (sMessage);
ENDIF;

575,5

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
