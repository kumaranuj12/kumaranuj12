601,100
602,"LeaseCalcs_3LeaseExtension"
562,"NULL"
586,"Tenure ID"
585,"Tenure ID"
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
570,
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
pTenureID,"013051"
pVersion,"budget"
pCurrency,"local"
pCompany,"47700"
pSubAccount,"na"
pGLAccount,"411110-001"
pBusUnits,"4770010271"
637,7
pTenureID,""
pVersion,""
pCurrency,""
pCompany,""
pSubAccount,""
pGLAccount,""
pBusUnits,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,173

#****Begin: Generated Statements***
#****End: Generated Statements****

########### 08 - 2020  #  THIS PROCESS IS NOT BEING USED ANYMORE ##############


###This code is for TA & DA to execute cycle panel jobs against contributor objects##
CubeLockOverride(1);
########################################################################

TenureID=pTenureID;
Version=pVersion;
Currency=pCurrency;
Company=pCompany;
SubAccount=pSubAccount;
GLAccount=pGLAccount;
BusUnits=pBusUnits;

TenureDim='Tenure ID';
TenureAttrCube='}ElementAttributes_Tenure ID';
PortfolioAssumptionsCube='Lease Portfolio Assumptions';
LeasesCube='Leases Cube';
CalendarCube='Calendar Cube';
ForecastMonth=CellGetS('Global Control', 'Lease Actuals Month', 'String')|' Y01';

LeaseEndDate=CellGetS(LeasesCube, Version, Currency, 'Attribute', Company, SubAccount, GLAccount, BusUnits, TenureID, 'BudgetEndDate');
LeaseEndYear=SubSt(LeaseEndDate, 1, 4);
nLeaseEndYear=StringtoNumber(LeaseEndYEar);
LeaseEndMonth=SubSt(LeaseEndDate, 6, 2);
nLeaseEndMonth=StringtoNumber(LeaseEndMonth);

LeaseStartDate=AttrS(TenureDim, TenureID, 'LeaseEndDate');
LeaseStartYear=SubSt(LeaseStartDate, 1, 4);
nLeaseStartYear=StringtoNumber(LEaseStartYear);
LeaseStartMonth=SubSt(LeaseStartDate, 6, 2);
nLeaseStartMonth=StringtoNumber(LeaseStartMonth);
sDim = 'Fiscal Month Year'; 

IF(pVersion@='Forecast');	
	LeaseEndPeriod=DimensionElementPrincipalName(sDim, AttrS('Calendar Months',LeaseStartMonth, 'MonthName')|' '|LeaseStartYear|'F');
	LeaseStartMap=DimensionElementPrincipalName(sDim, AttrS('Calendar Months',LeaseStartMonth, 'MonthName')|' '|LeaseStartYear|'F');
	LeaseEnd=DimensionElementPrincipalName(sDim, AttrS('Calendar Months',LeaseEndMonth, 'MonthName')|' '|LeaseEndYear|'F');
ELSE;
	LeaseEndPeriod=DimensionElementPrincipalName(sDim, AttrS('Calendar Months',LeaseStartMonth, 'MonthName')|' '|LeaseStartYear);
	LeaseEnd=DimensionElementPrincipalName(sDim, AttrS('Calendar Months',LeaseEndMonth, 'MonthName')|' '|LeaseEndYear);
	LeaseStartMap=DimensionElementPrincipalName(sDim, AttrS('Calendar Months',LeaseStartMonth, 'MonthName')|' '|LeaseStartYear);
ENDIF;

LeaseStart=LeaseStartMap;

#IF(nLeaseStartMonth=12);
#	LeaseStart='M01 '|Dnext(sDim, LeaseStartMap);
#ELSE;
#	LeaseStart=DNext(sDim,LeaseStartMap);
#ENDIF;


