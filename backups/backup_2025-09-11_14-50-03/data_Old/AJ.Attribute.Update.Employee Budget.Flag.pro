601,100
602,"AJ.Attribute.Update.Employee Budget.Flag"
562,"SUBSET"
586,"Employee - Budget"
585,"Employee - Budget"
564,
565,"f=V55IawtsWlyl9VrSZ]OSnmMsvD8M^^04h?uuGxI]eh7bpXCm_P=mOzi_1Pl_1cM=un[HRa^sfr7IWC_iiMKTCBKRAM=DocakwQkK>;dZbn\5dea[xAk5^dKUW:rNP>NPE;Q@1gsyy1h6]c9g48WGTIUA5A5uv>b\Ry^AoHTsz63=lrSeTMMuFrMqPy0]:D\5vFZ9Xe"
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
VEmployee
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


vDimName = 'Employee - Budget';
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,18

#****Begin: Generated Statements***
#****End: Generated Statements****



IF ( SUBST(VEmployee, 1, 2) @= 'ML' % SUBST(VEmployee, 3, 2) @= 'ML'  );

  AttrPutS('N', vDimName, VEmployee, 'Employee Flag');

ELSE;

  AttrPutS('Y', vDimName, VEmployee, 'Employee Flag');

ENDIF;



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
