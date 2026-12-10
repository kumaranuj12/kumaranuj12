601,100
602,"z.Data Transfer Payroll Plan to Payroll Budget Performance Assessment"
562,"VIEW"
586,"Payroll Plan"
585,"Payroll Plan"
564,
565,"wpIMD1mhr[3bxTQq;e<cRoIab8Z^Sp;JtuNKCFurI^XMOYshCPaukQUXxeDLShcz]0Y;nwqSNN1[pymSRRSpGAzX`6QdOly`Z6?Upl4E<uU3M6uR[rR;nX\dgmzV>1UL5QfC8C\KE]Jrr9djU?Cm=4d`ue4]yKu4hk@ZvGY0tLJSeZtWR8BsXc^kA4rrB0d2mme9`nxl"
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
570,Payroll Plan Government Cont to Pension
571,
569,0
592,0
599,1000
560,0
561,0
590,0
637,0
577,8
vPlan
vProgram
vEmployee
vMeasure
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
572,9

#****Begin: Generated Statements***
#****End: Generated Statements****



vCubeNameSrc = 'Payroll Plan';

vCubeNameTrg = 'Payroll Budget';
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,23

#****Begin: Generated Statements***
#****End: Generated Statements****

#vProg = Subst(vProgram, 1,4);

#If( vProg@= '0801' % vProg@= '0901' % vProg@= '1501' );


#vData = CellGetS(vCubeNameSrc, 'Plan 2022', vProgram,  vEmployee, 'Performance Assesment');

#CellPutS(vData , vCubeNameTrg, 'Budget', '2022', vProgram,  vEmployee, 'Performance Assesment');


#ENDIF;





vData = CellGetS(vCubeNameSrc, 'Plan 2022', vProgram,  vEmployee, 'Performance Assesment');

CellPutS(vData , vCubeNameTrg, 'Budget', '2022', vProgram,  vEmployee, 'Performance Assesment');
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
