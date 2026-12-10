601,100
602,"update_data_leases_load_extension"
562,"CHARACTERDELIMITED"
586,"\\data\s\prod\PlanOpex47700\Datasources\Imports\Leases_Extension_Load.csv"
585,"\\data\s\prod\PlanOpex47700\Datasources\Imports\Leases_Extension_Load.csv"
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
569,1
592,0
599,1000
560,2
pDebug
pVersion
561,2
1
2
590,2
pDebug,0
pVersion,"Forecast"
637,2
pDebug,"Debug = 1"
pVersion,""
577,7
Version
Company
BusUnits
GLAccounts
TenureID
ExtensionOption
BudgetEndDate
578,7
2
2
2
2
2
2
2
579,7
1
2
3
4
5
6
7
580,7
0
0
0
0
0
0
0
581,7
0
0
0
0
0
0
0
582,7
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,113
#****Begin: Generated Statements***
#****End: Generated Statements****

###This code is for TA & DA to execute cycle panel jobs against contributor objects##
CubeLockOverride(1);
########################################################################


##############Create Constants

cClient = CELLGETS('Global Control', 'Client Name', 'String');
cClientServerName = CELLGETS('Global Control', 'Client Server Name', 'String');
cImportPath = CELLGETS('Global Control','Import Folder', 'String');  
cExportPath = CELLGETS('Global Control','Export Folder', 'String');           
vFileName = 'Leases_Extension_Load.csv';
sFullExportPath = cExportPath|vFileName;
cFileName =vFileName;
sFullPath = cImportPath|cFileName;
cProcessName = GetProcessName();
cTimeStamp = TimST(Now,'\Y\m\d\h\i\s');
sRandomInt = NumbertoString( INT( RAND() * 1000));
cDebugFile  = GetProcessErrorFileDirectory|cProcessName|'.'|cTimeStamp;
nRecordProcessedCount = 0;
nRecordPostedCount = 0;
cCube='Leases Cube';
cDim='Fiscal Month Year';
sViewZero = cProcessName|' Zero';
pSubsetZero = cProcessName|' Zero';
Version=pVersion;
Currency='Local';
sSub=CellGetS('Global Control', 'Client SubAcct Type', 'String');

IF(pVersion@='Forecast' % pVersion@='ForecastA1');
	vFistElement = SubsetGetElementName( 'Fiscal Month Year', 'FiscalMonthsDetailF', 1 );
	vLastElement = SubsetGetElementName( 'Fiscal Month Year', 'FiscalMonthsDetailF', SubsetGetSize( 'Fiscal Month Year', 'FiscalMonthsDetailF' ) );
	vFirstYear=AttrS('Fiscal Month Year',vFistElement,'Year CalendarF');
	vFirstMonth=DimensionElementPrincipalName('Calendar Months',AttrS('Fiscal Month Year',vFistElement,'MonthCalendarF'));
	vLastYear=AttrS('Fiscal Month Year',vLastElement,'Year CalendarF');
	vLastMonth=DimensionElementPrincipalName('Calendar Months',AttrS('Fiscal Month Year',vLastElement,'MonthCalendarF'));
ELSEIF(pVersion@='Budget' % pVersion@='BudgetA1');
	vFistElement = SubsetGetElementName( 'Fiscal Month Year', 'FiscalMonthsDetail', 1 );	
	vLastElement = SubsetGetElementName( 'Fiscal Month Year', 'FiscalMonthsDetail', SubsetGetSize( 'Fiscal Month Year', 'FiscalMonthsDetail' ) );
	vFirstYear=AttrS('Fiscal Month Year',vFistElement,'Year Calendar');
	vFirstMonth=DimensionElementPrincipalName('Calendar Months',AttrS('Fiscal Month Year',vFistElement,'MonthCalendar'));
	vLastYear=AttrS('Fiscal Month Year',vLastElement,'Year Calendar');
	vLastMonth=DimensionElementPrincipalName('Calendar Months',AttrS('Fiscal Month Year',vLastElement,'MonthCalendar'));
ENDIF;


asciioutput('..\test.txt',vFirstYear, vFirstMonth, vLastYear, vLastMonth);

nFirstYear=stringtonumber(vFirstYear);
nFirstMonth=stringtonumber(vFirstMonth);

