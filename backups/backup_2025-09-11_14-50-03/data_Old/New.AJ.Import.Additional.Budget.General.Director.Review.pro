601,100
602,"New.AJ.Import.Additional.Budget.General.Director.Review"
562,"ODBC"
586,"DOF1"
585,"DOF1"
564,"xxag_bdg"
565,"cOSij9qIxHNp71ST3Kpu\bHg;ce@Pf;YTHIb13N9m31>9yX[IxbiJz5VtyVuVJ`d=h8e1HNUMD9gfCWTFg?cy1w_BnaGyMHKG2dhdugjZZLz4Gkw]uDrPfTXIggngcfM7_gg3xhonzwio]u5]Rwe]4dfoSz_v:l?\Pv7\<U;gUj>eBZO<mxyOvSjPdE5e^O}hMUEC5fw"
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
566,1
SELECT DOCUMENT_NUMBER as vDOCUMENT_NUMBER, NOTIF_RESPOND as vSTATUS, STATUS as TStatus FROM XXAG.XXAG_APPR_MGMT_STG_T WHERE DOCUMENT_TYPE = 'ADDITIONAL BUDGET' and  IBM_APPROVAL_SEQ = '8';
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
pTransfer
561,1
2
590,1
pTransfer,"2022 - 1001 - 43 From"
637,1
pTransfer,""
577,3
VDOCUMENT_NUMBER
VSTATUS
TSTATUS
578,3
2
2
2
579,3
1
2
3
580,3
0
0
0
581,3
0
0
0
582,3
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,8

#****Begin: Generated Statements***
#****End: Generated Statements****

vCubeName = 'Budget Transfers';

vTransferDim = 'Transfer';
vmeasuredim = 'mBudget Transfers';
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,150

#****Begin: Generated Statements***
#****End: Generated Statements****



vYear = subst(VDOCUMENT_NUMBER,1,4);

vDep = subst(VDOCUMENT_NUMBER,6,4);

vTransferNo =  subst(VDOCUMENT_NUMBER,11,2);

vTransferFrom = vYear|' - '|vDep|' - '|vTransferNo|' '|'ADD';



cProcess = GetProcessName();
cTimeStamp = TimSt( Now, '\Y\m\d\h\i\s' );
sRandomInt = NumberToString( INT( RAND( ) * 1000 ));
cDebugFile = GetProcessErrorFileDirectory | cProcess | '.' | cTimeStamp | '.' | sRandomInt ;

#===================
# Initialization

sCubeTransfer = 'Budget Transfers';
sSourceCube = 'Budget Transfer Details Accrual';

sTansferDim = 'Transfer';

IF( vTransferFrom @= pTransfer);

sTransferFrom = vTransferFrom;
# DimensionElementPrincipalName( sTansferDim , pTransferFrom );

#DimensionElementPrincipalName( sTansferDim , pTransferTo );
sDepartment = AttrS ( 'Transfer' , vTransferFrom , 'Department');

ENDIF;

  # Set debug file name
  sDebugFile = cDebugFile | 'Prolog.debug';

  # Log start time
  AsciiOutput( sDebugFile, 'Process Started: ' | TimSt( Now, '\d-\m-\Y \h:\i:\s' ) );

ErrorCount = 0;

#===================
# Validate parameters

If ( DimIX ( sTansferDim , sTransferFrom ) = 0 % AttrS ( sTansferDim , sTransferFrom , 'Direction'  ) @<> 'ADD' );
   sMessage = 'Invalid transfer from element: ' | sTransferFrom ;
   AsciiOutput( sDebugFile, sMessage );
   ItemReject( sMessage );
  ErrorCount = ErrorCount + 1;
EndIf;



If ( DimIX ( 'Department' , sDepartment ) = 0 );
   sMessage = 'Invalid department element: ' | sDepartment ;
   AsciiOutput( sDebugFile, sMessage );
   ItemReject( sMessage );
  ErrorCount = ErrorCount + 1;
EndIf;


If ( ErrorCount > 0 );
  ProcessQuit;
EndIf;

IF (vTransferFrom @= pTransfer & VSTATUS @= 'APPROVE');

   CellPutS( 'موافقة' , 'Budget Transfers' , vTransferFrom , 'Approval status' );
   CellPutS( 'Yes' , 'Budget Transfers' , vTransferFrom , 'General Director Import Status' );

ENDIF;


sStatus = CellGetS( 'Budget Transfers', vTransferFrom, 'Approval status');

IF( sStatus @= 'موافقة' & vTransferFrom @= pTransfer);


sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/Finance_Approval' );

ElementSecurityPut ( 'Read' , sTansferDim , sTransferFrom , sGroupName );


#============================================================================
#     Step 2: Update the status to 'Finance'  to sTransferFrom and sTransferTo elements

AttrPutS( 'Closed' , sTansferDim , sTransferFrom , 'Status' );


AttrPutS( '0' , sTansferDim , sTransferFrom , 'Active' );

ENDIF;
#========================EDITED BY RAQUEEN ON 02022020====================================================
#   Step 3: Change the weight to 0

IF( sStatus @= 'موافقة' & vTransferFrom @= pTransfer);

DimensionElementComponentDeleteDirect ( sTansferDim , 'Transfers' , sTransferFrom );


DimensionElementComponentAddDirect ( sTansferDim , 'Transfers' , sTransferFrom , -1 );



IF ( SUBST (pTransfer, 1,4) @= '2019');

DimensionElementComponentAddDirect ( sTansferDim , '2019 Transfer From' , sTransferFrom , 1 );


Elseif( SUBST (pTransfer, 1,4) @= '2020');

DimensionElementComponentAddDirect ( sTansferDim , '2020 Transfer From' , sTransferFrom , 1 );


Elseif( SUBST (pTransfer, 1,4) @= '2021');

DimensionElementComponentAddDirect ( sTansferDim , '2021 Transfer From' , sTransferFrom , 1 );


Elseif( SUBST (pTransfer, 1,4) @= '2022');

DimensionElementComponentAddDirect ( sTansferDim , '2022 Transfer From' , sTransferFrom , 1 );


Endif;

ENDIF;


IF( sStatus @= 'REJECT');

 CellPutS (  'إدخال بيانات' , 'Budget Transfers' , pTransfer , 'Creator Status' );
 CellPutS ( '' , 'Budget Transfers' , pTransfer , 'Review status' );
 CellPutS ( '' , 'Budget Transfers' , pTransfer , 'Administration Approval' );
 CellPutS ( '' , 'Budget Transfers' , pTransfer , 'Digital approve' );
 CellPutS ( '' , 'Budget Transfers' , pTransfer , 'Director of Department' );
 CellPutS ( '' , 'Budget Transfers' , pTransfer , 'Government budget department approval' );
 CellPutS ( '' , 'Budget Transfers' , pTransfer , 'Director of government budgets department' );
 CellPutS ( 'رفض' , 'Budget Transfers' , pTransfer , 'Approval status' );

ENDIF;



575,3

#****Begin: Generated Statements***
#****End: Generated Statements****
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
