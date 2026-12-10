601,100
602,"AJ.Dim.Update.Employee Budget.Split"
562,"SUBSET"
586,"Employee - Budget"
585,"Employee - Budget"
564,
565,"k@7s@qL4v6^aa\Y95s`aTRhhT2650Fh`BYbpgE`x7_;LpW1G=n121dwHY2luHLxu0PuRg?K]XXyZ6EO7^aYqiYk4b:ZD9@l^vF7wPa]>eQ[0eBHOyt`V_]rYjATMWeoLSI5tmPnEGP;Mrnlk:k1OQH3zz=yOm3GTU>w@EOxAd_IQ@Mnf2CJDRXo0Yr?wpSR<6f5Y_?aW"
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
570,
571,Leaf Level Employees
569,0
592,0
599,1000
560,0
561,0
590,0
637,0
577,1
vEmployees
578,1
2
579,1
1
580,1
0
581,1
0
582,1
VarType=32ColType=827
603,0
572,6

#****Begin: Generated Statements***
#****End: Generated Statements****


vEmpDim = 'Employee Budget Split';
573,25

#****Begin: Generated Statements***
#****End: Generated Statements****


DimensionElementInsert(vEmpDim, '', vEmployees, 'N');

IF ( SUBST(vEmployees, 1, 2) @= 'ML' % SUBST(vEmployees, 3, 2) @= 'ML' );

 DimensionElementComponentAdd(vEmpDim, 'Total ML Employees',vEmployees, 1);

ELSE;

 DimensionElementComponentAdd(vEmpDim, 'Total Employees',vEmployees, 1); 

ENDIF;


IF ( SUBST(vEmployees, 1, 2) @= 'AM' % SUBST(vEmployees, 3, 2) @= 'AM' );

 DimensionElementComponentAdd(vEmpDim, 'Total AM Employees',vEmployees, 1);

ENDIF;


574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,3

#****Begin: Generated Statements***
#****End: Generated Statements****
576,CubeAction=1511DataAction=1503CubeLogChanges=0
930,0
638,1
804,0
1217,1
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