nLastYear=stringtonumber(vLastYear);
nLastMonth=stringtonumber(vlastmonth);


sDateAttr = 'CreationDate';
cTimeStamp = TimST(Now,'\Y\m\d\h\i\s');
cDim= 'Tenure ID';
LeaseCube='Leases Cube';


#######################################Set Debug

nMetaCount = 0;
nDataCount  = 0;

IF( pDebug >=1);
   sFulPath = cImportPath|cFileName;
   #Set Debug file name
   sDebugFile = cDebugFile|'Prolog.debug';
   
   #Log start time
   AsciiOutput( sDebugFile,'Process Started: '|Timst( Now, '\d-\m-\Y\h:\i:\s') );


   #Log Variables, Constants and Strings
   AsciiOutput( sDebugFile, 'Constants: cClientServerName      : '|cImportPath|cFileName);
   AsciiOutput( sDebugFile, '           cFileName                           : '| cFileName);
   AsciiOutput( sDebugFile, '           sFullPath                             : '| sFullPath);
   AsciiOutput( sDebugFile, '           cCube                                  : '| cDim);

EndIf; 
##############################################################Check to make sure file path exists

  IF( FileExists ( sFullPath ) = 0);
    nError = 1;
    sMessage = 'Location or File does not exist: Please review';
    If( pDebug >=1 );
      AsciiOutput ( sDebugFile, sMessage );
    EndIf;
    DataSourceType = 'NULL';
    ItemReject ( sMessage );
  EndIf;
 
############################################################ Assign DataSource 

DataSourceType = 'CHARACTERDELIMITED';
DataSourceNameForServer = sFullPath;
DataSourceNameForClient = sFullPath;
DataSourceASCIIHeaderRows = 1;

sErrorFile=cExportPath|'Issues_'|cFileName;
AsciiOutput( sErrorFile,'Version','BusUnits','GLAccounts','SubAccount','Tenure','Issue');

vPA = '}Processes';
vProcess = 'update_data_leases_load_extension';
AttrPutS('',vPA,vProcess,'Failure');
vError = 0 ;
vLine=0;

573,5
#****Begin: Generated Statements***
#****End: Generated Statements****



574,106
#****Begin: Generated Statements***
#****End: Generated Statements****



vLine = vLine +1;

if (Version@='');
	Itemskip;
endif;

vOrAccount = GLAccounts;

IF(sSub@='No Sub');
	SubAccount='NA';
ELSE;
	
	SubAccount=SubSt(GLAccounts, 8, 3);
	GLAccounts=SubSt(GLAccounts, 1, 6);
    if (SubAccount@='');
    	SubAccount = 'NA';
    endif;
ENDIF;

if (Version @<>pVersion);
	sMessagePro = 'The entire load file has failed due to file validation errors. Please refer to the Issues_Leases_Extension_Load file located on Shared Directory/Export to review and correct issues.  Run the "Load extension options" process once correction have been saved to Shared Directory/Import.';
	vMessage='The chosen version is different from the file version.';
	AsciiOutput( sErrorFile,NumberToString(vLine),Version,Company,BusUnits,vOrAccount,TenureID,ExtensionOption,BudgetEndDate,vMessage);
	AttrPutS (sMessagePro,vPA,vProcess,'Failure');
	CubeSaveData('}ElementAttributes_Processes'); 
	ProcessQuit;
endif;

Version=pVersion;


#Check if the company is equal to the first 5 character of the BU
if (SubSt(BusUnits, 1, 5)@<>Company);
	vMessage='The Busunit does not belong to the company';
	AsciiOutput( sErrorFile,NumberToString(vLine),Version,Company,BusUnits,vOrAccount,TenureID,ExtensionOption,BudgetEndDate,vMessage);
	vError = 1;
	ItemSkip;
endif;

#Check if LeaseEndDate is prior to BudgetEndDate
if (ExtensionOption@<>'' & BudgetEndDate@<>'');
#check format date

	vLeaseEndDate = CellGetS(LeaseCube, Version, Currency, 'Attribute', Company, SubAccount, GLAccounts, BusUnits, TenureID, 'LeaseEndDate');
	nLY=StringtoNumber(SUBST(BudgetEndDate,1,4)|SUBST(BudgetEndDate,6,2)|SUBST(BudgetEndDate,9,2));
	nBY=StringtoNumber(SUBST(BudgetEndDate,1,4)|SUBST(BudgetEndDate,6,2)|SUBST(BudgetEndDate,9,2));
	if (nBY<nLY);
		vMessage='BudgetEndDate is prior to LeaseEndDate';
		AsciiOutput( sErrorFile,NumberToString(vLine),Version,Company,BusUnits,vOrAccount,TenureID,ExtensionOption,BudgetEndDate,vMessage);
		vError = 1;
		ItemSkip;
	endif;




