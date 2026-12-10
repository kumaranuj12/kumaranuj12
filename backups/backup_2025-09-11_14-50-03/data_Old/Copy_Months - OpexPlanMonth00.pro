601,100
602,"Copy_Months - OpexPlanMonth00"
562,"VIEW"
586,"Opex Detail Cube"
585,"Opex Detail Cube"
564,
565,"jrSZD6;XYpaod]cgPQ5g7h=SKgm?\y=R5P@T607:8J28huZqKk=oUJjGIww6zl7X58TsCN2a:xh=6;ghC=uhmqDo7mILZvzUbg\T=Nr?5^89Y2Pl]_MqNvcko?LmMn`NdErDzd@`?>>H4=bEumB>ina;Vo9S\27DQX]D\N^8Dzzp_\ZFWh1c13b=jJL1s4fh9K9nS8Fw"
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
570,All
571,
569,0
592,0
599,1000
560,2
pVersion
pYear
561,2
2
2
590,2
pVersion,"Budget"
pYear,"2020"
637,2
pVersion,"Source Version"
pYear,"Input year"
577,15
vFY
vFM
vCo
vSub
vGLA
vSL
vBU
vVend
vDM
vVer
vCur
vValue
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
3
4
5
6
7
8
9
10
11
1
2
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
572,202

#****Begin: Generated Statements***
#****End: Generated Statements****

# This process will copy the all the source Version values to another for the specified Year and range of Months
# Add the Target Version to the "Version_PM" dim first before executing this process

CUBESETLOGCHANGES('Opex Plan Cube', 0);

CubeName = 'Opex Detail Cube';
ViewNameSource = 'VE-' | CubeName | '-zSource M00' ;
ViewNameTarget =  'VE-' | CubeName | '-zLoad M00' ;
vCur = 'Local';
RC=0;

# delete view prior to creation
ViewDestroy (CubeName, ViewNameTarget);
SubsetDestroy ('Versions_PM', ViewNameTarget);
SubsetDestroy ('Currency_PM', ViewNameTarget);
SubsetDestroy ('Fiscal Years', ViewNameTarget);
SubsetDestroy ('Fiscal Months', ViewNameTarget);
SubsetDestroy ('Company', ViewNameTarget);
SubsetDestroy ('SubAccounts', ViewNameTarget);
SubsetDestroy ('GL_Accounts', ViewNameTarget);
SubsetDestroy ('Subledger', ViewNameTarget);
SubsetDestroy ('BusUnits', ViewNameTarget);
SubsetDestroy ('Vendor', ViewNameTarget);
SubsetDestroy ('Detail Measures', ViewNameTarget);

# Create views and subsets to Zero out

SubsetCreate ('Versions_PM', ViewNameTarget);
SubsetElementInsert ( 'Versions_PM',  ViewNameTarget, pVersion, 1);


#Create Company
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Company] )}, 0)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);


#Create currency
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Currency_PM] )}, 0)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);


#Create Fiscal Months
sMDX = '{[Fiscal Months].[M00]}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

# create year
sMDX = '{ [Fiscal Years].[' | pYear | '] }' ;
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create SubAccounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [SubAccounts] )}, 0)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create GL_Accounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [GL_Accounts] )}, 0)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create Vendor
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Vendor] )}, 0)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create SubLedger
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Subledger] )}, 0)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create BusUnits
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [BusUnits] )}, 0)}, ASC)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create Detail Measures
sMDX = ' {FILTER( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [Detail Measures] )}, 0)}, [Detail Measures].[MeasureType] = "Value")}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

ViewCreate( CubeName, ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Versions_PM', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Company', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Currency_PM', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Fiscal Months', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Fiscal Years', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'BusUnits', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'SubAccounts', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'GL_Accounts', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Vendor', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Subledger', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Detail Measures', ViewNameTarget);
ViewRowDimensionSet(CubeName, ViewNameTarget,  'Versions_PM', 1);
ViewRowDimensionSet (CubeName, ViewNameTarget, 'Company', 2);
ViewRowDimensionSet (CubeName, ViewNameTarget, 'Currency_PM', 3);
ViewRowDimensionSet(CubeName, ViewNameTarget, 'Years', 4);
ViewRowDimensionSet (CubeName, ViewNameTarget, 'BusUnits', 5);
ViewRowDimensionSet (CubeName, ViewNameTarget, 'SubAccounts', 6);
ViewRowDimensionSet (CubeName, ViewNameTarget, 'GL_Accounts',7);
ViewRowDimensionSet (CubeName, ViewNameTarget, 'Detail Measures',8);
ViewRowDimensionSet(CubeName, ViewNameTarget, 'Fiscal Months',9);
ViewRowDimensionSet(CubeName, ViewNameTarget, 'Vendor',10);
ViewRowDimensionSet(CubeName, ViewNameTarget, 'Subledger',11);

