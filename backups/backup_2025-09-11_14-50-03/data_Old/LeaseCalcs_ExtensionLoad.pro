601,100
602,"LeaseCalcs_ExtensionLoad"
562,"VIEW"
586,"Leases Cube"
585,"Leases Cube"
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
570,VE-Leases Cube-zSource
571,Level0
569,0
592,0
599,1000
560,2
pVersion
pNode
561,2
2
2
590,2
pVersion,"Forecast"
pNode,"AL1"
637,2
pVersion,""
pNode,""
577,13
Version
Company
Currency
MOnth_Attr
TenureID
SubAccounts
GL_Accounts
BusUnits
Measures
Value
NVALUE
SVALUE
VALUE_IS_STRING
578,13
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
579,13
1
4
2
3
8
5
6
7
9
10
0
0
0
580,13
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
581,13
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
572,232
#****Begin: Generated Statements***
#****End: Generated Statements****

###This code is for TA & DA to execute cycle panel jobs against contributor objects##
CubeLockOverride(1);
########################################################################

Version=pVersion;

vDim='Tenure ID';
TenureDim='TenureID';
TenureAttrCube='}ElementAttributes_Tenure ID';
LeasesCube='Leases Cube';
FixedRatesCube='Leases Fixed Rates';
PortfolioAssumptionsCube='Leases Portfolio Assumptions';
ExtensionCube='Leases Extension Options';
CalendarCube='Calendar Cube';
Month_Attribute='Attribute';
sDim_Year='Fiscal Month Year';	

cProcess = GETPROCESSNAME ;
cubMessages = '}ElementAttributes_}Processes';
elmFailureMessage = 'Failure' ;
CellPutS('',cubMessages,cProcess,elmfailureMessage);

##########################################

#Base Date
sFcstDate='2020-06-30';
nFcstYear=StringtoNumber(Subst(sFcstDate, 1, 4 ));
nFcstMonth=StringtoNumber(Subst(sFcstDate, 6, 2 ));


sExtensionOption_1='Market';
sExtensionOption_2='Market';
sBudgetEndDate='2030-06-30';

#############################################

User=TM1User();

sDim = '}Groups';
nMax = DIMSIZ(sDim);
nCtr = 1;
WHILE(nCtr <= nMax);
	sGroup = DIMNM(sDim, nCtr);
	sSet=CellGetS('}ClientGroups',User,sGroup);
	IF(sSet@<>'' & SCAN('EC',sGroup)<>0);
			vMessage='Recalculate Leases is not an available feature for your group.';
			CellPutS(vMessage,cubMessages,cProcess,elmfailureMessage);
			ProcessQuit;
	ENDIF;
	nCtr = nCtr + 1;
END;

#########################################


	
sBudget=CellGetS('Global Control', 'Lease Load Budget File', 'String');
sForecast=CellGetS('Global Control', 'Lease Load Forecast File', 'String');

IF(pVersion@='Budget' & sBudget@='Yes');
	vMessage='Process failed: Leases values for Budget are updated through file.';
	CellPutS(vMessage,cubMessages,cProcess,elmfailureMessage);
	ProcessQuit;
ELSEIF(pVersion@='Forecast' & sForecast@='Yes');
	vMessage='Process failed: Leases values for Forecast are updated through file.';
	CellPutS(vMessage,cubMessages,cProcess,elmfailureMessage);
	ProcessQuit;
ENDIF;

IF(pVersion@='Forecast');
	nBaseYear=StringtoNumber(CellGetS('Global Control','Lease Forecast Year','String'));
	nBasePeriod=StringtoNumber(DimensionElementPrincipalName('Calendar Months', AttrS('Fiscal Months','M01','DisplayName')));
	nBasePeriodYear=Stringtonumber(AttrS('Fiscal Month Year','M01 Y01','YearCalendarF'));
ELSEIF(pVersion@='Budget');
	nBaseYear=StringtoNumber(CellGetS('Global Control','Lease Budget Year','String'));
	nBasePeriod=StringtoNumber(DImensionELementPrincipalName('Calendar Months',AttrS('Fiscal Months','M01','DisplayName')));
	nBasePeriodYear=Stringtonumber(AttrS('Fiscal Month Year','M01 Y01','YearCalendar'));
ENDIF;


sSub=CellGetS('Global Control', 'Client SubAcct Type', 'String');

## Set up view for zeroing at Data ##
CubeName=LeasesCube;
ViewNameTarget =  'VE-' | CubeName | '-zLoad' ;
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

# Create views and subsets to Zero out
SubsetCreate ('Versions_PM', ViewNameTarget);
SubsetElementInsert ( 'Versions_PM',  ViewNameTarget, Version, 1);

#Create Cuurency
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Currency_PM] )}, 0)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create Fiscal Month Years
SubsetCreate ('Fiscal Month Year', ViewNameTarget);
SubsetElementInsert ( 'Fiscal Month Year',  ViewNameTarget, 'Attribute', 1);

