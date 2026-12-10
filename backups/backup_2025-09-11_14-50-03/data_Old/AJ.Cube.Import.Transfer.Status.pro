601,100
602,"AJ.Cube.Import.Transfer.Status"
562,"ODBC"
586,"DOF1"
585,"DOF1"
564,"xxag_bdg"
565,"jhl8LeyZC9i2=80uiggjC[rIcXYIjCXUZNJZi^][ayG8u{8ttb9OPHLZB\bO;cbTLU<d1Kv8UY[d9NLQ@MJb]^KJ6ui7uAbhP5d8Hau>osNOAvjgodn\\Aj3TcZ4^hTp[HxRu[<Vz7xXA^w`06hCR^9ZJNzh6Pez0qmCNsD_^:w9nBw?6VjC<e<2q4?V2V?sx<UywyG>"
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
SELECT DOCUMENT_NUMBER as vDOCUMENT_NUMBER, NOTIF_Respond as vSTATUS, STATUS as TStatus FROM XXAG.XXAG_APPR_MGMT_STG_T WHERE DOCUMENT_TYPE = 'TRANSFERS'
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
574,16

#****Begin: Generated Statements***
#****End: Generated Statements****

vYear = subst(VDOCUMENT_NUMBER,1,4);

vDep = subst(VDOCUMENT_NUMBER,6,4);

vTransferNo =  subst(VDOCUMENT_NUMBER,11,2);

vTransfer = vYear|' - '|vDep|' - '|vTransferNo|' '|'From';


CELLPUTS(VSTATUS, vCubeName , vTransfer, 'Approval status' );

CELLPUTS(TSTATUS, vCubeName , vTransfer, 'Transfer status' );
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
