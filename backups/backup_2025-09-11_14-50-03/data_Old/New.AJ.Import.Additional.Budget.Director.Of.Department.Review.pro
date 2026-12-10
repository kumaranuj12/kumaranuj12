601,100
602,"New.AJ.Import.Additional.Budget.Director.Of.Department.Review"
562,"ODBC"
586,"DOF1"
585,"DOF1"
564,"xxag_bdg"
565,"vdb[6r<zjBnrEpKilSHqhJi[4@\]MRCuWjyB5bZqHv5Xyzhr8d\FiIWjvrn1yai4gTij1Qny>e\x\\;19DVZQi_gSwaG:Ps1QOn^9eALtYwp\siG4`RBKi]:fXxUKadVJ;u[BmJDa]\EEruP?3z@Em2T3\kjq0:I7ZbB4_poEEr9hbvvndCJxC:[W1s;XZ_yXZSW>Rg\"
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
SELECT DOCUMENT_NUMBER as vDOCUMENT_NUMBER, NOTIF_RESPOND as vSTATUS, STATUS as TStatus FROM XXAG.XXAG_APPR_MGMT_STG_T WHERE DOCUMENT_TYPE = 'ADDITIONAL BUDGET' and  IBM_APPROVAL_SEQ = '5';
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
pTransfer,"2022 - 1001 - 7 ADD"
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
574,37

#****Begin: Generated Statements***
#****End: Generated Statements****

vYear = subst(VDOCUMENT_NUMBER,1,4);

vDep = subst(VDOCUMENT_NUMBER,6,4);

vTransferNo =  subst(VDOCUMENT_NUMBER,11,2);

vTransfer = vYear|' - '|vDep|' - '|vTransferNo|' '|'ADD';

IF (vTransfer @= pTransfer & VSTATUS @= 'APPROVE');



   CellPutS( 'موافقة' , 'Budget Transfers' , pTransfer , 'Director of Department' );
   CellPutS( 'Yes' , 'Budget Transfers' , pTransfer , 'Director of Department Review Import Status' );
    AttrPutS( 'Government Budget Department' , 'Transfer' , pTransfer , 'Status' );


ENDIF;



IF (vTransfer @= pTransfer & VSTATUS @= 'REJECT');

 CellPutS (  'إدخال بيانات' , 'Budget Transfers' , pTransfer , 'Creator Status' );
 CellPutS ( '' , 'Budget Transfers' , pTransfer , 'Review status' );
 CellPutS ( '' , 'Budget Transfers' , pTransfer , 'Administration Approval' );
 CellPutS ( '' , 'Budget Transfers' , pTransfer , 'Digital approve' );
 CellPutS ( 'رفض' , 'Budget Transfers' , pTransfer , 'Director of Department' );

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
