601,100
602,"sys_Dim_Elem_Temp"
562,"NULL"
586,
585,
564,
565,"yawhrk<]56Vvht^iVGEot3fX7aYTE5Zsf1qkLmOvYwrlKR8hoArTzT29cG3ZAufo96E4`2?@nY5w9vnuGccFr9lMWQdvB\;MWk7VF`O_=qJfPnEDFC3XfO9vk?BRdYutRa`2FRG4Cp[QRYoCretwZjJ;Lt4puz]M^z\NEA46?pgzpS86I]T`alNQ>X:6Or>zBi0Q2zGI"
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
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,68

#****Begin: Generated Statements***
#****End: Generated Statements****

sDim='ND Operation Program';
sElement='2023 - 2301 - 0074';
sElement1='2023 - 2301 - 0073';
sElement2='2023 - 2301 - 0042';

IF(DimensionElementExists(sDim, sElement)=1);
	DimensionElementDeleteDirect(sDim, sElement);
ENDIF;
IF(DimensionElementExists(sDim, sElement1)=1);
	DimensionElementDeleteDirect(sDim, sElement1);
ENDIF;
IF(DimensionElementExists(sDim, sElement2)=1);
	DimensionElementDeleteDirect(sDim, sElement2);
ENDIF;




sTxt='2023JULM24D';
SourceCubeName='ND Expenses Plan';
sSourceViewName='zTempView'|sTxt;
sSouSubsetName='zTempSubset'|sTxt;

TargetCubeName='ND Expense Allocation';
sTargetViewName='zTTempView'|sTxt;
sTarSubsetName='zTTempSubset'|sTxt;

###### Destroy the Cube View and Subset.
	ViewDestroy(SourceCubeName, sSourceViewName);

#######Destroy the Subset  create for view	
	DimCount = 1;
	sSouDim=CubeDimensionCountGet(SourceCubeName);
	While (DimCount<=sSouDim);
		ssDim=TabDim( SourceCubeName, DimCount );
		SubsetDestroy(ssDim,sSouSubsetName);
		DimCount  = DimCount  + 1;
	End;

	ViewDestroy(TargetCubeName, sTargetViewName);
#######Destroy the Subset  create for view	
	DimCount = 1;
	sTarDim=CubeDimensionCountGet(TargetCubeName);
	While (DimCount<=sTarDim);
		sTtDim=TabDim( TargetCubeName, DimCount );
		SubsetDestroy(sTtDim,sTarSubsetName);
		DimCount  = DimCount  + 1;
	End;

###### Destroy the Cube View and Subset Budget
sBudCube='ND Expense Budget';
sBudCubeViewName='zTempView'|sTxt;
sBudCubeSubsetName='zTempSubset'|sTxt;
	ViewDestroy(sBudCube, sBudCubeViewName);

#######Destroy the Subset  create for view	
	DimCount = 1;
	sSouDim=CubeDimensionCountGet(sBudCube);
	While (DimCount<=sSouDim);
		ssDim=TabDim( sBudCube, DimCount );
		SubsetDestroy(ssDim,sBudCubeSubsetName);
		DimCount  = DimCount  + 1;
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
