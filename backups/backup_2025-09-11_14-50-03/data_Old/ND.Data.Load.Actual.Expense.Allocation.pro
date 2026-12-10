601,100
602,"ND.Data.Load.Actual.Expense.Allocation"
562,"ODBC"
586,"DOF1"
585,"DOF1"
564,"xxag_bdg"
565,"o1NJ_]uRF1Ko0>tiNM3bGNsOZD;^IQ_dn?s`0]bEOLMBF~x7Cx9]K_lzNs<CdajDjFtlA8iZFfJGTJFODO24xwbee>dghaoyWfkH<LL:JT0po<n7HoFS<9Pp^oVpJ<G1jP<1W[ITfeeMd0=Nq2[ju<VaoUo7gBkn3pSR?F`v<`pPi2fa]7Azftord1lLfPOs8mpu_bvl"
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
566,10
SELECT DEPARTMENT_NO as VDEPARTMENT_NO, PROGRAM_NO as VPROGRAM_NO, l4_value as vl4_value,
       period_year as Vperiod_year, period_num as Vperiod_num,
       sum(PTD_ACCTD_BALANCE) as VData
FROM XXAG_BUD_INTG_ACTUL_ACCT_BAL_V
WHERE ACCOUNT_TYPE = 'Expenses Summary'
AND L4_VALUE NOT IN (051140,512540,512560,512930,512935,051313,051314,051320,517620,051415,999984)
AND period_year= '?pYear?'
AND PROGRAM_NO <> '0000'
GROUP BY DEPARTMENT_NO, PROGRAM_NO, l4_value, period_year,period_num 
HAVING sum(PTD_ACCTD_BALANCE) !=0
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
pYear
561,1
2
590,1
pYear,"2023"
637,1
pYear,""
577,6
vDepartment_No
vProgram_No
vAccount
vPERIOD_YEAR
vPERIOD_NUM
vDATA
578,6
2
2
2
2
2
1
579,6
1
2
3
4
5
6
580,6
0
0
0
0
0
0
581,6
0
0
0
0
0
0
582,6
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=33ColType=827
603,0
572,157

#****Begin: Generated Statements***
#****End: Generated Statements****

###################
#######Created on  - 21-06-2023 
#######Author - Anuj Kumar
###################

######- This process loda the actual expesen allocation



#================================ Open ODBC Connection =========================#

# Get server type configuration

  sServerType =    CellGetS( 'cGeneral Settings', 'Server type', 'Value' );

# Check RunMode if Development 1 or Production 2 to retrive server name
   
   If ( sServerType @= 'Dev' );
       sODBCname = CellGetS( 'cDB Configuration', 'Development', 'Import', 'ODBC Name' );
       sUser = CellGetS( 'cDB Configuration', 'Development', 'Import', 'User' );
       sPassword = CellGetS( 'cDB Configuration', 'Development', 'Import', 'Password' );

   ElseIf ( sServerType @= 'Prod' );
       sODBCname = CellGetS( 'cDB Configuration', 'Production', 'Import', 'ODBC Name' );
       sUser = CellGetS( 'cDB Configuration', 'Production', 'Import', 'User' );
       sPassword = CellGetS( 'cDB Configuration', 'Production', 'Import', 'Password' );
   Else;
       ProcessQuit;
   EndIf;



#========================================================================================#
cProcessName = GetProcessName();
cUser=ATTRS('}Clients',TM1User(),'}TM1_DefaultDisplayValue');
cTimeStamp = TimST(Now,'\Y\m\d\h\i\s');
sRandomInt = NumbertoString( INT( RAND() * 1000));
sDebugFile  = GetProcessErrorFileDirectory|cProcessName|'.'|cTimeStamp;
sDebug=0;

# Log start time
  AsciiOutput( sDebugFile, 'Process Started: ' | TimSt( Now, '\d-\m-\Y \h:\i:\s' ) );
  AsciiOutput( sDebugFile, 'TM1 User:        ' | cUser );
  AsciiOutput( sDebugFile, '' );

sPyear=pYear;
cubeName = 'ND Expense Allocation';
sViewName = cProcessName|' All';
sViewType=0;
Flag=1;
sAliasName='Name';

##### Validate Parameter should not be blank and element should be avilable
IF(sPyear@='');
sDebug=sDebug+1;
	IF( sDebug>=1);
			AsciiOutput( sDebugFile,'Paremeter pYear :' ,pYear);
			processquit;
		ENDIF;
ENDIF;
sYr=StringtoNumber(sPyear);
sCTimYr=stringToNumber(SUBST(cTimeStamp,1,4));
IF(sYr >sCTimYr);
sDebug=sDebug+1;
	IF( sDebug>=1);
			AsciiOutput( sDebugFile,'Paremeter pYear :' ,sPyear);
			AsciiOutput( sDebugFile,'Paremeter Current Year :' ,SUBST(cTimeStamp,1,4));
			processquit;
		ENDIF;
