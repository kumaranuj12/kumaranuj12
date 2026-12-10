601,100
602,"AJ.Cube.Data.Load.Actual.Other Payroll Allocation"
562,"ODBC"
586,"PROD"
585,"PROD"
564,"xxag_bdg"
565,"qJx[dW;UE\1I2^Q?>iqC9Lp;LV[sbbQ?mrEE5hCp3wKxNq8fha]aM96ns^?X:z`d;kHaQc6_3C@@VTY@a74L?bp5Y5oW[qGihD5Hs3TAIf78JGh7f_tMDcn:8_V8h`853:Pi2TIaBEFz@fHqWX0Xo6wsJh7wXTsuXX<g0DHGsn4>`b6C>fYuq^CG@ptH>\u8^A]:Dlm"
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
566,8
SELECT DEPARTMENT_NO as VDEPARTMENT_NO, PROGRAM_NO as VPROGRAM_NO, l4_value as vl4_value,
       period_year as Vperiod_year, period_num as Vperiod_num,
       sum(PTD_ACCTD_BALANCE) as VData
FROM XXAG_BUD_INTG_ACTUL_ACCT_BAL_V
WHERE L4_VALUE IN (051130,051135,512220,051140,512540,512560,512930,512935,051313,051314,051320,517620,051415)
AND period_year= '?PYear?'
AND PROGRAM_NO <> '0000'
GROUP BY DEPARTMENT_NO, PROGRAM_NO, l4_value, period_year,period_num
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
pYear,"2022"
637,1
pYear,""
577,6
vDepartment_No
vProgram_No
vAccount
VPERIOD_YEAR
VPERIOD_NUM
VDATA
578,6
2
2
2
1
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
VarType=33ColType=827
VarType=32ColType=827
VarType=33ColType=827
603,0
572,45

#****Begin: Generated Statements***
#****End: Generated Statements****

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

DataSourceType= 'ODBC' ; 
DataSourceNameForServer = sODBCname ;
DatasourceUserName = sUser  ; 
DatasourcePassword = sPassword ;

#========================================================================================#

#=========================
# Turn of logging on target cube

CubeName = 'Other Payroll Allocation' ;
CubeSetLogChanges(CubeName, 0);

#=========================
# Unlimit the maximum number of errors.

MinorErrorLogMax = -1;



573,5

#****Begin: Generated Statements***
#****End: Generated Statements****


574,13

#****Begin: Generated Statements***
#****End: Generated Statements****

Program= vDepartment_No | ' - ' | vProgram_No;
IF ( DIMIX ( 'Operation Program' , Program ) <> 0 );
      CELLPUTN(vDATA, CubeName , Program , vAccount , pYear , vPERIOD_NUM , 'Actual' , 'Cash' , 'Adjustment' );
ELSEIF ( DIMIX ( 'Initiative - Budget' , Program ) <> 0 );
      CELLPUTN(vDATA, 'Initiatives Other Payroll Budget' , Program , vAccount ,'Actual' , pYear , vPERIOD_NUM ,  'Cash' );
ENDIF;



575,8

#****Begin: Generated Statements***
#****End: Generated Statements****

#=========================
# Turn of logging of target cube

CubeSetLogChanges(CubeName, 1);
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