sSub = 'FiscalMonthsDetail';
nMax = SubsetGetSize(sDim, sSub);
nCtr = 1;
WHILE(nCtr <= nMax);
	
	sMonth = SubsetGetElementName(sDim,sSub,nCtr);
	sYear = 'Y'|AttrS(sDim, sMonth, 'Year');

	IF(pVersion@='Forecast');
		sMonthCalendar=AttrS(sDim, sMonth, 'MOnthCalendarF');
		sYearCalendar=AttrS(sDIm, sMonth, 'YearCalendarF');
	ELSE;
		sMonthCalendar=AttrS(sDim, sMonth, 'MOnthCalendar');
		sYearCalendar=AttrS(sDIm, sMonth, 'YearCalendar');
	ENDIF;

	nMonth = StringtoNumber(DImensionElementPrincipalName('calendar months',sMonthCalendar));
	nYear = StringtoNumber(sYearCalendar);
	
	EventDate=CellGetS(LeasesCube, Version, Currency,sYear, Company, SubAccount, GLAccount, BusUnits, TenureID,'Event Dates');
	IF(EventDate@<>'');
		IF(pVersion@='Forecast');
			EventMonth=AttrS('Calendar Months' ,SubSt(EventDate, 6,2), 'MonthName')|' '|SubSt(EventDate, 1,4)|'F';
		ELSE;
			EventMonth=AttrS('Calendar Months' ,SubSt(EventDate, 6,2), 'MonthName')|' '|SubSt(EventDate, 1,4);
		ENDIF;
	ENDIF;

	IF( (nLeaseStartYear=nYear & nLeaseStartMonth <= nMonth)
	% (nLeaseStartYear<nYear & nLeaseEndYear>nYear)
	% (nLeaseEndYear=nYear & nLeaseEndMonth >= nMonth));
	IF(Version@='Forecast' & DIMIX(sDim, sMonth) <= DIMIX(sDim, ForecastMonth));

	ELSE;

	IF(sMonth@=LeaseStart);
		EventDay=StringtoNumber(SubSt(LeaseStartDate, 9, 2));
		DaysinMonth=CellGetN(CalendarCube, sYearCalendar, sMonthCalendar, 'Days');
		PrevMonth=SubsetGetElementName(sDim,sSub,nCtr-1);
		IF(DaysinMonth=EventDay);
		ELSEIF(EventDay=1);
			Rate=CellGetN(LeasesCube, Version, Currency, sMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Rate');
			Base=CellGetN(LeasesCube, Version, Currency, PrevMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
			LeaseCalc=Base * (1+Rate);
			CellPutN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
		ELSE;
			Rate=CellGetN(LeasesCube, Version, Currency, sMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Rate');
			Base=CellGetN(LeasesCube, Version, Currency,PrevMonth , Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
			LeaseCalc= Base * (1+Rate) \ DaysinMonth * (DaysinMonth - EventDay);
			CellIncrementN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
		ENDIF;
	ELSEIF( sMonth@=LeaseEnd);

		PrevMonth=SubsetGetElementName(sDim,sSub,nCtr-1);
		EventDay=StringtoNumber(SubSt(LeaseEndDate, 9, 2));
		DaysinMonth=CellGetN(CalendarCube, sYearCalendar, sMonthCalendar, 'Days');
		IF(eventday=1);
		ELSE;
			PrevRate=CellGetN(LeasesCube, Version, Currency, PrevMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Rate');
			IF(PrevRate=0);
				Base=CellGetN(LeasesCube, Version, Currency, PrevMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
				Rate=CellGetN(LeasesCube, Version, Currency, sMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Rate');
			ELSE;
				PrevPrevMonth=SubsetGetElementName(sDim,sSub,nCtr-2);
				Base=CellGetN(LeasesCube, Version, Currency, PrevPrevMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
				Rate=PrevRate;
			ENDIF;	
			IF(DaysinMonth = EventDay);
				LeaseCalc=Base * (1+Rate);
				CellPutN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
			ELSE;
				LeaseCalc= Base * (1+Rate) \ DaysinMonth * EventDay;
				CellPutN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
			ENDIF;
		ENDIF;
	ELSEIF(sMonth @= DimensionElementPrincipalName(sDim, EventMonth));
		PrevMonth=SubsetGetElementName(sDim,sSub,nCtr-1);
		EventDay=StringtoNumber(SubSt(EventDate, 9, 2));
		DaysinMonth=CellGetN(CalendarCube, sYearCalendar, sMonthCalendar, 'Days');
		IF(EventDay=1);
			Rate=CellGetN(LeasesCube, Version, Currency, sMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Rate');
			Base=CellGetN(LeasesCube, Version, Currency, PrevMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
			LeaseCalc=Base * (1+Rate);
			CellPutN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
		ELSE;
			Rate=CellGetN(LeasesCube, Version, Currency, sMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Rate');
			Base=CellGetN(LeasesCube, Version, Currency, PrevMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
			LeaseCalc= Base \ DaysinMonth * EventDay + Base * (1+Rate) \ DAYSINMONTH * (DaysinMonth - EventDay) ;
			CellPutN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
		ENDIF;
	
	ELSE;

		PrevMonth=SubsetGetElementName(sDim,sSub,nCtr-1);
		PrevRate=CellGetN(LeasesCube, Version, Currency, PrevMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Rate');
		IF(PrevRate=0);
			LeaseCalc=CellGetN(LeasesCube, Version, Currency, PrevMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
			CellPutN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
		ELSE;
			PrevPrevMonth=SubsetGetElementName(sDim,sSub,nCtr-2);
			Base=CellGetN(LeasesCube, Version, Currency, PrevPrevMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
			LeaseCalc=Base * (1+PrevRate);
			CellputN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
		
		ENDIF;

	ENDIF;
	ENDIF;
	ENDIF;
		
	nCtr = nCtr + 1;
END;



573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,5

#****Begin: Generated Statements***
#****End: Generated Statements****


575,3

#****Begin: Generated Statements***
#****End: Generated Statements****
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
