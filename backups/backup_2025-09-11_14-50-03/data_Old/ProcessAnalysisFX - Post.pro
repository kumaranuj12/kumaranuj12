601,100
602,"ProcessAnalysisFX - Post"
562,"VIEW"
586,"Opex Detail Analysis Cube"
585,"Opex Detail Analysis Cube"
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
570,Opex Detail Analysis Cube
571,
569,0
592,0
599,1000
560,5
pVersion
pYear
pPost
pCurrencyTo
pExtractCalc
561,5
2
2
2
2
2
590,5
pVersion,"Budget 2018"
pYear,"2018"
pPost,"All Posts"
pCurrencyTo,"AUD"
pExtractCalc,"No"
637,5
pVersion,"Input Source Version"
pYear,"Input Year"
pPost,"Input Post"
pCurrencyTo,"Input Currency to Convert To"
pExtractCalc,"Yes\No to trouble shoot"
577,16
vCo
Currency
BusUnits
GL_Accounts
SubAccounts
Subledger
Vendor
vSAS
vDM
vYr
Versions
vMon
Value
NVALUE
SVALUE
VALUE_IS_STRING
578,16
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
579,16
5
2
9
7
6
8
10
11
12
3
1
4
13
0
0
0
580,16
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
581,16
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
582,13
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
572,250

#****Begin: Generated Statements***
#****End: Generated Statements****

#Converts to one currency.  If client requires more then one currency to conversion then this needs to be re-evaluated.
#TI process will error out if there are no Companies with currency not equal to pCurrencyTo
#TI process will not zero out the view if the company selected has the same currency as the pCurrencyTo.

sProcessNm = getProcessName();
sView = 'VE-' | sProcessNm;
sSub = 'VE-' | sProcessNm;
sViewZero = 'VE-Zero' | sProcessNm;
sSubZero = 'VE-Zero' | sProcessNm;

#Define File path and name
vPath = CellGetS('Global Control', 'Export Folder', 'String');

vFileName = sProcessNm;
vFile= vPath|vFileName|'.csv';

vExtractCalc = IF( lower(pExtractCalc) @= 'yes', 0, 1);
TopRow=0;

cCube = 'Opex Detail Analysis Cube';

#Define Variables
vSM = 'No Scale';

OldCubeLogChanges = CUBEGETLOGCHANGES(cCube);
CUBESETLOGCHANGES(cCube, 0);

#Destroy previous views and subsets
#Delete View
IF(ViewExists(cCube, sView)=1);
     ViewDestroy(cCube, sView);
ENDIF;

IF(ViewExists(cCube, sViewZero)=1);
     ViewDestroy(cCube, sViewZero);
ENDIF;

# Delete Subsets
iDimCnt1 = 1;

WHILE(TABDIM(cCube, iDimCnt1)@<> '');
     vDim = TABDIM(cCube, iDimCnt1);
     IF(SubsetExists(vDim, sSub)=1);
          SubsetDestroy(vDim, sSub);
     ENDIF;
     iDimCnt1 = iDimCnt1 + 1;
END;

iDimCnt1 = 1;

WHILE(TABDIM(cCube, iDimCnt1)@<> '');
     vDim = TABDIM(cCube, iDimCnt1);
     IF(SubsetExists(vDim, sSubZero)=1);
          SubsetDestroy(vDim, sSubZero);
     ENDIF;
     iDimCnt1 = iDimCnt1 + 1;
END;

#Create views and subsets for Zero
#Create Version
SubsetCreate ('Versions', sSubZero);
SubsetElementInsert ('Versions',  sSubZero, pVersion, 1);

#######################End Process if currency is AUD or blank
IF(pPost @<> 'All Posts' & ATTRS('Post',pPost,'CurrencyCalc')@=pCurrencyTo);
  ProcessBreak;
EndIf;


#Create BusUnits
IF(pPost @= 'All Posts');
    sMDX = '{TM1FILTERBYLEVEL( {FILTER( {TM1SUBSETALL( [BusUnits] )}, [BusUnits].[PostFlag] = "Yes")}, 0)}';
Else;
    sMDX ='{TM1FILTERBYLEVEL( {FILTER( {TM1DRILLDOWNMEMBER( {TM1SUBSETALL( [BusUnits] )}, ALL, RECURSIVE )}, [BusUnits].[Post] ="' |  pPost | '")}, 0)}';
EndIf;
SubsetCreatebyMDX(sSubZero, sMDX);


#Create currency
SubsetCreate ('Currency', sSubZero);
SubsetElementInsert ('Currency',  sSubZero, pCurrencyTo, 1);

#Create Months
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Months] )}, 0)}';
SubsetCreatebyMDX(sSubZero, sMDX);

# create year
SubsetCreate ('Fiscal Years', sSubZero);
SubsetElementInsert ('Fiscal Years',  sSubZero, pYear, 1);

#Create Company
sMDX='{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Company] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX(sSubZero, sMDX);

#Create SubLedger
sMDX='{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [SubLedger] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX(sSubZero, sMDX);

