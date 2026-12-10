601,100
602,"New.AJ.Import.Transfer.Director.Of.Government.Budget.Department.Review"
562,"ODBC"
586,"DOF1"
585,"DOF1"
564,"xxag_bdg"
565,"i_aKjfIg6iZP\vrz>o>SflZ<5\>;;pHS<8@PVS=U5[d^T{8k4w4wTPZ5so4>irb4oPKhqDF7skbNxBbXlw>FN<2PX[aWDxE7_]\r;8OFLs\nW5lGKB4F4fqLYjr1UvNij6dQ3cndvEjnAbcS5;<IezWHgf2CL8sBNt[iZ2Wb>]zrhBirndeVUB3:\1S2cPOs8;KGjgZX"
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
SELECT DOCUMENT_NUMBER as vDOCUMENT_NUMBER, NOTIF_RESPOND as vSTATUS, STATUS as TStatus FROM XXAG.XXAG_APPR_MGMT_STG_T WHERE DOCUMENT_TYPE = 'TRANSFERS' and  IBM_APPROVAL_SEQ = '5';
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
574,39

#****Begin: Generated Statements***
#****End: Generated Statements****

vYear = subst(VDOCUMENT_NUMBER,1,4);

vDep = subst(VDOCUMENT_NUMBER,6,4);

vTransferNo =  subst(VDOCUMENT_NUMBER,11,2);

vTransfer = vYear|' - '|vDep|' - '|vTransferNo|' '|'From';

IF (vTransfer @= pTransfer & VSTATUS @= 'APPROVE');

vTransferTo = Subst(pTransfer, 1, 16);
pTransferTo = vTransferTo|' To';

   CellPutS( 'موافقة' , 'Budget Transfers' , pTransfer , 'Director of government budgets department' );
   CellPutS( 'Yes' , 'Budget Transfers' , pTransfer , 'Director of government budgets department Import Status' );
    AttrPutS( 'General Director' , 'Transfer' , pTransfer , 'Status' );
   AttrPutS( 'General Director' , 'Transfer' , pTransferTo , 'Status' );

ENDIF;



IF (vTransfer @= pTransfer & VSTATUS @= 'REJECT');

 CellPutS (  'إدخال بيانات' , 'Budget Transfers' , pTransfer , 'Creator Status' );
 CellPutS ( '' , 'Budget Transfers' , pTransfer , 'Review status' );
 CellPutS ( '' , 'Budget Transfers' , pTransfer , 'Administration Approval' );
 CellPutS ( '' , 'Budget Transfers' , pTransfer , 'Digital approve' );
 CellPutS ( '' , 'Budget Transfers' , pTransfer , 'Director of Department' );
 CellPutS ( 'رفض' , 'Budget Transfers' , pTransfer , 'Government budget department approval' );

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
