601,100
602,"Lauren_Data_Upload_Financial_Performance_Ecumbarance"
562,"ODBC"
586,"BDG_101"
585,"BDG_101"
564,"bdg_101"
565,"umx`fersoO9k9S5AB]IJfhe6t85u;j4^D4nL^sgtuV820iD]ctq<NlUy\F:OBA2AWT_`7FL<2aRcYZ6OKVrg5[FORqFQ08ySFQ4IAB?=41Vi]C[Oxx=9FV_kHO?9r:Q8CEVN6LGd[yq0^a:O3f\]PK4L1D9mBA9N7Mup`y\d3skx70][yX2Qm5dg9Kuwy81`RehZPn2["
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
VDEPARTMENT_NO
VPROGRAM_NO
vAccount
VPERIOD_YEAR
VPERIOD_NUM
VPO_ENCUMBRANCE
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
572,42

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


ViewZeroOut('Financial Performance','View Zero Out Ecumbrance');



573,5

#****Begin: Generated Statements***
#****End: Generated Statements****


574,142

#****Begin: Generated Statements***
#****End: Generated Statements****

Program= vDepartment_No | ' - ' | vProgram_No;
#IF ( DIMIX ( DimName, Program ) <> 0 );
   

IF  (VPERIOD_NUM @= '1'   &  DIMIX (DimName, Program ) <> 0 & DIMIX (AccountDim, vAccount ) <> 0 & ELLEV(AccountDim, vAccount ) = 0) ;

