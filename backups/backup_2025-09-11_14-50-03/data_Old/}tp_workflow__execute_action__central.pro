601,100
602,"}tp_workflow__execute_action__central"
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
560,5
pExecutionId
pTime
pAppId
pNode
pAction
561,5
2
2
2
2
2
590,5
pExecutionId,"None"
pTime,"0"
pAppId,"MyApp"
pNode,"NA"
pAction,"NA"
637,5
pExecutionId,""
pTime,""
pAppId,""
pNode,""
pAction,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,140
#******
#******
#***BEGIN(Prolog): }tp_workflow__execute_action__central
#******

#****** Initiate prolog

#*** Initiate Log File
cConfigDim = '}tp_config';
If (DimensionExists(cConfigDim) = 1);
	cGenerateLog = ATTRS(cConfigDim, 'Generate TI Log', 'String Value');
Else;
	cGenerateLog = 'N';
EndIf;

cTM1Process = GetProcessName();
StringGlobalVariable('gPrologLog');
StringGlobalVariable('gEpilogLog');
StringGlobalVariable('gDataLog');
StringGlobalVariable('gMetadataLog');

If (cGenerateLog @= 'Y' % cGenerateLog @= 'T');

	#*** Call TI process
	tReturnValue = ExecuteProcess('}tp_get_log_file_names',
		'pExecutionId', pExecutionId, 
		'pProcess', cTM1Process, 
		'pControl', 'Y');
	If (tReturnValue <> ProcessExitNormal());
		ProcessError;
	EndIf;
EndIf;

cPrologLog = gPrologLog;
cEpilogLog = gEpilogLog;
cDataLog = gDataLog;
cMetadataLog = gMetadataLog;

#*** Set Log File
cTM1Log = cPrologLog;

#*** Write to Log File
If (cGenerateLog @= 'Y');
	TextOutput(cTM1Log, TIMST(NOW, '\Y-\m-\d \h:\i:\s'),
		'pExecutionId=' | pExecutionId,
		'pTime=' | pTime,
		'pAppId=' | pAppId,
		'pNode=' | pNode,
		'pAction=' | pAction);
EndIf;

#****** Action Dispatcher
If (pAction @= 'ENTER');

	#*** Call TI process
	tReturnValue = ExecuteProcess('}tp_workflow__enter__central',
		'pExecutionId', pExecutionId, 
		'pTime', pTime, 
		'pAppId', pAppId, 
		'pNode', pNode);
	If (tReturnValue <> ProcessExitNormal());
		ProcessError;
	EndIf;
ElseIf (pAction @= 'OWN');

	#*** Call TI process
	tReturnValue = ExecuteProcess('}tp_workflow__own__central',
		'pExecutionId', pExecutionId, 
		'pTime', pTime, 
		'pAppId', pAppId, 
		'pNode', pNode);
	If (tReturnValue <> ProcessExitNormal());
		ProcessError;
	EndIf;
ElseIf (pAction @= 'RELEASE');

	#*** Call TI process
	tReturnValue = ExecuteProcess('}tp_workflow__release__central',
		'pExecutionId', pExecutionId, 
		'pTime', pTime, 
		'pAppId', pAppId, 
		'pNode', pNode);
	If (tReturnValue <> ProcessExitNormal());
		ProcessError;
	EndIf;
ElseIf (pAction @= 'SAVE');

	#*** Call TI process
	tReturnValue = ExecuteProcess('}tp_workflow__save__central',
		'pExecutionId', pExecutionId, 
		'pTime', pTime, 
		'pAppId', pAppId, 
		'pNode', pNode);
	If (tReturnValue <> ProcessExitNormal());
		ProcessError;
	EndIf;
ElseIf (pAction @= 'OFFLINE');

	#*** Call TI process
	tReturnValue = ExecuteProcess('}tp_workflow__offline__central',
		'pExecutionId', pExecutionId, 
		'pTime', pTime, 
		'pAppId', pAppId, 
		'pNode', pNode);
	If (tReturnValue <> ProcessExitNormal());
		ProcessError;
	EndIf;
ElseIf (pAction @= 'ONLINE');

	#*** Call TI process
	tReturnValue = ExecuteProcess('}tp_workflow__online__central',
		'pExecutionId', pExecutionId, 
		'pTime', pTime, 
		'pAppId', pAppId, 
		'pNode', pNode);
	If (tReturnValue <> ProcessExitNormal());
		ProcessError;
	EndIf;
ElseIf (pAction @= 'LEAVE');

	#*** Call TI process
	tReturnValue = ExecuteProcess('}tp_workflow__leave__central',
		'pExecutionId', pExecutionId, 
		'pTime', pTime, 
		'pAppId', pAppId, 
		'pNode', pNode);
	If (tReturnValue <> ProcessExitNormal());
		ProcessError;
	EndIf;
EndIf;

#*** Write to Log File
If (cGenerateLog @= 'Y');
	TextOutput(cTM1Log, TIMST(NOW, '\Y-\m-\d \h:\i:\s'),
		'The end has been reached.');
EndIf;
#******
#***END(Prolog): }tp_workflow__execute_action__central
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
