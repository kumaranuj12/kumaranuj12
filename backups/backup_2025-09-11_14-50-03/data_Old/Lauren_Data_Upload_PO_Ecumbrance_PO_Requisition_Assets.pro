601,100
602,"Lauren_Data_Upload_PO_Ecumbrance_PO_Requisition_Assets"
562,"ODBC"
586,"BDG_101"
585,"BDG_101"
564,"bdg_101"
565,"k\XzNpyjra<h9<E79w;LOJ[3<gp:?:PZuP85VCOzxP3GabdUNo5bYogPxMDsI>7aA<;b74w]:2au1cTp6OdTud43dLCF09MbdCLPJlxMt2v2@oYo>S_PJk8AqQ9:SVdhuGF?tP]TnN8uSW_IxRGX?g]MR0pkf[ueHV\a?82f3o112`k2VnK_fud2?[KP4>qnBdqJzidb"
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
566,6
SELECT DEPARTMENT_NO as VDEPARTMENT_NO, PROGRAM_NO as VPROGRAM_NO, l4_value as vl4_value,
       period_year as Vperiod_year, period_num as Vperiod_num,SUM(PO_ENCUMBRANCE) AS vPO_ENCUMBRANCE,SUM(REQUISITION_ENCUMBRANCE)  as vREQUISITION_ENCUMBRANCE,SUM(INVOICE_ENCUMBRANCE) AS vINVOICE_ENCUMBRANCE
       from XXAG_BUD_INTG_ACTUL_ACCT_BAL_V
WHERE PERIOD_YEAR = '?PYear?'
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
pYear,"2021"
637,1
pYear,""
577,8
vDEPARTMENT_NO
vPROGRAM_NO
vACCOUNT
vPERIOD_YEAR
vPERIOD_NUM
vPO_ENCUMBRANCE
VREQUISITION_ENCUMBRANCE
VINVOICE_ENCUMBRANCE
578,8
2
2
2
2
2
1
1
1
579,8
1
2
3
4
5
6
7
8
580,8
0
0
0
0
0
0
0
0
581,8
0
0
0
0
0
0
0
0
582,8
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=33ColType=827
VarType=33ColType=827
VarType=33ColType=827
603,0
572,39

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
CubeName = 'Financial Performance' ;
DimName = 'Program';
PeriodDim = 'Period YTM';
AccountDim = 'Account Detaile';
CubeSetLogChanges(CubeName, 0);
#=========================
# Unlimit the maximum number of errors.
MinorErrorLogMax = -1;

ViewZeroOut('Financial Performance','View Zero Out Ecumbrance Assets');

573,5

#****Begin: Generated Statements***
#****End: Generated Statements****


574,146

#****Begin: Generated Statements***
#****End: Generated Statements****

Program= vDepartment_No | ' - ' | vProgram_No;
#IF ( DIMIX ( DimName, Program ) <> 0 );

IF ( DIMIX ( 'Program' , Program ) <> 0 );
   nChild = ELCOMPN ( 'Asset Type' , vAccount );
   nPO_ECUM = vPO_ENCUMBRANCE \ nChild ;
   nREQ = VREQUISITION_ENCUMBRANCE \ nChild ;
   nINV =  VINVOICE_ENCUMBRANCE\ nChild ;
   WHILE ( nChild > 0 );
      sChild = ELCOMP ( 'Asset Type' , vAccount , nChild );

 #CELLINCREMENTN(nPO_ECUM, CubeName,Program, pYear,sChild ,vPERIOD_NUM,'PO_ENCUMBRANCE');
 #CELLINCREMENTN(nREQ, CubeName,Program, pYear,sChild ,vPERIOD_NUM,'REQUISITION_ENCUMBRANCE');

#ASCIIOUTPUT('D:\TM1 Servers\AJDOF_Budget\Outputfiles\'|sChild|Program|'out.TXT',NumberToString(nChild),sChild,NumberToString(vPO_ECUMBRANCE),NumberToString(nPO_ECUM),NumberToString( VREQUISITION_ENCUMBRANCE),NumberToString( nREQ));

 IF  (VPERIOD_NUM @= '1'  ) ;

 CELLINCREMENTN(nPO_ECUM, CubeName,Program, pYear,sChild ,'Jan','PO_ENCUMBRANCE');
 CELLINCREMENTN(nREQ, CubeName,Program, pYear,sChild ,'Jan','REQUISITION_ENCUMBRANCE');
 CELLINCREMENTN(nINV, CubeName,Program, pYear,sChild ,'Jan','invoice');

