601,100
602,"VIEW_COUNT_TRANSFER"
562,"VIEW"
586,"}ElementAttributes_Transfer"
585,"}ElementAttributes_Transfer"
564,
565,"o0_3u3XgkNmsj8WaLRC\wrZXVE_IBm>Q2[6ORt?2T]uy039R4Q8o1305o>R1kIi:SSAoLUx?0sk<hvW485PP:o[3>vIhFse0P]96tARo>iNbz3?IasUQC\?B7?=MNOzI@W1p[qVeVZD@X<x@QWZJpj9aWSlu?3KmXSCWD\0:Wn5MKDCZWprm:\LSmvRyZ16]3Wtv3tRD"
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
566,0
567,","
588,"."
589,","
568,""""
570,2021-Transfer-Closed
571,
569,0
592,0
599,1000
560,0
561,0
590,0
637,0
577,6
V1
V2
V3
NVALUE
SVALUE
VALUE_IS_STRING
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
0
0
0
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
582,3
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,15

#****Begin: Generated Statements***
#****End: Generated Statements****


 dimRef = 'Transfer';
vDimDept='Department';

#ViewZeroOut('Transfers Summary', '2020-Transfer-Closed');

ViewZeroOut('Transfers Summary', '2021-Transfer-Closed');




573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,26

#****Begin: Generated Statements***
#****End: Generated Statements****


sCurrentYear = CellGetS('cGeneral Settings', 'Current Year', 'Value') ;


vClosedTRF=CellGetS('}ElementAttributes_Transfer', V1 , 'Status' );
vDepartment=CellGetS('}ElementAttributes_Transfer', V1, 'Department' );
vType=CellGetS('}ElementAttributes_Transfer', V1 , 'Type' );



IF(vClosedTRF @= 'Closed' & vType @= 'Transfer') ;

CellIncrementN ( 1 , 'Transfers Summary' , sCurrentYear ,vDepartment ,'Transfer Closed' , 'Count' );

#ElseIF (vClosedTRF @= 'Closed' & vType @= 'Additional Budget');

 #CellIncrementN ( 1 , 'Transfers Summary' ,'2020', vDepartment ,' الميزانية الإضافية مغلقة' , 'Count' );

Asciioutput('D:\TM1 Servers\AJDOF_Budget\Transfer.csv',sCurrentYear,vClosedTRF,vDepartment,vType);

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
