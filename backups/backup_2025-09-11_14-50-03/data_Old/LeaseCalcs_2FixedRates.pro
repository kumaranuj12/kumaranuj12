601,100
602,"LeaseCalcs_2FixedRates"
562,"VIEW"
586,"Leases Fixed Rates"
585,"Leases Fixed Rates"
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
570,VE-Leases Fixed Rates-zSource
571,Level0
569,0
592,0
599,1000
560,7
pTenureID
pVersion
pCurrency
pCompany
pSubAccount
pGLAccount
pBusUnits
561,7
2
2
2
2
2
2
2
590,7
pTenureID,"018716"
pVersion,"budget"
pCurrency,"local"
pCompany,"47700"
pSubAccount,"na"
pGLAccount,"411110-001"
pBusUnits,"4770000123"
637,7
pTenureID,""
pVersion,""
pCurrency,""
pCompany,""
pSubAccount,""
pGLAccount,""
pBusUnits,""
577,8
Version
EventName
TenureID
Measure
Value
NVALUE
SVALUE
VALUE_IS_STRING
578,8
2
2
2
2
1
1
2
1
579,8
1
2
3
4
5
0
0
0
580,8
0
0
0
0
0
0
0
0
581,8
0
0
0
0
0
0
0
0
582,5
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=33ColType=827
603,0
572,63

#****Begin: Generated Statements***
#****End: Generated Statements****

########### 08 - 2020  #  THIS PROCESS IS NOT BEING USED ANYMORE ##############


###This code is for TA & DA to execute cycle panel jobs against contributor objects##
CubeLockOverride(1);
########################################################################

TenureDim='Tenure ID';
TenureAttrCube='}ElementAttributes_Tenure ID';
FixedRatesCube='Leases Fixed Rates';
LeaseCube='Leases Cube';

TenureID=pTenureID;
Version=pVersion;
Currency=pCurrency;
Company=pCompany;
SubAccount=pSubAccount;
GLAccount=pGLAccount;
BusUnits=pBusUnits;

## Set up view for zeroing at Data ##
CubeName=FixedRatesCube ;
ViewNameSource =  'VE-' | CubeName | '-zSource' ;
ViewDestroy (CubeName, ViewNameSource);
SubsetDestroy ('Versions_PM', ViewNameSource);
SubsetDestroy ('Event Name', ViewNameSource);
SubsetDestroy ('Tenure ID', ViewNameSource);
SubsetDestroy ('Fixed Rates Measures', ViewNameSource);

# Create views and subsets for SourceView

#Create Version
SubsetCreate ('Versions_PM', ViewNameSource);
SubsetElementInsert ( 'Versions_PM',  ViewNameSource, pVersion, 1);

#Create EventName
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Event Name] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create Portfolio Assumptions
SubsetCreate('Tenure ID', ViewNameSource);
SubsetElementInsert('Tenure ID', ViewNameSource, pTenureID,0);

#Create Fixed Rates Measures
SubsetCreate('Fixed Rates Measures', ViewNameSource);
SubsetElementInsert('Fixed Rates Measures', ViewNameSource, 'Valid Rate',0);

#Create View
ViewCreate( CubeName, ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Versions_PM', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Event Name', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Tenure ID', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Fixed Rates Measures', ViewNameSource);
ViewExtractSkipZeroesSet (CubeName, ViewNameSource,1);
ViewExtractSkipCalcsSet(CubeName, ViewNameSource,1);
ViewExtractSkipRuleValuesSet(CubeName, ViewNameSource,0);



573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,58

#****Begin: Generated Statements***
#****End: Generated Statements****

########### 08 - 2020  #  THIS PROCESS IS NOT BEING USED ANYMORE ##############


## Attr by Tenure ##

LeaseEndDate=AttrS(TenureDim, TenureID, 'LeaseEndDate');
LeaseStartDAte=AttrS(TenureDim, TenureID, 'LeaseStartDate');
EventType=AttrS(TenureDim, TenureID, 'EventType');

LeaseStartYear=StringtoNumber(Subst(LeaseStartDate, 1, 4 ));
LeaseEndYear=StringtoNumber(Subst(LeaseEndDate, 1, 4));
LeaseEndMonth=StringtoNumber(Subst(LeaseEndDate, 6, 2));
	
sDim_Year='Fiscal Month Year';	
	
EventDate=CellGetS(FixedRatesCube, Version, EventName, TenureID, 'Event Date');
EventMonthName=AttrS('Calendar Months', Subst(EventDate,6,2), 'MonthName');
EventYearName=Subst(EventDate,1,4);

IF(pVersion@='Forecast');
	EventMapMonth_Text=EventMonthName|' '|EventYearName|'F';
	EventMapMonth=DimensionElementPrincipalName(sDim_Year,EventMapMonth_Text);	
ELSE;
	EventMapMonth_Text=EventMonthName|' '|EventYearName;
	EventMapMonth=DimensionElementPrincipalName(sDim_Year,EventMapMonth_Text);	
ENDIF;

EventYear=StringtoNumber(EventYearName);
EventMonth=StringtoNumber(SubSt(EventDate,6,2));



IF(LeaseStartYear <= EventYear & (LeaseEndYear>EventYear % (LeaseEndYear=EventYear & LeaseEndMonth >=EventMonth)) );

	IF(dimix(sDim_Year,EventMapMonth)<>0);

		sYear= 'Y'|AttrS(sDim_Year, EventMapMonth, 'Year');
		
		CellPutS(EventName, LeaseCube, Version, Currency, sYear, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Assumption Category');  
		CellPutS(EventType, LeaseCube, Version, Currency, sYear, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Event Type');
		CellPutS(EventDate, LeaseCube, Version, Currency, sYear, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Event Dates');

		Rate=CellGetN(FixedRatesCube, Version, EventName, TenureID, 'Valid Rate');
		CellPutS(NUmbertostring(Rate*100)|'%', LeaseCube, Version, Currency, sYear, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Assumption Rate');

		CellPutN(Rate, LeaseCube, Version, Currency, EventMapMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Rate');
	ELSE;
		itemskip;
	ENDIF;

ENDIF;

	

575,12

#****Begin: Generated Statements***
#****End: Generated Statements****

########### 08 - 2020  #  THIS PROCESS IS NOT BEING USED ANYMORE ##############


ViewDestroy (CubeName, ViewNameSource);
SubsetDestroy ('Versions_PM', ViewNameSource);
SubsetDestroy ('Event Name', ViewNameSource);
SubsetDestroy ('Tenure ID', ViewNameSource);
SubsetDestroy ('Fixed Rates Measures', ViewNameSource);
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
920,0
921,""
922,""
923,0
924,""
925,""
926,""
927,""