ASCIIOUTPUT('D:\TM1 Servers\AJDOF_Budget\Outputfiles\EncumbranceFalse.csv',vAccount);

 CELLPUTN(VPO_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Jan','PO_ENCUMBRANCE');
 CELLPUTN(VREQUISITION_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Jan','REQUISITION_ENCUMBRANCE');
 CELLPUTN(VINVOICE_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Jan','invoice');

ENDIF;


IF  (VPERIOD_NUM @= '2'   &  DIMIX (DimName, Program ) <> 0 & DIMIX (AccountDim, vAccount ) <> 0 & ELLEV(AccountDim, vAccount ) = 0) ;

ASCIIOUTPUT('D:\TM1 Servers\AJDOF_Budget\Outputfiles\EncumbranceFalse.csv',vAccount);

 CELLPUTN(VPO_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Feb','PO_ENCUMBRANCE');
 CELLPUTN(VREQUISITION_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Feb','REQUISITION_ENCUMBRANCE');
 CELLPUTN(VINVOICE_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Feb','invoice');

ENDIF;


IF  (VPERIOD_NUM @= '3'   &  DIMIX (DimName, Program ) <> 0 & DIMIX (AccountDim, vAccount ) <> 0 & ELLEV(AccountDim, vAccount ) = 0) ;

ASCIIOUTPUT('D:\TM1 Servers\AJDOF_Budget\Outputfiles\EncumbranceFalse.csv',vAccount);

 CELLPUTN(VPO_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Mar','PO_ENCUMBRANCE');
 CELLPUTN(VREQUISITION_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Mar','REQUISITION_ENCUMBRANCE');
 CELLPUTN(VINVOICE_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Mar','invoice');

ENDIF;


IF  (VPERIOD_NUM @= '4'   &  DIMIX (DimName, Program ) <> 0 & DIMIX (AccountDim, vAccount ) <> 0 & ELLEV(AccountDim, vAccount ) = 0) ;

ASCIIOUTPUT('D:\TM1 Servers\AJDOF_Budget\Outputfiles\EncumbranceFalse.csv',vAccount);

 CELLPUTN(VPO_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Apr','PO_ENCUMBRANCE');
 CELLPUTN(VREQUISITION_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Apr','REQUISITION_ENCUMBRANCE');
 CELLPUTN(VINVOICE_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Apr','invoice');

ENDIF;



IF  (VPERIOD_NUM @= '5'   &  DIMIX (DimName, Program ) <> 0 & DIMIX (AccountDim, vAccount ) <> 0 & ELLEV(AccountDim, vAccount ) = 0) ;

ASCIIOUTPUT('D:\TM1 Servers\AJDOF_Budget\Outputfiles\EncumbranceFalse.csv',vAccount);

 CELLPUTN(VPO_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'May','PO_ENCUMBRANCE');
 CELLPUTN(VREQUISITION_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'May','REQUISITION_ENCUMBRANCE');
 CELLPUTN(VINVOICE_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'May','invoice');

ENDIF;


IF  (VPERIOD_NUM @= '6'   &  DIMIX (DimName, Program ) <> 0 & DIMIX (AccountDim, vAccount ) <> 0 & ELLEV(AccountDim, vAccount ) = 0) ;

ASCIIOUTPUT('D:\TM1 Servers\AJDOF_Budget\Outputfiles\EncumbranceFalse.csv',vAccount);

 CELLPUTN(VPO_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Jun','PO_ENCUMBRANCE');
 CELLPUTN(VREQUISITION_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Jun','REQUISITION_ENCUMBRANCE');
 CELLPUTN(VINVOICE_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Jun','invoice');

ENDIF;


IF  (VPERIOD_NUM @= '7'   &  DIMIX (DimName, Program ) <> 0 & DIMIX (AccountDim, vAccount ) <> 0 & ELLEV(AccountDim, vAccount ) = 0) ;

ASCIIOUTPUT('D:\TM1 Servers\AJDOF_Budget\Outputfiles\EncumbranceFalse.csv',vAccount);

 CELLPUTN(VPO_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Jul','PO_ENCUMBRANCE');
 CELLPUTN(VREQUISITION_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Jul','REQUISITION_ENCUMBRANCE');
 CELLPUTN(VINVOICE_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Jul','invoice');

ENDIF;


IF  (VPERIOD_NUM @= '8'   &  DIMIX (DimName, Program ) <> 0 & DIMIX (AccountDim, vAccount ) <> 0 & ELLEV(AccountDim, vAccount ) = 0) ;

ASCIIOUTPUT('D:\TM1 Servers\AJDOF_Budget\Outputfiles\EncumbranceFalse.csv',vAccount);

 CELLPUTN(VPO_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Aug','PO_ENCUMBRANCE');
 CELLPUTN(VREQUISITION_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Aug','REQUISITION_ENCUMBRANCE');
 CELLPUTN(VINVOICE_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Aug','invoice');

ENDIF;


IF  (VPERIOD_NUM @= '9'   &  DIMIX (DimName, Program ) <> 0 & DIMIX (AccountDim, vAccount ) <> 0 & ELLEV(AccountDim, vAccount ) = 0) ;

ASCIIOUTPUT('D:\TM1 Servers\AJDOF_Budget\Outputfiles\EncumbranceFalse.csv',vAccount);

 CELLPUTN(VPO_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Sep','PO_ENCUMBRANCE');
 CELLPUTN(VREQUISITION_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Sep','REQUISITION_ENCUMBRANCE');
 CELLPUTN(VINVOICE_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Sep','invoice');

ENDIF;

IF  (VPERIOD_NUM @= '10'   &  DIMIX (DimName, Program ) <> 0 & DIMIX (AccountDim, vAccount ) <> 0 & ELLEV(AccountDim, vAccount ) = 0) ;

ASCIIOUTPUT('D:\TM1 Servers\AJDOF_Budget\Outputfiles\EncumbranceFalse.csv',vAccount);

 CELLPUTN(VPO_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Oct','PO_ENCUMBRANCE');
 CELLPUTN(VREQUISITION_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Oct','REQUISITION_ENCUMBRANCE');
 CELLPUTN(VINVOICE_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Oct','invoice');

ENDIF;

IF  (VPERIOD_NUM @= '11'   &  DIMIX (DimName, Program ) <> 0 & DIMIX (AccountDim, vAccount ) <> 0 & ELLEV(AccountDim, vAccount ) = 0) ;

ASCIIOUTPUT('D:\TM1 Servers\AJDOF_Budget\Outputfiles\EncumbranceFalse.csv',vAccount);

 CELLPUTN(VPO_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Nov','PO_ENCUMBRANCE');
 CELLPUTN(VREQUISITION_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Nov','REQUISITION_ENCUMBRANCE');
 CELLPUTN(VINVOICE_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Nov','invoice');

ENDIF;


IF  (VPERIOD_NUM @= '12'   &  DIMIX (DimName, Program ) <> 0 & DIMIX (AccountDim, vAccount ) <> 0 & ELLEV(AccountDim, vAccount ) = 0) ;

ASCIIOUTPUT('D:\TM1 Servers\AJDOF_Budget\Outputfiles\EncumbranceFalse.csv',vAccount);

 CELLPUTN(VPO_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Dec','PO_ENCUMBRANCE');
 CELLPUTN(VREQUISITION_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Dec','REQUISITION_ENCUMBRANCE');
 CELLPUTN(VINVOICE_ENCUMBRANCE, CubeName,Program, pYear,vAccount ,'Dec','invoice');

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
