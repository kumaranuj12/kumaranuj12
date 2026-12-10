601,100
602,"LeaseCalcs_0Base"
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
pVersion,"Budget"
pNode,"4770001180"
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
572,324
#****Begin: Generated Statements***
#****End: Generated Statements****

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
sGLAEscalation=CellGetS('Global Control','Leases GLA Escalation Date (MM-DD)','String');
sGLAMonth=DimensionELementPRincipalName('FIscal Months',AttrS('Calendar Months',SUBST(sGLAEscalation,1,2),'MonthName'));
sGLAEscalationM=AttrS('Fiscal Months',sGLAMonth,'Year');


cProcess = GETPROCESSNAME ;
cubMessages = '}ElementAttributes_}Processes';
elmFailureMessage = 'Failure' ;
CellPutS('',cubMessages,cProcess,elmfailureMessage);

##########################################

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

nBasePeriod=StringtoNumber(DimensionElementPrincipalName('Calendar Months', AttrS('Fiscal Months','M01','DisplayName')));
IF(pVersion@='Forecast' % pVersion@='ForecastA1');
	sFirstYear=CellGetS('Global Control','Lease Forecast Year','String');
ELSEIF(pVersion@='Budget' % pVersion@='BudgetA1');    
	sFirstYear=CellGetS('Global Control','Lease Budget Year','String');
ENDIF;
nBasePeriodYear=StringtoNumber(AttrS('Fiscal Month Year',DNEXT('Fiscal Month Year',sFirstYear),'YearCalendar'));



sFirstYearMonth=sFirstYear;
sYearMapM01=AttrS('Fiscal Months','M01','Year');
if (sYearMapM01@='PY');
	sFirstYearMonthM01 = NumberToString(StringToNumber(sFirstYear)-1);
else;
	sFirstYearMonthM01 = NumberToString(StringToNumber(sFirstYear));
endif;
sFirstMonthM01='M01 '|sFirstYearMonthM01;



IF(pVersion@='Forecast' % pVersion@='ForecastA1');
	nBaseYear=StringtoNumber(CellGetS('Global Control','Lease Forecast Year','String'));
	sFinalPeriod=SubsetGetElementName('Fiscal Month Year','FiscalMonthsDetailF',SubsetGetSize('Fiscal Month Year','FiscalMonthsDetail'));
	sFinalYear=AttrS('Fiscal Month Year',sFinalPeriod,'YearCalendar');
	nFinalYear=StringtoNumber(sFinalYear);
	sFinalMonth=DimensionElementPrincipalName('Calendar Months',Attrs('Fiscal Month Year',sFinalPeriod,'MonthCalendar'));
	nFinalMonth=StringtoNumber(sFinalMonth);
	sFinalDate=sFinalYear|'-'|sFinalMonth|'-'|NumbertoString(CellGetN(CalendarCube, sFInalYear, sFinalMonth, 'Days'));

	## Subset
	sSubsetYear='FiscalYearsF';
	sSubsetMonth='FiscalMonthsDetailF';
	## Base
	pBaseVersion='Forecast';
	
	sActuals=CellGetS('Global Control', 'Lease Actuals Month', 'String');
	vYearMap=AttrS('Fiscal Months', sActuals,'Year');
	if (vYearMap@='PY');
		sFirstYearMonth = NumberToString(StringToNumber(sFirstYear)-1);
	endif;
	sActualsMonth=AttrS('Fiscal Months', sActuals,'DisplayName')|' '|sFirstYearMonth;
	ForecastFirstMonth=DNEXT('Fiscal Month Year',sActualsMonth);
	ForecastFirstMonthCtr=Dimix('Fiscal Month Year',ForecastFirstMonth);

	sFirstTimescaleMonth=ForecastFirstMonth;

	vFirstPeriod = ATTRS('Fiscal Month Year',CellGetS('Global Control','Lease Actuals Month Year','String'),'NextMonth');

ELSEIF(pVersion@='Budget' % pVersion@='BudgetA1');    
	nBaseYear=StringtoNumber(CellGetS('Global Control','Lease Budget Year','String'));
	sFinalPeriod=SubsetGetElementName('Fiscal Month Year','FiscalMonthsDetail',SubsetGetSize('Fiscal Month Year','FiscalMonthsDetail'));
	sFinalYear=AttrS('Fiscal Month Year',sFinalPeriod,'YearCalendar');
	nFinalYear=StringtoNumber(sFinalYear);
	sFinalMonth=DimensionElementPrincipalName('Calendar Months',Attrs('Fiscal Month Year',sFinalPeriod,'MonthCalendar'));
	nFinalMonth=StringtoNumber(sFinalMonth);
	sFinalDate=sFinalYear|'-'|sFinalMonth|'-'|NumbertoString(CellGetN(CalendarCube, sFInalYear, sFinalMonth, 'Days'));

	## Subset
	sSubsetYear='FiscalYears';
	sSubsetMonth='FiscalMonthsDetail';
	##Base
	pBaseVersion='Budget';

	sFirstTimescaleMonth=sFirstMonthM01;

	if ( 1  <  CellGetN('Global Control','Leases First Month','Value'));
		vFirstPeriod =  'M01 '| (STR(NUMBR(CellGetS('Global Control','Lease Budget Year','String'))-1,4,0));
	else;
		vFirstPeriod =  'M01 '| CellGetS('Global Control','Lease Budget Year','String');
	endif;
ENDIF;

vFirstMonth = ATTRS('Fiscal Month Year',vFirstPeriod,'DisplayNameNum');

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
sDim_Month = 'Fiscal Month Year';
IF((pVersion@='Forecast' % pVersion@='ForecastA1') & sActuals@<>'M00');
	SubsetCreate ('Fiscal Month Year', ViewNameTarget);
	nMax_Month = DIMSIZ(sDim_Month);
	nCtr_Month = 1;
	WHILE(nCtr_month <= nMax_month);
		sEl_Month = DIMNM(sDim_Month, nCtr_Month);
		sLvl_Month = ELLEV(sDim_Month, sEl_Month);
		IF(sLvl_Month=0 & sEl_Month@<>'Attribute' & nCtr_Month>=ForecastFirstMonthCtr);
			SubsetElementInsert ( sDim_Month,  ViewNameTarget, sEl_Month, 1);
		ENDIF;
		IF(sLvl_Month=1 & pVersion@='Forecast');
			SubsetElementInsert ( sDim_Month,  ViewNameTarget, sEl_Month, 1);
		ENDIF;
		nCtr_Month = nCtr_Month + 1;
	END;
