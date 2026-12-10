601,100
602,"IFS.Cube.Data.Load.Actual.Assets Allocation"
562,"ODBC"
586,"BDG_101"
585,"BDG_101"
564,"bdg_101"
565,"p`8XKWfPP_qWxx\Khaa[jUtDetFxnKi<[QR7pXV[2ofI1l42B;NttU>GxHcS1I>Qwzm`7]uZZ`nFTKjYjL:5qhmF9P@7E4UcgHI>1sigWa[FKQRomf\y?s6cw_btJbv^_48J?F61CFh57;fR3Yf8Pr@Ecd9^x7NptgYs2:m_<xf60CKnIw54:ME2W=i6;a`2]mnM4?j"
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
566,9
SELECT DEPARTMENT_NO as VDEPARTMENT_NO, PROGRAM_NO as VPROGRAM_NO, l4_value as vl4_value,
       period_year as Vperiod_year, period_num as Vperiod_num,
       sum(PTD_ACCTD_BALANCE) as VData
FROM XXAG_BUD_INTG_ACTUL_ACCT_BAL_V
WHERE ACCOUNT_TYPE = 'Assets Summary'
AND L4_VALUE NOT IN (051140,512540,512560,512930,512935,051313,051314,051320,517620,051415)
AND period_year= '?pYear?'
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
pYear,"2019"
637,1
pYear,""
577,6
vDEPARTMENT_NO
vPROGRAM_NO
vACCOUNT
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

CubeName = 'Assets Allocation';

# Turn off Log Changes

#OriginalLog= CubeGetLogChanges(CubeName);
CubeSetLogChanges(CubeName, 0);


#====================================================

# Unlimit the maximum number of errors.

MinorErrorLogMax = -1;
573,6

#****Begin: Generated Statements***
#****End: Generated Statements****



574,26

#****Begin: Generated Statements***
#****End: Generated Statements****

Program= vDepartment_No | ' - ' | vProgram_No;
IF ( DIMIX ( 'Operation Program' , Program ) <> 0 );
   nChild = ELCOMPN ( 'Asset Type' , vAccount );
   nData = vDATA \ nChild ;
   WHILE ( nChild > 0 );
      sChild = ELCOMP ( 'Asset Type' , vAccount , nChild );
      CellPutN( nData , CubeName , Program , sChild, pYear , vPERIOD_NUM , 'Cash' , 'Actual' , 'Custom' );
      nChild = nChild - 1 ;
   END;
ELSEIF ( DIMIX ( 'Initiative - Budget' , Program ) <> 0 );
   nChild = ELCOMPN ( 'Asset Type' , vAccount );
   nData = vDATA \ nChild ;
   WHILE ( nChild > 0 );
      sChild = ELCOMP ( 'Asset Type' , vAccount , nChild );
      CellPutN( nData , 'Initiatives Assets Budget' , Program , sChild, 'Actual' , pYear , vPERIOD_NUM , 'Cash' );
      nChild = nChild - 1 ;
   END;
ENDIF;




575,7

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
