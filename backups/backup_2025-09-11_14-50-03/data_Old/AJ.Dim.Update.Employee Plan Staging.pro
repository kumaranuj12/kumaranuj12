601,100
602,"AJ.Dim.Update.Employee Plan Staging"
562,"SUBSET"
586,"Employee - Plan"
585,"Employee - Plan"
564,
565,"rPmp=1prBM[EttkcJMaSS21N[t?^QwyDq;qV_p<=G^hpS`oEi0T5tAG[Vb^ky@s0I7RV>0ia<S4:^USp_bdRwhxvRzCg9`sz?^XjyA>\3H[]StbD\2Pn<xEZx61>YrPwkiG6svXla]V3TllBIrgdh0d7yQAwyV:k>YPKvHhz>nl<<7KSiKf?nzCe2jwpfAdQFEiG8JYX"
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
571,Leaf Level Emp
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
572,7

#****Begin: Generated Statements***
#****End: Generated Statements****



vEmpDim = 'Employee Plan Staging';
573,17

#****Begin: Generated Statements***
#****End: Generated Statements****



DimensionElementInsert(vEmpDim, '', vEmployees, 'N');

IF ( SUBST(vEmployees, 1, 2) @= 'ML');

 DimensionElementComponentAdd(vEmpDim, 'Total Employees ML',vEmployees, 1);

ELSE;

 DimensionElementComponentAdd(vEmpDim, 'All  Employees',vEmployees, 1); 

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
