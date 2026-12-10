601,100
602,"IFS.Cube.Data.Load.Actual.Projects Allocation"
562,"ODBC"
586,"BDG_101"
585,"BDG_101"
564,"bdg_101"
565,"dax?h66XeIfPKKgSc;E7r;N@:PJjn5YuVRAPw^z9KnaJ5h4d503V0:6LO:^1[051\1ehgsT;\eO^vcGQQUEG4gahDGkD><IHtNEZd<5__t?D0<Wo1\sFkQfc7OX\cMZSF1ZFWjQMF2]85id\EXpM2m1Mr6qnFce@;u59zY=Fgh]A8P5tdjxQQgIqVB>dr4QoBVH3LC4T"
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
566,13
SELECT DEPARTMENT_NO as VDEPARTMENT_NO, PROGRAM_NO as VPROGRAM_NO, l4_value as vl4_value,
       period_year as Vperiod_year, period_num as Vperiod_num,
       sum(PTD_ACCTD_BALANCE) as VData
FROM XXAG_BUD_INTG_ACTUL_ACCT_BAL_V
WHERE l4_value IN ( '081410',
'081415',
'081420',
'081425',
'081430',
'081520',
'081435' ) and program_no <> '0000'
AND period_year= '?pYear?'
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
pYear,"2019"
637,1
pYear,""
577,6
VDEPARTMENT_NO
VPROGRAM_NO
VL4_VALUE
VPERIOD_YEAR
VPERIOD_NUM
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
572,48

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


CubeName = 'Investments Allocation';

# Turn off Log Changes

#OriginalLog= CubeGetLogChanges(CubeName);
CubeSetLogChanges(CubeName, 0);


#====================================================

#=========================
# Unlimit the maximum number of errors.

MinorErrorLogMax = -1;
573,6

#****Begin: Generated Statements***
#****End: Generated Statements****



574,14

#****Begin: Generated Statements***
#****End: Generated Statements****

Program= vDepartment_No | ' - ' | vProgram_No;

IF ( DIMIX ( 'Operation Program' , Program ) <> 0 );
    CELLPUTN(VData,'Investments Allocation' , Program, vl4_value , 'Cash' , pYear , vPERIOD_NUM , 'Actual' , 'Adjustment');
ELSEIF ( DIMIX ( 'Initiative - Budget' , Program ) <> 0 );
    CELLPUTN(VData,'Initiatives Projects Budget' , Program, vl4_value , 'Actual' , pYear , vPERIOD_NUM , 'Cash' );    
ENDIF;



575,5

#****Begin: Generated Statements***
#****End: Generated Statements****

CubeSetLogChanges (CubeName , 1);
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
