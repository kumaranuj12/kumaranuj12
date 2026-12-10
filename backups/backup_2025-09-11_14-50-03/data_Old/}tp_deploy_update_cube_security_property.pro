601,100
602,"}tp_deploy_update_cube_security_property"
562,"NULL"
586,
585,
564,
565,"ijpg@=bcJaN[?KWK_FvqcsZZDNi[sDKj]>G2hzleoL6Bjm11s?MZ?3RMrQ42jNhtUmBmxCaXPz^\N3CN[[p@K0<f`nn8Y`w4JcK7e@>Tcc^y3wRwn8BK16;5^_oKRBuyii[493]b`;_^x5u0Ei=^iA;VFarKHW2Smq2<J@a7_79FtB`Wc3nr?MHq?;Wa^V=FcAR7`7fO"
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
560,4
pExecutionId
pAppId
pCube
pIsAddedCube
561,4
2
2
2
2
590,4
pExecutionId,"None"
pAppId,"None"
pCube,"None"
pIsAddedCube,"None"
637,4
pExecutionId,""
pAppId,""
pCube,""
pIsAddedCube,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,37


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

#set default value to "NONE"
vDefaultPropertyCube = '}CubeSecurityProperties';
cTM1Process = GetProcessName();
IF (CubeExists(vDefaultPropertyCube) = 0);

	ExecuteProcess('}tp_error_update_error_cube', 
		'pGuid', pExecutionId, 
		'pProcess', cTM1Process,
		'pErrorCode', 'TI_CUBE_NOT_EXIST',
		'pErrorDetails', vDefaultPropertyCube, 
		'pControl', 'Y');
	ProcessError;
Else;
	If (pIsAddedCube @='Y');
		CellPutS('NONE', vDefaultPropertyCube, pCube, 'CELLSECURITYDEFAULTVALUE');
	else;
		CellPutS('', vDefaultPropertyCube, pCube, 'CELLSECURITYDEFAULTVALUE');
	Endif;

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
