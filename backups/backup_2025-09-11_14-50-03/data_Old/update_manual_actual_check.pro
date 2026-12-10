601,100
602,"update_manual_actual_check"
562,"CHARACTERDELIMITED"
586,"\\USVDCVMPADEVA1\e$\TM1Models\PlanOpexDevDetail\DataSources\Imports\Opex_Detail_Load.csv"
585,"\\USVDCVMPADEVA1\e$\TM1Models\PlanOpexDevDetail\DataSources\Imports\Opex_Detail_Load.csv"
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
pVersion
cFileName
561,2
2
2
590,2
pVersion,"Budget"
cFileName,"Opex_Detail_Load.csv"
637,2
pVersion,"Choose Version"
cFileName,""
577,20
vVersion
vYear
vBusUnit
vAccountNumberSource
vCompany
vSubledger
vVendor
vAssumptions
M01
M02
M03
M04
M05
M06
M07
M08
M09
M10
M11
M12
578,20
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
2
2
2
2
2
2
579,20
1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
16
17
18
19
20
580,20
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
581,20
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
582,20
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,41

#****Begin: Generated Statements***
#****End: Generated Statements****

#The purpose of the process is to check all the validations that are neede before the main process is executed.

CubeLockOverride(1);

##### Constants
cClient = CELLGETS('Global Control', 'Client Name', 'String');
cClientServerName = CELLGETS('Global Control', 'Client Server Name', 'String');
cImportPath = CELLGETS('Global Control','Import Shared Folder', 'String');  
sFullPath = cImportPath|cFileName;
cProcessName = GetProcessName();
cTimeStamp = TimST(Now,'\Y\m\d\h\i\s');
sRandomInt = NumbertoString( INT( RAND() * 1000));
cDebugFile  = GetProcessErrorFileDirectory|cProcessName|'.'|cTimeStamp;
cDimBU= 'BusUnits';
cDimYear='Fiscal Years';

DataSourceType = 'CHARACTERDELIMITED';
DataSourceNameForServer = sFullPath;
DataSourceNameForClient = sFullPath;
DataSourceASCIIHeaderRows = 1;

nRecordProcessedCount=0;
nError = 0;

cSubLedger = CellGetN('Global Control','Client Subledger Type', 'Value'); 
cVendor = CellGetN('Global Control','Client Vendor Type', 'Value'); 
sSubType = CELLGETS('Global Control','Client SubAcct Type', 'String');

############################################################## Check to make sure file path exists

IF( FileExists ( sFullPath ) = 0);
	nError = 1;
	sMessage = 'Location or File does not exist: Please review';
	AsciiOutput (cDebugFile, sMessage );
	DataSourceType = 'NULL';
	ItemReject(sMessage);
EndIf;
573,5

#****Begin: Generated Statements***
#****End: Generated Statements****


574,134

#****Begin: Generated Statements***
#****End: Generated Statements****

sDebugFile = cDebugFile | 'Data.debug';
nRecordProcessedCount = nRecordProcessedCount +1;


### Checks Columns
IF (nRecordProcessedCount=1);
	IF(vVersion@<>'Version');
		Asciioutput(sDebugFile, 'Reach for line '|numbertostring(nRecordProcessedCount)|' at file. Column 1 is not labeled as "Version".');
		nError = nError + 1;
	ENDIF;

	IF(vYear@<>'Year');
		Asciioutput(sDebugFile, 'Reach for line '|numbertostring(nRecordProcessedCount)|' at file. Column 2 is not labeled as "Year".');
		nError = nError + 1;
	ENDIF;

	IF(vBusunit@<>'BusUnit');
		Asciioutput(sDebugFile, 'Reach for line '|numbertostring(nRecordProcessedCount)|' at file. Column 3 is not labeled as "BusUnit".');
		nError = nError + 1;
	ENDIF;

	IF(vAccountNumberSource@<>'Account Number');
		Asciioutput(sDebugFile, 'Reach for line '|numbertostring(nRecordProcessedCount)|' at file. Column 4 is not labeled as "Account Number".');
		nError = nError + 1;
	ENDIF;

	IF(vCompany@<>'Company');
		Asciioutput(sDebugFile, 'Reach for line '|numbertostring(nRecordProcessedCount)|' at file. Column 5 is not labeled as "Company".');
		nError = nError + 1;
	ENDIF;

	IF(vSubledger@<>'Subledger');
		Asciioutput(sDebugFile, 'Reach for line '|numbertostring(nRecordProcessedCount)|' at file. Column 6 is not labeled as "Subledger".');
		nError = nError + 1;
	ENDIF;
	
	IF(vVendor@<>'Vendor');
		Asciioutput(sDebugFile, 'Reach for line '|numbertostring(nRecordProcessedCount)|' at file. Column 7 is not labeled as "Vendor".');
		nError = nError + 1;
	ENDIF;
	IF(vAssumptions@<>'Assumptions');
		Asciioutput(sDebugFile, 'Reach for line '|numbertostring(nRecordProcessedCount)|' at file. Column 8 is not labeled as "Assumptions".');
		nError = nError + 1;
	ENDIF;

	vIndex = 1;
	vIndexFinal = 12;
	While (vIndex <= vIndexFinal);
		vIndexS = IF (vIndex < 10, '0'|NumberToString(vIndex),NumberToString(vIndex));
		vVarM = Expand( '%M' | Expand( '%vIndexS%' ) | '%' );
		IF (vVarM@<>'M'|vIndexS);
			Asciioutput(sDebugFile, 'Reach for line '|numbertostring(nRecordProcessedCount)|' at file. Column '| NumberToString(vIndex+8)|' is not labeled as "M'|vIndexS|'".');
			nError = nError + 1;
		ENDIF;
		vIndex = vIndex + 1;
	END;
