601,100
602,"LeaseCalcs_1FlatLease"
562,"NULL"
586,
585,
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
571,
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
pTenureID,"4770011342"
pVersion,""
pCurrency,""
pCompany,""
pSubAccount,""
pGLAccount,""
pBusUnits,""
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
572,180

#****Begin: Generated Statements***
#****End: Generated Statements****



########### 08 - 2020  #  THIS PROCESS IS NOT BEING USED ANYMORE ##############


TenureDim='Tenure ID';
CalendarCube='Calendar Cube';
LeasesCube='Leases Cube';

TenureID=pTenureID;
Version=pVersion;
Currency=pCurrency;
Company=pCompany;
SubAccount=pSubAccount;
GLAccount=pGLAccount;
BusUnits=pBusUnits;

ForecastMonth=CellGetS('Global Control', 'Lease Actuals Month', 'String')|' Y01';

LeaseEndDate=AttrS(TenureDim, TenureID, 'LeaseEndDate');
LeaseEndYear=StringtoNumber(SubSt(LeaseEndDate, 1, 4));
LeaseEndMonth=StringtoNumber(SubSt(LeaseEndDate, 6, 2));
LeaseStartDate=AttrS(TenureDim, TenureID, 'LeaseStartDate');
LeaseStartYear=StringtoNumber(SubSt(LeaseStartDate, 1, 4));
LeaseStartMonth=StringtoNumber(SubSt(LeaseStartDate, 6, 2));

Month_Attribute='Attribute';

#Validate Currency
LeaseCurrency=CellGetS(LeasesCube, Version, Currency, Month_Attribute, Company, SubAccount, GLAccount, BusUnits, TenureID, 'CostCurrency');
CompanyCurrency=CellGetS(LeasesCube, Version, Currency, Month_Attribute, Company, SubAccount, GLAccount, BusUnits, TenureID, 'CompanyCurrency');

#Check Dispose
Dispose=AttrS(TenureDim, TenureID, 'ExtensionOption');
EnableDispose=0;
IF(Dispose@='Dispose');
	DisposeDate=AttrS(TenureDim, TenureID, 'BudgetEndDate');
	DisposeMonth_Map=AttrS('Calendar Months',Subst(DisposeDate, 6, 2),'MonthName')|' '|SubSt(DisposeDate,1,4);
	DisposeMonth=DImensionElementPrincipalName('Fiscal Month Year', DisposeMonth_Map);
	IF(DIMIX('Fiscal Month Year', DisposeMonth)<>0);
		EnableDispose=1;
	ENDIF;	
ENDIF;

#Loop by month

