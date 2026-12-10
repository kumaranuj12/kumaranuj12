601,100
602,"update_dim_budgetregion"
562,"VIEW"
586,"}ElementAttributes_Tenure ID"
585,"}ElementAttributes_Tenure ID"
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
572,50

#****Begin: Generated Statements***
#****End: Generated Statements****

## Set up view for zeroing at Data ##
CubeName='}ElementAttributes_Tenure ID';
ViewNameSource =  'VE-' | CubeName | '-zSource' ;
ViewDestroy (CubeName, ViewNameSource);
SubsetDestroy ('TenureID', ViewNameSource);
SubsetDestroy ('}ElementAttributes_Tenure ID', ViewNameSource);

#Create Tenure ID
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Tenure ID] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create Attr
SubsetCreate ('}ElementAttributes_Tenure ID', ViewNameSource);
SubsetElementInsert('}ElementAttributes_Tenure ID', ViewNameSource, 'Budget Region', 0);

ViewCreate(CubeName,ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Tenure ID', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, '}ElementAttributes_Tenure ID', ViewNameSource);

ViewExtractSkipCalcsSet(CubeName, ViewNameSource, 1);
ViewExtractSkipZeroesSet(CubeName, ViewNameSource, 1);

DatasourceNameForServer = CubeName;
DatasourceCubeView = ViewNameSource;

####################################Add Attributes#####################################
cDim = 'Budget Region';
sAttr = 'Name';

ATTRINSERT(cDim,'',sAttr,'S');

####################################Update Dim#####################################
DIMENSIONSORTORDER(cDim,'BYNAME','ASCENDING','BYHIERARCHY','ASCENDING');
#DimensionDeleteAllElements(cDim);

####################################Add unique elements#####################################
sP1 = 'All Budget Region';
IF( DIMIX(cDim, sP1)=0);
    DIMENSIONELEMENTINSERT(cDim,'',sP1,'c');
EndIf;

sEl='All';
IF(DIMIX(cDim, sEl)=0);
   DimensionElementInsert(cDim,'',sEl,'n');
   DimensionElementComponentAdd(cDim,sP1,sEl, 0);
EndIF;
573,13

#****Begin: Generated Statements***
#****End: Generated Statements****


####################################Update Dim#####################################
sEl = vBudgetRegion;

IF(DIMIX(cDim, sEl)=0);
	DimensionElementInsert(cDim,'',sEl,'n');
	DimensionElementComponentAdd(cDim,sP1,sEl, 1);
EndIF;

574,11

#****Begin: Generated Statements***
#****End: Generated Statements****


####################################Update Attributes#####################################
sAttr = 'Name';
sAttrv =  vBudgetRegion;
sEl = vBudgetRegion;

ATTRPUTS(sAttrv,cDim,sEl,sAttr);
575,10

#****Begin: Generated Statements***
#****End: Generated Statements****


CubeName='}ElementAttributes_Tenure ID';
ViewNameSource =  'VE-' | CubeName | '-zSource' ;
ViewDestroy (CubeName, ViewNameSource);
SubsetDestroy ('}ElementAttributes_Tenure ID', ViewNameSource);
SubsetDestroy ('Tenure ID', ViewNameSource);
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
