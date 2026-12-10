601,100
602,"AJ.Cube.Data.Transfer.Payroll.Budget.Delegation"
562,"VIEW"
586,"Payroll Budget"
585,"Payroll Budget"
564,
565,"c<bapWd<i>v\G1mIekbF0`Ee0EIl>CaMBp;MEpgKfguy:uLg4PbVtKi4l7c::N^9jyS;24yjCiYg]ZT[iR4P7M9hl?HEHPU]UKm6rF_3c7dyWcFxwIo^cC`;oXKLx87=`UO]xZhKPoGecfg`<3?ySra<NJVNOw;b:`^CYXPtgui0hgdBVlWK`Q_[yUK4r2?oTWJquE5h"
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
570,Representation Cost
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
577,9
vVersion
vYear
vProgram
vEmp
vMeasure
Value
NVALUE
SVALUE
VALUE_IS_STRING
578,9
2
2
2
2
2
2
1
2
1
579,9
1
2
3
4
5
6
0
0
0
580,9
0
0
0
0
0
0
0
0
0
581,9
0
0
0
0
0
0
0
0
0
582,6
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,14

#****Begin: Generated Statements***
#****End: Generated Statements****



vSrcCube = 'Payroll Budget';

vTrgCube = 'Other Payroll Delegation Cost';


ViewZeroOut(vTrgCube,'View Zero Out Delegation Cost');


573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,18

#****Begin: Generated Statements***
#****End: Generated Statements****


vMainProgram = CellGetS(vTrgCube,vVersion, pYear, vProgram, vEmp, 'Main Operation' );

vDelegatedProgram = CellGetS(vTrgCube,vVersion, pYear, vProgram, vEmp, 'Program Delegation');

IF( vDelegatedProgram @<> '');

vData = CellGetN(vSrcCube, vVersion,pYear, vMainProgram , vEmp, 'Representation Annual Cost' );

CellPutN(vData, vTrgCube, vVersion, pYear,vDelegatedProgram , vEmp, 'Representation Annual Cost' );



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
