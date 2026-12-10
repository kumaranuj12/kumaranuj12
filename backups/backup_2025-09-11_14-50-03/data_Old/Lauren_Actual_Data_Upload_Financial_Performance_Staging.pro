601,100
602,"Lauren_Actual_Data_Upload_Financial_Performance_Staging"
562,"ODBC"
586,"PROD"
585,"PROD"
564,"xxag_bdg"
565,"yl7a;Br731gyxiI]Z4=wwB:A_i<jQTYsV3Zh;Uukfr5[]vhr0Nm\cz5p>1Em]VedjTR`qe>8psf^Sc\b1in9<UXlb\`Geem1F?\R86RkZaGsaz`GGZdN>;XBL=@;szi@\lewfX>g2N;tyECi1FzNnr>bkXa9reuP1AQ=rHhT63Ien2KEcJ?Moyw9Wvz@;__qhSzqraha"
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
       sum(ptd_balance) as VData
FROM XXAG_BUD_INTG_ACTUL_ACCT_BAL_V
WHERE L4_VALUE IN (051130,051135,051140,051220,051313,051314,051320,051415,512220,512540,512560,512610,512630,512830,512840,512930,
512935,517620,051225,051310,051311,051312,051340,252100,512210,512240,512310,512410,512820,512850,512110,086125,
051152,051155,051156,051157,051174,051176,051452,051226,051221,051316,051411,051412,054113,054114,051451,051413,051317,051227)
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
pYear,"2020"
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
572,49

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

CubeName = 'Financial Performance Staging' ;
DimName = 'Program';

CubeSetLogChanges(CubeName, 0);

#=========================
# Unlimit the maximum number of errors.

MinorErrorLogMax = -1;





573,5

#****Begin: Generated Statements***
#****End: Generated Statements****


574,98

#****Begin: Generated Statements***
#****End: Generated Statements****

Program= vDepartment_No | ' - ' | vProgram_No;



IF  (VPERIOD_NUM @= '1'   &  DIMIX (DimName, Program ) <> 0) ;
 
 CELLPUTN(vDATA, CubeName, pYear ,'Jan', Program ,vAccount, 'Actual Value');

ENDIF;



IF  (VPERIOD_NUM @= '2'   &  DIMIX (DimName, Program ) <> 0) ;
  
 CELLPUTN(vDATA, CubeName, pYear ,'Feb', Program ,vAccount, 'Actual Value');

ENDIF;



IF  (VPERIOD_NUM @= '3'  &  DIMIX (DimName, Program ) <> 0) ;
 
 CELLPUTN(vDATA, CubeName, pYear ,'Mar', Program ,vAccount, 'Actual Value');

ENDIF;



IF  (VPERIOD_NUM @= '4'  &  DIMIX (DimName, Program ) <> 0) ;
 
 CELLPUTN(vDATA, CubeName, pYear ,'Apr', Program ,vAccount, 'Actual Value');

ENDIF;



IF  (VPERIOD_NUM @= '5'  &  DIMIX (DimName, Program ) <> 0) ;
  
 CELLPUTN(vDATA, CubeName, pYear ,'May', Program ,vAccount, 'Actual Value');

ENDIF;


IF  (VPERIOD_NUM @= '6'  &  DIMIX (DimName, Program ) <> 0) ;
 
 CELLPUTN(vDATA, CubeName, pYear ,'Jun', Program ,vAccount, 'Actual Value');

ENDIF;


IF  (VPERIOD_NUM @= '7'  &  DIMIX (DimName, Program ) <> 0) ;
  
 CELLPUTN(vDATA, CubeName, pYear ,'Jul', Program ,vAccount, 'Actual Value');

ENDIF;


IF  (VPERIOD_NUM @= '8'  &  DIMIX (DimName, Program ) <> 0) ;
  
 CELLPUTN(vDATA, CubeName, pYear ,'Aug', Program ,vAccount, 'Actual Value');

ENDIF;


IF  (VPERIOD_NUM @= '9'  &  DIMIX (DimName, Program ) <> 0) ;
 
 CELLPUTN(vDATA, CubeName, pYear ,'Sep', Program ,vAccount, 'Actual Value');

ENDIF;


IF  (VPERIOD_NUM @= '10'  &  DIMIX (DimName, Program ) <> 0) ;
 
 CELLPUTN(vDATA, CubeName, pYear ,'Oct', Program ,vAccount, 'Actual Value');

ENDIF;


IF  (VPERIOD_NUM @= '11'  &  DIMIX (DimName, Program ) <> 0) ;
  
 CELLPUTN(vDATA, CubeName, pYear ,'Nov', Program ,vAccount, 'Actual Value');

ENDIF;


IF  (VPERIOD_NUM @= '12'  &  DIMIX (DimName, Program ) <> 0) ;
  
 CELLPUTN(vDATA, CubeName, pYear ,'Dec', Program ,vAccount, 'Actual Value');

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
