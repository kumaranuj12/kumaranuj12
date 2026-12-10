601,100
602,"}tp_util_delete_subset_element"
562,"NULL"
586,
585,
564,
565,"hI@LJ\;HayThq64M>8DKYjS<Jdldg1o7IVIqzpK5jb]4Rq8ve=L>0MrVyLla`h\BT@\GEJ5TV?OAvs5A8aZN639?kxTL9HriOTqUZvi@kolxtYe9u5Se;GSGseiF<PR9w5mQU[i1[:jTL]ZHia>@Hx0kwuqQ4@d<MWfZu?kX0m5VDhxoJZ3FDdq0?@:\9O?:Gy_qW77A"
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
pDim
pSubset
pNode
561,4
2
2
2
2
590,4
pExecutionId,"None"
pDim,"None"
pSubset,"None"
pNode,"None"
637,4
pExecutionId,""
pDim,""
pSubset,""
pNode,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,24


vSubsetSize = SubsetGetSize(pDim, pSubset);
If (vSubsetSize = 1);
	SubsetElementDelete(pDim, pSubset, 1);
ElseIf (vSubsetSize > 1);
	vNodeIndex = 0;
	vTempIndex = 1;
	while(vTempIndex <= vSubsetSize);
		vTempNode = SubsetGetElementName(pDim, pSubset, vTempIndex);
		If (DimensionElementPrincipalName(pDim, pNode) @= 
			DimensionElementPrincipalName(pDim, vTempNode));
			vNodeIndex = vTempIndex;
			vTempIndex = vSubsetSize;
		EndIf;

		vTempIndex = vTempIndex + 1;
	End;

	If (vNodeIndex > 0);
		SubsetElementDelete(pDim, pSubset, vNodeIndex);
	EndIf;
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
