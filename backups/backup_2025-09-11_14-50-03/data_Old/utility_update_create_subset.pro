601,100
602,"utility_update_create_subset"
562,"NULL"
586,
585,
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
560,3
pDim
pSubset
pSelection
561,3
2
2
2
590,3
pDim,""
pSubset,""
pSelection,""
637,3
pDim,""
pSubset,""
pSelection,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,54

#****Begin: Generated Statements***
#****End: Generated Statements****

pDelimiter = '+';

############Delete subset if it exists

IF(SubsetExists(pDim, pSubset) = 1);
	SubsetDestroy(pDim, pSubset);
EndIf;

#############Undefined Parameter
IF(pSelection @=' ');
	sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( ['|pDim|'] )}, 0)}';
	SubsetCreatebyMDX(pSubset, sMDX);
EndIf;

#############Consolidated Parameter
IF(pSelection @<>' ' & ELLEV(pDim,pSelection)<>0);
	sMDX = '{TM1FILTERBYLEVEL( {TM1DRILLDOWNMEMBER( {['|pDim|'].['| pSelection |']}, ALL, RECURSIVE )}, 0)}';
	SubsetCreatebyMDX(pSubset, sMDX);
EndIf;

############Child Elements (Multiple Selection)

## Insert elements ###
IF(SubsetExists(pDim, pSubset) = 0);
	SubsetCreate(pDim, pSubset);
EndIf;

nSubsetIndex = 1;
sElements = pSelection;
nDelimIndex = 1;

# Split filter into seperate dimensions
While( nDelimIndex <> 0 & Long( sElements ) > 0 );
	nDelimIndex = Scan( pDelimiter, sElements );
	If( nDelimIndex <> 0 );
		sElement = Trim( SubSt( sElements, 1, nDelimIndex - 1 ) );
		sElements = Trim( SubSt( sElements, nDelimIndex + Long( pDelimiter ), Long( sElements ) ) );
	Else;
		sElement = Trim( sElements );
	EndIf;

	If( DimIx( pDim, sElement ) <> 0 );
		IF(
		ELLEV( pDim, sElement) = 0);
		SubsetElementInsert( pDim,pSubset, sElement, nSubsetIndex );
		ENDIF;
	EndIf;
	nSubsetIndex = nSubsetIndex + 1;
End;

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
