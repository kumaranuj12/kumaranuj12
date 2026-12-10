601,100
602,"AJ.Transfer.Multiple.Programs.SQL.Export.Request"
562,"ODBC"
586,"PROD"
585,"PROD"
564,"xxag_bdg"
565,"rYpZ1pAS:C4<D4B6xXi3IW=CJzPWXHF1hg@x;_lt8CA9zuhc=ik<Jb^vHf4rn^`dyf5kadsA??Hrh6sBO53^XWZ_eCd7a\y5v=d;O?paDLs0v:m7M9<RD^ko3ZSFBgy;z<7_O3A2RlCt?fU30`o`s<FNk;Gt@zmPhx]Noh`5DahnaR9?=TO9C0;xYb6e9Q_yHE?lqe7>"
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
566,54
SELECT SUM(COUNT_EXIST) COUNT_EXIST, SUM(COUNT_NOT_NULL_REQUEST)  COUNT_NOT_NULL_REQUEST 
FROM
(
SELECT 0 AS COUNT_EXIST, COUNT(*) AS COUNT_NOT_NULL_REQUEST FROM XXAG_IBM_ORC_INT_T 
WHERE DEPARTMENT_NUMBER = '?pDepartment?' AND 
PROGRAM_NUMBER = '?pProgram1?' AND 
PROGRAM_NUMBER = '?pProgram2?' AND
PROGRAM_NUMBER = '?pProgram3?' AND
PROGRAM_NUMBER = '?pProgram4?' AND
PROGRAM_NUMBER = '?pProgram5?' AND
PROGRAM_NUMBER = '?pProgram6?' AND
PROGRAM_NUMBER = '?pProgram7?' AND
PROGRAM_NUMBER = '?pProgram8?' AND
PROGRAM_NUMBER = '?pProgram9?' AND
PROGRAM_NUMBER = '?pProgram10?' AND
ACCOUNT_NUMBER = '?pAccount1?' AND 
ACCOUNT_NUMBER = '?pAccount2?' AND 
ACCOUNT_NUMBER = '?pAccount3?' AND 
ACCOUNT_NUMBER = '?pAccount4?' AND 
ACCOUNT_NUMBER = '?pAccount5?' AND 
ACCOUNT_NUMBER = '?pAccount6?' AND 
ACCOUNT_NUMBER = '?pAccount7?' AND 
ACCOUNT_NUMBER = '?pAccount8?' AND 
ACCOUNT_NUMBER = '?pAccount9?' AND 
ACCOUNT_NUMBER = '?pAccount10?' AND 
YEAR = '?pYear?' AND
Journal_Source = '?pSource?' AND
REQUEST_ID IS NOT NULL
UNION ALL
SELECT COUNT(*) AS COUNT_EXIST, 0 AS COUNT_NOT_NULL_REQUEST FROM XXAG_IBM_ORC_INT_T 
WHERE DEPARTMENT_NUMBER = '?pDepartment?' AND 
PROGRAM_NUMBER = '?pProgram1?' AND 
PROGRAM_NUMBER = '?pProgram2?' AND
PROGRAM_NUMBER = '?pProgram3?' AND
PROGRAM_NUMBER = '?pProgram4?' AND
PROGRAM_NUMBER = '?pProgram5?' AND
PROGRAM_NUMBER = '?pProgram6?' AND
PROGRAM_NUMBER = '?pProgram7?' AND
PROGRAM_NUMBER = '?pProgram8?' AND
PROGRAM_NUMBER = '?pProgram9?' AND
PROGRAM_NUMBER = '?pProgram10?' AND
ACCOUNT_NUMBER = '?pAccount1?' AND 
ACCOUNT_NUMBER = '?pAccount2?' AND 
ACCOUNT_NUMBER = '?pAccount3?' AND 
ACCOUNT_NUMBER = '?pAccount4?' AND 
ACCOUNT_NUMBER = '?pAccount5?' AND 
ACCOUNT_NUMBER = '?pAccount6?' AND 
ACCOUNT_NUMBER = '?pAccount7?' AND 
ACCOUNT_NUMBER = '?pAccount8?' AND 
ACCOUNT_NUMBER = '?pAccount9?' AND 
ACCOUNT_NUMBER = '?pAccount10?' AND 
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
560,23
pYear
pDepartment
pProgram1
pAccount1
pSource
pProgram2
pProgram3
pProgram4
pProgram5
pProgram6
pProgram7
pProgram8
pProgram9
pProgram10
pAccount2
pAccount3
pAccount4
pAccount5
pAccount6
pAccount7
pAccount8
pAccount9
pAccount10
561,23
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
2
2
2
590,23
pYear,"2019"
pDepartment,"0801"
pProgram1,"2045"
pAccount1,"999985"
pSource,"IBM"
pProgram2,""
pProgram3,""
pProgram4,""
pProgram5,""
pProgram6,""
pProgram7,""
pProgram8,""
pProgram9,""
pProgram10,""
pAccount2,""
pAccount3,""
pAccount4,""
pAccount5,""
pAccount6,""
pAccount7,""
pAccount8,""
pAccount9,""
pAccount10,""
637,23
pYear,""
pDepartment,""
pProgram1,""
pAccount1,""
pSource,""
pProgram2,""
pProgram3,""
pProgram4,""
pProgram5,""
pProgram6,""
pProgram7,""
pProgram8,""
pProgram9,""
pProgram10,""
pAccount2,""
pAccount3,""
pAccount4,""
pAccount5,""
pAccount6,""
pAccount7,""
pAccount8,""
pAccount9,""
pAccount10,""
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
572,51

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



574,11

#****Begin: Generated Statements***
#****End: Generated Statements****

nRequest = COUNT_NOT_NULL_REQUEST ;
nExist = COUNT_EXIST ;


gRequestResult = nRequest ;
gExistResult = nExist;

575,47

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


#========= Delete records if exported in Database ==========#

IF ( nRequest = 0 & nExist > 0 );
        ODBCOutput( sODBCname2 , 
                                           Expand( '
                                                     DELETE FROM %sTableName% 
                                                     Where Account_Number = ''%pAccount1%'' and Account_Number = ''%pAccount2%'' and Account_Number = ''%pAccount3%'' and Account_Number = ''%pAccount4%'' and Account_Number = ''%pAccount5%'' and Account_Number = ''%pAccount6%'' and Account_Number = ''%pAccount7%'' and Account_Number = ''%pAccount8%'' and Account_Number = ''%pAccount9%'' and Account_Number = ''%pAccount10%'' andYear = ''%pYear%'' and Department_Number = ''%pDepartment%'' 
                                                                and Program_Number = ''%pProgram1%'' and Program_Number = ''%pProgram2%'' and Program_Number = ''%pProgram3%'' and Program_Number = ''%pProgram4%'' and Program_Number = ''%pProgram5%'' and Program_Number = ''%pProgram6%'' and Program_Number = ''%pProgram7%'' and Program_Number = ''%pProgram8%'' and Program_Number = ''%pProgram9%'' and Program_Number = ''%pProgram10%'' and Journal_Source = ''%pSource%'';
                                                          ')
                            );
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