endif;


IF(DIMIX('TenureID',TenureID)<>0 & DIMIX('BusUnits',BusUnits)<>0 & DIMIX('GL_Accounts',GLAccounts)<>0);

	vValue=CellGetN(LeaseCube, Version, Currency, 'Attribute', Company, SubAccount, GLAccounts, BusUnits, TenureID, 'Cost Amount');

	IF(vValue<>0);

		IF(ExtensionOption@='' & BudgetEndDate@='');

			CellPutS(ExtensionOption, LeaseCube, Version, Currency, 'Attribute', Company, SubAccount, GLAccounts, BusUnits, TenureID, 'ExtensionOption');  	
			CellPutS(BudgetEndDate, LeaseCube, Version, Currency, 'Attribute', Company, SubAccount, GLAccounts, BusUnits, TenureID, 'BudgetEndDate');

		ELSEIF(DIMIX('Extension Options',ExtensionOption)<>0);

			nYear=StringtoNumber(SUBST(BudgetEndDate,1,4));
			nMonth=StringtoNumber(SUBST(BudgetEndDate,6,2));

			IF((nYear>nFirstYear % (nYear=nFirstYear & nMonth>=nFirstMonth)) & (nYear<nLastYear % (nYear=nLastYear & nMonth<=nLastMonth)));
				CellPutS(ExtensionOption, LeaseCube, Version, Currency, 'Attribute', Company, SubAccount, GLAccounts, BusUnits, TenureID, 'ExtensionOption');  	
				CellPutS(BudgetEndDate, LeaseCube, Version, Currency, 'Attribute', Company, SubAccount, GLAccounts, BusUnits, TenureID, 'BudgetEndDate');
			ELSE;
					vMessage='Date is invalid.';
					AsciiOutput( sErrorFile,NumberToString(vLine),Version,Company,BusUnits,vOrAccount,TenureID,ExtensionOption,BudgetEndDate,vMessage,NumberToString(nYear),NumberToString(nMonth),NumberToString(nFirstYear),NumberToString(nFirstMonth),NumberToString(nLastYear),NumberToString(nLastMonth));
					vError = 1;		
			ENDIF;
		ELSE;
			vMessage='Extension Option does not exist OR only one of the fields is blank.';
			AsciiOutput( sErrorFile,NumberToString(vLine),Version,Company,BusUnits,vOrAccount,TenureID,ExtensionOption,BudgetEndDate,vMessage);
			vError = 1;
		ENDIF;
	ELSE;
		vMessage='Combination for BusUnit-GL Account-Tenure has no cost amount.';
		AsciiOutput( sErrorFile,NumberToString(vLine),Version,Company,BusUnits,vOrAccount,TenureID,ExtensionOption,BudgetEndDate,vMessage);
		vError = 1;
	ENDIF;
ELSE;
	vMessage='BusUnit or GL Account or Tenure does not exist.';
	AsciiOutput( sErrorFile,NumberToString(vLine),Version,Company,BusUnits,vOrAccount,TenureID,ExtensionOption,BudgetEndDate,vMessage);
	vError = 1;
ENDIF;



575,12
#****Begin: Generated Statements***
#****End: Generated Statements****


if (vError = 1);
	sMessage = 'Part of the load file has failed due to file validation errors. Please refer to the Issues_Leases_Extension_Load file located on Shared Directory/Export to review and correct issues marked as error.   Run the "Load extension options" process once corrections have been saved to Shared Directory/Import.';
	AttrPutS (sMessage,vPA,vProcess,'Failure');
	CubeSaveData(LeaseCube); 
	CubeSaveData('}ElementAttributes_Processes'); 
	ProcessQuit;
endif;

576,_ParameterConstraints=e30=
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
920,0
921,""
922,""
923,0
924,""
925,""
926,""
927,""
