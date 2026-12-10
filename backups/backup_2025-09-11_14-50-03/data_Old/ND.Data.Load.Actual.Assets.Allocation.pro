601,100
602,"ND.Data.Load.Actual.Assets.Allocation"
562,"ODBC"
586,"DOF1"
585,"DOF1"
564,"xxag_bdg"
565,"fYdU2yi8xJ5Dc;GEaeD`FEpwmOL5KeyiNKMl0lw8r1yu3pXn?ygQvb\h=besY>fdClC`qU1UHKT?YPNnHyFwjBASH`cg3JOpyuXlu>D^T4hqLKgG\fBfyH;_RFA<O0ojFmE]RPXN9nqTumK`xEI9mbjK`bk;XnujSVhO^]uOUmQ<dBsUrytzSVOBaL;O>Rpxrr[XsB6"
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
WHERE ACCOUNT_TYPE = 'Assets Summary'
AND L4_VALUE NOT IN (051140,512540,512560,512930,512935,051313,051314,051320,517620,051415)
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
pYear,"2019"
637,1
pYear,"Enter the Year"
577,6
vDepartment_no
vProgram_no
vAccount
vPERIOD_YEAR
vPERIOD_NUM
VDATA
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
572,152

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
sPyear=pYear;

# Log start time
  
##### Validate Parameter should not be blank and element should be avilable
IF(sPyear@='');
sDebug=sDebug+1;
	IF( sDebug>=1);
		AsciiOutput( sDebugFile, 'Process Started: ' | TimSt( Now, '\d-\m-\Y \h:\i:\s' ) );
		AsciiOutput( sDebugFile, 'TM1 User:        ' | cUser );
		AsciiOutput( sDebugFile, '' );
		AsciiOutput( sDebugFile,'Paremeter pYear :' ,pYear);
		processquit;
		ENDIF;
ENDIF;
sYr=StringtoNumber(sPyear);
sCTimYr=stringToNumber(SUBST(cTimeStamp,1,4));
IF(sYr >sCTimYr);
sDebug=sDebug+1;
	IF( sDebug>=1);
		AsciiOutput( sDebugFile, 'Process Started: ' | TimSt( Now, '\d-\m-\Y \h:\i:\s' ) );
		AsciiOutput( sDebugFile, 'TM1 User:        ' | cUser );
		AsciiOutput( sDebugFile, '' );
		AsciiOutput( sDebugFile,'Paremeter pYear :' ,sPyear);
		AsciiOutput( sDebugFile,'Paremeter Current Year :' ,SUBST(cTimeStamp,1,4));
		processquit;
		ENDIF;
ENDIF;

######## Declare the cube name

CubeName = 'ND Assets Allocation';

########## Turn off Log Changes
CubeSetLogChanges(CubeName, 0);

######### Declare Cube view Name
sViewName = cProcessName|' All';
sViewType=0;
Flag=0;
sAliasName='Name';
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
	ELSEIF(sDim@='AllocationType' );
		sMDX ='{['|sDim|'].[Cash]}';	
		SubsetCreatebyMDX( sSubName, sMDX);
	ELSEIF(sDim@='Version' );
		sMDX ='{['|sDim|'].[Actual]}';	
		SubsetCreatebyMDX( sSubName, sMDX);
	ELSEIF(sDim@='mAssets Allocation');
		sMDX ='{['|sDim|'].[Custom]}';	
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
	ELSEIF(sDim@='mAssets Allocation');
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


######## Datasource type ODBC
DataSourceType= 'ODBC' ; 
DataSourceNameForServer = sODBCname ;
DatasourceUserName = sUser  ; 
DatasourcePassword = sPassword ;
573,5

#****Begin: Generated Statements***
#****End: Generated Statements****


574,35

#****Begin: Generated Statements***
#****End: Generated Statements****



Program= vPERIOD_YEAR | ' - ' | vDepartment_no | ' - ' | vProgram_no;
#asciiOutPut('AnujEle.txt',Program,NumberToString(vDATA));
IF(vDATA<>0);

	IF ( DIMIX ( 'ND Operation Program' , Program ) <> 0 );
		
		nChild = ELCOMPN ( 'Asset Type' , vAccount );
		nData = vDATA \ nChild ;
		WHILE ( nChild > 0 );
			sChild = ELCOMP ( 'Asset Type' , vAccount , nChild );
			IF (CellIsUpdateable(CubeName , 'Actual', vPERIOD_YEAR,vPERIOD_NUM , 'Cash' , sChild,Program , 'Custom')=1);
				CellPutN( nData , CubeName , 'Actual', vPERIOD_YEAR,vPERIOD_NUM , 'Cash' , sChild,Program , 'Custom' );
			ENDIF;
		nChild = nChild - 1 ;
		END;


		#ELSEIF ( DIMIX ( 'Initiative - Budget' , Program ) <> 0 );
  		# nChild = ELCOMPN ( 'Asset Type' , vAccount );
   		#nData = vDATA \ nChild ;
   		#WHILE ( nChild > 0 );
     		# sChild = ELCOMP ( 'Asset Type' , vAccount , nChild );
      		#CellPutN( nData , 'Initiatives Assets Budget' , Program , sChild, 'Actual' , pYear , vPERIOD_NUM , 'Cash' );
      		#nChild = nChild - 1 ;
   		#END;
	ENDIF;

ENDIF;

575,23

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
