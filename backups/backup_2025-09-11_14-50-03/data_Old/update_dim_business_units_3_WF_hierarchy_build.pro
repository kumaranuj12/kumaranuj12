601,100
602,"update_dim_business_units_3_WF_hierarchy_build"
562,"NULL"
586,"BusUnits"
585,"BusUnits"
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
589,
568,""""
570,
571,All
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
582,1
IgnoredInputVarName=BusUnitsVarType=32ColType=1165
603,0
572,59

#****Begin: Generated Statements***
#****End: Generated Statements****

cClientName = CELLGETS( 'Global Control', 'Client Name' , 'String' );
cDimName = 'BusUnits';


cEnablePlanningLevel=DIMIX('Global Control Items','Select Level of Planning');
IF(cEnablePlanningLevel<>0);
	cConsolidatePlanning = CellGetS('Global Control','Consolidated level planning','String');
	cPlanningLevel=CellGetS('Global Control','Select Level of Planning','String');
ENDIF;

######################Create Workflow Subsets for Business Unit Dimension

#Re-Create Approval WF subset
sAppSub = 'Approval ' | cClientName | ' WF';

IF(SubsetExists(cDimName, sAppSub)= 1);
	SubsetDeleteAllElements (cDimName, sAppSub);
else;
	SubsetCreate(cDimName, sAppSub);
ENDIF;	

IF(cPlanningLevel@<>'' & cConsolidatePlanning@='Yes');
	sMDX = '{TM1DRILLDOWNMEMBER( {[BusUnits].[AC1]}, ALL, RECURSIVE )}';
	SubsetMDXSet(cDimName, sAppSub, sMDX);
	SubsetMDXSet(cDimName, sAppSub, ''); 
	SubsetAliasSet(cDimName, sAppSub, 'DisplayName' );

ELSE;
	sMDX = '{TM1DRILLDOWNMEMBER( {[BusUnits].[AH1]}, ALL, RECURSIVE )}';
	SubsetMDXSet(cDimName, sAppSub, sMDX);
	SubsetMDXSet(cDimName, sAppSub, ''); 
	SubsetAliasSet(cDimName, sAppSub, 'DisplayName' );
ENDIF;

#Re-Create Approval WF subset
sAppSub = 'Approval WF';

IF(SubsetExists(cDimName, sAppSub)= 1);
	SubsetDeleteAllElements (cDimName, sAppSub);
else;
	SubsetCreate(cDimName, sAppSub);
ENDIF;	

IF(cPlanningLevel@<>'' & cConsolidatePlanning@='Yes');
	sMDX = '{TM1DRILLDOWNMEMBER( {[BusUnits].[AC1]}, ALL, RECURSIVE )}';
	SubsetMDXSet(cDimName, sAppSub, sMDX);
	SubsetMDXSet(cDimName, sAppSub, ''); 
	SubsetAliasSet(cDimName, sAppSub, 'DisplayName' );

ELSE;
	sMDX = '{TM1DRILLDOWNMEMBER( {[BusUnits].[AH1]}, ALL, RECURSIVE )}';
	SubsetMDXSet(cDimName, sAppSub, sMDX);
	SubsetMDXSet(cDimName, sAppSub, ''); 
	SubsetAliasSet(cDimName, sAppSub, 'DisplayName' );
ENDIF;
573,5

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