ASCIIOUTPUT('D:\TM1 Servers\AJDOF_Budget\Outputfiles\'|sChild|Program|'.TXT',NumberToString(nChild),sChild,NumberToString(vPO_ENCUMBRANCE),NumberToString(nPO_ECUM),NumberToString( VREQUISITION_ENCUMBRANCE),NumberToString( nREQ),NumberToString( VINVOICE_ENCUMBRANCE ),NumberToString(nINV));

ENDIF;


IF  (VPERIOD_NUM @= '2'   ) ;

 CELLINCREMENTN(nPO_ECUM, CubeName,Program, pYear,sChild ,'Feb','PO_ENCUMBRANCE');
 CELLINCREMENTN(nREQ, CubeName,Program, pYear,sChild ,'Feb','REQUISITION_ENCUMBRANCE');
 CELLINCREMENTN(nINV, CubeName,Program, pYear,sChild ,'Feb','invoice');

ENDIF;


IF  (VPERIOD_NUM @= '3'   ) ;

 CELLINCREMENTN(nPO_ECUM, CubeName,Program, pYear,sChild ,'Mar','PO_ENCUMBRANCE');
 CELLINCREMENTN(nREQ, CubeName,Program, pYear,sChild ,'Mar','REQUISITION_ENCUMBRANCE');
 CELLINCREMENTN(nINV, CubeName,Program, pYear,sChild ,'Mar','invoice');

ENDIF;


IF  (VPERIOD_NUM @= '4'   ) ;

 CELLINCREMENTN(nPO_ECUM, CubeName,Program, pYear,sChild ,'Apr','PO_ENCUMBRANCE');
 CELLINCREMENTN(nREQ, CubeName,Program, pYear,sChild ,'Apr','REQUISITION_ENCUMBRANCE');
 CELLINCREMENTN(nINV, CubeName,Program, pYear,sChild ,'Apr','invoice');

ENDIF;



IF  (VPERIOD_NUM @= '5'   ) ;

 CELLINCREMENTN(nPO_ECUM, CubeName,Program, pYear,sChild ,'May','PO_ENCUMBRANCE');
 CELLINCREMENTN(nREQ, CubeName,Program, pYear,sChild ,'May','REQUISITION_ENCUMBRANCE');
 CELLINCREMENTN(nINV, CubeName,Program, pYear,sChild ,'May','invoice');

ENDIF;


IF  (VPERIOD_NUM @= '6'  ) ;

 CELLINCREMENTN(nPO_ECUM, CubeName,Program, pYear,sChild ,'Jun','PO_ENCUMBRANCE');
 CELLINCREMENTN(nREQ, CubeName,Program, pYear,sChild ,'Jun','REQUISITION_ENCUMBRANCE');
 CELLINCREMENTN(nINV, CubeName,Program, pYear,sChild ,'Jun','invoice');

ENDIF;


IF  (VPERIOD_NUM @= '7'  ) ;

CELLINCREMENTN(nPO_ECUM, CubeName,Program, pYear,sChild ,'Jul','PO_ENCUMBRANCE');
CELLINCREMENTN(nREQ, CubeName,Program, pYear,sChild ,'Jul','REQUISITION_ENCUMBRANCE');
CELLINCREMENTN(nINV, CubeName,Program, pYear,sChild ,'Jul','invoice');

ENDIF;


IF  (VPERIOD_NUM @= '8'  ) ;

 CELLINCREMENTN(nPO_ECUM, CubeName,Program, pYear,sChild ,'Aug','PO_ENCUMBRANCE');
 CELLINCREMENTN(nREQ, CubeName,Program, pYear,sChild ,'Aug','REQUISITION_ENCUMBRANCE');
 CELLINCREMENTN(nINV, CubeName,Program, pYear,sChild ,'Aug','invoice');

ENDIF;


IF  (VPERIOD_NUM @= '9'   ) ;

 CELLINCREMENTN(nPO_ECUM, CubeName,Program, pYear,sChild ,'Sep','PO_ENCUMBRANCE');
 CELLINCREMENTN(nREQ, CubeName,Program, pYear,sChild ,'Sep','REQUISITION_ENCUMBRANCE');
 CELLINCREMENTN(nINV, CubeName,Program, pYear,sChild ,'Sep','invoice');

ENDIF;

IF  (VPERIOD_NUM @= '10'  ) ;

 CELLINCREMENTN(nPO_ECUM, CubeName,Program, pYear,sChild ,'Oct','PO_ENCUMBRANCE');
 CELLINCREMENTN(nREQ, CubeName,Program, pYear,sChild ,'Oct','REQUISITION_ENCUMBRANCE');
 CELLINCREMENTN(nINV, CubeName,Program, pYear,sChild ,'Oct','invoice');

ENDIF;

IF  (VPERIOD_NUM @= '11'   ) ;

 CELLINCREMENTN(nPO_ECUM, CubeName,Program, pYear,sChild ,'Nov','PO_ENCUMBRANCE');
CELLINCREMENTN(nREQ, CubeName,Program, pYear,sChild ,'Nov','REQUISITION_ENCUMBRANCE');
CELLINCREMENTN(nINV, CubeName,Program, pYear,sChild ,'Nov','invoice');

ENDIF;


IF  (VPERIOD_NUM @= '12'   ) ;

 CELLINCREMENTN(nPO_ECUM, CubeName,Program, pYear,sChild ,'Dec','PO_ENCUMBRANCE');
 CELLINCREMENTN(nREQ, CubeName,Program, pYear,sChild ,'Dec','REQUISITION_ENCUMBRANCE');
 CELLINCREMENTN(nINV, CubeName,Program, pYear,sChild ,'Dec','invoice');

ENDIF;


      nChild = nChild - 1 ;
   END;

ENDIF;



  









575,7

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