ELSEIF((pVersion@='ForecastA1' & sActuals@='M00')  % pVersion@='BudgetA1');
	sMDX='{ EXCEPT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Month Year] )}, 0)}, { [Fiscal Month Year].[Attribute] }) }';
	SubsetCreatebyMDX( ViewNameTarget, sMDX);
ELSEIF((pVersion@='Forecast' & sActuals@='M00')  % pVersion@='Budget');
	sMDX='{ EXCEPT( {TM1SUBSETALL( [Fiscal Month Year] )}, { [Fiscal Month Year].[Attribute], [Fiscal Month Year].[All Month Years] }) }';
	SubsetCreatebyMDX( ViewNameTarget, sMDX);
ENDIF;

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
sMDX = '{FILTER( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [Tenure ID] )}, 0)}, [Tenure ID].[Source] = "")}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create Lease Measures
SubsetCreate ('Leases Measures', ViewNameTarget);
SubsetElementInsert('Leases Measures', ViewNameTarget, 'Rate', 0);
SubsetElementInsert('Leases Measures', ViewNameTarget, 'Lease Value', 0);
SubsetElementInsert('Leases Measures', ViewNameTarget, 'Assumption Category', 0);
SubsetElementInsert('Leases Measures', ViewNameTarget, 'Assumption Rate', 0);
SubsetElementInsert('Leases Measures', ViewNameTarget, 'Event Dates', 0);
SubsetElementInsert('Leases Measures', ViewNameTarget, 'Event Type', 0);
SubsetElementInsert('Leases Measures', ViewNameTarget, 'Month Rate', 0);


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
sMDX = '{FILTER( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [Tenure ID] )}, 0)}, [Tenure ID].[Source] = "")}';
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


cExportPath = CELLGETS('Global Control','Export Folder', 'String');           
cFileName = 'Leases_Calcs.csv';
sErrorFile=cExportPath|'Issues_'|cFileName;
vLine=0;


573,4

#****Begin: Generated Statements***
#****End: Generated Statements****

574,736

#****Begin: Generated Statements***
#****End: Generated Statements****


IF(vLine=0);
	AsciiOutput( sErrorFile,'Version','BusUnits','GLAccounts','SubAccount','Subledger','Issue');
ENDIF;
vLine=vLine+1;

############################# Tenure Attributes ########################################

BudgetRegion=AttrS(TenureDim, TenureID, 'Budget Region');
BudgetBuildingType=AttrS(TenureDim, TenureID, 'BUType');
CostCategoryType=CellGetS('Leases Cube', Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BUsUnits, TenureID, 'CostCategoryType');
TenureType=AttrS(TenureDim, TenureID, 'TenureType');
LeaseType=AttrS(TenureDim, TenureID, 'LeaseType');
GLACategory = ATTRS('GL_Accounts', GL_Accounts, 'Global Assumption GLA Category');  
TermStatus=CellGetS(LeasesCube, Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BUsUnits, TenureID, 'TermStatus');
ExtensionOption= CellGetS('Leases Cube', Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BUsUnits, TenureID, 'ExtensionOption');
TenureStatus=CellGetS(LeasesCube, Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BUsUnits, TenureID, 'TenureStatus');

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

#3. If Lease end date is prior or the same as Cost End date, TM1 to perform calculations to the end of the lease date and calculate extension events (if entered by the user) starting the next date after lease is expired (lease end date+1). Cost End date to be disregarded in this scenario.
#4. If Lease end date is after Cost End date, TM1 to perform calculations to the end of the cost date but(!!!) calculate extension events (if entered by the user) starting the next date after lease is expired (lease end date+1). 
#3. In all other cases for term status “Holdover” TM1 to perform Portfolio event calculations to the end of the cost (lease end date to be disregarded) and calculate extension events (if entered by the user) starting the next date after cost is expired (cost end date+1). 

IF(TermStatus@='' % sCostEndDate@='' % sLeaseEndDate@='' % sLeaseStartDate@='' % TenureStatus@='Disposed' %
	(nCostEndYear<nBasePeriodYear 
	% (nCostEndYear=nBasePeriodYear & nCostEndMonth<nBaseperiod)));
		IF(TermStatus@='' % sCostEndDate@='' % sLeaseEndDate@='' % sLeaseStartDate@='' );
			vMessage='Term Status or Dates are blank.';
			AsciiOutput( sErrorFile,Version,BusUnits,GL_Accounts,SubAccounts,TenureID,vMessage);
		ELSEIF(TenureStatus@='Disposed');
			vMessage='Tenure is Disposed.';
			AsciiOutput( sErrorFile,Version,BusUnits,GL_Accounts,SubAccounts,TenureID,vMessage);
		ELSEIF (nCostEndYear<nBasePeriodYear % (nCostEndYear=nBasePeriodYear & nCostEndMonth<nBaseperiod));
			vMessage='Cost End Date is prior to first projection (Fcst or Bgt) period.';
			AsciiOutput( sErrorFile,Version,BusUnits,GL_Accounts,SubAccounts,TenureID,vMessage);
		ENDIF;
		itemskip;
ENDIF;

IF (TermStatus@='Standard' % TermStatus@='Month to Month' % TermStatus@='Holdover');

####### Date Setup #######

	IF (TermStatus@='Standard' % TermStatus@='Month to Month');

		IF(sLeaseEndDate@=sCostEndDate % nLeaseEndYear<nCostEndYear % (nLeaseEndYear=nCostEndYear & nLeaseEndMonth<=nCostEndMonth));
			sLeaseEndDate= CellGetS(LeasesCube, Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BUsUnits, TenureID, 'CostEndDate');
			nLeaseEndYear=StringtoNumber(SubSt(sCostEndDate, 1, 4));
			nLeaseEndMonth=StringtoNumber(SubSt(sCostEndDate,6 , 2));
			sLeaseEndYear=SubSt(sCostEndDate, 1, 4);
			sLeaseEndMOnth=SubSt(sCostEndDate,6 , 2);
		ELSEIF(nLeaseEndYear>nCostEndYear % (nLeaseEndYear=nCostEndYear & nLeaseEndMonth>nCostEndMonth));
			IF(ExtensionOption@='' % ExtensionOption@='Disposed');
				sLeaseEndDate= CellGetS(LeasesCube, Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BUsUnits, TenureID, 'CostEndDate');
				nLeaseEndYear=StringtoNumber(SubSt(sCostEndDate, 1, 4));
				nLeaseEndMonth=StringtoNumber(SubSt(sCostEndDate,6 , 2));
				sLeaseEndYear=SubSt(sCostEndDate, 1, 4);
				sLeaseEndMonth=SubSt(sCostEndDate,6 , 2);
			ENDIF;
		ENDIF;

	ELSEIF(TermStatus@='Holdover');
		sLeaseEndDate= CellGetS(LeasesCube, Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BUsUnits, TenureID, 'CostEndDate');
		nLeaseEndYear=StringtoNumber(SubSt(sCostEndDate, 1, 4));
		nLeaseEndMonth=StringtoNumber(SubSt(sCostEndDate,6 , 2));
		sLeaseEndYear=SubSt(sCostEndDate, 1, 4);
		sLeaseEndMOnth=SubSt(sCostEndDate,6 , 2);
	ENDIF;


	nEnableExtension=0;
	nExtensionIssue=0;
	
