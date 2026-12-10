601,100
602,"Lauren_Version_Transfer_Child"
562,"VIEW"
586,"Versionn Transfer"
585,"Versionn Transfer"
564,
565,"eDEfGa41ymR`dJfV9tLpvjx:url\XMI8S;[bwWDcT6yKZYd<?Wx01=[>3IP>iX_Vc?G[4>aAW2>Ny?SiSXHJWPfE`Klbt6lrkHSHFUBZvU<ejiI>WZc2^t0QAVILT3H4SWid\sA9EspranRD@<NiqN0nptEFPFChTSV1H>10INn>cxw?2SC4_`jRuOjmMxOPCGMj2_06"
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
570,_TEMP
571,
569,0
592,0
599,1000
560,5
pCubeName
pSrcVersion
pTrgVersion
pSrcYear
pTrgYear
561,5
2
2
2
2
2
590,5
pCubeName,""
pSrcVersion,""
pTrgVersion,""
pSrcYear,""
pTrgYear,""
637,5
pCubeName,""
pSrcVersion,""
pTrgVersion,""
pSrcYear,""
pTrgYear,""
577,17
V1
V2
V3
V4
V5
V6
V7
V8
V9
V10
V11
V12
V13
Value
NVALUE
SVALUE
VALUE_IS_STRING
578,17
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
1
1
2
1
579,17
1
2
3
4
5
6
7
8
9
10
11
12
13
14
0
0
0
580,17
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
581,17
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
582,14
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=33ColType=827
603,0
572,126

#****Begin: Generated Statements***
#****End: Generated Statements****

### CubeName ###

vCubeName=pCubeName;


### Dimension Name ###

vDimName='Version';
vDimName1='Year';

### Subset Name ###
vSrcSubName='_tempSrc';
vTrgSubName='_tempTrg';

### View Name ###

vSrcViewName='_VersionTransfer';
vTrgViewName='_TrgView';

### Get the Source and Target Version for Version Transfer ###

vSrcVersion=pSrcVersion;
vTrgVersion=pTrgVersion;
vSrcYear=pSrcYear;
vTrgYear=pTrgYear;

IF(vSrcVersion@<>vTrgVersion);

### Variable for Counting the dimension in the cube ###

vCount=1;

### Loop that give the no of dimension in the specified cube ###

While(vCount<20);

IF(TABDIM(vCubeName,vCount)@<>'');
 vDimensionCount = vCount;
Endif;
IF(TABDIM(vCubeName,vCount) @= 'Version');
 vTarget = vCount;
Endif;
IF(TABDIM(vCubeName,vCount) @= 'Year');
vTarget1= vCount;
Endif;


vCount = vCount + 1;

End;

###  Creating Source View ###

IF(ViewExists(vCubeName,vSrcViewName)=1);
 ViewDestroy(vCubeName,vSrcViewName);
EndIf;
 ViewCreate(vCubeName,vSrcViewName);

###  Creating Target View ###

IF(ViewExists(vCubeName,vTrgViewName)=1);
 ViewDestroy(vCubeName,vTrgViewName);
EndIf;
 ViewCreate(vCubeName,vTrgViewName);

### Creating Source Version Subset  ###

IF(SubsetExists(vDimName,vSrcSubName)=1);
  SubsetDeleteAllElements(vDimName,vSrcSubName);
Else;
  SubsetCreate(vDimName,vSrcSubName);
EndIf;
SubsetElementInsert(vDimName,vSrcSubName,vSrcVersion,1);
ViewSubsetAssign(vCubeName,vSrcViewName,vDimName,vSrcSubName);

### Creating Source Year Subset  ###

IF(SubsetExists(vDimName1,vSrcSubName)=1);
 SubsetDeleteAllElements(vDimName1,vSrcSubName);
Else;
 SubsetCreate(vDimName1,vSrcSubName);
EndIf;
SubsetElementInsert(vDimName1,vSrcSubName,vSrcYear,1);
ViewSubsetAssign(vCubeName,vSrcViewName,vDimName1,vSrcSubName);


### Creating Target Version Subset ###

IF(SubsetExists(vDimName,vTrgSubName)=1);
  SubsetDeleteAllElements(vDimName,vTrgSubName);
