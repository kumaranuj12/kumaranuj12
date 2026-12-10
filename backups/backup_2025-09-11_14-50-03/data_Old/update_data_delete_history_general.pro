601,100
602,"update_data_delete_history_general"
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
560,14
pType
pCube
pDim1
pDim2
pDim3
pDim4
pDim5
pDim6
pDim7
pDim8
pDim9
pDim10
pDim11
pDim12
561,14
2
2
2
2
2
2
2
2
2
2
2
2
2
2
590,14
pType,""
pCube,""
pDim1,""
pDim2,""
pDim3,""
pDim4,""
pDim5,""
pDim6,""
pDim7,""
pDim8,""
pDim9,""
pDim10,""
pDim11,""
pDim12,""
637,14
pType,"Detail or Balances"
pCube,"Cube Name"
pDim1,"1st dimension of the cube"
pDim2,"2nd dimension of the cube"
pDim3,"3rd dimension of the cube"
pDim4,"4th dimension of the cube"
pDim5,"5th dimension of the cube"
pDim6,"6th dimension of the cube"
pDim7,"7th dimension of the cube"
pDim8,"8th dimension of the cube"
pDim9,"9th dimension of the cube"
pDim10,"10th dimension of the cube"
pDim11,"11th dimension of the cube"
pDim12,"12th dimension of the cube"
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,180

#****Begin: Generated Statements***
#****End: Generated Statements****

############ Constants

	#cClient = CELLGETS('Global Control', 'Client Name', 'String');
	#cClientServerName = CELLGETS('Global Control', 'Client Server Name', 'String');
	cProcessName = GetProcessName();
	#cTimeStamp = TimST(Now,'\Y\m\d\h\i\s');
		#sRandomInt = NumbertoString( INT( RAND() * 1000));
	#cDebugFile  = GetProcessErrorFileDirectory|cProcessName|'.'|cTimeStamp;
	
		#sMonth = 'M03';
		#sMonthP = DimensionElementPrincipalName('Fiscal Months','M01');

	sMonth = CELLGETS('Global Control', 'Retention Month', 'String');
	sMonthP = DimensionElementPrincipalName('Fiscal Months',sMonth);
	sMonthName = ATTRS('Fiscal Months',sMonthP,'Name');
	sMonthM01Name = ATTRS('Fiscal Months','M01','RetentionEnglishName');

	sZeroData = cProcessName|' Zero';

############ Define Time

	sCurrentYearTODAY = SUBST(TODAY(1),1,4);	
	sNextYearTODAY = STR(NUMBR(SUBST(today(1),1,4))+1,4,0);

	IF(sMonthM01Name@='Jan');
		sCurrentYear = sCurrentYearTODAY;
	Else;
    		sCurrentYear = sNextYearTODAY;
	EndIf;

	sYearToKeepFrom = STR(NUMBR(sCurrentYear) - NUMBR(CELLGETS('Global Control', IF(pType@='Detail','Detail Cube - Retention Number of Years','Balance Cube - Retention Number of Years'), 'String')),4,0);
	
############ Destroy Process Views, if they exist
	
	IF(ViewExists(pCube, sZeroData ) = 1);
     		ViewDestroy(pCube, sZeroData);
	EndIf;

############ Define Subsets to delete data from

####### Subset Parameters

	# Iterates for every dimension of the cube being processed and creates the MDX subset, which will be later used in the view that deletes the data

	sCube = pCube;
	vDimCount = CubeDimensionCountGet(sCube);

	counterD = 1;
	WHILE (counterD <=vDimCount);

	        # Gets the name of the dimension
		sDim=TABDIM(sCube,counterD);

		IF(SubsetExists(sDim, sZeroData) = 1);
			SubsetDestroy(sDim, sZeroData);
		EndIf;

	        # Fiscal Year Dimension MDX expression
		IF (sDim @= 'Fiscal Years');
			sMDX = '';
			counterY = 2;
			WHILE (counterY < DIMIX (sDim,sYearToKeepFrom));
				sElement = DimensionElementPrincipalName(sDim,DIMNM(sDim,counterY));
				sMDX = sMDX | '[' | sDim | '].[' | sElement |'],';
				counterY = counterY + 1;
			END;
			
			## Adds the curly brackets and trims the last comma.
			sMDX = '{' | SUBST(sMDX,1,LONG(sMDX)-1) | '}';

	        # Measure Dimensions MDX expression
		ELSEIF (SCAN('Measure',sDim) <> 0);
			sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [' | sDim | '] )} ) }, 0)}, ASC)}';

	        # Other Dimensions MDX expression
		ELSE;
			sMDX = '{TM1SUBSETALL( [' | sDim | '] )}';
		ENDIF;

	        # Generates subset with the MDX expression for the dimension being processed
		SubsetCreatebyMDX( sZeroData, sMDX);

		counterD = counterD+1;
	END;
			