ELSE;
### Checks Data
	#If client is not subledger the column Subledger in the file is ignored
	#If client is not subledger the column Subledger in the file is ignored, 
	if (cSubLedger=0 & pVersion@<>'Actuals');
		vSubLedger = 'All Subledger and Other';
	endif;

	#If client is not vendor the column Vendor in the file is ignored
	if (cVendor=0 & pVersion@<>'Actuals');
		vVendor = 'All Vendor and Other';
	endif;
	######################## Check Version
	IF(pVersion@<>vVersion % DIMIX('Versions',vVersion)=0);
		Asciioutput(sDebugFile, 'Reach for line '|numbertostring(nRecordProcessedCount)|' at file. Version is misspelled.');
		nError = nError + 1;
	ENDIF;

	
	######################## Check BU
	if (vBusUnit@='');
		Asciioutput(sDebugFile, 'Reach for line '|numbertostring(nRecordProcessedCount)|' at file. BusUnit is empty.');
		nError = nError + 1;
	ENDIF;
	
	######################## Check Account
	if (vAccountNumberSource@='');
		Asciioutput(sDebugFile, 'Reach for line '|numbertostring(nRecordProcessedCount)|' at file. Account is empty.');
		nError = nError + 1;
	ENDIF;
	
	######################## Check Account length
	if (LONG(vAccountNumberSource)<>10 & sSubType@='Sub');
		Asciioutput(sDebugFile, 'Reach for line '|numbertostring(nRecordProcessedCount)|' at file. Account does not have 10 characters');
		nError = nError + 1;
	ENDIF;
	
	######################## Check Account length
	if (LONG(vAccountNumberSource)<>10 & LONG(vAccountNumberSource)<>6  & sSubType@='No Sub');
		Asciioutput(sDebugFile, 'Reach for line '|numbertostring(nRecordProcessedCount)|' at file. Account does not have 10 or 6 characters');
		nError = nError + 1;
	ENDIF;

	######################## Check Subledger
	if (vSubLedger@='');
		Asciioutput(sDebugFile, 'Reach for line '|numbertostring(nRecordProcessedCount)|' at file. Subledger is empty.');
		nError = nError + 1;
	ENDIF;
	######################## Check Vendor
	if (vVendor@='');
		Asciioutput(sDebugFile, 'Reach for line '|numbertostring(nRecordProcessedCount)|' at file. Vendor is empty.');
		nError = nError + 1;
	ENDIF;
	
	######################## Check BU & Company
	IF(DIMIX(cDimBU, vBusUnit)<>0);
		vBU_Company=AttrS(cDimBU, vBusUnit, 'Company');
		IF(vCompany@<>vBU_Company & vBU_Company@<>'');
			Asciioutput(sDebugFile, 'Reach for line '|numbertostring(nRecordProcessedCount)|' at file. Company does not match for Business Unit.');
			nError = nError + 1;
		ENDIF;
	ENDIF;

	######################## Check Data Format
	vIndex = 1;
	vIndexFinal = 12;
	While (vIndex <= vIndexFinal);
		vIndexS = IF (vIndex < 10, '0'|NumberToString(vIndex),NumberToString(vIndex));
		vVarM = Expand( '%M' | Expand( '%vIndexS%' ) | '%' ); 
		## check every month if string is posible to be converted to value.           
		nVarM = StringtoNumber(vVarM);
		vIndex = vIndex + 1;
	END;
ENDIF;
575,7

#****Begin: Generated Statements***
#****End: Generated Statements****

IF (nError<>0);
	ProcessQuit;
ENDIF;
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
