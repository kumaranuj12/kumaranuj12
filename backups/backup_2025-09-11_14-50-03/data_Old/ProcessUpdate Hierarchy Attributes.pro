601,100
602,"ProcessUpdate Hierarchy Attributes"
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
570,VE-ProcessUpdate BusUnits_PM Attributes
571,All
569,0
592,0
599,1000
560,4
pDimName
pElement
pTopParent
pIndex
561,4
2
2
2
1
590,4
pDimName,""
pElement,"4144101010"
pTopParent,""
pIndex,0
637,4
pDimName,"Dimension Name"
pElement,"Element"
pTopParent,""
pIndex,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,135

#****Begin: Generated Statements***
#****End: Generated Statements****

#####################################################
# This process updates the hierarchy attributes
#####################################################

Count = 0;
Count2 = 0;
#CubeSetLogChanges(pCubeName, 0);

vPath = '..\DataSources\Exports\Attr.txt';

sAttrDim = '}ElementAttributes_' | pDimName;
sProcessNM = getProcessName();
vSubset = 'VE-' | sProcessNM;
cZeroOut = 'ZeroOutAttribute';
ASCIIOutput(vPath, pDimName, pElement);

################################################

###Clear View and Subsets if they exist

 IF(ViewExists(sAttrDim, cZeroOut) = 1);
ViewDestroy(sAttrDim, cZeroOut);
EndIf;


IF(SubsetExists(pDimName,cZeroOut|pDimName)=1);
   SubsetDestroy(pDimName,cZeroOut|pDimName);
EndIf;


IF(SubsetExists(sAttrDim,cZeroOut|sAttrDim)=1);
   SubsetDestroy(sAttrDim,cZeroOut|sAttrDim);
EndIf;


#Create Dimension - BusUnits, GLAccounts, and SubAccounts. Based on Parameter in Excel Sheet.

IF( DIMIX(pDimName,pElement) > 0 );
    SUBSETCREATE(pDimName,cZeroOut|pDimName);
  SubsetElementInsert(pDimName, cZeroOut|pDimName, pElement,1);
EndIF;

############Business Units Attribute

SUBSETCREATE(sAttrDim,cZeroOut|sAttrDim);

IF( DIMIX(sAttrDim,pTopParent|'Parent1') > 0 );
  SubsetElementInsert(sAttrDim, cZeroOut|sAttrDim, pTopParent|'Parent1',1);
EndIF;

IF( DIMIX(sAttrDim,pTopParent|'Parent2') > 0 );
  SubsetElementInsert(sAttrDim, cZeroOut|sAttrDim, pTopParent|'Parent2',1);
EndIF;

IF( DIMIX(sAttrDim,pTopParent|'Parent3') > 0 );
  SubsetElementInsert(sAttrDim, cZeroOut|sAttrDim, pTopParent|'Parent3',1);
EndIF;

IF( DIMIX(sAttrDim,pTopParent|'Parent4') > 0 );
  SubsetElementInsert(sAttrDim, cZeroOut|sAttrDim, pTopParent|'Parent4',1);
EndIF;

IF( DIMIX(sAttrDim,pTopParent|'Parent5') > 0 );
  SubsetElementInsert(sAttrDim,cZeroOut|sAttrDim, pTopParent|'Parent5',1);
EndIF;

#############################################Create and assign View

 IF(ViewExists(sAttrDim, cZeroOut) = 0);
ViewCreate(sAttrDim, cZeroOut);
EndIf;

ViewSubsetAssign (sAttrDim, cZeroOut, sAttrDim, cZeroOut|sAttrDim);
ViewSubsetAssign (sAttrDim, cZeroOut, pDimName, cZeroOut|pDimName);
ViewRowDimensionSet (sAttrDim, cZeroOut, pDimName, 1);
ViewColumnDimensionSet (sAttrDim, cZeroOut, sAttrDim,1);

ViewExtractSkipCalcsSet(sAttrDim, cZeroOut, 0);
ViewExtractSkipZeroesSet(sAttrDim, cZeroOut, 0);

ViewZeroOut(sAttrDim,cZeroOut);

ViewDestroy(sAttrDim, cZeroOut);
SubsetDestroy(sAttrDim,cZeroOut|sAttrDim);
SubsetDestroy(pDimName, cZeroOut|pDimName);


##### Standard Hierarchy

   vIndex = pIndex;

sAttr = pTopParent|'Parent1';
IF(DIMIX(sAttrDim, sAttr ) > 0);
    vParent = ELPAR(pDimName, pElement, vIndex);
    ATTRPUTS(vParent , pDimName, pElement, sAttr);
ENDIF;

sAttr = pTopParent|'Parent2';
IF(DIMIX(sAttrDim, sAttr ) > 0);
   vGrandParent = ELPAR(pDimName, vParent, 1);
   IF(vGrandParent @<> pTopParent & vGrandParent @<>'');
       ATTRPUTS(vGrandParent, pDimName, pElement, sAttr);
   ENDIF;
ENDIF;

sAttr = pTopParent|'Parent3';
IF(DIMIX(sAttrDim, sAttr ) > 0);
   vGrandGrandParent = ELPAR(pDimName, vGrandParent,1);
   IF(vGrandGrandParent @<> pTopParent & vGrandGrandParent @<>'');
       ATTRPUTS( vGrandGrandParent, pDimName, pElement, sAttr);
   ENDIF;
ENDIF;

sAttr = pTopParent|'Parent4';
IF(DIMIX(sAttrDim, sAttr ) > 0);
   vGrandGrandGrandParent = ELPAR(pDimName, vGrandGrandParent,1);
   IF(vGrandGrandGrandParent @<> pTopParent & vGrandGrandGrandParent @<>'');
       ATTRPUTS( vGrandGrandGrandParent, pDimName, pElement, sAttr);
   ENDIF;
ENDIF;

sAttr = pTopParent|'Parent5';
IF(DIMIX(sAttrDim, sAttr ) > 0);
   vGrandGrandGrandGrandParent = ELPAR(pDimName, vGrandGrandGrandParent,1);
   IF(vGrandGrandGrandGrandParent @<> pTopParent & vGrandGrandGrandGrandParent @<>'');
       ATTRPUTS( vGrandGrandGrandGrandParent, pDimName, pElement, sAttr);
   ENDIF;
ENDIF;



573,5

#****Begin: Generated Statements***
#****End: Generated Statements****


574,11

#****Begin: Generated Statements***
#****End: Generated Statements****








575,8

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