############### View Setup and ZeroOut

	      #### Destroy View if preent

		IF(ViewExists(sCube, sZeroData ) = 1);
   			ViewDestroy(sCube, sZeroData);
		EndIf;

	      #### CreateView

		ViewCreate(sCube, sZeroData);
		ViewExtractSkipZeroesSet (sCube, sZeroData, 1);
		ViewExtractSkipRuleValuesSet (sCube, sZeroData, 1);
		ViewRowSuppressZeroesSet(sCube, sZeroData, 1);
		ViewColumnSuppressZeroesSet(sCube, sZeroData, 1);
		ViewSuppressZeroesSet(sCube, sZeroData, 1);

		ViewSubsetAssign (sCube, sZeroData,pDim1, sZeroData);
		ViewSubsetAssign (sCube, sZeroData,pDim2, sZeroData);
		IF (pDim3@<>'');
			ViewSubsetAssign (sCube, sZeroData,pDim3, sZeroData);
			IF (pDim4@<>'');
				ViewSubsetAssign (sCube, sZeroData,pDim4, sZeroData);
				IF (pDim5@<>'');
					ViewSubsetAssign (sCube, sZeroData,pDim5, sZeroData);
					IF (pDim6@<>'');
						ViewSubsetAssign (sCube, sZeroData,pDim6, sZeroData);
						IF (pDim7@<>'');
							ViewSubsetAssign (sCube, sZeroData,pDim7, sZeroData);
							IF (pDim8@<>'');
								ViewSubsetAssign (sCube, sZeroData,pDim8, sZeroData);
								IF (pDim9@<>'');	
									ViewSubsetAssign (sCube, sZeroData,pDim9, sZeroData);
									IF (pDim10@<>'');		
										ViewSubsetAssign (sCube, sZeroData,pDim10, sZeroData);
										IF (pDim11@<>'');
											ViewSubsetAssign (sCube, sZeroData,pDim11, sZeroData);
											IF (pDim12@<>'');
												ViewSubsetAssign (sCube, sZeroData,pDim12, sZeroData);
											ENDIF;
										ENDIF;
									ENDIF;
								ENDIF;
							ENDIF;
						ENDIF;
					ENDIF;
				ENDIF;
			ENDIF;
		ENDIF;

		ViewColumnDimensionSet(sCube, sZeroData, pDim1,1);

		ViewRowDimensionSet(sCube, sZeroData, pDim2,1);
		IF (pDim3@<>'');
			ViewRowDimensionSet(sCube, sZeroData, pDim3,2);
			IF (pDim4@<>'');
				ViewRowDimensionSet(sCube, sZeroData, pDim4,3);
				IF (pDim5@<>'');
					ViewRowDimensionSet(sCube, sZeroData, pDim5,4);
					IF (pDim6@<>'');
						ViewRowDimensionSet(sCube, sZeroData, pDim6,5);
						IF (pDim7@<>'');
							ViewRowDimensionSet(sCube, sZeroData, pDim7,6);
							IF (pDim8@<>'');
								ViewRowDimensionSet(sCube, sZeroData, pDim8,6);
								IF (pDim9@<>'');
									ViewRowDimensionSet(sCube, sZeroData, pDim9,7);
									IF (pDim10@<>'');
										ViewRowDimensionSet(sCube, sZeroData, pDim10,8);
										IF (pDim11@<>'');
											ViewRowDimensionSet(sCube, sZeroData, pDim11,9);
											IF (pDim12@<>'');
												ViewRowDimensionSet(sCube, sZeroData, pDim12,10);
											ENDIF;
										ENDIF;
									ENDIF;
								ENDIF;
							ENDIF;
						ENDIF;
					ENDIF;
				ENDIF;
			ENDIF;
		ENDIF;	

		
	# ViewZeroOut	

	VIEWZEROOUT(sCube,sZeroData);



573,4

#****Begin: Generated Statements***
#****End: Generated Statements****

574,4

#****Begin: Generated Statements***
#****End: Generated Statements****

575,26

#****Begin: Generated Statements***
#****End: Generated Statements****

##### Delete cube view and subsets

	IF( ViewExists(sCube, sZeroData ) = 1);
     		ViewDestroy(sCube, sZeroData );
	EndIf;

	# Iterates for every dimension of the cube being processed and creates the MDX subset, which will be later used in the view that deletes the data

	counterD = 1;
	WHILE (counterD <=vDimCount);

	        # Gets the name of the dimension
		sDim=TABDIM(sCube,counterD);

		IF(SubsetExists(sDim, sZeroData) = 1);
			SubsetDestroy(sDim, sZeroData);
		EndIf;

		counterD = counterD+1;
	END;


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
