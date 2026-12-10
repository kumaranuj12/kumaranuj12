601,100
602,"}tp_dyn_util_instant_action"
562,"NULL"
586,
585,
564,
565,"p2UsCz[holB>AuBJa9Z3g_H9uoZQACb7G1SipM^``wcChDz9Mx2]Lq:l<w3C5SJ?hZy^F9RAViin:cSVR`Z;C\lpSdBce2q>OGJ:^PAE>S9[=zB6RFC7Zf8dm;9i:WclR:>jP^WCy`zkUsECiPX]nq>@HKBr`1X@uq68Q^?R1OfTJBaqUwBkoE<S`3qw[mHhPpIvL35m"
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
pExecutionId
561,1
2
590,1
pExecutionId,"None"
637,1
pExecutionId,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,30
#******
#******
#***BEGIN(Prolog): }tp_dyn_util_instant_action
#******
cCognosEveryoneGroup = 'CAMID("::Everyone")';
cTpEveryoneGroup = '}tp_Everyone';
If (DIMIX('}Groups', cCognosEveryoneGroup) <> 0);
CellPutS('READ', '}ProcessSecurity', '}tp_workflow__enter__central', cCognosEveryoneGroup);
CellPutS('READ', '}ProcessSecurity', '}tp_workflow__own__central', cCognosEveryoneGroup);
CellPutS('READ', '}ProcessSecurity', '}tp_workflow__release__central', cCognosEveryoneGroup);
CellPutS('READ', '}ProcessSecurity', '}tp_workflow__save__central', cCognosEveryoneGroup);
CellPutS('READ', '}ProcessSecurity', '}tp_workflow__offline__central', cCognosEveryoneGroup);
CellPutS('READ', '}ProcessSecurity', '}tp_workflow__online__central', cCognosEveryoneGroup);
CellPutS('READ', '}ProcessSecurity', '}tp_workflow__leave__central', cCognosEveryoneGroup);
CellPutS('READ', '}ProcessSecurity', '}tp_workflow__execute_action__central', cCognosEveryoneGroup);
EndIf;
If (DIMIX('}Groups', cTpEveryoneGroup) <> 0);
CellPutS('READ', '}ProcessSecurity', '}tp_workflow__enter__central', cTpEveryoneGroup);
CellPutS('READ', '}ProcessSecurity', '}tp_workflow__own__central', cTpEveryoneGroup);
CellPutS('READ', '}ProcessSecurity', '}tp_workflow__release__central', cTpEveryoneGroup);
CellPutS('READ', '}ProcessSecurity', '}tp_workflow__save__central', cTpEveryoneGroup);
CellPutS('READ', '}ProcessSecurity', '}tp_workflow__offline__central', cTpEveryoneGroup);
CellPutS('READ', '}ProcessSecurity', '}tp_workflow__online__central', cTpEveryoneGroup);
CellPutS('READ', '}ProcessSecurity', '}tp_workflow__leave__central', cTpEveryoneGroup);
CellPutS('READ', '}ProcessSecurity', '}tp_workflow__execute_action__central', cTpEveryoneGroup);
EndIf;
#******
#***END(Prolog): }tp_dyn_util_instant_action
#******

573,1

574,1

575,1

576,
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
