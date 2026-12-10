601,100
602,"ND.SQL.Export.Request"
562,"ODBC"
586,"BDG_101"
585,"BDG_101"
564,"bdg_101"
565,"dRZNi2@f@GZpsC]mzY[A`Qsm>rr]=MqdKoi^lmSmg0k;Frx]<a^m>]6<YEl3:1ndjteaQzw>I1>Ck@=>AKn2`4:k:8dgq_C;\J8pA9=vQvRhNwowi7rcv2<aCq048G_yTmd><a<GkZ3Je>d<B;BFEUUh32\SnykGgO7Wx2ad]Wv?o2hpZZfIb`RqVu6kjS_sh3Fx2ubH"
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
566,18
SELECT SUM(COUNT_EXIST) COUNT_EXIST, SUM(COUNT_NOT_NULL_REQUEST)  COUNT_NOT_NULL_REQUEST 
FROM
(
SELECT 0 AS COUNT_EXIST, COUNT(*) AS COUNT_NOT_NULL_REQUEST FROM XXAG_IBM_ORC_INT_T 
WHERE DEPARTMENT_NUMBER in ( ?pDepartment? ) AND 
PROGRAM_NUMBER in(?pProgram?) AND 
ACCOUNT_NUMBER = '?pAccount?' AND 
YEAR = '?pYear?' AND
Journal_Source = '?pSource?' AND
REQUEST_ID IS NOT NULL
UNION ALL
SELECT COUNT(*) AS COUNT_EXIST, 0 AS COUNT_NOT_NULL_REQUEST FROM XXAG_IBM_ORC_INT_T 
WHERE DEPARTMENT_NUMBER in (?pDepartment?) AND 
PROGRAM_NUMBER in (?pProgram?) AND 
ACCOUNT_NUMBER = '?pAccount?' AND
Journal_Source = '?pSource?' AND 
YEAR = '?pYear?'
)
567,","
588,"."
589,","
568,""""
570,
571,
569,0
592,0
599,1000
560,5
pYear
pDepartment
pProgram
pAccount
pSource
561,5
2
2
2
2
2
590,5
pYear,"2019"
pDepartment,"0801"
pProgram,"2045"
pAccount,"999985"
pSource,"IBM"
637,5
pYear,""
pDepartment,""
pProgram,""
pAccount,""
pSource,""
577,2
COUNT_EXIST
COUNT_NOT_NULL_REQUEST
578,2
1
1
579,2
1
2
580,2
0
0
581,2
0
0
582,2
VarType=33ColType=827
VarType=33ColType=827
603,0
572,71

#****Begin: Generated Statements***
#****End: Generated Statements****


#===================
# Constants

cProcess = GetProcessName();
cTimeStamp = TimSt( Now, '\Y\m\d\h\i\s' );
sRandomInt = NumberToString( INT( RAND( ) * 1000 ));
sDebugFile = GetProcessErrorFileDirectory | cProcess | '.' | cTimeStamp | '.' | sRandomInt ;


#===========Global Variable==============#

NumericGlobalVariable( 'gRequestResult' );
NumericGlobalVariable( 'gExistResult' );

#================================ Open ODBC Connection =========================#

# Get server type configuration

  sServerType =    CellGetS( 'cGeneral Settings', 'Server type', 'Value' );

# Check RunMode if Development 1 or Production 2 to retrive server name
   
   If ( sServerType @= 'Dev' );
       sODBCname = CellGetS( 'cDB Configuration', 'Development', 'Export', 'ODBC Name' );
       sUser = CellGetS( 'cDB Configuration', 'Development', 'Export', 'User' );
       sPassword = CellGetS( 'cDB Configuration', 'Development', 'Export', 'Password' );

  ElseIf ( sServerType @= 'Prod' );
       sODBCname = CellGetS( 'cDB Configuration', 'Production', 'Export', 'ODBC Name' );
       sUser = CellGetS( 'cDB Configuration', 'Production', 'Export', 'User' );
       sPassword = CellGetS( 'cDB Configuration', 'Production', 'Export', 'Password' );
   Else;
       ProcessQuit;
   EndIf;

sSql='SELECT SUM(COUNT_EXIST) COUNT_EXIST, SUM(COUNT_NOT_NULL_REQUEST)  COUNT_NOT_NULL_REQUEST 
	FROM
	(
	SELECT 0 AS COUNT_EXIST, COUNT(*) AS COUNT_NOT_NULL_REQUEST FROM XXAG_IBM_ORC_INT_T 
	WHERE DEPARTMENT_NUMBER in ('|pDepartment|') AND 
	PROGRAM_NUMBER in('|pProgram|') AND 
	ACCOUNT_NUMBER = '''|pAccount|''' AND 
	YEAR = '''|pYear|''' AND
	Journal_Source = '''|pSource|''' AND
	REQUEST_ID IS NOT NULL
	UNION ALL
		SELECT COUNT(*) AS COUNT_EXIST, 0 AS COUNT_NOT_NULL_REQUEST FROM XXAG_IBM_ORC_INT_T 
		WHERE DEPARTMENT_NUMBER in ('|pDepartment|') AND 
		PROGRAM_NUMBER in ('|pProgram|') AND 
		ACCOUNT_NUMBER = '''|pAccount|''' AND
		Journal_Source = '''|pSource|''' AND 
		YEAR = '''|pYear|'''
	)';
asciioutput('AnujEle.txt',sSql);
DatasourceQuery=sSql;
DataSourceType= 'ODBC' ; 
DataSourceNameForServer = sODBCname ;
DatasourceUserName = sUser  ; 
DatasourcePassword = sPassword ;


#====================================================

# Unlimit the maximum number of errors.

MinorErrorLogMax = -1;
573,6

#****Begin: Generated Statements***
#****End: Generated Statements****



574,12

#****Begin: Generated Statements***
#****End: Generated Statements****

nRequest = COUNT_NOT_NULL_REQUEST ;
nExist = COUNT_EXIST ;


gRequestResult = nRequest ;
gExistResult = nExist;


575,50

#****Begin: Generated Statements***
#****End: Generated Statements****

#========== Open ODBC Connection =========#

# Check RunMode if Development 1 or Production 2 to retrive server name

sRunMode = CellGetS( 'cGeneral Settings' , 'Server Type' , 'Value' );

   If ( sRunMode @= 'Dev' );
       sODBCname2 = CellGetS( 'cDB Configuration', 'Development', 'Export', 'ODBC Name' );
       sUser = CellGetS( 'cDB Configuration', 'Development', 'Export', 'User' );
       sPassword = CellGetS( 'cDB Configuration', 'Development', 'Export', 'Password' );
       sTableName = CellGetS( 'cDB Configuration', 'Development', 'Export', 'Table Name' );

   ElseIf ( sRunMode @= 'Prod' );
       sODBCname2 = CellGetS( 'cDB Configuration', 'Production', 'Export', 'ODBC Name' );
       sUser = CellGetS( 'cDB Configuration', 'Production', 'Export', 'User' );
       sPassword = CellGetS( 'cDB Configuration', 'Production', 'Export', 'Password' );
       sTableName = CellGetS( 'cDB Configuration', 'Development', 'Export', 'Table Name' );

 Else;
       ProcessQuit;
   EndIf;


ODBCOpen( sODBCname2 , sUser , sPassword);
sSQL='DELETE FROM '|sTableName|' Where Account_Number = '''|pAccount|''' and Year = '''|pYear|''' and Department_Number in( '|pDepartment|' )
	and Program_Number in( '|pProgram|')  and Journal_Source = '''|pSource|'''';
#asciioutput('Final_SQL.txt',sSQL);
#========= Delete records if exported in Database ==========#

IF ( nRequest = 0 & nExist > 0 );
ODBCOutput( sODBCname2 ,sSQL);
	
#ODBCOutput( sODBCname2 , 
#	Expand( '
#		DELETE FROM %sTableName% 
#		Where Account_Number = ''%pAccount%'' and Year = ''%pYear%'' and Department_Number in( ''%pDepartment%'' )
#			and Program_Number in( ''%pProgram%'')  and Journal_Source = ''%pSource%'';
#		')
#	);
ODBCOutput( sODBCname , 'commit;' );

ENDIF;

#===========Close ODBC Connection====================#

ODBCClose(sODBCname2);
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