####### Fixed Rate Events - Not Global Acc Events- Not Holdover #######
	
	IF(pVersion@='Budget' % pVersion@='Forecast');

		IF ((GLACategory@='' % GLAcategory@='Portfolio Rate'));
			#& TermStatus@<>'Holdover');

			sDim_Event = 'Event Name'; 
			sSub_Event = 'S'|TenureID;
			IF(SubsetExists(sDim_Event,sSub_Event)=0);	
				ItemSKip;	
			ELSE;		
				nMax_Event = SubsetGetSize(sDim_Event,sSub_Event);
				nCtr_Event = 1;
				WHILE(nCtr_Event <= nMax_Event);
					EventName = SubsetGetElementName(sDim_Event,sSub_Event,nCtr_Event);
					EventDate=CellGetS(FixedRatesCube, Version, EventName, TenureID, 'Event Date');
					IF(EventDate@<>'');
						EventMonthName=AttrS('Calendar Months', Subst(EventDate,6,2), 'MonthName');
						EventYearName=Subst(EventDate,1,4);
						EventMapMonth_Text=EventMonthName|' '|EventYearName;
						EventMapMonth=DimensionElementPrincipalName(sDim_Year,EventMapMonth_Text);	
						
						EventYear=StringtoNumber(EventYearName);
						EventMonth=StringtoNumber(SubSt(EventDate,6,2));
						IF(nLeaseStartYear <= EventYear & (nFinalYear>EventYear % (nFinalYear=EventYear & nFinalMonth >=EventMonth)) );
							IF(nLeaseEndYear<EventYear % (nLeaseEndYear=EventYear & nLeaseEndMonth <=EventMonth)) ;
								nEnableExtension=1;
							ENDIF;
							IF(DIMIX(sDim_Month,EventMapMonth)<>0 & (DIMIX(sDim_Month,EventMapMonth)>DIMIX(sDim_Month,sFirstTimescaleMonth)));
								sYear= ElPar( sDim_Month, EventMapMonth, 1 );

								EventType =CellGetS(FixedRatesCube, Version, EventName, TenureID, 'JLLEventCategory');
								sPortfolioCondition=AttrS('Event Type',EventType, 'Portfolio Assumptions Rate');
								Rate=0;
								AssumptionCategory='';								

								IF(sPortfolioCondition@='X');
								
									IF(BudgetRegion@='' % BudgetBuildingType@='' % CostCategoryType@='' 
									% TenureType@='' % LeaseType@='' % EventType@='');
										vMessage='Tenure has some attributes missing: check Budget Region, BU Type, Cost Category Type, Tenure Type and Lease Type. Tenure gets calculated with no rate for some events';
										AsciiOutput( sErrorFile,Version,BusUnits,GL_Accounts,SubAccounts,TenureID,vMessage);
									ELSE;

										sDim_PA = 'Portfolio Assumptions'; 
										sSub_PA = 'ValuationPortfolio';
										nMax_PA = SubsetGetSize(sDim_PA,sSub_PA);
										nCtr_PA = 1;
										WHILE(nCtr_PA <= nMax_PA);
											PortfolioAssumption = SubsetGetElementName(sDim_PA,sSub_PA,nCtr_PA);
											BudgetRegionValidation=0;
											BudgetBuildingTypeValidation=0;
											CostCategoryTypeValidation=0;
											LeaseTypeValidation=0;
											TenureTypeValidation=0;
											EventTypeValidation=0;
									
											GLACategory_A=CellGetS(PortfolioAssumptionsCube, Version, sYear, PortfolioAssumption, 'GLA Category');
											IF (GLACategory_A@='' % GLACategory_A@= 'Portfolio Rate');
												BudgetRegion_A=CellGetS(PortfolioAssumptionsCube, Version, sYear, PortfolioAssumption, 'Budget Region');
												IF (BudgetRegion_A@='All' % BUdgetRegion_A@=BudgetRegion);
													BudgetRegionValidation=1;
												ENDIF;
												BudgetBuildingType_A=CellGetS(PortfolioAssumptionsCube, Version, sYear, PortfolioAssumption, 'Budget Building Type');
												IF (BudgetBuildingType_A@='All' % BudgetBuildingType_A@=BudgetBuildingType);
													BudgetBuildingTypeValidation=1;
												ENDIF;
												CostCategoryType_A=CellGetS(PortfolioAssumptionsCube, Version, sYear, PortfolioAssumption, 'Cost Category Type');
												IF (CostCategoryType_A@='All' % CostCategoryType_A@=CostCategoryType);
													CostCategoryTypeValidation=1;
												ENDIF;
												LeaseType_A=CellGetS(PortfolioAssumptionsCube, Version, sYear, PortfolioAssumption, 'Lease Type');
												IF (LeaseType_A@='All' % LeaseType_A@=LeaseType);
													LeaseTypeValidation=1;
												ENDIF;
												TenureType_A=CellGetS(PortfolioAssumptionsCube, Version, sYear, PortfolioAssumption, 'Tenure Type');
												IF (TenureType_A@='All' % TenureType_A@=TenureType);
													TenureTypeValidation=1;
												ENDIF;
												EventType_A=CellGetS(PortfolioAssumptionsCube, Version, sYear, PortfolioAssumption, 'Event Type');
												IF (EventType_A@='All' % EventType_A@=EventType);
													EventTypeValidation=1;
												ENDIF;
											ENDIF;
											## Final Evaluation ##
											Valuation=BudgetRegionValidation + BudgetBuildingTypeValidation + CostCategoryTypeValidation
											+ LeaseTypeValidation + TenureTypeValidation + EventTypeValidation; 
											IF(Valuation=6);
												nMax_PA=nCtr_PA;
												PortfolioAssumptionSce=PortfolioAssumption;
											ELSE;
												PortfolioAssumptionSce='';
											ENDIF;
			
											nCtr_PA = nCtr_PA + 1;
										END;
										IF(Valuation<>6);
											## Put into Cube ##
											IF(EventType@='Rent Review (CPI/Indexation)');
												PortfolioAssumptionSce='Default CPI';
											ELSEIF(EventType@='Rent Review (Negotiation)');
												PortfolioAssumptionSce='Default Market';
											ENDIF;
										ENDIF;
	
										IF(PortfolioAssumptionSce@<>'');
											Rate=CellGetN(PortfolioAssumptionsCube, Version, sYear, PortfolioAssumptionSce, 'Valid Rate');
										ENDIF;
										AssumptionCategory=PortfolioAssumptionSce;
									ENDIF;
								ELSE;
									Rate=CellGetN(FixedRatesCube, Version, EventName, TenureID, 'Valid Rate');
									AssumptionCategory='Event '|EventName;
								ENDIF;

								EventDate =CellGetS(FixedRatesCube, Version, EventName, TenureID, 'Event Date');
								if (SUBST(EventDate,6,2)|SUBST(EventDate,1,4)@<>vFirstMonth);
                                	CellPutS(AssumptionCategory, LeasesCube, Version, Currency, sYear, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Assumption Category');
									CellPutS(EventType, LeasesCube, Version, Currency, sYear, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Event Type');								
									CellPutS(EventDate, LeasesCube, Version, Currency, sYear, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Event Dates');
									CellPutS(Numbertostring(Rate*100)|'%', LeasesCube, Version, Currency, sYear, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Assumption Rate');
									CellPutN(Rate, LeasesCube, Version, Currency, EventMapMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Rate');
								endif;

							ENDIF;
						ENDIF;
					ENDIF;
					nCtr_Event = nCtr_Event + 1;
				END;
			ENDIF;

	####### Portfolio Assumptions - Global Acc Events - Not Holdover #######

		ELSEIF(GLACategory@<>'' & GLAcategory@<>'Portfolio Rate' & TermStatus@<>'Holdover');

					## Loop by Portfolio Assumption (& Year) ## _A sufix for assumptions
					sDimYear = 'Fiscal Month Year'; 
					sSubYear = sSubsetYear;		
					nMaxYear = SubsetGetSize(sDimYear,sSubYear);
					nCtrYear = SubsetElementGetIndex(sDimYear,sSubYear,sFirstYear,1);
					WHILE(nCtrYear <= nMaxYear);
						sYearCalendar=SubsetGetElementName(sDimYear,sSubYear,nCtrYear); 
						sYearCalendarM=sYearCalendar;
						if (sGLAEscalationM@='PY');
							sYearCalendarM=NumbertoString(StringtoNumber(sYearCalendar)-1);
						ENDIF;
						nYearStartYear=StringtoNumber(sYearCalendarM);
						nYearEndYear=StringtoNumber(sYearCalendar);

						IF(nLeaseStartYear <= nYearStartYear & nLeaseEndYear>=nYearStartYear);
							sDim_PA = 'Portfolio Assumptions'; 
							sSub_PA = 'ValuationPortfolio';
							nMax_PA = SubsetGetSize(sDim_PA,sSub_PA);
							nCtr_PA = 1;
							WHILE(nCtr_PA <= nMax_PA);
								PortfolioAssumption = SubsetGetElementName(sDim_PA,sSub_PA,nCtr_PA);
								GLACategoryValidation = 0;
								GLACategory_A=CellGetS(PortfolioAssumptionsCube, Version, sYearCalendar, PortfolioAssumption, 'GLA Category');
	
								IF (GLACategory_A@=GLACategory);
									GLACategoryValidation=1;
								ENDIF;
						
								IF(GLACategoryValidation=1);
									nMax_PA=nCtr_PA;
									PortfolioAssumptionSce=PortfolioAssumption;
								ELSE;
									PortfolioAssumptionSce='';
								ENDIF;

								nCtr_PA = nCtr_PA + 1;
							END;
							## Put into Cube ##
				
							IF(PortfolioAssumptionSce@<>'');

								EventYear_PA=NumbertoString(nYearStartYear);
								EventDate=EventYear_PA|'-'|sGLAEscalation;
								Type='Global Account';

								EventMonthName=AttrS('Calendar Months', Subst(EventDate,6,2), 'MonthName');
								nEventYear_PA=StringtoNumber(SubSt(EventDate,1,4));
								nEventMonth=StringtoNumber(SubSt(EventDate,6,2));
								EventMapMonth_Text=EventMonthName|' '|EventYear_PA;
								LeaseStartMapMonth=DimensionElementPrincipalName(sDimYear, EventMonthName|' '|Subst(sLeaseStartDate,1,4));
								LeaseEndMapMonth=DimensionElementPrincipalName(sDimYear, AttrS('Calendar Months',SubSt(sLeaseEndDate,6,2),'MonthName')|' '|Subst(sLeaseEndDate,1,4));
								EventMapMonth=DimensionElementPrincipalName(sDimYear,EventMapMonth_Text);
						
								IF(LeaseStartMapMonth@=EventMapMonth % LeaseEndMapMonth@=EventMapMonth);

								ELSEIF(dimix(sDimYear,EventMapMonth)<>0 & (nLeaseStartYear <= nEventYear_PA & (nLeaseEndYear>nEventYear_PA % (nLeaseEndYear=nEventYear_PA & nLeaseEndMonth >nEventMonth)))
								& dimix(sDimYear,Eventmapmonth)>=ForecastFirstMonthCtr);
									if (SUBST(EventDate,6,2)|SUBST(EventDate,1,4)@<>vFirstMonth);
                                    	CellPutS(PortfolioAssumptionSce, LeasesCube, Version, Currency, sYearCalendar, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Assumption Category');
										CellPutS(Type, LeasesCube, Version, Currency, sYearCalendar, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Event Type');
										Rate=CellGetN(PortfolioAssumptionsCube, Version, sYearCalendar, PortfolioAssumptionSce, 'Valid Rate');
										CellPutS(EventDate, LeasesCube, Version, Currency, sYearCalendar, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Event Dates');
										CellPutS(Numbertostring(Rate*100)|'%', LeasesCube, Version, Currency, sYearCalendar, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Assumption Rate');
										CellPutN(Rate, LeasesCube, Version, Currency, EventMapMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Rate');
									endif;
								ENDIF;
							ENDIF;
						ENDIF;
						nCtrYear = nCtrYear+1;
					END;
		ENDIF;


####### Extension Option events #############

		ExtensionOption= CellGetS('Leases Cube', Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BUsUnits, TenureID, 'ExtensionOption');
		BudgetEnd=CellGetS(LeasesCube, Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'BudgetEndDate');

		IF(BudgetEnd@='' & (ExtensionOption@<>''  & ExtensionOption@<>'Dispose'));
			vMessage='Budget End Date is incomplete.';
			AsciiOutput( sErrorFile,Version,BusUnits,GL_Accounts,SubAccounts,TenureID,vMessage);
			nExtensionIssue=1;
		ENDIF;

		IF(ExtensionOption@='' % ExtensionOption@='Dispose' % nEnableExtension=1 % nExtensionIssue=1);

		ELSE;

			nBudgetEndMonth=StringtoNumber(SUBST(BUdgetEnd, 6, 2));
			nBudgetEndYear=StringtoNumber(SUBST(BUdgetEnd, 1, 4));

			IF(nBudgetEndYear<nLeaseEndYear % (nBudgetEndYear=nLeaseEndYear & nBudgetEndMonth<=nLeaseEndMonth));
				vMessage='Budget End Date is prior to Lease End Date/Cost End Date, so Budget End Date is ignored.';
				AsciiOutput( sErrorFile,Version,BusUnits,GL_Accounts,SubAccounts,TenureID,vMessage);
				nExtensionIssue=1;
			ENDIF;

			#Lease and Budget End
			sLeaseEndMonthName=AttrS('Calendar Months', Subst(sLeaseEndDate,6,2), 'MonthName');
			sLeaseEndMonthAlias=sLeaseEndMonthName|' '|sLeaseEndYear;
			sLeaseEndMonthMap=DimensionElementPrincipalName('Fiscal Month Year', sLeaseEndMonthAlias);
			sLeaseEndYearMap=ElPar('Fiscal Month Year', sLeaseEndMonthMap, 1);
			IF(sLeaseEndMonthMap@<>'' & sLeaseEndYearMap@<>'');
				sLeaseEndParent=AttrS('FIscal Month Year', sLeaseEndYearMap,'YearCalendar');
			ELSE;
				vMessage='Lease/Cost End Date for tenure is not during current projection period, end date is beyond projection';
				AsciiOutput( sErrorFile,Version,BusUnits,GL_Accounts,SubAccounts,TenureID,vMessage);
				nExtensionIssue=1;
			ENDIF;
			
			nEnableExtension=2;

####### Holdover Extension Events #######			
			IF(TermStatus@='Holdover');
				EventDay=StringtoNumber(SubSt(sLeaseEndDate, 9, 2));
				sYearCalendar=SubSt(sLeaseEndDate, 1, 4);
				sMonthCalendar=SubSt(sLeaseEndDate, 6, 2);
				DaysinMonth=CellGetN(CalendarCube, sYearCalendar, sMonthCalendar, 'Days');
				IF(DaysinMonth=EventDay);
					sNextMonth=NumbertoString(StringtoNumber(Subst(sLeaseEndDate,6,2))+1);
					IF(LONG(sNextMonth)=1);
						sNextMonth=Insrt('0',sNextMonth,1);
					ENDIF;
					IF(sNextMonth@='13');
						sNextMonth='01';
						sYearCalendar=Numbertostring(StringtoNumber(Subst(sLeaseEndDate,1,4))+1);
					ENDIF;
					sBudgetStartDate=sYearCalendar|'-'|sNextMonth|'-01';
				ELSE;
					sNextDay=Numbertostring(StringtoNumber(SubSt(sLeaseEndDate, 9, 2))+1);
					IF(LONG(sNextDay)=1);
						sNextDay=Insrt('0',sNextDay,1);
					ENDIF;
					sBudgetStartDate=sYearCalendar|'-'|sMonthCalendar|'-'|sNextDay;
				ENDIF;
		
				nBudgetStartMonth=StringtoNumber(SubSt(sBudgetStartDate, 6, 2));
				sBudgetStartMonth=SubSt(sBudgetStartDate, 6, 2);
				BudgetEnd=CellGetS(LeasesCube, Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'BudgetEndDate');
				nBudgetEndYear=Stringtonumber(SubSt(BudgetEnd,1,4));
				nBudgetEndMonth=Stringtonumber(subst(BudgetEnd,6,2));
				nMax_Number=CellGetN('Global Control', 'Lease Number of Years Projection', 'Value');
				nCtr_Number=1;
				WHILE(nCtr_Number <= nMax_Number); 
					ExpiryYear='Year '|Numbertostring(nCtr_Number);    
					IF(GLACategory@<>'' & GLACategory@<>'Portfolio Rate');
						sEndYear=Numbertostring(StringtoNumber(sLeaseEndParent)+nCtr_Number-1);
						sEventDate=sEndYear|'-'|DimensionElementPrincipalName('Calendar Months',AttrS('Fiscal Months','M01','Name'))|'-01';
					ELSE;
						sEndYear=Numbertostring(StringtoNumber(sLeaseEndParent)+nCtr_Number-1);
						Start_Month= StringtoNumber(DimensionElementPrincipalName('Calendar Months', AttrS('Fiscal Months', 'M01', 'Name')));  
						IF(Start_Month<=nBudgetStartMonth & start_month<>1);
							sEndYear=NumbertoString( StringtoNumber(sEndYear)-1);
							sEventDate=sEndYear|SubSt(sBudgetStartDate, 5, 6); 
						ENDIF;  
						sEventDate=sEndYear|SubSt(sBudgetStartDate, 5, 6);
					ENDIF;

					sEventDateMonth=SubSt(sEventDate, 6, 2);	
					sEventMonth= AttrS('Calendar Months', sEventDateMonth, 'MonthName')|' '|sEndYear;
					sBudgetEndMonth= AttrS('Calendar Months',SubSt(BudgetEnd,6,2),'MonthName')|' '|Subst(BudgetEnd,1,4);
					nEventYear=StringtoNumber(SubSt(sEventDate,1,4));
					nEventMonth=StringtoNumber(SubSt(sEventDate,6,2));
					sEventYear=SubSt(sEventDate,1,4);
					BudgetEndMapMonth=DimensionElementPrincipalName(sDim_Year,sBudgetEndMonth);
					EventMapMonth=DimensionELementPrincipalName(sDim_Year,sEventMonth);

					IF(BudgetEndMapMonth@=EventMapMonth);

					ELSEIF(Dimix(sDim_Year, sEventMonth)<>0
					& (nLeaseEndYear <= nEventYear & (nBudgetEndYear>nEventYear % (nBudgetEndYear=nEventYear & nBUdgetEndMonth >nEventMonth)))
					);
						sYear=ElPar('Fiscal Month Year', sEventMonth, 1);
						sEndYear=AttrS(sDim_Year, sYear, 'YearCalendar');
						Rate=CellGetN(ExtensionCube, Version, ExtensionOption, ExpiryYear, sEndYear, 'Valid Rate');  
						EventDate=sEventYear|SubSt(sEventDate, 5, 6);
							
						Type=CellGetS(ExtensionCube, Version, ExtensionOption, ExpiryYear, sEndYear, 'Type');
						
						if (SUBST(EventDate,6,2)|SUBST(EventDate,1,4)@<>vFirstMonth);
                        	CellPutS(ExtensionOption, LeasesCube, Version, Currency, sYear, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Event Type');
                       		CellPutS(Type, LeasesCube, Version, Currency, sYear, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Assumption Category');
							CellPutS(EventDate, LeasesCube, Version, Currency, sYear, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Event Dates');	
							CellPutN(Rate, LeasesCube, Version, Currency, sEventMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Rate');	
							CellPutS(NUmbertostring(Rate*100)|'%', LeasesCube, Version, Currency, sYear, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Assumption Rate');
						endif;
					ENDIF;

					nCtr_Number=nCtr_Number+1;
				END;

			ELSE;
				
	####### Standard Extension Events - Fixes or Portf Assum or Global Acc #######	
				BudgetEnd=CellGetS(LeasesCube, Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'BudgetEndDate');
				nBudgetEndYear=Stringtonumber(SubSt(BudgetEnd,1,4));
				nBudgetEndMonth=Stringtonumber(subst(BudgetEnd,6,2));
				CheckYear=CellGetS(LeasesCube, Version, Currency, sLeaseEndYearMap, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Event Dates');
				nMax_Number=CellGetN('Global Control', 'Lease Number of Years Projection', 'Value');
				nCtr_Number=1;
				WHILE(nCtr_Number <= nMax_Number); 	 
					ExpiryYear='Year '|Numbertostring(nCtr_Number);
					IF(GLACategory@<>'' & GLACategory@<>'Portfolio Rate');
						sEndYear=Numbertostring(StringtoNumber(sLeaseEndParent)+nCtr_Number-1);
						sEventDate=sEndYear|'-'|DimensionElementPrincipalName('Calendar Months',AttrS('Fiscal Months','M01','Name'))|'-01';
					ELSE;
						IF(CheckYear@<>'');
							sEndYear=Numbertostring(StringtoNumber(sLeaseEndParent)+nCtr_Number);
						ELSE;
							sEndYear=Numbertostring(StringtoNumber(sLeaseEndParent)+nCtr_Number-1);
						ENDIF;
						Start_Month= StringtoNumber(DimensionElementPrincipalName('Calendar Months', AttrS('Fiscal Months', 'M01', 'Name')));  
						sEventDate=sEndYear|SubSt(sLeaseStartDate, 5, 6);
						IF(Start_Month<=nLeaseStartMonth & start_month<>1);
							sEndYear=NumbertoString( StringtoNumber(sEndYear)-1);
							sEventDate=sEndYear|SubSt(sLeaseStartDate, 5, 6); 
						ENDIF;  
					ENDIF;

					sEventDateMonth=SubSt(sEventDate, 6, 2);		
					sEventMonth= AttrS('Calendar Months', sEventDateMonth, 'MonthName')|' '|sEndYear;
					sBudgetEndMonth= AttrS('Calendar Months',SubSt(BudgetEnd,6,2),'MonthName')|' '|Subst(BudgetEnd,1,4);
					nEventYear=StringtoNumber(SubSt(sEventDate,1,4));
					nEventMonth=StringtoNumber(SubSt(sEventDate,6,2));
					sEventYear=SubSt(sEventDate,1,4);
					BudgetEndMapMonth=DImensionElementPrincipalName(sDim_YEar,sBudgetEndMonth);
					EventMapMonth=DimensionELementPrincipalName(sDim_Year,sEventMonth);
			 
					IF(BudgetEndMapMonth@=EventMapMonth);

					ELSEIF(Dimix(sDim_Year, sEventMonth)<>0
					& (nLeaseEndYear <= nEventYear & (nBudgetEndYear>nEventYear % (nBudgetEndYear=nEventYear & nBUdgetEndMonth >nEventMonth)))
					);
						sYear=ElPar('Fiscal Month Year', sEventMonth, 1);
				
							sEndYear=AttrS(sDim_Year, sYear, 'YearCalendar');
					
						Rate=CellGetN(ExtensionCube, Version, ExtensionOption, ExpiryYear, sEndYear, 'Valid Rate');
						
						EventDate=sEventYear|SubSt(sEventDate, 5, 6);
						
						Type=CellGetS(ExtensionCube, Version, ExtensionOption, ExpiryYear, sEndYear, 'Type');
						Type='Extension';
						if (SUBST(EventDate,6,2)|SUBST(EventDate,1,4)@<>vFirstMonth);
                        	CellPutS(Type, LeasesCube, Version, Currency, sYear, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Assumption Category');
							CellPutS(ExtensionOption, LeasesCube, Version, Currency, sYear, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Event Type');	
							CellPutS(EventDate, LeasesCube, Version, Currency, sYear, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Event Dates');	
							CellPutN(Rate, LeasesCube, Version, Currency, sEventMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Rate');	
							CellPutS(Numbertostring(Rate*100)|'%', LeasesCube, Version, Currency, sYear, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Assumption Rate');
						endif;
					ENDIF;

					nCtr_Number=nCtr_Number+1;
				END;
				
			ENDIF;
		ENDIF;

	ELSEIF(pVersion@='BudgetA1' % pVersion@='ForecastA1');
	
		sDim = 'Fiscal Month Year'; 
		sSub = sSubsetYear;
		nMax = SubsetGetSize(sDim,sSub);
		nCtr = SubsetElementGetIndex(sDim,sSub,sFirstYear,1);
		WHILE(nCtr <= nMax);

				sYearA1 = SubsetGetElementName(sDim,sSub,nCtr);
				
				##### Paste rate for A1 versions #######
				sEventDateA1=CellGetS(LeasesCube, Version, Currency, sYearA1, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Event Dates');
				sRateA1= CellGetS(LeasesCube, Version, Currency, sYearA1, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Assumption Rate');
				IF(sRateA1@<>'' & sEventDateA1@<>'');
					nRateA1=Stringtonumber(Delet(sRateA1,Long(sRateA1),1))/100;
					sEventMonthA1=DimensionElementPrincipalName(sDim, AttrS('Calendar Months' ,SubSt(sEventDateA1, 6,2), 'MonthName')|' '|SubSt(sEventDateA1, 1,4));
					CellPutN(nRateA1, LeasesCube, Version, Currency, sEventMonthA1, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Rate');
				ENDIF;
				##### Paste cost base for A1 versions #######
				
				IF(sYearMapM01@='PY');
					nYearA1=NumbertoString(StringtoNumber(sYearA1)-1);
				ELSE;
					nYearA1=sYearA1;
				ENDIF;
				sStartMonthA1='M01'|nYearA1;

				#nCostAmountA1=CellGetN(LeasesCube, Version, Currency, 'M01 '|nYearA1, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'CostAmountA1');
				#nCostAmountBase=CellGetN(LeasesCube, Version, Currency, 'M01 '|nYearA1, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'CheckCostAmount');

				nCostAmountA1=CellGetN(LeasesCube, Version, Currency, sStartMonthA1, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'CostAmountA1');
				nCostAmountBase=CellGetN(LeasesCube, Version, Currency, sStartMonthA1, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'CheckCostAmount');
						
				IF(nCostAmountA1<>nCostAmountBase);
					sSubMonth=sSubsetMonth;						
					nCtrMonth=SubsetElementGetIndex(sDim,sSubMonth,sStartMonthA1,1);
					nMaxMonth=SubSetGetSize(sDim,sSubMonth);
					WHILE(nCtrMonth <= nMaxMonth);
						sMonthA1=SubsetGetElementName( sDim, sSubMonth, nCtrMonth );

						CellPutN(nCostAmountA1,LeasesCube, Version, Currency, sMonthA1, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'CostAmount');
						nCtrMonth=nCtrMonth+1;
					END;
				ENDIF;

				ExtensionOption= CellGetS('Leases Cube', Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BUsUnits, TenureID, 'ExtensionOption');
				BudgetEnd=CellGetS(LeasesCube, Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'BudgetEndDate');

				IF(ExtensionOption@<>'' & BudgetEnd@<>'');
					nEnableExtension=2;
				ELSE;
					nEventYearA1=StringtoNumber(Subst(sEventDateA1,1,4));
					nEventMonthA1=StringtoNumber(SubSt(sEventDateA1,6,2));
					IF(nLeaseEndYear<nEventYearA1 % (nLeaseEndYear=nEventYearA1 & nLeaseEndMonth <=nEventMonthA1));
						nEnableExtension=1;
					ENDIF;
				ENDIF;
				nCtr=nCtr+1;
		END;
	ENDIF;
####### Dispose - Stop Lease #######

	#Check Dispose
	Dispose=CellGetS('Leases Cube', Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BUsUnits, TenureID, 'ExtensionOption');
	sDisposeDate=CellGetS('Leases Cube', Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BUsUnits, TenureID, 'BudgetEndDate');
		
	EnableDispose=0;
	IF(Dispose@='Dispose' % (Dispose@='' & sDisposeDate@<>''));
		sDisposeDate=CellGetS('Leases Cube', Version, Currency, 'Attribute', Company, SubAccounts, GL_Accounts, BUsUnits, TenureID, 'BudgetEndDate');
		DisposeMonth_Map=AttrS('Calendar Months',Subst(sDisposeDate, 6, 2),'MonthName')|' '|SubSt(sDisposeDate,1,4);
		DisposeMonth=DimensionElementPrincipalName('Fiscal Month Year', DisposeMonth_Map);
		IF(DIMIX('Fiscal Month Year', DisposeMonth)<>0);
			EnableDispose=1;
		ENDIF;	
	ENDIF;


####### Monthly Calcs #######
	#Validate Currency
	LeaseCurrency=CellGetS(LeasesCube, Version, Currency, Month_Attribute, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'CostCurrency');
	CompanyCurrency=CellGetS(LeasesCube, Version, Currency, Month_Attribute, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'CompanyCurrency');

	#Loop by month

	IF(nEnableExtension=1);
		sLeaseEndDate=sFinalDate;
		nLeaseEndYear=StringtoNumber(SubSt(sLeaseEndDate, 1, 4));
		nLeaseEndMonth=StringtoNumber(SubSt(sLeaseEndDate,6 , 2));
		sLeaseEndYear=SubSt(sLeaseEndDate, 1, 4);
		sLeaseEndMonth=SubSt(sLeaseEndDate,6 , 2);
	ENDIF;
	
	IF(nEnableExtension=2 & nExtensionIssue=0);
		sLeaseEndDate=BudgetEnd;
		nLeaseEndYear=StringtoNumber(SubSt(sLeaseEndDate, 1, 4));
		nLeaseEndMonth=StringtoNumber(SubSt(sLeaseEndDate,6 , 2));
		sLeaseEndYear=SubSt(sLeaseEndDate, 1, 4);
		sLeaseEndMonth=SubSt(sLeaseEndDate,6 , 2);
	ENDIF;


	sDim = 'Fiscal Month Year'; 
	sSub = sSubsetMonth;
	nMax = SubsetGetSize(sDim,sSub);
    asciioutput('..\test,txt',sFirstTimeScaleMonth);
	nCtr = SubsetElementGetIndex(sDim,sSub,sFirstTimeScaleMonth,1);
	WHILE(nCtr <= nMax);

		sMonth = SubsetGetElementName(sDim,sSub,nCtr);
		sYear = ElPar(sDim,sMonth,1);
		sMonthCalendar=AttrS(sDim, sMonth, 'MonthCalendar');
		sYearCalendar=AttrS(sDim, sMonth, 'YearCalendar');

		nYear = StringtoNumber(sYearCalendar);
		nMonth = StringtoNumber(DimensionElementPrincipalName('Calendar Months',sMonthCalendar));
		EventDate=CellGetS(LeasesCube, Version, Currency,sYear, Company, SubAccounts, GL_Accounts, BusUnits, TenureID,'Event Dates');

		IF(EventDate@<>'');
			sEventMonth=DimensionElementPrincipalName(sDim, AttrS('Calendar Months' ,SubSt(EventDate, 6,2), 'MonthName')|' '|SubSt(EventDate, 1,4));
		ENDIF;

		IF((nLeaseStartYear=nYear & nLeaseStartMonth <= nMonth & nLeaseEndYear>nYear)
			% (nLeaseStartYear=nYear & nLeaseStartMonth <= nMonth & nLeaseEndYear=nYear & nLeaseEndMonth >= nMonth)
			% (nLeaseStartYear<nYear & nLeaseEndYear>nYear)
			% (nLeaseStartYear<nYear & nLeaseEndYear=nYear & nLeaseEndMonth >= nMonth));	

			IF(pVersion@='BudgetA1' % pVersion@='ForecastA1');
				nCheckCostAmountA1=CellGetN(LeasesCube, Version, Currency, sMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'CostAmount');
			
				CellPutN(nCheckCostAmountA1,LeasesCube, Version, Currency, sMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'CostAmountA1');
				CellPutN(nCheckCostAmountA1,LeasesCube, Version, Currency, sMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'CheckCostAmount');
			ENDIF;

####### Paste Value for Cost Amount - Monthly SumUp Rates #######
			
			IF(nCTR=1);
				nCurrRate=CellGetN(LeasesCube, Version, Currency, sMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Rate');
				CellPutN(nCurrRate,LeasesCube, Version, Currency, sMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Month Rate');
				
			ELSE;
				sPrevMonth=SubsetGetElementName(sDim,sSub,nCtr-1);
				nPrevRate=CellGetN(LeasesCube, Version, Currency, sPrevMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Month Rate');
				nCurrRate=CellGetN(LeasesCube, Version, Currency, sMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Rate');
				If(nCurrRate=0);
					CellPutN(nPrevRate,LeasesCube, Version, Currency, sMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Month Rate');
				ELSE;
					nSumRate=(1+nPrevRate)*(1+nCurrRate)-1;
					CellPutN(nSumRate,LeasesCube, Version, Currency, sMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Month Rate');
				ENDIF;	
				sPrevValue=CellGetN(LeasesCube, Version, Currency, sPrevMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'CostAmount');
				sCurrentValue=CellGetN(LeasesCube, Version, Currency, sMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'CostAmount');	
				IF(pVersion@='BudgetA1' % pVersion@='ForecastA1');
					if (sPrevValue<>sCurrentValue);
						CellPutN(nCurrRate,LeasesCube, Version, Currency, sMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Month Rate');
					endif;
				ENDIF;	
				IF(sCurrentValue=0);
					CellPutN(sPrevValue,LeasesCube, Version, Currency, sMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'CostAmount');	
				ENDIF;
			ENDIF;
	
####### Monthly Events & Leases Values #######

			sLeaseStartMap=DimensionElementPrincipalName(sDim, AttrS('Calendar Months',sLeaseStartMonth, 'MonthName')|' '|sLeaseStartYear);
			sLeaseEndMap=DimensionElementPrincipalName(sDim, AttrS('Calendar Months',sLeaseEndMonth, 'MonthName')|' '|sLeaseEndYear);

			IF(Version@='Forecast' & DIMIX(sDim, sMonth) < DIMIX(sDim, ForecastFirstMonth));

			ELSE;


				IF(LeaseCurrency@=CompanyCurrency);
					XR=1;
				ELSE;	
					FiscalMonth='M'|AttrS(sDim, sMonth, 'Month');
					FiscalYear=AttrS(sDim, ElPar(sDim, sMonth,1),'YearCalendar');
					XR=CellGetN('Currency Exchange Cube', Version, Company, 'Opex', LeaseCurrency, CompanyCurrency, FiscalMonth, FiscalYear, 'Month Rate');
				ENDIF;

				IF(sMonth@=sLeaseStartMap);
					EventDay=StringtoNumber(SubSt(sLeaseStartDate, 9, 2));
					DaysinMonth=CellGetN(CalendarCube, sYearCalendar, sMonthCalendar, 'Days');
					Rate=CellGetN(LeasesCube, Version, Currency, sMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Rate');
					Base=CellGetN(LeasesCube, Version, Currency, sMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'CostAmount') 
					\ XR ;     
					IF(EventDay<>1);
						Base=Base/30*(DaysinMonth-EventDay);
					ENDIF;
					LeaseCalc=Base * (1+Rate);
					CellPutN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Lease Value');
				ELSEIF(EnableDispose=1 & DIMIX(sDim, sMonth)>=DIMIX(sDim, DisposeMonth) );
					DisposeDay=StringtoNumber(SubSt(sDisposeDate, 9, 2));
					DaysinMonth=CellGetN(CalendarCube, SubSt(sDisposeDate,1,4),Subst(sDisposeDate, 6,2 ), 'Days');
					Rate=CellGetN(LeasesCube, Version, Currency, sMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Month Rate');
					Base=CellGetN(LeasesCube, Version, Currency, sMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'CostAmount')/XR;
					IF(sMonth@=DisposeMonth);
						IF(DisposeDay=1);
						ELSEIF(DaysinMonth = DisposeDay);
							LeaseCalc=Base * (1+Rate);
							CellPutN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Lease Value');
						ELSE;
							LeaseCalc=Base * (1+Rate) \ DaysinMonth * DisposeDay ;
							CellPutN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Lease Value');
						ENDIF;
					ENDIF;
				ELSEIF(sMonth @= sEventMonth);
					EventDay=StringtoNumber(SubSt(EventDate, 9, 2));
					DaysinMonth=CellGetN(CalendarCube, sYearCalendar, sMonthCalendar, 'Days');
					Rate=CellGetN(LeasesCube, Version, Currency, sMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Month Rate');
					Base=CellGetN(LeasesCube, Version, Currency, sMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'CostAmount')\XR;			  
					IF(EventDay=1);
						LeaseCalc=Base * (1+Rate);
						CellPutN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Lease Value');
					ELSE;
						PrevRate=CellGetN(LeasesCube, Version, Currency, sPrevMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Month Rate');
						LeaseCalc= Base * (1+PrevRate) \ DaysinMonth * EventDay + Base * (1+Rate) \ DAYSINMONTH * (DaysinMonth - EventDay) ;
						CellPutN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Lease Value');
					ENDIF;
				ELSEIF( sMonth@=sLeaseEndMap);
					EventDay=StringtoNumber(SubSt(sLeaseEndDate, 9, 2));
					DaysinMonth=CellGetN(CalendarCube, sYearCalendar, sMonthCalendar, 'Days');
					IF(EventDay=1);
					ELSE;
						Base=CellGetN(LeasesCube, Version, Currency, sMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'CostAmount')\XR;
						Rate=CellGetN(LeasesCube, Version, Currency, sMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Month Rate');
						IF(EventDay<>DaysinMonth);
							Base=Base/30*EventDay;
						ENDIF;
						LeaseCalc=Base * (1+Rate);
						CellPutN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Lease Value');
					ENDIF;
					nCtr=nMax;
				ELSE;
					Base=CellGetN(LeasesCube, Version, Currency, sMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'CostAmount')\XR;
					Rate=CellGetN(LeasesCube, Version, Currency, sMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Month Rate');
					LeaseCalc=Base * (1+Rate);
					CellPutN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Lease Value');
				ENDIF;

			ENDIF;
		ENDIF;

		nCtr = nCtr + 1;
	END;


ELSE;
	vMessage='Term Status is not Standard, Month to Month or Holdover.';
	AsciiOutput( sErrorFile,Version,BusUnits,GL_Accounts,SubAccounts,TenureID,vMessage);
ENDIF;

575,33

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


576,CubeAction=1511DataAction=1503CubeLogChanges=0_ParameterConstraints=e30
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
