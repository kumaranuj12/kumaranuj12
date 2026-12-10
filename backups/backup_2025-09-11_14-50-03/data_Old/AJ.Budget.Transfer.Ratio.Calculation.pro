601,100
602,"AJ.Budget.Transfer.Ratio.Calculation"
562,"VIEW"
586,"Budget Transfers"
585,"Budget Transfers"
564,
565,"x`0kjvY8R4p10fJ:F\[=dDmWaJ\hv<D?Snwn=mhYC>NlVKCI9[PV9C`O7JEKka=o`sufJhl7b>n7:ft\eh8wD6mlU=oq21<=it;?SCEUDusifAH]w=j_0Jevks4Jy\inqrSdbhDflFQbAs^QYIGuwClYFv\<qlNMI;D74_oC;4XXQvfj\a32bR\wgVY8w5duLg0Z9GNz"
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
570,Ratio of Transfer & Additions
571,
569,0
592,0
599,1000
560,1
pYear
561,1
2
590,1
pYear,"2022"
637,1
pYear,""
577,6
vTransfer
vMeasure
Value
NVALUE
SVALUE
VALUE_IS_STRING
578,6
2
2
1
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
VarType=33ColType=827
603,0
572,13

#****Begin: Generated Statements***
#****End: Generated Statements****

vTransferDim = 'Transfer';

vSrcCubeName = 'Budget Transfers';

vTrgCubeName = 'Budget Transfers Ratio Calc';



ViewZeroOut( vTrgCubeName, 'Transfers');
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,56

#****Begin: Generated Statements***
#****End: Generated Statements****


vType = ATTRS(vTransferDim, vTransfer, 'Type' );

vStatus = ATTRS(vTransferDim, vTransfer, 'Status' );

vDepartment = ATTRS(vTransferDim, vTransfer, 'Department' );

vDirection = ATTRS(vTransferDim, vTransfer, 'Direction' );

vYear = Subst(  vTransfer, 1,4 );

IF ( vType @= 'Transfer' & vStatus @= 'Closed' & vDirection @= 'From' & vYear @= pYear );

vTransferValue = CELLGETN( vSrcCubeName, vTransfer, 'Transfer Value' );

CELLINCREMENTN( vTransferValue,  vTrgCubeName , pYear, vDepartment, 'Transfer', 'Total of Transfer');

ENDIF;



IF ( vType @= 'Transfer' & vStatus @= 'New' & vDirection @= 'From' & vYear @= pYear );

vTransferValue = CELLGETN( vSrcCubeName, vTransfer, 'Transfer Value' );

CELLINCREMENTN( vTransferValue,  vTrgCubeName , pYear, vDepartment, 'Transfer', 'Transfer under process');

ENDIF;


IF ( vType @= 'Transfer' & vDirection @= 'From' & vYear @= pYear );

vTransferValue = CELLGETN( vSrcCubeName, vTransfer, 'Total budget' );

CELLINCREMENTN( vTransferValue,  vTrgCubeName , pYear, vDepartment, 'Transfer', 'Total budget');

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
