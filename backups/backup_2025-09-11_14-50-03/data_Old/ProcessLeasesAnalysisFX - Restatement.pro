601,100
602,"ProcessLeasesAnalysisFX - Restatement"
562,"VIEW"
586,"Leases Analysis Cube"
585,"Leases Analysis Cube"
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
570,Leases Analysis Source
571,
569,0
592,0
599,1000
560,5
pVersion
pYear
pCo
pCurrencyTo
pExtractCalc
561,5
2
2
2
2
2
590,5
pVersion,"Actuals"
pYear,"2018"
pCo,"All Companies"
pCurrencyTo,"USD"
pExtractCalc,"No"
637,5
pVersion,"Input Source Version"
pYear,"Input Year"
pCo,"Input Company"
pCurrencyTo,"Input Currency to Convert T0"
pExtractCalc,"Yes\No to trouble shoot"
577,15
Versions
Currency
vYr
vMon
vCo
SubAccounts
GL_Accounts
BusUnits
TenureID
vSAS
vLM
Value
NVALUE
SVALUE
VALUE_IS_STRING
578,15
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
579,15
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
0
0
0
580,15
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
581,15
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
582,12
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
572,241

#****Begin: Generated Statements***
#****End: Generated Statements****

#Converts to one currency.  If client requires more then one currency to conversion then this needs to be re-evaluated.
#Zeroout all data prior to recalculation of restatement (original values are picked up from the Total Amount Measure)

########Define Variables##########################
sProcessNm = getProcessName();
sView = 'VE-' | sProcessNm;
sSub = 'VE-' | sProcessNm;
sViewZero = 'VE-Zero' | sProcessNm;
sSubZero = 'VE-Zero' | sProcessNm;

#Define File path and name
vPath = CellGetS('Global Control', 'Export Folder', 'String');
vFileName = sProcessNm;
vFile= vPath|vFileName|'.csv';

#Set Extract Parameter
vExtractCalc = IF( lower(pExtractCalc) @= 'yes', 0, 1);
TopRow=0;

#Define Cube
cCube = 'Leases Analysis Cube';

#Define Variables
vSM = 'No Scale';

#Set Cube Log Changes
OldCubeLogChanges = CUBEGETLOGCHANGES(cCube);
CUBESETLOGCHANGES(cCube, 0);

##Time Stamp
vCurTimestamp = NOW() ;
vCurTime = TIMST (vCurTimestamp, '\Y\m\d') | '_' |  TIMST (vCurTimestamp , '\h\i\s') ;
vCurDate = TIMST (vCurTimestamp, '\Y\m\d') ;

#####Create Views & Subsets##############################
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

#Create currency
SubsetCreate ('Currency', sSubZero);
SubsetElementInsert ('Currency',  sSubZero, pCurrencyTo, 1);

# create year
SubsetCreate ('Fiscal Years', sSubZero);
SubsetElementInsert ('Fiscal Years',  sSubZero, pYear, 1);

#Create Months
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Months] )}, 0)}';
SubsetCreatebyMDX(sSubZero, sMDX);

#Create Company
IF(pCo @= 'All Companies') ;
    sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [Company] )}, 0)}, ASC)}}';
ELSE;
    sMDX = '{TM1FILTERBYPATTERN( {TM1SUBSETALL( [Company] )}, "' |  pCo | '")}';
ENDIF;
SubsetCreatebyMDX(sSubZero, sMDX);

# create SubAccounts
sMDX='{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [SubAccounts] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX(sSubZero, sMDX);

#Create GL_Accounts
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [GL_Accounts] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX(sSubZero, sMDX);

#Create BusUnits
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [BusUnits] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX(sSubZero, sMDX);

#Create Tenure ID
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [TenureID] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX(sSubZero, sMDX);

# create Scale Measure
SubsetCreate ('Scale Measure', sSubZero);
SubsetElementInsert ('Scale Measure',  sSubZero, vSM , 1);

#Create Measure
SubsetCreate ('Leases Measures', sSubZero);
SubsetElementInsert ('Leases Measures',  sSubZero, 'Restatement' , 1);

ViewCreate( cCube, sViewZero);