sDim = 'Fiscal Month Year'; 
sSub = 'FiscalMonthsDetail';
nMax = SubsetGetSize(sDim,sSub);
nCtr = 1;
WHILE(nCtr <= nMax);

	sMonth = SubsetGetElementName(sDim,sSub,nCtr);
	
	IF(pVersion@='Forecast');
		sMonthCalendar=AttrS(sDim, sMonth, 'MonthCalendarF');
		sYear = AttrS(sDim, sMonth, 'YearCalendarF');
		FiscalYear=AttrS(sDim, ElPar(sDim,sMonth,1), 'YearCalendarF');
	ELSE;
		sMonthCalendar=AttrS(sDim, sMonth, 'MonthCalendar');
		sYear = AttrS(sDim, sMonth, 'YearCalendar');
		FiscalYear=AttrS(sDim, ElPar(sDim,sMonth,1), 'YearCalendar');
	ENDIF;

	nMonth = StringtoNumber(DImensionElementPrincipalName('Calendar Months', sMonthCalendar));
	nYear= StringtoNumber(sYear);

	IF(LeaseCurrency@=CompanyCurrency);
		XR=1;
	ELSE;	
		FiscalMonth='M'|AttrS(sDim, sMonth, 'Month');
		XR=CellGetN('Currency Exchange Cube', Version, Company, 'Opex', LeaseCurrency, CompanyCurrency, FiscalMonth, FiscalYear, 'Rate');
	ENDIF;

	Base=CellGetN(LeasesCube, Version, Currency, 'Attribute', Company, SubAccount, GLAccount, BusUnits, TenureID, 'Cost Amount') 
		\ XR ;

	IF(Version@='Forecast' & DIMIX(sDim, sMonth) <= DIMIX(sDim, ForecastMonth));

	ELSE;

	IF(EnableDispose=1 & DIMIX(sDim, sMOnth)>=DIMIX(sDim, DisposeMonth) );
		DisposeDay=StringtoNumber(SubSt(DisposeDate, 9, 2));
		DaysinMonth=CellGetN(CalendarCube, SubSt(DisposeDate,1,4),Subst(DisposeDate, 6, 2), 'Days');
		IF(sMonth@=DisposeMonth);
			IF(DisposeDay=1);
		
			ELSEIF(DaysinMonth = DisposeDay);
				LeaseCalc=Base;
				CellPutN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
			ELSE;
				LeaseCalc=Base \ DaysinMonth * DisposeDay ;
				CellPutN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
			ENDIF;
		ENDIF;

	ELSE;

	IF(LeaseStartYear=nYear & LeaseEndYear>nYear);
		IF(LeaseStartMonth < nMonth);
			LeaseCalc=Base;
			CellPutN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
		ELSEIF(LeaseStartMonth = nMonth);
			LeaseStartDay=StringtoNumber(SubSt(LeaseStartDate, 9, 2));
			DaysinMonth=CellGetN(CalendarCube, sYear, sMonthCalendar, 'Days');
			IF(Daysinmonth=1);
				LeaseCalc=Base;
				CellPutN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
			ELSE;
				LeaseCalc=Base \ DaysinMonth * (DaysinMonth - LeaseStartDay);
				CellPutN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
			ENDIF;	
		ENDIF;

	ELSEIF(LeaseStartYear=nYear & LeaseEndYear=nYear);
	
		IF(LeaseStartMonth < nMonth & LeaseEndMonth > nMonth);
			LeaseCalc=Base;
			CellPutN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');

		ELSEIF(LeaseStartMonth = nMonth);
			LeaseStartDay=StringtoNumber(SubSt(LeaseStartDate, 9, 2));
			DaysinMonth=CellGetN(CalendarCube, sYear, sMonthCalendar, 'Days');
			IF(LeaseStartDay=1);
				LeaseCalc=Base;
				CellPutN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
			ELSE;
				LeaseCalc=Base \ DaysinMonth * (DaysinMonth - LeaseStartDay);
				CellPutN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
			ENDIF;		

		ELSEIF(LeaseEndMonth = nMonth);
			LeaseEndDay=StringtoNumber(SubSt(LeaseEndDate, 9, 2));
			DaysinMonth=CellGetN(CalendarCube, sYear, sMonthCalendar,  'Days');
			IF(DaysinMonth = LeaseEndDay % DaysinMonth=1);
				LeaseCalc=Base;
				CellPutN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
			ELSE;
				LeaseCalc=Base \ DaysinMonth * LeaseEndDay;
				CellPutN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
			ENDIF;	
		ENDIF;


	ELSEIF(LeaseStartYear<nYear & LeaseEndYear>nYear);
		LeaseCalc=Base;
		CellPutN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
		

	
	
	ELSEIF(LeaseEndYear=nYear);
		IF(LeaseEndMonth > nMonth);
			LeaseCalc=Base;
			CellPutN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
	
		ELSEIF(LeaseEndMonth = nMonth);
			LeaseEndDay=StringtoNumber(SubSt(LeaseEndDate, 9, 2));
			DaysinMonth=CellGetN(CalendarCube, sYear, sMonthCalendar, 'Days');
			IF(DaysinMonth=1);
			ELSEIF(DaysinMonth = LeaseEndDay);
				LeaseCalc=Base;
				CellPutN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
			ELSE;
				LeaseCalc=Base \ DaysinMonth * LeaseEndDay;
				CellPutN(LeaseCalc,LeasesCube, Version, Currency, sMonth, Company, SubAccount, GLAccount, BusUnits, TenureID, 'Lease Value');
			ENDIF;	
		ENDIF;
	

	ENDIF;
	ENDIF;	
	ENdif;
	
	nCtr = nCtr + 1;
END;
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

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
920,50000
921,""
922,""
923,0
924,""
925,""
926,""
927,""