# create SubAccounts
sMDX='{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [SubAccounts] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX(sSubZero, sMDX);

#Create GL_Accounts
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [GL_Accounts] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX(sSubZero, sMDX);

#Create Vendor
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Vendor] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX(sSubZero, sMDX);

# create Scale Measure
SubsetCreate ('Scale Measure', sSubZero);
SubsetElementInsert ('Scale Measure',  sSubZero, vSM , 1);

#Create Measure
sMDX = '{FILTER( {TM1SUBSETALL( [Detail Measures] )}, [Detail Measures].[CurrencyAdj] = "Yes")}';
SubsetCreatebyMDX(sSubZero, sMDX);

ViewCreate( cCube, sViewZero);

ViewSubsetAssign(cCube, sViewZero, 'Versions', sSubZero);
ViewSubsetAssign(cCube, sViewZero, 'Currency', sSubZero);
ViewSubsetAssign(cCube, sViewZero, 'Company', sSubZero);
ViewSubsetAssign(cCube, sViewZero, 'SubAccounts', sSubZero);
ViewSubsetAssign(cCube, sViewZero, 'GL_Accounts', sSubZero);
ViewSubsetAssign(cCube, sViewZero, 'SubLedger', sSubZero);
ViewSubsetAssign(cCube, sViewZero, 'Vendor', sSubZero);
ViewSubsetAssign(cCube, sViewZero, 'Fiscal Years', sSubZero);
ViewSubsetAssign(cCube, sViewZero, 'Fiscal Months', sSubZero);
ViewSubsetAssign(cCube, sViewZero, 'BusUnits', sSubZero);
ViewSubsetAssign(cCube, sViewZero, 'Scale Measure', sSubZero);
ViewSubsetAssign(cCube, sViewZero, 'Detail Measures', sSubZero);

ViewTitleDimensionSet(cCube, sViewZero, 'Versions');
ViewTitleDimensionSet(cCube, sViewZero, 'Currency');
ViewTitleDimensionSet(cCube, sViewZero, 'Fiscal Years');
ViewTitleDimensionSet(cCube, sViewZero, 'SubLedger');
ViewTitleDimensionSet(cCube, sViewZero, 'Vendor');
ViewTitleDimensionSet(cCube, sViewZero, 'Scale Measure');
ViewRowDimensionSet(cCube, sViewZero, 'Company', 1);
ViewRowDimensionSet(cCube, sViewZero, 'BusUnits', 2);
ViewRowDimensionSet(cCube, sViewZero, 'GL_Accounts', 3);
ViewRowDimensionSet(cCube, sViewZero, 'SubAccounts', 4);
ViewRowDimensionSet(cCube, sViewZero, 'Detail Measures', 5);
ViewColumnDimensionSet(cCube, sViewZero, 'Fiscal Months', 1);

#IF(pPost @<> 'All Posts' & pCurrencyTo @<> ATTRS('BusUnits', BusUnits, 'Currency') % pPost @= 'All Posts');
#     ViewZeroOut(cCube, sViewZero);
#ENDIF;

ViewSuppressZeroesSet(cCube, sViewZero, 1);

#Create Analysis Cube View and Subsets
#Create Version
SubsetCreate ('Versions', sSub);
SubsetElementInsert ('Versions',  sSub, pVersion, 1);

#Create BusUnits
IF(pPost @= 'All Posts');
    sMDX ='{TM1FILTERBYLEVEL( {FILTER( {TM1DRILLDOWNMEMBER( {TM1SUBSETALL( [BusUnits] )}, ALL, RECURSIVE )}, [BusUnits].[PostFlag] ="Yes")}, 0)}';
ELSE;
    sMDX ='{TM1FILTERBYLEVEL( {FILTER( {TM1DRILLDOWNMEMBER( {TM1SUBSETALL( [BusUnits] )}, ALL, RECURSIVE )}, [BusUnits].[Post] ="' |  pPost | '")}, 0)}';
ENDIF;
SubsetCreatebyMDX(sSub, sMDX);

#Create currency
sMDX= '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Currency] )}, 0)}';
SubsetCreatebyMDX(sSub, sMDX);

#Create Months
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Months] )}, 0)}';
SubsetCreatebyMDX(sSub, sMDX);

# create year
SubsetCreate ('Fiscal Years', sSub);
SubsetElementInsert ('Fiscal Years',  sSub, pYear, 1);

# create SubAccounts
sMDX='{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Company] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX(sSub, sMDX);

# create SubAccounts
sMDX='{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [SubAccounts] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX(sSub, sMDX);

# create SubLedger
sMDX='{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [SubLedger] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX(sSub, sMDX);

# create Vendor
sMDX='{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Vendor] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX(sSub, sMDX);

#Create GL_Accounts
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [GL_Accounts] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX(sSub, sMDX);


# create Scale Measure
SubsetCreate ('Scale Measure', sSub);
SubsetElementInsert ('Scale Measure',  sSub, vSM , 1);

#Create Measure
sMDX = '{FILTER( {TM1SUBSETALL( [Detail Measures] )}, [Detail Measures].[CurrencyAdj] = "Yes")}';
SubsetCreatebyMDX(sSub, sMDX);

