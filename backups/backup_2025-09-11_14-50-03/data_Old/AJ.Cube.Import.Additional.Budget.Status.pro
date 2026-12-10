601,100
602,"AJ.Cube.Import.Additional.Budget.Status"
562,"ODBC"
586,"DOF1"
585,"DOF1"
564,"xxag_bdg"
565,"lHQb>`wUX`sQi`KEqhmpCn?zE;musQcTCMPkIQJZMDAOdzHsOYxMt9Xl8Vq\RukD6d1aqE\`84^7VIG^XTA`y8HvyMm7sywYsnd6ukO;S6YpAFjwcRAuctmeYlFSV>h3RIU:sg11je`q<^rwfuIBiF?0ozaj3xRrvQAownYxl`1LhBPkLdo<SCR>Py7^WRpXaRJTwzl"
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
SELECT DOCUMENT_NUMBER as vDOCUMENT_NUMBER, NOTIF_Respond as vSTATUS FROM XXAG.XXAG_APPR_MGMT_STG_T WHERE DOCUMENT_TYPE = 'ADDITIONAL BUDGET'
567,","
588,"."
589,","
568,""""
570,
571,
569,0
592,0
599,1000
560,0
561,0
590,0
637,0
577,2
VDOCUMENT_NUMBER
VSTATUS
578,2
2
2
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
574,14

#****Begin: Generated Statements***
#****End: Generated Statements****

vYear = subst(VDOCUMENT_NUMBER,1,4);

vDep = subst(VDOCUMENT_NUMBER,6,4);

vTransferNo =  subst(VDOCUMENT_NUMBER,11,2);

vTransfer = vYear|' - '|vDep|' - '|vTransferNo|' '|'Add';


CELLPUTS(VSTATUS, vCubeName , vTransfer, 'Approval status' );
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