#Create Company
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Company] )}, 0)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create SubAccounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [SubAccounts] )}, 0)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create SubAccounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [GL_Accounts] )}, 0)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create BusUnits_Leases
sMDX='{TM1FILTERBYLEVEL({TM1DRILLDOWNMEMBER( {[BusUnits].['|pNode|']}, ALL, RECURSIVE ) }] , 0)} ';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create Tenure
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [Tenure ID] )}, 0)}, ASC)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create Lease Measures
SubsetCreate ('Leases Measures', ViewNameTarget);
SubsetElementInsert('Leases Measures', ViewNameTarget, 'ExtensionOption', 0);
SubsetElementInsert('Leases Measures', ViewNameTarget, 'BudgetEndDate', 0);


#Create View
ViewCreate( CubeName, ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Versions_PM', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Currency_PM', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'FIscal Month Year', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Company', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'SubAccounts', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'GL_Accounts', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'BusUnits', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Tenure ID', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Leases Measures', ViewNameTarget);

ViewZeroOut(CubeName, ViewNameTarget);


# create Source view to copy from
CubeName=LeasesCube;
ViewNameSource =  'VE-' | CubeName | '-zSource' ;
# Delete view prior to creating the source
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

# create Versions_PM
SubsetCreate ('Versions_PM', ViewNameSource);
SubsetElementInsert ( 'Versions_PM',  ViewNameSource, Version, 1);

#Create currency
SubsetCreate ('Currency_PM', ViewNameSource);
SubsetElementInsert ( 'Currency_PM',  ViewNameSource, 'Local', 1);

#Create Company
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Company] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create fiscal months
SubsetCreate ('Fiscal Month Year', ViewNameSource);
SubsetElementInsert ( 'Fiscal Month Year',  ViewNameSource, 'Attribute', 1);

#Create SubAccounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [SubAccounts] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create GL_Accounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [GL_Accounts] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create BusUnits_Leases
sMDX='{TM1FILTERBYLEVEL({TM1DRILLDOWNMEMBER( {[BusUnits].['|pNode|']}, ALL, RECURSIVE ) }] , 0)} ';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create Tenure
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Tenure ID] )}, 0)}}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create Lease Measures
SubsetCreate ('Leases Measures', ViewNameSource);
SubsetElementInsert ( 'Leases Measures',  ViewNameSource, 'Cost Amount', 1);


# Create the Source view
ViewCreate( CubeName, ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Versions_PM', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Company', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Currency_PM', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Fiscal Month Year', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Tenure ID', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'BusUnits', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'SubAccounts', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'GL_Accounts', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Leases Measures', ViewNameSource);
ViewRowDimensionSet(CubeName, ViewNameSource,  'Versions_PM', 1);
ViewRowDimensionSet (CubeName, ViewNameSource, 'Company', 2);
ViewRowDimensionSet (CubeName, ViewNameSource, 'Currency_PM', 3);
ViewRowDimensionSet(CubeName, ViewNameSource, 'Fiscal Month Year',4);
ViewRowDimensionSet(CubeName, ViewNameSource, 'Tenure ID', 5);
ViewRowDimensionSet (CubeName, ViewNameSource, 'SubAccounts', 6);
ViewRowDimensionSet (CubeName, ViewNameSource, 'GL_Accounts',7);
ViewRowDimensionSet (CubeName, ViewNameSource, 'BusUnits', 8);
ViewRowDimensionSet (CubeName, ViewNameSource, 'Leases Measures',9);


ViewExtractSkipCalcsSet(CubeName, ViewNameSource, 1);
ViewExtractSkipZeroesSet(CubeName, ViewNameSource, 1);

DatasourceNameForServer = CubeName;
DatasourceCubeView = ViewNameSource;

573,2
#****Begin: Generated Statements***
#****End: Generated Statements****
574,89
#****Begin: Generated Statements***
#****End: Generated Statements****

#****End: Generated Statements****t

############################# Tenure Attributes ########################################

EventType=AttrS(vDim, TenureID, 'EventType');
BudgetRegion=AttrS(TenureDim, TenureID, 'Budget Region');
BudgetBuildingType=AttrS(TenureDim, TenureID, 'BUType');
CostCategoryType=CellGetS('Leases Cube', Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BUsUnits, TenureID, 'CostCategoryType');
TenureType=AttrS(TenureDim, TenureID, 'TenureType');
LeaseType=AttrS(TenureDim, TenureID, 'LeaseType');
EventType=AttrS(TenureDim, TenureID, 'EventType');
vGLACategory = ATTRS('GL_Accounts', GL_Accounts, 'Global Assumption GLA Category');
TermStatus=CellGetS(LeasesCube, Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BUsUnits, TenureID, 'TermStatus');
TenureStatus=CellGetS(LeasesCube, Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BUsUnits, TenureID, 'TenureStatus');
ExtensionOption= CellGetS('Leases Cube', Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BUsUnits, TenureID, 'ExtensionOption');

