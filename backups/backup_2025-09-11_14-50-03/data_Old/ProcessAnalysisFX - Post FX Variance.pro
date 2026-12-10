601,100
602,"ProcessAnalysisFX - Post FX Variance"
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
589,","
568,""""
570,View1
571,
569,0
592,0
599,1000
560,4
pVerSource
pYear
pPost
pCurTo
561,4
2
2
2
2
590,4
pVerSource,"Budget 2018"
pYear,"2015"
pPost,"Abu Dhabi"
pCurTo,"AUD"
637,4
pVerSource,"Input version to calculate FX Variance on"
pYear,"Input Year"
pPost,"Input Post"
pCurTo,"Input Currency converting to"
577,16
Versions
Currency
vYr
vMon
Company
SubAccounts
GL_Accounts
Subledger
BusUnits
Vendor
vSAS
vDM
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
572,278

#****Begin: Generated Statements***
#****End: Generated Statements****


#####Define Variables######
#Define Cube
CubeName = 'Opex Detail Analysis Cube';

#Set Cube Log Chnages
OldCubeLogChanges = CUBEGETLOGCHANGES(CubeName);
CUBESETLOGCHANGES(CubeName, 0);

#Define View Name
ViewNameFX =  'VE-' | CubeName | '-DataExtract' ;

#Define Scale Element
vSM = 'No Scale';

########Cleanup and Create View & subsets####################
###Define Target View###
#  Destroy previous views and subsets for forecast transfer
ViewDestroy (CubeName, ViewNameFX);
SubsetDestroy ('Versions', ViewNameFX);
SubsetDestroy ('Company', ViewNameFX);
SubsetDestroy ('Currency', ViewNameFX);
SubsetDestroy ('Fiscal Months', ViewNameFX);
SubsetDestroy ('Fiscal Years', ViewNameFX);
SubsetDestroy ('SubAccounts', ViewNameFX);
SubsetDestroy ('GL_Accounts', ViewNameFX);
SubsetDestroy ('BusUnits', ViewNameFX);
SubsetDestroy ('SubLedger', ViewNameFX);
SubsetDestroy ('Vendor', ViewNameFX);
SubsetDestroy ('Scale Measure', ViewNameFX);
SubsetDestroy ('Detail Measures', ViewNameFX);

# Create views and subsets for Export
#Create Version
SubsetCreate ('Versions', ViewNameFX);
SubsetElementInsert ( 'Versions',  ViewNameFX, pVerSource, 1);

#Create BusUnits
IF(pPost @= 'All Posts');
    sMDX = '{FILTER( {FILTER( {TM1SUBSETALL( [BusUnits] )}, [BusUnits].[PropertyStatus] = "Active")}, [BusUnits].[Post] <> " ")}';
ELSE;
    sMDX ='{TM1FILTERBYLEVEL( {FILTER( {TM1DRILLDOWNMEMBER( {TM1SUBSETALL( [BusUnits] )}, ALL, RECURSIVE )}, [BusUnits].[Post] ="' |  pPost | '")}, 0)}';
ENDIF;
SubsetCreatebyMDX(ViewNameFX, sMDX);

#Create Company
#Create Company
sMDX='{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Company] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX(ViewNameFX, sMDX);

#Create SubLedger
sMDX='{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [SubLedger] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX(ViewNameFX, sMDX);

#Create Vendor
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Vendor] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX(ViewNameFX, sMDX);

#Create currency
sMDX='{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Currency] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX( ViewNameFX, sMDX);

# create SubAccounts
sMDX='{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [SubAccounts] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX( ViewNameFX, sMDX);


#Create GL_Accounts
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [GL_Accounts] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX( ViewNameFX, sMDX);

# create year
SubsetCreate ('Fiscal Years', ViewNameFX);
SubsetElementInsert ( 'Fiscal Years',  ViewNameFX, pYear, 1);

#Create Months
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Months] )}, 0)}';
SubsetCreatebyMDX( ViewNameFX, sMDX);
 
# create Scale Measure
SubsetCreate ('Scale Measure', ViewNameFX);
SubsetElementInsert ( 'Scale Measure',  ViewNameFX, vSM , 1);

#Create Measure
velement='FX Variance';
SubsetCreate ('Detail Measures', ViewNameFX);
SubsetElementInsert ( 'Detail Measures',  ViewNameFX, velement, 1);

ViewCreate( CubeName, ViewNameFX);
ViewSubsetAssign (CubeName, ViewNameFX, 'Versions', ViewNameFX);
ViewSubsetAssign (CubeName, ViewNameFX, 'Currency', ViewNameFX);
ViewSubsetAssign (CubeName, ViewNameFX, 'Company', ViewNameFX);
ViewSubsetAssign (CubeName, ViewNameFX, 'SubLedger', ViewNameFX);
ViewSubsetAssign (CubeName, ViewNameFX, 'Vendor', ViewNameFX);
ViewSubsetAssign (CubeName, ViewNameFX, 'SubAccounts', ViewNameFX);
ViewSubsetAssign (CubeName, ViewNameFX, 'GL_Accounts', ViewNameFX);
ViewSubsetAssign (CubeName, ViewNameFX, 'Fiscal Years', ViewNameFX);
ViewSubsetAssign (CubeName, ViewNameFX, 'Fiscal Months', ViewNameFX);
ViewSubsetAssign (CubeName, ViewNameFX, 'BusUnits', ViewNameFX);
ViewSubsetAssign (CubeName, ViewNameFX, 'Scale Measure', ViewNameFX);
ViewSubsetAssign (CubeName, ViewNameFX, 'Detail Measures', ViewNameFX);

ViewRowDimensionSet(CubeName, ViewNameFX,  'Versions', 1);
ViewRowDimensionSet (CubeName, ViewNameFX, 'Currency', 2);
ViewRowDimensionSet (CubeName, ViewNameFX, 'Company', 3);
ViewRowDimensionSet(CubeName, ViewNameFX, 'Fiscal Years', 4);
ViewRowDimensionSet (CubeName, ViewNameFX, 'BusUnits', 5);
ViewRowDimensionSet (CubeName, ViewNameFX, 'GL_Accounts', 6);
ViewRowDimensionSet (CubeName, ViewNameFX, 'SubAccounts',7);
ViewRowDimensionSet (CubeName, ViewNameFX, 'Scale Measure',8);
ViewRowDimensionSet (CubeName, ViewNameFX, 'SubLedger',9);
ViewRowDimensionSet (CubeName, ViewNameFX, 'Vendor',10);
ViewRowDimensionSet (CubeName, ViewNameFX, 'Detail Measures',11);
ViewRowDimensionSet(CubeName, ViewNameFX, 'Fiscal Months',12);


ViewExtractSkipCalcsSet(CubeName, ViewNameFX, 0);
ViewExtractSkipZeroesSet(CubeName, ViewNameFX, 1);

# Set new views as the datasource:
    DatasourceNameForServer = CubeName;
    DatasourceCubeView = ViewNameFX;
ViewZeroOut(CubeName, ViewNameFX);

####Set Source View###
#  Destroy previous views and subsets for forecast transfer
ViewDestroy (CubeName, ViewNameFX);
SubsetDestroy ('Versions', ViewNameFX);
SubsetDestroy ('Company', ViewNameFX);
SubsetDestroy ('Currency', ViewNameFX);
SubsetDestroy ('Fiscal Months', ViewNameFX);
SubsetDestroy ('Fiscal Years', ViewNameFX);
SubsetDestroy ('SubAccounts', ViewNameFX);
SubsetDestroy ('GL_Accounts', ViewNameFX);
SubsetDestroy ('BusUnits', ViewNameFX);
SubsetDestroy ('SubLedger', ViewNameFX);
SubsetDestroy ('Vendor', ViewNameFX);
SubsetDestroy ('Scale Measure', ViewNameFX);
SubsetDestroy ('Detail Measures', ViewNameFX);

# Create views and subsets for Export
#Create Version
SubsetCreate ('Versions', ViewNameFX);
SubsetElementInsert ( 'Versions',  ViewNameFX, pVerSource, 1);

#Create BusUnits
IF(pPost @= 'All Posts');
    sMDX = '{FILTER( {FILTER( {TM1SUBSETALL( [BusUnits] )}, [BusUnits].[PropertyStatus] = "Active")}, [BusUnits].[Post] <> " ")}';
ELSE;
    sMDX ='{TM1FILTERBYLEVEL( {FILTER( {TM1DRILLDOWNMEMBER( {TM1SUBSETALL( [BusUnits] )}, ALL, RECURSIVE )}, [BusUnits].[Post] ="' |  pPost | '")}, 0)}';
ENDIF;
SubsetCreatebyMDX(ViewNameFX, sMDX);

#Create Company
sMDX='{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Company] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX(ViewNameFX, sMDX);

#Create SubLedger
sMDX='{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [SubLedger] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX(ViewNameFX, sMDX);

#Create Vendor
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Vendor] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX(ViewNameFX, sMDX);

#Create currency
sMDX='{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Currency] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX( ViewNameFX, sMDX);

# create SubAccounts
sMDX='{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [SubAccounts] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX( ViewNameFX, sMDX);


#Create GL_Accounts
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [GL_Accounts] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX( ViewNameFX, sMDX);

# create year
SubsetCreate ('Fiscal Years', ViewNameFX);
SubsetElementInsert ( 'Fiscal Years',  ViewNameFX, pYear, 1);

#Create Months
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Months] )}, 0)}';
SubsetCreatebyMDX( ViewNameFX, sMDX);
 
# create Scale Measure
SubsetCreate ('Scale Measure', ViewNameFX);
SubsetElementInsert ( 'Scale Measure',  ViewNameFX, vSM , 1);

#Create Measure
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Detail Measures] )}, 0)}';
SubsetCreatebyMDX( ViewNameFX, sMDX);


ViewCreate( CubeName, ViewNameFX);
ViewSubsetAssign (CubeName, ViewNameFX, 'Versions', ViewNameFX);
ViewSubsetAssign (CubeName, ViewNameFX, 'Currency', ViewNameFX);
ViewSubsetAssign (CubeName, ViewNameFX, 'Company', ViewNameFX);
ViewSubsetAssign (CubeName, ViewNameFX, 'SubLedger', ViewNameFX);
ViewSubsetAssign (CubeName, ViewNameFX, 'Vendor', ViewNameFX);
ViewSubsetAssign (CubeName, ViewNameFX, 'SubAccounts', ViewNameFX);
ViewSubsetAssign (CubeName, ViewNameFX, 'GL_Accounts', ViewNameFX);
ViewSubsetAssign (CubeName, ViewNameFX, 'Fiscal Years', ViewNameFX);
ViewSubsetAssign (CubeName, ViewNameFX, 'Fiscal Months', ViewNameFX);
ViewSubsetAssign (CubeName, ViewNameFX, 'BusUnits', ViewNameFX);
ViewSubsetAssign (CubeName, ViewNameFX, 'Scale Measure', ViewNameFX);
ViewSubsetAssign (CubeName, ViewNameFX, 'Detail Measures', ViewNameFX);

ViewRowDimensionSet(CubeName, ViewNameFX,  'Versions', 1);
ViewRowDimensionSet (CubeName, ViewNameFX, 'Currency', 2);
ViewRowDimensionSet (CubeName, ViewNameFX, 'Company', 3);
ViewRowDimensionSet(CubeName, ViewNameFX, 'Fiscal Years', 4);
ViewRowDimensionSet (CubeName, ViewNameFX, 'BusUnits', 5);
ViewRowDimensionSet (CubeName, ViewNameFX, 'GL_Accounts', 6);
ViewRowDimensionSet (CubeName, ViewNameFX, 'SubAccounts',7);
ViewRowDimensionSet (CubeName, ViewNameFX, 'Scale Measure',8);
ViewRowDimensionSet (CubeName, ViewNameFX, 'SubLedger',9);
ViewRowDimensionSet (CubeName, ViewNameFX, 'Vendor',10);
ViewRowDimensionSet (CubeName, ViewNameFX, 'Detail Measures',11);
ViewRowDimensionSet(CubeName, ViewNameFX, 'Fiscal Months',12);


ViewExtractSkipCalcsSet(CubeName, ViewNameFX, 0);
ViewExtractSkipZeroesSet(CubeName, ViewNameFX, 1);

# Set new views as the datasource:
    DatasourceNameForServer = CubeName;
    DatasourceCubeView = ViewNameFX;













































573,4

#****Begin: Generated Statements***
#****End: Generated Statements****

574,35

#****Begin: Generated Statements***
#****End: Generated Statements****

IF ( Lower(ATTRS('Detail Measures', vDM, 'CurrencyAdj' )) @<> 'yes' );
ItemSkip;
ENDIF;

#Define Variables
vBusUnitPost = ATTRS('BusUnits',BusUnits,'Post');
vCurFrom=ATTRS('Post',vBusUnitPost,'CurrencyCalc');
vEM = 'FX Variance' ;

#Calculate FX Variance by calculating Total Amount - Restatement for converted values

vCurrencyValue = CellGetN(CubeName, pVerSource, pCurTo,vYr,vMon,Company,SubAccounts,GL_Accounts,Subledger,BusUnits,Vendor,vSAS,'Total Amount');
vRestatementValue = CellGetN(CubeName, pVerSource, pCurTo,vYr,vMon,Company,SubAccounts,GL_Accounts,Subledger,BusUnits,Vendor,vSAS,'Restatement');

      IF (vRestatementValue <> 0);
              vFXVar = vCurrencyValue - vRestatementValue;
              CELLPUTN(vFXVar,CubeName,pVerSource,pCurTo,vYr,vMon,Company, SubAccounts, GL_Accounts,Subledger,BusUnits,Vendor,vSAS,vEM);
       ENDIF;


#testing output
IF (1=0);
vSysDTFile = DATE(now, 1);
DataSourceAsciiQuoteCharacter = '';
vLocation = '..\DataSources\Exports\';
vFilename1 = 'TestOutput.csv';
vFilename2 = 'ProcessFXCurElim' | vSysDTFile | '.csv';

ASCIIOUTPUT(vLocation|vFilename2,'orgvalue', NumberToString(vFXVar),  pVerSource, Company,'convfrom', vCurFrom,  'convto', pCurTo, vMon, vYr, SubAccounts, GL_Accounts, SubLedger, BusUnits, Vendor, vSAS, vDM);
ENDIF;

575,23

#****Begin: Generated Statements***
#****End: Generated Statements****

#Set Cube Log Changes
CUBESETLOGCHANGES(CubeName, OldCubeLogChanges);
CUBESETLOGCHANGES(CubeName, 1);

#  Destroy previous views and subsets for forecast transfer (in case they currently exist)
ViewDestroy (CubeName, ViewNameFX);
SubsetDestroy ('Versions', ViewNameFX);
SubsetDestroy ('Company', ViewNameFX);
SubsetDestroy ('Currency', ViewNameFX);
SubsetDestroy ('Fiscal Months', ViewNameFX);
SubsetDestroy ('Fiscal Years', ViewNameFX);
SubsetDestroy ('SubAccounts', ViewNameFX);
SubsetDestroy ('GL_Accounts', ViewNameFX);
SubsetDestroy ('BusUnits', ViewNameFX);
SubsetDestroy ('SubLedger', ViewNameFX);
SubsetDestroy ('Vendor', ViewNameFX);
SubsetDestroy ('Scale Measure', ViewNameFX);
SubsetDestroy ('Detail Measures', ViewNameFX);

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
