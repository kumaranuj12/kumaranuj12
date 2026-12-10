601,100
602,"sProcessSecurityUpdate"
562,"SUBSET"
586,"}Dimensions"
585,"}Dimensions"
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
571,VE-sProcessSecurityUpdate
569,0
592,0
599,1000
560,0
561,0
590,0
637,0
577,1
vDim
578,1
2
579,1
1
580,1
0
581,1
0
582,1
VarType=32ColType=827
603,0
572,34

#****Begin: Generated Statements***
#****End: Generated Statements****

#####Define Variables#####
sProcessNm = getProcessName();
sSub = 'VE-' | sProcessNm;
sDim = '}Dimensions';

#####EXECUTE PROCESSES#####
ExecuteProcess( 'sProcessSecurityCubes' );
ExecuteProcess( 'sProcessSecurityDimensions' );
ExecuteProcess( 'sProcessSecurityProcesses' );
ExecuteProcess( 'sProcessSecurityChores' );
ExecuteProcess( 'sProcessSecurityCapabilities' );
ExecuteProcess( 'sProcessSecurityApplication' );
ExecuteProcess( 'sProcessSecurityApplication' );




#####Destroy previous views and subsets#####
SubsetDestroy (sDim, sSub);



#Create subset of all Dimensions where the SecurityType = Opex

sMDX= '{FILTER( {TM1SORT( {TM1SUBSETALL( [' | sDim | '] )}, ASC)}, [' | sDim | '].[SecurityType] = "Opex")}';
SubsetCreatebyMDX(sSub, sMDX);




573,12

#****Begin: Generated Statements***
#****End: Generated Statements****





ExecuteProcess( 'sProcessElementSecurity', 'pDim', vDim);



574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,17

#****Begin: Generated Statements***
#****End: Generated Statements****


cEnablePlanningLevel=DIMIX('Global Control Items','Select Level of Planning');
if (cEnablePlanningLevel>0);
	cConsolidatePlanning = CellGetS('Global Control','Consolidated level planning','String');
	cPlanningLevel=CellGetS('Global Control','Select Level of Planning','String');
	if (cConsolidatePlanning@='Yes' & cPlanningLevel@<>'');
		ExecuteProcess('sProcessSecurityACContributor');
	endif;
endif;

SecurityRefresh;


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
920,0
921,""
922,""
923,0
924,""
925,""
926,""
927,""
