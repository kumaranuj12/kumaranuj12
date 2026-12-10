601,100
602,"update_dim_propertybase"
562,"VIEW"
586,"}ElementAttributes_BusUnits"
585,"}ElementAttributes_BusUnits"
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
570,View1
571,Level0
569,0
592,0
599,1000
560,0
561,0
590,0
637,0
577,6
vTenure
vAttr
vBUdgetRegion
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
572,108

#****Begin: Generated Statements***
#****End: Generated Statements****

##PropertyManager
#AssetManager
#AssetDirector
## Set up view for zeroing at Data ##
CubeName='}ElementAttributes_BusUnits';
flag=1;
ViewNameSource =  'VE-' | CubeName | '-zSource' ;
ViewDestroy (CubeName, ViewNameSource);
SubsetDestroy ('BusUnits', ViewNameSource);
SubsetDestroy ('}ElementAttributes_BusUnits', ViewNameSource);

sSubname='BusUnits_Attribute';

IF(SubsetExists(CubeName, sSubname)=1);
	SubsetDestroy ('}ElementAttributes_BusUnits', sSubname);	
ENDIF;



#Create Tenure ID
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [BusUnits] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create Attr
sMDX= '{ ['| CubeName |'].[PropertyManager],['| CubeName |'].[AssetManager], ['|CubeName|'].[AssetDirector] }';
SubsetCreatebyMDX(ViewNameSource, sMDX);

ViewCreate(CubeName,ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'BusUnits', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, '}ElementAttributes_BusUnits', ViewNameSource);


ViewExtractSkipCalcsSet(CubeName, ViewNameSource, flag);
ViewExtractSkipZeroesSet(CubeName, ViewNameSource, flag);
DatasourceNameForServer = CubeName;
DatasourceCubeView = ViewNameSource;

####################################Add Attributes#####################################
##PropertyManager
#AssetManager
#AssetDirector
cDim='Property Manager';
cDimAsm='Asset Manager';
cDimAsd='Asset Director';
If (DIMIX('}Dimensions',cDim)=0);
	DimensionCreate(cDim);
	sP1 = 'All '|cDim;
	sAttr = 'Name';
	ATTRINSERT(cDim,'',sAttr,'S');

	IF( DIMIX(cDim, sP1)=0);
		DIMENSIONELEMENTINSERT(cDim,'',sP1,'c');
	EndIf;

	sEl='All';
	IF(DIMIX(cDim, sEl)=0);
		DimensionElementInsert(cDim,'',sEl,'n');
		DimensionElementComponentAdd(cDim,sP1,sEl, 0);
	ENDIF;
ENDIF;

If (DIMIX('}Dimensions',cDimAsm)=0);
	DimensionCreate(cDimAsm);
	sP1 = 'All '|cDimAsm ;
	sAttr = 'Name';
	ATTRINSERT(cDimAsm,'',sAttr,'S');

	IF( DIMIX(cDimAsm, sP1)=0);
		DIMENSIONELEMENTINSERT(cDimAsm,'',sP1,'c');
	EndIf;

	sEl='All';
	IF(DIMIX(cDimAsm, sEl)=0);
		DimensionElementInsert(cDimAsm,'',sEl,'n');
		DimensionElementComponentAdd( cDimAsm,sP1,sEl, 0);
	ENDIF;

ENDIF;

If (DIMIX('}Dimensions',cDimAsd)=0);
	DimensionCreate(cDimAsd);
	sP1 = 'All '|cDimAsd;
	sAttr = 'Name';
	ATTRINSERT(cDimAsd,'',sAttr,'S');

	IF( DIMIX(cDimAsd, sP1)=0);
		DIMENSIONELEMENTINSERT(cDimAsd,'',sP1,'c');
	EndIf;

	sEl='All';
	IF(DIMIX(cDimAsd, sEl)=0);
		DimensionElementInsert(cDimAsd,'',sEl,'n');
		DimensionElementComponentAdd(cDimAsd,sP1,sEl, 0);
	ENDIF;

ENDIF;

####################################Update Dim#####################################
#DIMENSIONSORTORDER(cDim,'BYNAME','ASCENDING','BYHIERARCHY','ASCENDING');
#DimensionDeleteAllElements(cDim);

####################################Add unique elements#####################################


573,32

#****Begin: Generated Statements***
#****End: Generated Statements****

##PropertyManager
#AssetManager
#AssetDirector
####################################Update Dim#####################################
sEl = vBUdgetRegion;
sE2=vAttr;
	
IF (sE2@='PropertyManager');
IF(DIMIX(cDim, sEl)=0);
	DimensionElementInsert(cDim,'',sEl,'n');
	DimensionElementComponentAdd(cDim,'All '|cDim,sEl, 1);
EndIF;
EndIF;

IF (sE2@='AssetManager');
IF(DIMIX(cDimAsm, sEl)=0);
	DimensionElementInsert(cDimAsm,'',sEl,'n');
	DimensionElementComponentAdd(cDimAsm,'All '|cDimAsm,sEl, 1);
EndIF;
EndIF;

IF (sE2@='AssetDirector');
IF(DIMIX(cDimAsd, sEl)=0);
	DimensionElementInsert(cDimAsd,'',sEl,'n');
	DimensionElementComponentAdd(cDimAsd,'All '|cDimAsd,sEl, 1);
EndIF;
EndIF;

574,18

#****Begin: Generated Statements***
#****End: Generated Statements****


####################################Update Attributes#####################################
sAttr = 'Name';
sE2=vAttr;
sAttrv =  vBUdgetRegion;
sEl = vBUdgetRegion;
IF (sE2@='PropertyManager');
	ATTRPUTS(sAttrv,cDim,sEl,sAttr);
ELSEIF (sE2@='AssetManager');
	ATTRPUTS(sAttrv,cDimAsm,sEl,sAttr);
ELSEIF (sE2@='AssetDirector');
	ATTRPUTS(sAttrv,cDimAsd,sEl,sAttr);

ENDIF;
575,34

#****Begin: Generated Statements***
#****End: Generated Statements****

#cDim='Property Manager';
#cDimAsm='Asset Manager';
#cDimAsd='Asset Director';

CubeName='}ElementAttributes_BusUnits';
ViewNameSource =  'VE-' | CubeName | '-zSource' ;
ViewDestroy (CubeName, ViewNameSource);
SubsetDestroy ('}ElementAttributes_BusUnits', ViewNameSource);
SubsetDestroy ('BusUnits', ViewNameSource);
sSub='Level0';


  IF(SubsetExists(cDim, sSub)=1);
          SubsetDestroy(cDim, sSub);
     ENDIF;

  IF(SubsetExists(cDimAsm, sSub)=1);
          SubsetDestroy(cDimAsm, sSub);
     ENDIF;

  IF(SubsetExists(cDimAsd, sSub)=1);
          SubsetDestroy(cDimAsd, sSub);
     ENDIF;

sMdxcDim= '{TM1FILTERBYLEVEL( {TM1SUBSETALL( ['|cDim|'] )}, 0)}';
SubsetCreatebyMDX(sSub, sMdxcDim);
sMdxcDimAsm= '{TM1FILTERBYLEVEL( {TM1SUBSETALL( ['|cDimAsm|'] )}, 0)}';
SubsetCreatebyMDX(sSub, sMdxcDimAsm);
sMdxcDimAsd= '{TM1FILTERBYLEVEL( {TM1SUBSETALL( ['|cDimAsd|'] )}, 0)}';
SubsetCreatebyMDX(sSub,sMdxcDimAsd);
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
