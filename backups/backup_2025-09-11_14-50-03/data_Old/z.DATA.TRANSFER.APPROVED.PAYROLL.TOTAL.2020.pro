601,100
602,"z.DATA.TRANSFER.APPROVED.PAYROLL.TOTAL.2020"
562,"VIEW"
586,"Payroll Budget Total"
585,"Payroll Budget Total"
564,
565,"ykMmy?NL<d>JU;tEy^?nb[iL<aJlo9wF5aXu[^yLN=pW5<kHIVw^wMD@V_jPd9[U<6ehv[F[E2KY<\[jp`GU@NJC^m=0H0:pp?:gQWRDnbNhAP=7iXWc\m4BGwd6^r=W:v6A90b4U_d^`nQ]I@TQBcsPetZftvA`iPzaS@pA@RPuRf74oF@`Ad[9Zn[cuy0Ecx3r?t>p"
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
570,Approved2020
571,
569,0
592,0
599,1000
560,0
561,0
590,0
637,0
577,8
V1
V2
V3
V4
Value
NVALUE
SVALUE
VALUE_IS_STRING
578,8
2
2
2
2
2
1
2
1
579,8
1
2
3
4
5
0
0
0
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
582,5
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,10

#****Begin: Generated Statements***
#****End: Generated Statements****

CubeName ='Approved Payroll Budget Total 2020';

MeasureDim =  'mPayroll Total';


ViewExtractSkipCalcsSet ('Payroll Budget Total', 'Approved2020',0);
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,14

#****Begin: Generated Statements***
#****End: Generated Statements****

IF(DTYPE(MeasureDim,V4) @= 'N');

CELLPUTN(StringToNumber(Value),CubeName,V1,V2,V3,V4);

ELSE;


CELLPUTS(Value,CubeName,V1,V2,V3,V4);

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
