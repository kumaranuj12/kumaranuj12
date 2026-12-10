601,100
602,"zDeleteGroups"
562,"CHARACTERDELIMITED"
586,"E:\TM1Models\PlanOpex47700\DataSources\Imports\PNSWgroupstodelete20191025.txt"
585,"E:\TM1Models\PlanOpex47700\DataSources\Imports\PNSWgroupstodelete20191025.txt"
564,
565,"sxNiFhJbsZb1RMIQIL]aIwQ;ngnvfRi4E=JNCduA`?`uIheq9jqdnWx>oel>mgic^pl0YVA3uUgYr=ti>es\vRk3SitHynq?K8ID63fE^J2iCNVGNQYuLj_nzZqQiw5H_ZRPPRs\[9WzZJMY;6=7Dm>xmDnQY2vfWXSTSh1TJ\MKVN3M5=Peji_Ol>SuR9AFif7o@zl9"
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
571,
569,0
592,0
599,1000
560,0
561,0
590,0
637,0
577,1
vGroup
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
572,5

#****Begin: Generated Statements***
#****End: Generated Statements****


573,10

#****Begin: Generated Statements***
#****End: Generated Statements****

IF (DIMIX('}Groups',vGroup)<>0);
	vGroup = DimensionElementPrincipalName('}Groups',vGroup);
	DeleteGroup(vGroup);
ELSE;
	ASCIIOUTPUT('..\Error_Inexistent_Group.txt',vGroup);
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
