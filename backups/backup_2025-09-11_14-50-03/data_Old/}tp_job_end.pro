601,100
602,"}tp_job_end"
562,"NULL"
586,
585,
564,
565,"hJiMDcuOahWC@=^ho=Pgg49qyuA<_7uH=7>=SYn]WtPecgxZTd<HcbkhBay[D@UfE\0ko?K6IwY=[>jh6Rw<m?<t=y]@Dm265Eld4caNn@@Jx>uYUfYA:=fT;YMw@l`SIe08tbqUe<wnaukx8IM55\prw6bukI@4_BB0dy:EKLAO;LAs7\mKcMyhHPvjFxCl;_[e939>"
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
pJobId
pTime
pStatus
pControl
561,5
2
2
2
2
2
590,5
pExecutionId,"None"
pJobId,"MyJob"
pTime,"0"
pStatus,"Status"
pControl,"Y"
637,5
pExecutionId,""
pJobId,""
pTime,""
pStatus,""
pControl,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,79


#################################################################
## IBM Confidential
##
## OCO Source Materials
##
## BI and PM: pmpsvc
##
## (C) Copyright IBM Corp. 2008, 2009, 2010
##
## The source code for this program is not published or otherwise
## divested of its trade secrets, irrespective of what has been
## deposited with the U.S. Copyright Office.
#################################################################

cControlPrefix = '';
If (pControl @= 'Y');
	cControlPrefix = '}';
EndIf;

#*** Log File Name
cConfigDim = cControlPrefix | 'tp_config';
If (DimensionExists(cConfigDim) = 1);
	cGenerateLog = ATTRS(cConfigDim, 'Generate TI Log', 'String Value');
Else;
	cGenerateLog = 'N';
EndIf;

cTM1Process = GetProcessName();
StringGlobalVariable('gPrologLog');
StringGlobalVariable('gEpilogLog');
StringGlobalVariable('gDataLog');

IF (cGenerateLog @= 'Y' % cGenerateLog @= 'T');
	vReturnValue = ExecuteProcess(cControlPrefix | 'tp_get_log_file_names', 'pExecutionId', pExecutionId,
	'pProcess', cTM1Process, 'pControl', pControl);
	If (vReturnValue <> ProcessExitNormal());
		ProcessError;
	EndIf;
EndIf;

cPrologLog = gPrologLog;
cEpilogLog = gEpilogLog;
cDataLog = gDataLog;
cTM1Log = cPrologLog;

#*** Log Parameters

If (cGenerateLog @= 'Y');
	TextOutput(cTM1Log, TIMST(NOW, '\Y-\m-\d \h:\i:\s'), 'Parameters:',
	pExecutionId, pJobId, pTime, pStatus, pControl);
EndIf;

cJobCube = cControlPrefix | 'tp_application_jobs';
If (CubeExists(cJobCube) = 0);
	vReturnValue = ExecuteProcess(cControlPrefix | 'tp_error_update_error_cube', 
		'pGuid', pExecutionId, 
		'pProcess', cTM1Process, 
		'pErrorCode', 'TI_CUBE_NOT_EXIST',
		'pErrorDetails', cJobCube,
		'pControl', pControl);
	
	ProcessError;
EndIf;

#*** Set values
cJobEndDate = 'EndDate';
cJobStatus = 'JobStatus';

CellPutS(pTime, cJobCube, pJobId, cJobEndDate);
CellPutS(pStatus, cJobCube, pJobId, cJobStatus);

#*** No error

If (cGenerateLog @= 'Y');
	TextOutput(cTM1Log, TIMST(NOW, '\Y-\m-\d \h:\i:\s'), 'The end has been reached.');
EndIf;

573,1

574,1

575,1

576,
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