ViewCreate(cCube, sView);
ViewSubsetAssign(cCube, sView, 'Versions', sSub);
ViewSubsetAssign(cCube, sView, 'Company', sSub);
ViewSubsetAssign(cCube, sView, 'Currency', sSub);
ViewSubsetAssign(cCube, sView, 'Fiscal Months', sSub);
ViewSubsetAssign(cCube, sView, 'Fiscal Years', sSub);
ViewSubsetAssign(cCube, sView, 'SubAccounts', sSub);
ViewSubsetAssign(cCube, sView, 'SubLedger', sSub);
ViewSubsetAssign(cCube, sView, 'Vendor', sSub);
ViewSubsetAssign(cCube, sView, 'GL_Accounts', sSub);
ViewSubsetAssign(cCube, sView, 'BusUnits', sSub);
ViewSubsetAssign(cCube, sView, 'Scale Measure', sSub);
ViewSubsetAssign(cCube, sView, 'Detail Measures', sSub);

ViewRowDimensionSet(cCube, sView, 'Versions', 1);
ViewRowDimensionSet(cCube, sView, 'Company', 2);
ViewRowDimensionSet(cCube, sView, 'Currency', 3);
ViewRowDimensionSet(cCube, sView, 'Fiscal Months',4);
ViewRowDimensionSet(cCube, sView, 'Fiscal Years', 5);
ViewRowDimensionSet(cCube, sView, 'SubAccounts', 6);
ViewRowDimensionSet(cCube, sView, 'GL_Accounts', 7);
ViewRowDimensionSet(cCube, sView, 'BusUnits', 8);
ViewRowDimensionSet(cCube, sView, 'SubLedger', 9);
ViewRowDimensionSet(cCube, sView, 'Vendor', 10);
ViewRowDimensionSet(cCube, sView, 'Scale Measure', 11);
ViewRowDimensionSet(cCube, sView, 'Analysis Measures',12);

ViewExtractSkipCalcsSet(cCube, sView, 1);
ViewExtractSkipZeroesSet(cCube, sView, 1);

ViewSuppressZeroesSet(cCube, sView, 1);

# Set new views as the datasource:
DatasourceNameForServer = cCube;
DatasourceCubeView = sView;





573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,33

#****Begin: Generated Statements***
#****End: Generated Statements****

vBusUnitPost = ATTRS('BusUnits',BusUnits,'Post');
vCurType = 'Opex';
vCM = 'Rate';

IF(1=1);
################################
#DimCnt1 = 1;
#WHILE(DIMSIZ('BusUnits') >=iDimCnt
#        IF(vBusUnitPost @= DIMNM('Post',iDimCnt1));


           vCurFrom = ATTRS('Post',vBusUnitPost,'CurrencyCalc');
           IF(vCurFrom@<>pCurrencyTo);
              vRate = CELLGETN('Currency Exchange Post Cube',pVersion,vBusUnitPost,vCurType,vCurFrom,pCurrencyTo,vMon,vYr,vCM);
              vConValue = (Value * vRate);
              CellPutN (vConValue,cCube,pVersion,pCurrencyTo,vYr,vMon,vCO, SubAccounts, GL_Accounts,Subledger,BusUnits,Vendor,vSAS,vDM);
           ELSE;
              vConValue = (Value);
              CellPutN (vConValue,cCube,pVersion,pCurrencyTo,vYr,vMon,vCO, SubAccounts, GL_Accounts,Subledger,BusUnits,Vendor,vSAS,vDM);
           ENDIF;
           ENDIF;


     #iDimCnt1 = iDimCnt1 + 1;
#END;


#ENDIF;

575,48

#****Begin: Generated Statements***
#****End: Generated Statements****


CUBESETLOGCHANGES(cCube, OldCubeLogChanges);
CUBESETLOGCHANGES(cCube, 1);


IF(1=1); 

IF(1 = vExtractCalc);

#Destroy previous views and subsets
#Delete View
IF(ViewExists(cCube, sView)=1);
     ViewDestroy(cCube, sView);
ENDIF;

IF(ViewExists(cCube, sViewZero)=1);
     ViewDestroy(cCube, sViewZero);
ENDIF;

#Delete Subsets
iDimCnt1 = 1;

WHILE(TABDIM(cCube, iDimCnt1)@<> '');
     vDim = TABDIM(cCube, iDimCnt1);
     IF(SubsetExists(vDim, sSub)=1);
          SubsetDestroy(vDim, sSub);
     ENDIF;
     iDimCnt1 = iDimCnt1 + 1;
END;

iDimCnt1 = 1;

WHILE(TABDIM(cCube, iDimCnt1)@<> '');
     vDim = TABDIM(cCube, iDimCnt1);
     IF(SubsetExists(vDim, sSubZero)=1);
          SubsetDestroy(vDim, sSubZero);
     ENDIF;
     iDimCnt1 = iDimCnt1 + 1;
END;

ENDIF;

EndIf;
 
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
