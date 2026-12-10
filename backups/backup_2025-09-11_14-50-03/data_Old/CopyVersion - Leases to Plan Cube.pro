601,100
602,"CopyVersion - Leases to Plan Cube"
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
570,VE-Leases Cube-CopyToAnalysis
571,
569,0
592,0
599,1000
560,4
pSourceVersion
pCompany
pSourceYear
pTargetYear
561,4
2
2
2
2
590,4
pSourceVersion,"forecast"
pCompany,"47700"
pSourceYear,"2019"
pTargetYear,"2019"
637,4
pSourceVersion,"Version to copy"
pCompany,"Company to copy"
pSourceYear,"Source Year"
pTargetYear,"Target Year"
577,10
Version
Currency
MOnthYear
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
2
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
VarType=32ColType=827
603,0
572,184
#****Begin: Generated Statements***
#****End: Generated Statements****

CubeName = 'Leases Cube';
ViewNameSource =  'VE-' | CubeName | '-CopyToAnalysis' ;
vSCur = 'Local';
ZCubeName = 'Opex Detail Cube';
ViewNameZero =  'VE-' | ZCubeName | '-ZeroOut' ;
vScale = 'No Scale';
vRecNo = 0;
vCurrencyTo=CellGetS('Global Control', 'Lease Currency Filter', 'String');
vFileName = 'LeasesToPlanCubeLoadText.csv';
vOuputLocationString = '..\DataSources\Exports\' | vFileName;
cSubLedger = CellGetN('Global Control', 'Client Subledger Type' ,'Value');
cVendor  = CellGetN('Global Control', 'Client Vendor Type' ,'Value');
CUBESETLOGCHANGES(zCubeName, 0);
CUBESETLOGCHANGES(CubeName, 0);

CubeLockOverride(1);

# create source view

#  Destroy previous views and subsets for forecast transfer
ViewDestroy (CubeName, ViewNameSource);
SubsetDestroy ('Versions_PM', ViewNameSource);
SubsetDestroy ('Company', ViewNameSource);
SubsetDestroy ('Currency_PM', ViewNameSource);
SubsetDestroy ('Fiscal Month Year', ViewNameSource);
SubsetDestroy ('SubAccounts', ViewNameSource);
SubsetDestroy ('GL_Accounts', ViewNameSource);
SubsetDestroy ('BusUnits', ViewNameSource);
SubsetDestroy ('Tenure ID', ViewNameSource);
SubsetDestroy ('LEases Measures', ViewNameSource);

# Create Source View

#Create Version

SubsetCreate ('Versions_PM', ViewNameSource);
SubsetElementInsert ( 'Versions_PM',  ViewNameSource, pSourceVersion, 1);

#Create Company
IF(pCompany @= 'All Companies' ) ;
    sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Company] )} ) }, 0)}, ASC)}';
ELSE;
    sMDX = '{TM1FILTERBYPATTERN( {TM1SUBSETALL( [Company] )}, "' |  pCompany | '")}';
ENDIF;
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create currency
SubsetCreate ('Currency_PM', ViewNameSource);
SubsetElementInsert ( 'Currency_PM',  ViewNameSource,'Local', 1);

#Create Months Year
sMDX='{ EXCEPT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Month Year] )}, 0)}, { [Fiscal Month Year].[Attribute] }) }';
SubsetCreatebyMDX(ViewNameSource, sMDX);

# Create SubAccounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [SubAccounts] )}, 0)}';
SubsetCreatebyMDX(ViewNameSource, sMDX);

# Create GL Accounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [GL_Accounts] )}, 0)}';
SubsetCreatebyMDX(ViewNameSource, sMDX);

# Create BusUnits
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [BUsUnits] )}, 0)}';
SubsetCreatebyMDX(ViewNameSource, sMDX);

# Create Tenure ID
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Tenure ID] )}, 0)}';
SubsetCreatebyMDX(ViewNameSource, sMDX);

# Create Leases Measures
sMDX = '{[Leases Measures].[Total Leases],[Leases Measures].[Commentary]}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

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

ViewExtractSkipCalcsSet(CubeName, ViewNameSource, 0);
ViewExtractSkipZeroesSet(CubeName, ViewNameSource, 1);

# Set new views as the datasource:
    DatasourceNameForServer = CubeName;
    DatasourceCubeView = ViewNameSource;


#------------------Create Zero out view 