ENDIF;
# Turn off Log Changes
CubeSetLogChanges(cubeName, 0);



########### View Created and Destroy

IF(ViewExists(cubeName, sViewName)=1);
	ViewDestroy (cubeName, sViewName);
ENDIF;

IF(ViewExists(CubeName, sViewName)=0);
	ViewCreate(cubeName, sViewName,sViewType);
ENDIF;


############# Dynamic Subset Created and Subset Assign
iDim=1;
sMDX='';
WHILE(TABDIM(cubeName, iDim)@<> '');
	sDim = TABDIM(cubeName, iDim);
	sSubName=cubeName|'_All';
	IF(SubsetExists(sDim, sSubName)=1);
		SubsetDestroy(sDim, sSubName);
	ENDIF;
	IF(sDim@='Month');
		sMDX ='{TM1FILTERBYLEVEL( {TM1SUBSETALL( ['|sDim|'] )}, 0)}';
		SubsetCreatebyMDX( sSubName, sMDX);
	ELSEIF(sDim@='mExpenses Allocation');
		sMDX ='{['|sDim|'].[Adjustment]}';	
		SubsetCreatebyMDX( sSubName, sMDX);
	ELSEIF(sDim@='Version');
		sMDX ='{['|sDim|'].[Actual]}';	
		SubsetCreatebyMDX( sSubName, sMDX);
	ELSEIF(sDim@='AllocationType');
		sMDX ='{['|sDim|'].[Cash]}';	
		SubsetCreatebyMDX( sSubName, sMDX);
	ELSEIF(sDim@='Year' & DIMIX('Year',sPyear)<>0);
		sMDX ='{['|sDim|'].['|sPyear|']}';	
		SubsetCreatebyMDX( sSubName, sMDX);
	ELSE;	
		sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [' |sDim| '] )}, 0)}';	
		SubsetCreatebyMDX( sSubName, sMDX);
		
	ENDIF;
		
	IF(sDim@='ND Operation Program');
		SubsetAliasSet( sDim, sSubName, sAliasName );
		ViewSubsetAssign(cubeName, sViewName, sDim, sSubName);
		ViewRowDimensionSet(cubeName, sViewName,sDim, 1);
	ELSEIF(sDim@='Expense Account');
		ViewColumnDimensionSet(cubeName, sViewName, sDim, 1);
	ELSE;
		ViewTitleDimensionSet(cubeName, sViewName, sDim);
		
	ENDIF;
	ViewSubsetAssign(cubeName, sViewName, sDim, sSubName);
iDim = iDim + 1;
END;


ViewExtractSkipCalcsSet(cubeName, sViewName, Flag);
ViewExtractSkipZeroesSet(cubeName, sViewName, Flag);
ViewSuppressZeroesSet(cubeName, sViewName, Flag);
VIEWZEROOUT(CubeName, sViewName);
#====================================================

# Unlimit the maximum number of errors.

MinorErrorLogMax = -1;



####Data Source

DataSourceType= 'ODBC' ; 
DataSourceNameForServer = sODBCname ;
DatasourceUserName = sUser  ; 
DatasourcePassword = sPassword ;

loadProg=0;
rejectProg=0;

573,6

#****Begin: Generated Statements***
#****End: Generated Statements****



574,26

#****Begin: Generated Statements***
#****End: Generated Statements****



Program= vPERIOD_YEAR| ' - '|vDepartment_No | ' - ' | vProgram_No;

IF(DIMIX('ND Operation Program',Program)<>0);

	IF(CellIsUpdateable(CubeName ,'Actual',vPERIOD_YEAR ,vPERIOD_NUM,'Cash', vAccount,Program , 'Adjustment')=1);
		CELLPUTN( vDATA , CubeName ,'Actual',vPERIOD_YEAR ,vPERIOD_NUM,'Cash', vAccount,Program , 'Adjustment' );
		asciioutput('D:\TM1 Servers\AJDOF_Budget\Outputfiles\Allocation_Load_Program.csv',NumberToString(vDATA), Program , vAccount);
		
	ENDIF;
ELSE;

		asciioutput('D:\TM1 Servers\AJDOF_Budget\Outputfiles\Allocation_Rejected_Program.csv',NumberToString(vDATA),Program);
ENDIF;







575,22

#****Begin: Generated Statements***
#****End: Generated Statements****

########### Destroy the Cube created for loading the data

CubeSetLogChanges (CubeName , 1);

####################### Destroy all the sebset created for View.

ViewDestroy ( cubeName, sViewName );

iDim=1;

WHILE(TABDIM(cubeName, iDim)@<> '');
	sDim = TABDIM(cubeName, iDim);
	sSubName=cubeName|'_All';
	IF(SubsetExists(sDim, sSubName)=1);
		SubsetDestroy(sDim, sSubName);
	ENDIF;
iDim=iDim+1;
END;
576,CubeAction=1511DataAction=1503CubeLogChanges=0
930,0
638,1
804,0
1217,0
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