ViewSubsetAssign(cCube, sViewZero, 'Versions', sSubZero);
ViewSubsetAssign(cCube, sViewZero, 'Currency', sSubZero);
ViewSubsetAssign(cCube, sViewZero, 'Company', sSubZero);
ViewSubsetAssign(cCube, sViewZero, 'SubAccounts', sSubZero);
ViewSubsetAssign(cCube, sViewZero, 'GL_Accounts', sSubZero);
ViewSubsetAssign(cCube, sViewZero, 'Tenure ID', sSubZero);
ViewSubsetAssign(cCube, sViewZero, 'Fiscal Years', sSubZero);
ViewSubsetAssign(cCube, sViewZero, 'Fiscal Months', sSubZero);
ViewSubsetAssign(cCube, sViewZero, 'BusUnits', sSubZero);
ViewSubsetAssign(cCube, sViewZero, 'Scale Measure', sSubZero);
ViewSubsetAssign(cCube, sViewZero, 'Leases Measures', sSubZero);

ViewTitleDimensionSet(cCube, sViewZero, 'Versions');
ViewTitleDimensionSet(cCube, sViewZero, 'Currency');
ViewTitleDimensionSet(cCube, sViewZero, 'Fiscal Years');
ViewTitleDimensionSet(cCube, sViewZero, 'Tenure ID');
ViewTitleDimensionSet(cCube, sViewZero, 'Scale Measure');
ViewRowDimensionSet(cCube, sViewZero, 'Company', 1);
ViewRowDimensionSet(cCube, sViewZero, 'BusUnits', 2);
ViewRowDimensionSet(cCube, sViewZero, 'GL_Accounts', 3);
ViewRowDimensionSet(cCube, sViewZero, 'SubAccounts', 4);
ViewRowDimensionSet(cCube, sViewZero, 'Leases Measures', 5);
ViewColumnDimensionSet(cCube, sViewZero, 'Fiscal Months', 1);

ViewExtractSkipCalcsSet(cCube, sViewZero, 1);
ViewExtractSkipZeroesSet(cCube, sViewZero, 1);
ViewSuppressZeroesSet(cCube, sViewZero, 1);
ViewZeroOut(cCube, sViewZero);

#####Create Source View######
#Create Analysis Cube View and Subsets
#Create Version
SubsetCreate ('Versions', sSub);
SubsetElementInsert ('Versions',  sSub, pVersion, 1);


#Create currency
sMDX= '{ EXCEPT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [Currency] )}, 0)}, { [Currency].[' | pCurrencyTo |'] }) }';
SubsetCreatebyMDX(sSub, sMDX);

# create year
SubsetCreate ('Fiscal Years', sSub);
SubsetElementInsert ('Fiscal Years',  sSub, pYear, 1);

#Create Months
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Months] )}, 0)}';
SubsetCreatebyMDX(sSub, sMDX);

#Create Company
IF(pCo @= 'All Companies');
    sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Company] )} ) }, 0)}, ASC)}';
ELSE;
    sMDX = '{TM1FILTERBYPATTERN( {TM1SUBSETALL( [Company] )}, "' |  pCo | '")}';
ENDIF;
SubsetCreatebyMDX(sSub, sMDX);


# create SubAccounts
sMDX='{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [SubAccounts] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX(sSub, sMDX);

#Create GL_Accounts
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [GL_Accounts] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX(sSub, sMDX);

#Create BusUnits
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [BusUnits] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX(sSub, sMDX);

# create Tenure ID
sMDX='{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Tenure ID] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX(sSub, sMDX);

# create Scale Measure
SubsetCreate ('Scale Measure', sSub);
SubsetElementInsert ('Scale Measure',  sSub, vSM , 1);


#Create Measure
sMDX = '{TM1FILTERBYPATTERN( {TM1SUBSETALL( [Leases Measures] )}, "' |  'Lease Value' | '")}';
SubsetCreatebyMDX(sSub, sMDX);