sCostEndDate= CellGetS(LeasesCube, Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BUsUnits, TenureID, 'CostEndDate');
nCostEndYear=StringtoNumber(SubSt(sCostEndDate, 1, 4));
nCostEndMonth=StringtoNumber(SubSt(sCostEndDate,6 , 2));
sLeaseEndDate=AttrS(TenureDim, TenureID, 'LeaseEndDate');
nLeaseEndYear=StringtoNumber(SubSt(sLeaseEndDate, 1, 4));
nLeaseEndMonth=StringtoNumber(SubSt(sLeaseEndDate,6 , 2));
sLeaseEndYear=SubSt(sLeaseEndDate, 1, 4);
sLeaseEndMonth=SubSt(sLeaseEndDate,6 , 2);

sLeaseStartDate=AttrS(vDim, TenureID, 'LeaseStartDate');
nLeaseStartYear=StringtoNumber(Subst(sLeaseStartDate, 1, 4 ));
nLeaseStartMonth=StringtoNumber(Subst(sLeaseStartDate, 6, 2 ));
sLeaseStartYear=Subst(sLeaseStartDate, 1, 4 );
sLeaseStartMonth=Subst(sLeaseStartDate, 6, 2 );



IF(TermStatus@='' % Eventtype@='' % sCostEndDate@='' % sLeaseEndDate@='' % sLeaseStartDate@='' % 
	TenureStatus@='Disposed');

		itemskip;
ENDIF;

## IF termstatus is standard can be calculated
IF (TermStatus@='Standard' % TermStatus@='Month to Month' % TermStatus@='Holdover');

	IF (TermStatus@='Standard' % TermStatus@='Month to Month');

		IF(sLeaseEndDate@=sCostEndDate % nLeaseEndYear<nCostEndYear % (nLeaseEndYear=nCostEndYear & nLeaseEndMonth<=nCostEndMonth));
			sLeaseEndDate= CellGetS(LeasesCube, Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BUsUnits, TenureID, 'CostEndDate');
			nLeaseEndYear=StringtoNumber(SubSt(sCostEndDate, 1, 4));
			nLeaseEndMonth=StringtoNumber(SubSt(sCostEndDate,6 , 2));
		ELSEIF(nLeaseEndYear>nCostEndYear % (nLeaseEndYear=nCostEndYear & nLeaseEndMonth>nCostEndMonth));
        			IF(ExtensionOption@='' % ExtensionOption@='Disposed');
            				sLeaseEndDate= CellGetS(LeasesCube, Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BUsUnits, TenureID, 'CostEndDate');
				nLeaseEndYear=StringtoNumber(SubSt(sCostEndDate, 1, 4));
				nLeaseEndMonth=StringtoNumber(SubSt(sCostEndDate,6 , 2));
            			ENDIF;
        		ELSE;
        			itemskip;
		ENDIF;
        
	ELSEIF(TermStatus@='Holdover');
    		sLeaseEndDate= CellGetS(LeasesCube, Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BUsUnits, TenureID, 'CostEndDate');
		nLeaseEndYear=StringtoNumber(SubSt(sCostEndDate, 1, 4));
		nLeaseEndMonth=StringtoNumber(SubSt(sCostEndDate,6 , 2));
	ENDIF;

	
	IF(nLeaseEndYear>nFcstYear);
    	IF(termStatus@='Holdover');
        	CellPutS(sExtensionOption_2,LeasesCube, Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BUsUnits, TenureID, 'ExtensionOPtion');
		ELSE;
			CellPutS(sExtensionOption_1,LeasesCube, Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BUsUnits, TenureID, 'ExtensionOPtion');
        ENDIF;
		CellPutS(sBudgetEndDate,LeasesCube, Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BUsUnits, TenureID, 'BudgetEndDate');
	ELSEIF(nLeaseEndYear=nFcstYear & nLeaseEndMonth>nFcstMonth );
		IF(termstatus@='HOldover');
        	CellPutS(sExtensionOption_2,LeasesCube, Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BUsUnits, TenureID, 'ExtensionOPtion');
		ELSE;
        	CellPutS(sExtensionOption_1,LeasesCube, Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BUsUnits, TenureID, 'ExtensionOPtion');
		ENDIF;	
			CellPutS(sBudgetEndDate,LeasesCube, Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BUsUnits, TenureID, 'BudgetEndDate');
	ENDIF;
       

ENDIF;



575,31
#****Begin: Generated Statements***
#****End: Generated Statements****

CubeName=LeasesCube;
ViewNameTarget =  'VE-' | CubeName | '-zLoad' ;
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

CubeName=LeasesCube;
ViewNameSource =  'VE-' | CubeName | '-zSource' ;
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


#ExecuteProcess('LeaseCalcs_4Currency','pVersion',pVersion);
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
920,0
921,""
922,""
923,0
924,""
925,""
926,""
927,""