# Zero out the Target values
VIEWZEROOUT(CubeName, ViewNameTarget);

# create Source view to copy from
# Delete view prior to creating the source
ViewDestroy (CubeName, ViewNameSource);
SubsetDestroy ('Versions_PM', ViewNameSource);
SubsetDestroy ('Company', ViewNameSource);
SubsetDestroy ('Currency_PM', ViewNameSource);
SubsetDestroy ('Fiscal Months', ViewNameSource);
SubsetDestroy ('Fiscal Years', ViewNameSource);
SubsetDestroy ('SubAccounts', ViewNameSource);
SubsetDestroy ('GL_Accounts', ViewNameSource);
SubsetDestroy ('BusUnits', ViewNameSource);
SubsetDestroy ('Vendor', ViewNameSource);
SubsetDestroy ('Subledger', ViewNameSource);
SubsetDestroy ('Detail Measures', ViewNameSource);


# create Versions_PM
SubsetCreate ('Versions_PM', ViewNameSource);
SubsetElementInsert ( 'Versions_PM',  ViewNameSource, pVersion, 1);

#Create Company
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Company] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create currency
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Currency_PM] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

 

#Create Months
sMDX = '{DESCENDANTS([Fiscal Months].[Total Months])}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

# create year
sMDX = '{ [Fiscal Years].[' | pYear | '] }' ;
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create SubAccounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [SubAccounts] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create GL_Accounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [GL_Accounts] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create BusUnits
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [BusUnits] )}, 0)}, ASC)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create Vendor
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Vendor] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create Subledger
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Subledger] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create Plan Measures
sMDX = ' {FILTER( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [Detail Measures] )}, 0)}, [Detail Measures].[MeasureType] = "Value")}';
SubsetCreatebyMDX( ViewNameSource, sMDX);


# Create the Source view
ViewCreate( CubeName, ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Versions_PM', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Company', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Currency_PM', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Fiscal Months', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Fiscal Years', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'BusUnits', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'SubAccounts', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'GL_Accounts', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Vendor', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Subledger', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Detail Measures', ViewNameSource);
ViewRowDimensionSet(CubeName, ViewNameSource,  'Versions_PM', 1);
ViewRowDimensionSet (CubeName, ViewNameSource, 'Company', 2);
ViewRowDimensionSet (CubeName, ViewNameSource, 'Currency_PM', 3);
ViewRowDimensionSet(CubeName, ViewNameSource, 'Fiscal Months',4);
ViewRowDimensionSet(CubeName, ViewNameSource, 'Fiscal Years', 5);
ViewRowDimensionSet (CubeName, ViewNameSource, 'SubAccounts', 6);
ViewRowDimensionSet (CubeName, ViewNameSource, 'GL_Accounts',7);
ViewRowDimensionSet (CubeName, ViewNameSource, 'BusUnit_PMs', 8);
ViewRowDimensionSet (CubeName, ViewNameSource, 'Vendor',9);
ViewRowDimensionSet (CubeName, ViewNameSource, 'Subledger',10);
ViewRowDimensionSet (CubeName, ViewNameSource, 'Detail Measures',11);


ViewExtractSkipCalcsSet(CubeName, ViewNameSource, 0);
ViewExtractSkipZeroesSet(CubeName, ViewNameSource, 1);

# Set new views as the datasource:
    DatasourceNameForServer = CubeName;
    DatasourceCubeView = ViewNameSource;



573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,36

#****Begin: Generated Statements***
#****End: Generated Statements****

