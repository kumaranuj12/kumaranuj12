601,100
602,"sProcessSecurityACContributor"
562,"VIEW"
586,"}ElementSecurity_BusUnits"
585,"}ElementSecurity_BusUnits"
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
570,VE-sProcessSecurityACContributor-Source
571,
569,0
592,0
599,1000
560,0
561,0
590,0
637,0
577,6
vBusUnits
vGroups
vValue
NVALUE
SVALUE
VALUE_IS_STRING
578,6
2
2
2
1
2
1
579,6
1
2
3
0
0
0
580,6
0
0
0
0
0
0
581,6
0
0
0
0
0
0
582,3
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,87

#****Begin: Generated Statements***
#****End: Generated Statements****


CubeName = '}ElementSecurity_BusUnits';
cDimGroup = '}Groups';
cSecurityCube = '}ElementSecurity_Allocation_BusUnits';
cAllocBusUnitDim = 'Allocation_Busunits';
ViewNameSource =  'VE-' | GetProcessName() | '-Source' ;
ViewNameZero =  'VE-' | GetProcessName()  | '-VZO' ;

CUBESETLOGCHANGES(CubeName, 0);


#  Destroy previous views and subsets for forecast transfer
ViewDestroy (CubeName, ViewNameSource);
SubsetDestroy (cDimGroup, ViewNameSource);

#create Groups
SubsetCreate(cDimGroup,ViewNameSource);
sMDX = 
'{UNION(
{TM1FILTERBYPATTERN( {TM1SubsetToSet([}Groups],"All Groups")}, "*Tm1PlanOpexWB*")},
{TM1FILTERBYPATTERN( {TM1SubsetToSet([}Groups],"All Groups")}, "*CorpTM1*")})}';
SubsetMDXSet(cDimGroup, ViewNameSource, sMDX);



ViewCreate( CubeName, ViewNameSource, 1);
ViewSubsetAssign (CubeName, ViewNameSource, 'BusUnits', 'Approval WF');
ViewSubsetAssign (CubeName, ViewNameSource, '}Groups', ViewNameSource);

ViewExtractSkipRuleValuesSet (CubeName, ViewNameSource, 0);
ViewExtractSkipCalcsSet(CubeName, ViewNameSource, 0);
ViewExtractSkipZeroesSet(CubeName, ViewNameSource, 0);

# Set new views as the datasource:
DatasourceNameForServer = CubeName;
DatasourceCubeView = ViewNameSource;


#------------------Create Zero out view 

#  Destroy previous views and subsets for forecast transfer (in case they currently exist)
ViewDestroy (CubeName, ViewNameZero);
SubsetDestroy ('BusUnits', ViewNameZero);
SubsetDestroy (cDimGroup, ViewNameZero);

sMDX = '{TM1DRILLDOWNMEMBER( {[BusUnits].[AH1]}, ALL, RECURSIVE ) }';
SubsetCreatebyMDX( ViewNameZero, sMDX);

#create Groups
SubsetCreate(cDimGroup,ViewNameZero);
sMDX = 
'{UNION(
{TM1FILTERBYPATTERN( {TM1SubsetToSet([}Groups],"All Groups")}, "*Tm1PlanOpexWB*")},
{TM1FILTERBYPATTERN( {TM1SubsetToSet([}Groups],"All Groups")}, "*CorpTM1*")})}';
SubsetMDXSet(cDimGroup, ViewNameZero, sMDX);

ViewCreate( CubeName, ViewNameZero, 1);

ViewSubsetAssign (CubeName, ViewNameZero, 'BusUnits', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, '}Groups', ViewNameZero);


ViewZeroOut(CubeName, ViewNameZero);

if (CubeExists(cSecurityCube)=1);
	#  Destroy previous views and subsets for forecast transfer (in case they currently exist)
	ViewDestroy (cSecurityCube, ViewNameZero);
	SubsetDestroy (cAllocBusUnitDim, ViewNameZero);
	
	sMDX = '{TM1DRILLDOWNMEMBER( {[Allocation_BusUnits].[AH1]}, ALL, RECURSIVE ) }';
	SubsetCreatebyMDX( ViewNameZero, sMDX);
	
	ViewCreate( cSecurityCube, ViewNameZero, 1);
	
	ViewSubsetAssign (cSecurityCube, ViewNameZero, cAllocBusUnitDim, ViewNameZero);
	ViewSubsetAssign (cSecurityCube, ViewNameZero, '}Groups', ViewNameZero);
	
	
	ViewZeroOut(cSecurityCube, ViewNameZero);
	
endif;


573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,22

#****Begin: Generated Statements***
#****End: Generated Statements****

if (vValue@='');
	Itemskip;
endif;

#vBusUnits = DimensionElementPrincipalName('BusUnits', vBusUnits);
sDim = 'Allocation_BusUnits';
sSub = 'zH-'|vBusUnits;
nMax = SubsetGetSize( sDim, sSub );
nCtr = 1;
While( nCtr <= nMax );
	sEle = SubsetGetElementName( sDim, sSub, nCtr );
	if (CellIsUpdateable( CubeName, sEle, vGroups)=1);
		CellPutS(vValue, CubeName, sEle, vGroups);
	endif;
	ElementSecurityPut(vValue, cAllocBusUnitDim, sEle, vGroups);
	# do something here
	nCtr = nCtr + 1;
End;
575,18

#****Begin: Generated Statements***
#****End: Generated Statements****

CUBESETLOGCHANGES(CubeName, 1);


IF( 1 = 1 );
#  Destroy previous views and subsets for forecast transfer
ViewDestroy (CubeName, ViewNameSource);
ViewDestroy (CubeName, ViewNameZero);
ViewDestroy (cSecurityCube, ViewNameZero);
SubsetDestroy ('}Groups', ViewNameSource);

SubsetDestroy ('BusUnits', ViewNameZero);
SubsetDestroy ('}Groups', ViewNameZero);

ENDIF;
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
