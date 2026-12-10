601,100
602,"CopyVersion - OpexDetail All_Wrapper"
562,"NULL"
586,
585,
564,
565,"jrSZD6;XYpaod]cgPQ5g7h=SKgm?\y=R5P@T607:8J28huZqKk=oUJjGIww6zl7X58TsCN2a:xh=6;ghC=uhmqDo7mILZvzUbg\T=Nr?5^89Y2Pl]_MqNvcko?LmMn`NdErDzd@`?>>H4=bEumB>ina;Vo9S\27DQX]D\N^8Dzzp_\ZFWh1c13b=jJL1s4fh9K9nS8Fw"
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
589,
568,""""
570,
571,
569,0
592,0
599,1000
560,2
pVersion
pFYear
561,2
2
2
590,2
pVersion,"Budget"
pFYear,"2018"
637,2
pVersion,""
pFYear,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,31

#****Begin: Generated Statements***
#****End: Generated Statements****


#####################################Populate All Vendors & Other #################################################
sProcessName='CopyActuals - OpexDetail All Vendor and Other';
EXECUTEPROCESS(sProcessName,'pSourceVersion',pVersion,'pCompany','All Companies','pSourceYear',pFYear,'pTargetYear',pFYear,'pTargetVersion',pVersion);

#####################################Populate All Subledger & Other #################################################
sProcessName='CopyActuals - OpexDetail All Subledger and Other';
EXECUTEPROCESS(sProcessName,'pSourceVersion',pVersion,'pCompany','All Companies','pSourceYear',pFYear,'pTargetYear',pFYear,'pTargetVersion',pVersion);

#####################################Populate All GL & Other #################################################
sProcessName='CopyActuals - OpexDetail All GL and Other';
EXECUTEPROCESS(sProcessName,'pSourceVersion',pVersion,'pCompany','All Companies','pSourceYear',pFYear,'pTargetYear',pFYear,'pTargetVersion',pVersion);


#####################################Populate Detail Analysis cube#################################################
sProcessName='CopyVersion - OpexDetail to OpexDetailAnalysis Value';
EXECUTEPROCESS(sProcessName,'pSourceVersion',pVersion,'pCompany','All Companies','pSourceYear',pFYear,'pTargetYear',pFYear,'pTargetVersion',pVersion);

#####################################Populate Opex Plan cube#################################################
sProcessName='CopyVersion - OpexDetail to OpexPlan Value';
EXECUTEPROCESS(sProcessName,'pSourceVersion',pVersion,'pCompany','All Companies','pSourceYear',pFYear,'pTargetYear',pFYear,'pTargetVersion',pVersion);

#####################################Populate Opex Analysis cube#################################################
sProcessName='CopyVersion - OpexPlan to OpexAnalysis Value';
EXECUTEPROCESS(sProcessName,'pSourceVersion',pVersion,'pCompany','All Companies','pSourceYear',pFYear,'pTargetYear',pFYear,'pTargetVersion',pVersion);


573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,5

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
