601,100
602,"LeaseCalc_IncrementalDifference"
562,"VIEW"
586,"Leases Cube"
585,"Leases Cube"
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
589,","
568,""""
570,VE-Leases Cube-zSource
571,
569,0
592,0
599,1000
560,1
pTargetVersion
561,1
2
590,1
pTargetVersion,"Forecast"
637,1
pTargetVersion,"Version"
577,10
Versions_PM
Currency
Attribute
Company
SubAccounts
GL_Accounts
BusUnits
TenureID
Measures
Value
578,10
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
579,10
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
580,10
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
581,10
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
582,10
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
572,201
#****Begin: Generated Statements***
#****End: Generated Statements****



###This code is for TA & DA to execute cycle panel jobs against contributor objects##
CubeLockOverride(1);
########################################################################

# Updated with multi level text required month select to be removed tmk

RC = 0;

vProcess = GetProcessName();
vPA = '}Processes';
AttrPutS('',vPA,vProcess,'Failure');

CubeName = 'Leases Cube';
ViewNameSource = 'VE-' | CubeName | '-zSource' ;
ViewNameTarget =  'VE-' | CubeName | '-zLoad' ;

vBaseYear = CellGetS('Global Control', 'Lease '|pTargetVersion|' Year', 'String'); 



CUBESETLOGCHANGES(CubeName, 0);

#  Destroy previous views and subsets for forecast transfer 

ViewDestroy (CubeName, ViewNameTarget);
SubsetDestroy ('Versions_PM', ViewNameTarget);
SubsetDestroy ('Currency_PM', ViewNameTarget);
SubsetDestroy ('Fiscal Month Year', ViewNameTarget);
SubsetDestroy ('Company', ViewNameTarget);
SubsetDestroy ('SubAccounts', ViewNameTarget);
SubsetDestroy ('GL_Accounts', ViewNameTarget);
SubsetDestroy ('BusUnits', ViewNameTarget);
SubsetDestroy ('Tenure ID', ViewNameTarget);
SubsetDestroy ('Leases Measures', ViewNameTarget);

sTargetVersion=pTargetVersion;
SubsetCreate ('Versions_PM', ViewNameTarget);
SubsetElementInsert ( 'Versions_PM',  ViewNameTarget, sTargetVersion, 1);

# Create Currency
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Currency_PM] )}, 0)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

sDim = 'Fiscal Month Year';

sMDX = '{ EXCEPT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Month Year] )}, 0)}, { [Fiscal Month Year].[Attribute] }) }';

#sMDX='{TM1FILTERBYLEVEL({TM1DRILLDOWNMEMBER({[' |sDim| '].['|vBaseYear|']:[' |sDim| '].['|pEndYear|']},ALL, RECURSIVE )},0)}';

SubsetCreatebyMDX( ViewNameTarget, sMDX);


# Create Company
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Company] )}, 0)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

# Create SubAccounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [SubAccounts] )}, 0)}';
SubsetCreatebyMDX(ViewNameTarget, sMDX);

# Create GL Accounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [GL_Accounts] )}, 0)}';
SubsetCreatebyMDX(ViewNameTarget, sMDX);

# Create BusUnits
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [BusUnits] )}, 0)}';
SubsetCreatebyMDX(ViewNameTarget, sMDX);

# Create Tenure ID


sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Tenure ID] )}, 0)}';
SubsetCreatebyMDX(ViewNameTarget, sMDX);

# Create Leases Measures

sMDXLease='{ [Leases Measures].[Incremental],[Leases Measures].[Incremental Base],[Leases Measures].[Incremental Rate]}';
SubsetCreatebyMDX(ViewNameTarget, sMDXLease);

#SubsetCreate ('Leases Measures', ViewNameTarget);
#SubsetElementInsert ( 'Leases Measures',  ViewNameTarget, 'Adjustment', 1);


ViewCreate( CubeName, ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Versions_PM', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Currency_PM', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Fiscal Month Year', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Company', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'SubAccounts', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'GL_Accounts', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'BusUnits', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Tenure ID', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Leases Measures', ViewNameTarget);
ViewRowDimensionSet(CubeName, ViewNameTarget,  'Versions_PM', 1);
ViewRowDimensionSet (CubeName, ViewNameTarget, 'Currency_PM', 2);
ViewRowDimensionSet (CubeName, ViewNameTarget, 'Fiscal Month Year', 3);
ViewRowDimensionSet(CubeName, ViewNameTarget, 'Company',4);
ViewRowDimensionSet(CubeName, ViewNameTarget, 'SubAccounts',5);
ViewRowDimensionSet(CubeName, ViewNameTarget, 'GL_Accounts',6);
ViewRowDimensionSet(CubeName, ViewNameTarget, 'BusUnits',7);
ViewRowDimensionSet(CubeName, ViewNameTarget, 'Tenure ID',8);
ViewRowDimensionSet (CubeName, ViewNameTarget, 'Leases Measures',9);

# Zero out the Target values
VIEWZEROOUT(CubeName, ViewNameTarget);

#Delete view to create source version 

ViewDestroy (CubeName, ViewNameSource);
SubsetDestroy ('Versions_PM', ViewNameSource);
SubsetDestroy ('Currency_PM', ViewNameSource);
SubsetDestroy ('Fiscal Month Year', ViewNameSource);
SubsetDestroy ('Company', ViewNameSource);
SubsetDestroy ('SubAccounts', ViewNameSource);
SubsetDestroy ('GL_Accounts', ViewNameSource);
SubsetDestroy ('BusUnits', ViewNameSource);
SubsetDestroy ('Tenure ID', ViewNameSource);
SubsetDestroy ('Leases Measures', ViewNameSource);

IF(sTargetVersion@='Budget');
	sMDX = '{ [Versions_PM].[Budget], [Versions_PM].[BudgetA1]}';
	SubsetCreatebyMDX( ViewNameSource, sMDX);
ELSEIF(sTargetVersion@='Forecast');

	sMDX ='{[Versions_PM].[Forecast], [Versions_PM].[ForecastA1]}';
	SubsetCreatebyMDX( ViewNameSource, sMDX);

ENDIF;


# Create Currency
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Currency_PM] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

# Create Fiscal Month Year
#sDim = 'Fiscal Month Year';

sMDX = '{ EXCEPT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Month Year] )}, 0)}, { [Fiscal Month Year].[Attribute] }) }';
SubsetCreatebyMDX( ViewNameSource, sMDX);


# Create Company
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Company] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

# Create SubAccounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [SubAccounts] )}, 0)}';
SubsetCreatebyMDX(ViewNameSource, sMDX);

# Create GL Accounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [GL_Accounts] )}, 0)}';
SubsetCreatebyMDX(ViewNameSource, sMDX);

# Create BusUnits
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [BusUnits] )}, 0)}';
SubsetCreatebyMDX(ViewNameSource, sMDX);

# Create Tenure ID

sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Tenure ID])}, 0)}';
SubsetCreatebyMDX(ViewNameSource, sMDX);

# Create Leases Measures
sMDXLease='{[Leases Measures].[Lease Value],[Leases Measures].[CostAmount],[Leases Measures].[Rate]}';
SubsetCreatebyMDX(ViewNameSource, sMDXLease);


# Create the Source view
ViewCreate( CubeName, ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Versions_PM', ViewNameSource);

ViewSubsetAssign (CubeName, ViewNameSource, 'Currency_PM', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Fiscal Month Year', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Company', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'SubAccounts', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'GL_Accounts', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'BusUnits', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Tenure ID', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Leases Measures', ViewNameSource);
ViewRowDimensionSet(CubeName, ViewNameSource,  'Versions_PM', 1);
ViewRowDimensionSet (CubeName, ViewNameSource, 'Currency_PM', 2);
ViewRowDimensionSet (CubeName, ViewNameSource, 'Fiscal Month Year', 3);
ViewRowDimensionSet(CubeName, ViewNameSource, 'Company',4);
ViewRowDimensionSet(CubeName, ViewNameSource, 'SubAccounts',5);
ViewRowDimensionSet(CubeName, ViewNameSource, 'GL_Accounts',6);
ViewRowDimensionSet(CubeName, ViewNameSource, 'BusUnits',7);
ViewRowDimensionSet(CubeName, ViewNameSource, 'Tenure ID',8);
ViewRowDimensionSet (CubeName, ViewNameSource, 'Leases Measures',9);

ViewExtractSkipCalcsSet(CubeName, ViewNameSource, 1);
ViewExtractSkipZeroesSet(CubeName, ViewNameSource, 1);

# Set new views as the datasource:
    DatasourceNameForServer = CubeName;
    DatasourceCubeView = ViewNameSource;

573,2
#****Begin: Generated Statements***
#****End: Generated Statements****
574,37
#****Begin: Generated Statements***
#****End: Generated Statements****

CubeName = 'Leases Cube';
IF (Measures@='Lease Value');
	sMeasures='Incremental';
ENDIF;

IF(Measures@='Rate');
	sMeasures='Incremental Rate';
ENDIF;

IF(Measures@='CostAmount');
	sMeasures='Incremental Base';
ENDIF;


IF (CellIsUpdateable(CubeName, pTargetVersion,Currency, Attribute, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, sMeasures)=1);

	IF( Versions_PM@='ForecastA1' % Versions_PM@='BudgetA1');
		nValue=Value;
	ELSEIF(Versions_PM@='Forecast' % Versions_PM@='Budget');
		nValue=nValue*-1;
	ENDIF;

	CellIncrementN (nValue, CubeName, pTargetVersion,Currency, Attribute, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, sMeasures); 
ENDIF;

# Copy Version Log
IF (RC = 0);
	asciioutput ( '..\datasources\exports\CopyVersion.csv', 'TargetVersion','Company','SubAccounts','GLAccounts','BusUnits','TenureID', 'LeasesMeasures','Value');
	RC = RC+ 1;
ENDIF;
asciioutput ( '..\datasources\exports\CopyVersion.csv', pTargetVersion, Company,SubAccounts,GL_Accounts,BusUnits,TenureID,Measures, numbertostring(Value));



575,34
#****Begin: Generated Statements***
#****End: Generated Statements****

CUBESETLOGCHANGES(CubeName, 1);

if (1=1);
ViewDestroy (CubeName, ViewNameSource);
SubsetDestroy ('Versions_PM', ViewNameSource);
SubsetDestroy ('Currency_PM', ViewNameSource);
SubsetDestroy ('Fiscal Month Year', ViewNameSource);
SubsetDestroy ('Company', ViewNameSource);
SubsetDestroy ('SubAccounts', ViewNameSource);
SubsetDestroy ('GL_Accounts', ViewNameSource);
SubsetDestroy ('BusUnits', ViewNameSource);
SubsetDestroy ('Tenure ID', ViewNameSource);
SubsetDestroy ('Leases Measures', ViewNameSource);

ViewDestroy (CubeName, ViewNameTarget);
SubsetDestroy ('Versions_PM', ViewNameTarget);
SubsetDestroy ('Currency_PM', ViewNameTarget);
SubsetDestroy ('Fiscal Month Year', ViewNameTarget);
SubsetDestroy ('Company', ViewNameTarget);
SubsetDestroy ('SubAccounts', ViewNameTarget);
SubsetDestroy ('GL_Accounts', ViewNameTarget);
SubsetDestroy ('BusUnits', ViewNameTarget);
SubsetDestroy ('Tenure ID', ViewNameTarget);
SubsetDestroy ('Leases Measures', ViewNameTarget);
endif;

ExecuteProcess('LeaseCalc_IncrementalDifference_text','ptargetversion',ptargetversion);

if (SubsetGetSize( 'GL_Accounts','Calculated-Account' ) >0);
	ExecuteProcess('LeaseCalcs_Calculated','pVersion',pTargetVersion,'pBusUnit','SH1','pMeasure','Incremental' );
endif;
576,_ParameterConstraints=e30=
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
