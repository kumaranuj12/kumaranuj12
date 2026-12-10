601,100
602,"RunChoreSecurityOutput"
562,"NULL"
586,
585,
564,
565,"bYaz3eyyzVKNZUatVO9CD6Oy:vmn7\[M_7yC252VFb5bJ[aapdEFX9mnnt>7bo<s;lu9FTH=U@oFpABpGJPIDwVy><;mi23us_^FJ<ZlfEK>X<u0Y<JG[2L?H]7ZZvs=?CE7K[COOTmrd@9p\R\CqmNwBw5Lny<_NW=ohrghA=4LYC5meMWaCJ<pqw1k;iCscGB6KdO\"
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
560,1
pTester
561,1
1
590,1
pTester,0
637,1
pTester,"0 to run automatically in TST or PRD, 1 to run manually in DEV"
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,21

#****Begin: Generated Statements***
#****End: Generated Statements****

### This is a WRAPPER process for chore ChoreSecurityOutput
### The purpose of this process is to stop the ChoreSecurityOutput from running if the TAT Environment is not TST or PRD.
### There exists the possibility of running it manually if the TAT Environrment is not TST or PRD, by assigning 1 to the 'pTester' parameter.

## 1)  Evaluates TAT Environment and decides to continue/quit.

cCube = 'Global Control';
cGlobalControlItem1 = 'TAT Environment';
cGlobalControlMeasure = 'String';
cTATEnvironment = CellGetS(cCube,cGlobalControlItem1,cGlobalControlMeasure);

IF ((cTATEnvironment @<>'PRD' & cTATEnvironment@<>'TST') & pTester<>1);
	ChoreQuit;
ENDIF;

## 2) Runs the process
ExecuteProcess('sProcessSecurity Group Listing - TAT');
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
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