#  Destroy previous views and subsets for forecast transfer (in case they currently exist)
ViewDestroy (ZCubeName, ViewNameZero);
SubsetDestroy ('Versions_PM', ViewNameZero);
SubsetDestroy ('Company', ViewNameZero);
SubsetDestroy ('Currency_PM', ViewNameZero);
SubsetDestroy ('Fiscal Months', ViewNameZero);
SubsetDestroy ('Fiscal Years', ViewNameZero);
SubsetDestroy ('SubAccounts', ViewNameZero);
SubsetDestroy ('GL_Accounts', ViewNameZero);
SubsetDestroy ('BusUnits', ViewNameZero);
SubsetDestroy ('Subledger', ViewNameZero);
SubsetDestroy ('Vendor', ViewNameZero);
SubsetDestroy ('Detail Measures', ViewNameZero);

# Create views and subsets for Export
#Create Version
SubsetCreate ('Versions_PM', ViewNameZero);
SubsetElementInsert ( 'Versions_PM',  ViewNameZero, pSourceVersion, 1);

#Create Company
IF(pCompany @= 'All Companies' ) ;
    sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Company] )} ) }, 0)}, ASC)}';
ELSE;
    sMDX = '{TM1FILTERBYPATTERN( {TM1SUBSETALL( [Company] )}, "' |  pCompany | '")}';
ENDIF;
SubsetCreatebyMDX( ViewNameZero, sMDX);

#Create currency
SubsetCreate ('Currency_PM', ViewNameZero);
SubsetElementInsert ( 'Currency_PM',  ViewNameZero,'Local', 1);

#Create Months
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Months] )}, 0)}';
SubsetCreatebyMDX( ViewNameZero, sMDX);

# create year
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Years] )}, 0)}';
SubsetCreatebyMDX( ViewNameZero, sMDX);

# create SubAccounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [SubAccounts] )}, 0)}';
SubsetCreatebyMDX( ViewNameZero, sMDX);

#Create GL_Accounts
sMDX = '{FILTER( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [GL_Accounts] )}, 0)}, [GL_Accounts].[Lease or FM Flag] = "L")}';
SubsetCreatebyMDX( ViewNameZero, sMDX);

#Create BusUnits
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [BUsUnits] )}, 0)}';
SubsetCreatebyMDX( ViewNameZero, sMDX);

#Create Subledger
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Subledger] )}, 0)}';
SubsetCreatebyMDX( ViewNameZero, sMDX);

#Create Vendor
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Vendor] )}, 0)}';
SubsetCreatebyMDX( ViewNameZero, sMDX);

#Create Measure
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Detail Measures] )}, 0)}';
SubsetCreatebyMDX( ViewNameZero, sMDX);

ViewCreate( ZCubeName, ViewNameZero);
ViewSubsetAssign (ZCubeName, ViewNameZero, 'Versions_PM', ViewNameZero);
ViewSubsetAssign (ZCubeName, ViewNameZero, 'Currency_PM', ViewNameZero);
ViewSubsetAssign (ZCubeName, ViewNameZero, 'Company', ViewNameZero);
ViewSubsetAssign (ZCubeName, ViewNameZero, 'Fiscal Years', ViewNameZero);
ViewSubsetAssign (ZCubeName, ViewNameZero, 'Fiscal Months', ViewNameZero);
ViewSubsetAssign (ZCubeName, ViewNameZero, 'SubAccounts', ViewNameZero);
ViewSubsetAssign (ZCubeName, ViewNameZero, 'GL_Accounts', ViewNameZero);
ViewSubsetAssign (ZCubeName, ViewNameZero, 'BusUnits', ViewNameZero);
ViewSubsetAssign (ZCubeName, ViewNameZero, 'Subledger', ViewNameZero);
ViewSubsetAssign (ZCubeName, ViewNameZero, 'Vendor', ViewNameZero);
ViewSubsetAssign (ZCubeName, ViewNameZero, 'Detail Measures', ViewNameZero);

ViewZeroOut(ZCubeName, ViewNameZero);
573,6
#****Begin: Generated Statements***
#****End: Generated Statements****




574,80
#****Begin: Generated Statements***
#****End: Generated Statements****



vFMorLease=AttrS('GL_Accounts', GL_Accounts,'Lease or FM Flag');
IF(vFMorLease@<>'L');
	itemskip;
ENDIF;



vMeasureType = DType('Leases Measures', Measures);
vMonth='M'|AttrS('Fiscal Month Year', MonthYear, 'Month');