Else;
  SubsetCreate(vDimName,vTrgSubName);
EndIf;
SubsetElementInsert(vDimName,vTrgSubName,pSrcVersion | '-' | pTrgVersion,1);
ViewSubsetAssign(vCubeName,vTrgViewName,vDimName, vTrgSubName);

### Creating Target Year Subset ###

IF(SubsetExists(vDimName1,vTrgSubName)=1);
SubsetDeleteAllElements(vDimName1,vTrgSubName);
Else;
SubsetCreate(vDimName1,vTrgSubName);
EndIf;
SubsetElementInsert(vDimName1,vTrgSubName,vTrgYear,1);
ViewSubsetAssign(vCubeName,vTrgViewName,vDimName1,vTrgSubName);

### ViewZeroOut Target View ###

ViewZeroOut(vCubeName,vTrgViewName);

### DataSource Defined ###

DataSourceType = 'VIEW';
DatasourceNameForServer = vCubeName;
DatasourceNameForClient = vCubeName;
DatasourceCubeView = vSrcViewName;

Else;

ProcessQuit;

Endif;
573,5

#****Begin: Generated Statements***
#****End: Generated Statements****


574,184

#****Begin: Generated Statements***
#****End: Generated Statements****

IF( vTarget=1);
v1=pSrcVersion | '-' | pTrgVersion;
ElseIf( vTarget=2);
v2=pSrcVersion | '-' | pTrgVersion;
ElseIf( vTarget=3);
v3=pSrcVersion | '-' | pTrgVersion;
ElseIf( vTarget=4);
v4=pSrcVersion | '-' | pTrgVersion;
ElseIf( vTarget=5);
v5=pSrcVersion | '-' | pTrgVersion;
ElseIf( vTarget=6);
v6=pSrcVersion | '-' | pTrgVersion;
ElseIf( vTarget=7);
v7=pSrcVersion | '-' | pTrgVersion;
ElseIf( vTarget=8);
v8=pSrcVersion | '-' | pTrgVersion;
ElseIf( vTarget=9);
v9=pSrcVersion | '-' | pTrgVersion;
ElseIf(vTarget=10);
v10=pSrcVersion | '-' | pTrgVersion;
ElseIf(vTarget=11);
v11=pSrcVersion | '-' | pTrgVersion;
ElseIf(vTarget=12);
v12=pSrcVersion | '-' | pTrgVersion;
ElseIf(vTarget=13);
v13=pSrcVersion | '-' | pTrgVersion;
ElseIf(vTarget=14);
v14=pSrcVersion | '-' | pTrgVersion;
Endif;

IF( vTarget1=1);
v1=vTrgYear;
ElseIf( vTarget1=2);
v2=vTrgYear;
ElseIf( vTarget1=3);
v3=vTrgYear;
ElseIf( vTarget1=4);
v4=vTrgYear;
ElseIf( vTarget1=5);
v5=vTrgYear;
ElseIf( vTarget1=6);
v6=vTrgYear;
ElseIf( vTarget1=7);
v7=vTrgYear;
ElseIf( vTarget1=8);
v8=vTrgYear;
ElseIf( vTarget1=9);
v9=vTrgYear;
ElseIf(vTarget1=10);
v10=vTrgYear;
ElseIf(vTarget1=11);
v11=vTrgYear;
ElseIf(vTarget1=12);
v12=vTrgYear;
ElseIf(vTarget1=13);
v13=vTrgYear;
ElseIf(vTarget1=14);
v14=vTrgYear;
Endif;