sFM = 'M00';

 


   IF(CELLISUPDATEABLE (CubeName, pVersion, vCur, pYear, sFM, vCO, vSub, vGLA,vSL, vBU,vVend, vDM)=1);
       nValue= CellGetN(CubeName,pVersion,vCur,pYear,'M01',vCO,vSub,vGLA,vSL,vBU,vVend,vDM)+
                     CellGetN(CubeName,pVersion,vCur,pYear,'M02',vCO,vSub,vGLA,vSL,vBU,vVend,vDM)+
                     CellGetN(CubeName,pVersion,vCur,pYear,'M03',vCO,vSub,vGLA,vSL,vBU,vVend,vDM)+
                     CellGetN(CubeName,pVersion,vCur,pYear,'M04',vCO,vSub,vGLA,vSL,vBU,vVend,vDM)+
                     CellGetN(CubeName,pVersion,vCur,pYear,'M05',vCO,vSub,vGLA,vSL,vBU,vVend,vDM)+
                     CellGetN(CubeName,pVersion,vCur,pYear,'M06',vCO,vSub,vGLA,vSL,vBU,vVend,vDM)+
                     CellGetN(CubeName,pVersion,vCur,pYear,'M07',vCO,vSub,vGLA,vSL,vBU,vVend,vDM)+
                     CellGetN(CubeName,pVersion,vCur,pYear,'M08',vCO,vSub,vGLA,vSL,vBU,vVend,vDM)+
                     CellGetN(CubeName,pVersion,vCur,pYear,'M09',vCO,vSub,vGLA,vSL,vBU,vVend,vDM)+
                     CellGetN(CubeName,pVersion,vCur,pYear,'M10',vCO,vSub,vGLA,vSL,vBU,vVend,vDM)+
                     CellGetN(CubeName,pVersion,vCur,pYear,'M11',vCO,vSub,vGLA,vSL,vBU,vVend,vDM)+
                     CellGetN(CubeName,pVersion,vCur,pYear,'M12',vCO,vSub,vGLA,vSL,vBU,vVend,vDM);

       CellPutN (nValue, CubeName, pVersion, vCur, pYear, sFM, vCO, vSub, vGLA,vSL, vBU,vVend, vDM);
ENDIF;
 

 

IF ( 1 = 1 );
IF ( RC= 0);
asciioutput ( '..\datasources\exports\CopyVersionVal.csv', 'TargetVersion', 'Co', 'Cur', 'FM',' TargetYear', 'Subs', 'GLAccts', 'BU','Vendor','Subledger', 'Detail Measures', 'Value'  );
RC = RC+ 1;
ENDIF;
asciioutput ('..\datasources\exports\CopyVersionVal.csv', pVersion, vCo, vCur,  vFM, pYear, vSub, vGLA, vBU, vVend,vSL,vDM, NumbertoString(vValue ) );
ENDIF;
575,36

#****Begin: Generated Statements***
#****End: Generated Statements****



CUBESETLOGCHANGES(CubeName, 1);

IF( 1 = 1);
ViewDestroy (CubeName, ViewNameSource);
SubsetDestroy ('Versions_PM', ViewNameSource);
SubsetDestroy ('Company', ViewNameSource);
SubsetDestroy ('Currency_PM', ViewNameSource);
SubsetDestroy ('Fiscal Months', ViewNameSource);
SubsetDestroy ('Fiscal Years', ViewNameSource);
SubsetDestroy ('SubAccounts', ViewNameSource);
SubsetDestroy ('GL_Accounts', ViewNameSource);
SubsetDestroy ('BusUnits', ViewNameSource);
SubsetDestroy ('Vendor', ViewNameSource);
SubsetDestroy ('Subledger', ViewNameSource);
SubsetDestroy ('Detail Measures', ViewNameSource);

ViewDestroy (CubeName, ViewNameTarget);
SubsetDestroy ('Versions_PM', ViewNameTarget);
SubsetDestroy ('Company', ViewNameTarget);
SubsetDestroy ('Currency_PM', ViewNameTarget);
SubsetDestroy ('Fiscal Months', ViewNameTarget);
SubsetDestroy ('Fiscal Years', ViewNameTarget);
SubsetDestroy ('SubAccounts', ViewNameTarget);
SubsetDestroy ('GL_Accounts', ViewNameTarget);
SubsetDestroy ('BusUnits', ViewNameTarget);
SubsetDestroy ('Vendor', ViewNameTarget);
SubsetDestroy ('Subledger', ViewNameTarget);
SubsetDestroy ('Detail Measures', ViewNameTarget);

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