sDim='Fiscal Month Year';
IF(pSourceVersion@='Forecast' % pSourceVersion@='Actuals');
	sYear=AttrS(sDim, ElPar(sDim,MonthYear,1), 'YearCalendarF');	
ELSE;
	sYear=AttrS(sDim, ElPar(sDim,MonthYear,1), 'YearCalendar');
ENDIF;

########################################

if (cSubLedger=0);
	vSubledger = 'All Subledger and other';
else;
	IF(DIMIX('Subledger',TenureID)<>0);
		vSubledger=TenureID;
	ELSE;
	
		vSubledger = ATTRS('Tenure ID',TenureID, 'TenureKeyAlias');
    	vLong = long(vSubLedger);
    	vSubledger = SUBST(vSubledger, 5,vlong-4);
    	IF(DIMIX('Subledger',TenureID)=0);
			vSubledger='NA';
    	endif;
	ENDIF;
endif;

if (cVendor = 0);
	vVendor='All Vendor and Other';
else;
	vVendor = 'NA';
endif;

If(Measures@='Commentary');
	vMeasures='Assumptions';
ELSEIF(Measures@='Total Leases');
	vMeasures='Value';
ELSE;
	itemskip;
ENDIF;


########################################       

# Copy from source Version to Target Version
IF (vMeasureType @='S' & CellIsUpdateable(ZCubeName, pSourceVersion, Currency, sYear, vMonth, Company, SubAccounts, GL_Accounts, vSubledger, BusUnits, vVendor, vMeasures)=1);
	CellPutS (Value, ZCubeName, pSourceVersion, Currency, sYear, vMonth, Company, SubAccounts, GL_Accounts,  vSubledger, BusUnits, vVendor, vMeasures);

ELSEIF (vMeasureType@='C' & CellIsUpdateable(ZCubeName, pSourceVersion, Currency, sYear,vMonth, Company, SubAccounts, GL_Accounts, vSubledger, BusUnits, vVendor, vMeasures)=1);
	ValueN = StringToNumber(Value);
	CellIncrementN (ValueN, ZCubeName, pSourceVersion, Currency, sYear, vMonth,Company, SubAccounts, GL_Accounts,  vSubledger, BusUnits, vVendor, vMeasures);
ENDIF;


IF ( 1=1);
IF (vRecNo = 0 );

      ASCIIOUTPUT(vOuputLocationString,'Version','Company','Currency','Fiscal Months','FiscalYear','Sub Account','GL Account', 'BusUnit', 'Subledger', 'Vendor', 'Measure', 'Value' );

ENDIF;

     ASCIIOUTPUT(vOuputLocationString,pSourceVersion,Company,Currency,vMonth, pTargetYear, SUbAccounts, Gl_Accounts, BusUnits, vSubledger, vVendor, vMeasures);


ENDIF;

vRecNo = vRecNo + 1;
575,34
#****Begin: Generated Statements***
#****End: Generated Statements****


CUBESETLOGCHANGES(CubeName, 1);
CUBESETLOGCHANGES(zCubeName, 1);


#  Destroy previous views and subsets for forecast transfer
ViewDestroy (CubeName, ViewNameSource);
SubsetDestroy ('Versions_PM', ViewNameSource);
SubsetDestroy ('Company', ViewNameSource);
SubsetDestroy ('Currency_PM', ViewNameSource);
SubsetDestroy ('Fiscal Month Year', ViewNameSource);
SubsetDestroy ('SubAccounts', ViewNameSource);
SubsetDestroy ('GL_Accounts', ViewNameSource);
SubsetDestroy ('BusUnits', ViewNameSource);
SubsetDestroy ('Tenure ID', ViewNameSource);
SubsetDestroy ('LEases Measures', ViewNameSource);

ViewDestroy (ZCubeName, ViewNameZero);
SubsetDestroy ('Versions', ViewNameZero);
SubsetDestroy ('Company', ViewNameZero);
SubsetDestroy ('Currency', ViewNameZero);
SubsetDestroy ('Fiscal Months', ViewNameZero);
SubsetDestroy ('Fiscal Years', ViewNameZero);
SubsetDestroy ('SubAccounts', ViewNameZero);
SubsetDestroy ('GL_Accounts', ViewNameZero);
SubsetDestroy ('BusUnits', ViewNameZero);
SubsetDestroy ('Subledger', ViewNameZero);
SubsetDestroy ('Vendor', ViewNameZero);
SubsetDestroy ('Detail Measures', ViewNameZero);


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
