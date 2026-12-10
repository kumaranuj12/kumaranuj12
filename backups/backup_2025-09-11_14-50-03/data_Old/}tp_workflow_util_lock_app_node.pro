601,100
602,"}tp_workflow_util_lock_app_node"
562,"NULL"
586,
585,
564,
565,"dlega\8b5BUm?w`s:Clw8j;a^q9at@N^WjtoFQ5]S;jwctjzJuX@\r9j]9^4=XUrm?iG7YfiE1j[MBg6H1pLMaiAZnDNRka77Vj<\M5RWYDa>U;hyTbJAX;0[XD??6:M7?5h;VN9Kz5O48knUbGV=z:uFgw]q\bPK9NwWvpJK7FVtY>r7eo`j@bq<KFf@fGY=[Gv=wYU"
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
pNode
pLock
561,4
2
2
2
2
590,4
pExecutionId,"None"
pAppId,"MyApp"
pNode,"NA"
pLock,"Y"
637,4
pExecutionId,""
pAppId,""
pNode,""
pLock,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,43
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


cApprovalDim =  ATTRS('}tp_applications', pAppId,  'ApprovalDimension');
cApplicationCubesCube = '}tp_application_cubes';
ctotalCubes = DIMSIZ('}Cubes');
tIndex = 1;

While (tIndex <= ctotalCubes);
	cCubeName = DIMNM('}Cubes', tIndex);
	cIsAppCube = CellGetS(cApplicationCubesCube, pAppId, cCubeName);
	
	addConcatSymbol = 0;
	If (cIsAppCube @= 'A');
		vReturnValue = ExecuteProcess('}tp_workflow_util_lock_cube_slices', 
		                              'pExecutionId', pExecutionId, 
		                               'pAppId', pAppId, 
			                           'pCube', cCubeName, 
			                           'pApprovalDim', cApprovalDim, 
			                           'pNode', pNode, 
			                           'pLock', pLock,
			                           'pControlDim','',
			                           'pControlWritableSlices', '');
		If (vReturnValue <> ProcessExitNormal());
			ProcessError;
		EndIf;
	EndIf;
	
	tIndex = tIndex +1;
End;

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