ViewCreate(cCube, sView);
ViewSubsetAssign(cCube, sView, 'Versions', sSub);
ViewSubsetAssign(cCube, sView, 'Company', sSub);
ViewSubsetAssign(cCube, sView, 'Currency', sSub);
ViewSubsetAssign(cCube, sView, 'Fiscal Months', sSub);
ViewSubsetAssign(cCube, sView, 'Fiscal Years', sSub);
ViewSubsetAssign(cCube, sView, 'SubAccounts', sSub);
ViewSubsetAssign(cCube, sView, 'Tenure ID', sSub);
ViewSubsetAssign(cCube, sView, 'GL_Accounts', sSub);
ViewSubsetAssign(cCube, sView, 'BusUnits', sSub);
ViewSubsetAssign(cCube, sView, 'Scale Measure', sSub);
ViewSubsetAssign(cCube, sView, 'Leases Measures', sSub);


ViewTitleDimensionSet(cCube, sView, 'Versions');
ViewTitleDimensionSet(cCube, sView, 'Fiscal Years');
ViewTitleDimensionSet(cCube, sView, 'Scale Measure');
ViewRowDimensionSet(cCube, sView, 'BusUnits', 1);
ViewRowDimensionSet(cCube, sView, 'Company', 2);
ViewRowDimensionSet(cCube, sView, 'Fiscal Years', 3);
ViewRowDimensionSet(cCube, sView, 'SubAccounts', 4);
ViewRowDimensionSet(cCube, sView, 'GL_Accounts', 5);
ViewRowDimensionSet(cCube, sView, 'Tenure ID', 6);
ViewRowDimensionSet(cCube, sView, 'Currency', 7);
ViewRowDimensionSet(cCube, sView, 'Leases Measures',8); 
ViewColumnDimensionSet(cCube, sView, 'Fiscal Months', 1);


ViewExtractSkipCalcsSet(cCube, sView, 0);
ViewExtractSkipZeroesSet(cCube, sView, 1);
ViewSuppressZeroesSet(cCube, sView, 1);

# Set new views as the datasource:
DatasourceNameForServer = cCube;
DatasourceCubeView = sView;


573,5

#****Begin: Generated Statements***
#****End: Generated Statements****


574,39

#****Begin: Generated Statements***
#****End: Generated Statements****

###Define Variables
vCurFrom = ATTRS('Company', vCo, 'Currency' );
vCurType = 'Restatement';
vCM = 'Rate';
vAMR = 'Restatement';

###If currency from = currency to then multiply original value by 1 else multiply by value in the exchange rate cube
IF(vCurFrom @= pCurrencyTo);
     vRate = 1;
     vConValue = (Value * vRate);

ELSE;
     vRRate = CellgetN('Currency Exchange Cube', pVersion, vCo, vCurType, vCurFrom, pCurrencyTo, vMon, vYr,  vCM);
     vCRate = CellgetN('Currency Exchange Cube', pVersion, vCo, 'Opex', vCurFrom, pCurrencyTo, vMon, vYr,  vCM);
     vConValue = Value *  vRRate;
     CellPutN (vConValue, cCube, pVersion, pCurrencyTo, vYr, vMon, vCo, SubAccounts, GL_Accounts, BusUnits, TenureID, vSAS, vAMR);
ENDIF;

###Testing output extract
IF(1 = vExtractCalc);

IF(TopRow = 0);
     TopRow = 1;
     ASCIIOUTPUT(vFile, 'OrgValue', 'NewValue', 'Version', 'Company', 'ConvFrom', 'ConvTo', 'Month', 'Year', 'Sub', 'GLA','Tenure ID', 'BusUnits', 'Scale', 'Measure', 'Restate Rate', 'Cur Rate');
ENDIF;

     ASCIIOUTPUT(vFile, NumberToString(Value), NumberToString(vConValue), pVersion, vCo, vCurFrom, pCurrencyTo, vMon, pYear, SubAccounts, GL_Accounts,TenureID,BusUnits, vSAS, vCurType, NumberToString(vRRate), NumberToString(vCRate));
ENDIF;







575,50

#****Begin: Generated Statements***
#****End: Generated Statements****


#Set Cube Log Changes
CUBESETLOGCHANGES(cCube, OldCubeLogChanges);
CUBESETLOGCHANGES(cCube, 1);

#Set Extract and clear all views and subsets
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