IF(vDimensionCount = 2);
IF(CellIsUpdateable(vCubeName,v1,v2) = 1);
IF( Value_is_String = 1);
CellPutS(SValue, vCubeName, v1, v2);
Else;
CellPutN(NValue, vCubeName, v1, v2);
EndIf;
EndIf;
ELSEIF(vDimensionCount = 3);
IF(CellIsUpdateable(vCubeName,v1,v2,v3) = 1);
IF( Value_is_String = 1);
CellPutS(SValue, vCubeName, v1, v2, v3);
Else;
CellPutN(NValue, vCubeName, v1, v2, v3);
EndIf;
EndIf;
ELSEIF(vDimensionCount = 4);
IF(CellIsUpdateable(vCubeName, v1,v2,v3,v4) = 1);
IF( Value_is_String = 1);
CellPutS(SValue, vCubeName, v1,v2,v3,v4);
Else;
CellPutN(NValue, vCubeName, v1,v2,v3,v4);
EndIf;
EndIf;
ELSEIF(vDimensionCount = 5);
IF(CellIsUpdateable(vCubeName, v1,v2,v3,v4,v5) = 1);
IF( Value_is_String = 1);
CellPutS(SValue, vCubeName, v1,v2,v3,v4,v5);
Else;
CellPutN(NValue, vCubeName, v1,v2,v3,v4,v5);
EndIf;
EndIf;
ELSEIF(vDimensionCount = 6);
IF(CellIsUpdateable(vCubeName, v1,v2,v3,v4,v5,v6) = 1);
IF( Value_is_String = 1);
CellPutS(SValue, vCubeName, v1,v2,v3,v4,v5,v6);
Else;
CellPutN(NValue, vCubeName, v1,v2,v3,v4,v5,v6);
EndIf;
EndIf;
ELSEIF(vDimensionCount = 7);
IF(CellIsUpdateable(vCubeName, v1,v2,v3,v4,v5,v6,v7) = 1);
IF( Value_is_String = 1);
CellPutS(SValue, vCubeName, v1,v2,v3,v4,v5,v6,v7);
Else;
CellPutN(NValue, vCubeName, v1,v2,v3,v4,v5,v6,v7);
Endif;
EndIf;

ELSEIF(vDimensionCount = 8);
IF(CellIsUpdateable(vCubeName, v1,v2,v3,v4,v5,v6,v7,v8) = 1);
IF( Value_is_String = 1);
CellPutS(SValue, vCubeName, v1,v2,v3,v4,v5,v6,v7,v8);
Else;
CellPutN(NValue, vCubeName, v1,v2,v3,v4,v5,v6,v7,v8);
EndIf;
EndIf;

ELSEIF(vDimensionCount = 9);
IF(CellIsUpdateable(vCubeName, v1,v2,v3,v4,v5,v6,v7,v8,v9) = 1);
IF( Value_is_String = 1);
CellPutS(SValue, vCubeName, v1,v2,v3,v4,v5,v6,v7,v8,v9);
Else;
CellPutN(NValue, vCubeName, v1,v2,v3,v4,v5,v6,v7,v8,v9);
EndIf;
EndIf;

ELSEIF(vDimensionCount = 10);
IF(CellIsUpdateable(vCubeName, v1,v2,v3,v4,v5,v6,v7,v8,v9,v10) = 1);
IF( Value_is_String = 1);
CellPutS(SValue, vCubeName, v1,v2,v3,v4,v5,v6,v7,v8,v9,v10);
Else;
CellPutN(NValue, vCubeName, v1,v2,v3,v4,v5,v6,v7,v8,v9,v10);
EndIf;
EndIf;

ELSEIF(vDimensionCount = 11);
IF(CellIsUpdateable(vCubeName, v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11) = 1);
IF( Value_is_String = 1);
CellPutS(SValue, vCubeName, v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11);
Else;
CellPutN(NValue, vCubeName, v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11);
EndIf;
EndIf;

ELSEIF(vDimensionCount = 12);
IF(CellIsUpdateable(vCubeName, v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12) = 1);
IF( Value_is_String = 1);
CellPutS(SValue, vCubeName, v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12);
Else;
CellPutN(NValue, vCubeName, v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12);
EndIf;
EndIf;

ELSEIF(vDimensionCount = 13);
IF(CellIsUpdateable(vCubeName, v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13) = 1);
IF( Value_is_String = 1);
CellPutS(SValue, vCubeName, v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13);
Else;
CellPutN(NValue, vCubeName, v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13);
EndIf;
EndIf;

ELSEIF(vDimensionCount = 14);
IF(CellIsUpdateable(vCubeName, v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13,v14) =1);
IF( Value_is_String = 1);
CellPutS(SValue, vCubeName, v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13,v14);
Else;
CellPutN(NValue, vCubeName, v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13,v14);
EndIf;
EndIf;


EndIf;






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
