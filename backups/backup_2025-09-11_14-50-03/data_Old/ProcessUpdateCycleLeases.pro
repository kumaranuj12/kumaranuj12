601,100
602,"ProcessUpdateCycleLeases"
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
560,30
pType
pName
pYear
pActMonth
pFcstVer
pPrFcstVer
pFcstBudVer
pCurrency
pScale
pMeasure
pChartVer
pChartCpVer
pChartMonth
pInputGLA
pInputSubAcct
pInputTenureID
pCopyPlan
pUpdateActuals
pCopyAnalysis
pCopyAnaName
pCompany
pReportingGLA
pReportingSubAcct
pReportingTenureID
pLeaseCalculation
pCopyAnalysisArchive
pReportingBusUnits
pImportBaseLease
pCopyAnaNameFrom
pLeaseMeasure
561,30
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
2
2
2
2
2
2
590,30
pType,""
pName,""
pYear,""
pActMonth,""
pFcstVer,""
pPrFcstVer,""
pFcstBudVer,""
pCurrency,""
pScale,""
pMeasure,""
pChartVer,""
pChartCpVer,""
pChartMonth,""
pInputGLA,""
pInputSubAcct,""
pInputTenureID,""
pCopyPlan,""
pUpdateActuals,""
pCopyAnalysis,""
pCopyAnaName,""
pCompany,""
pReportingGLA,""
pReportingSubAcct,""
pReportingTenureID,""
pLeaseCalculation,""
pCopyAnalysisArchive,""
pReportingBusUnits,""
pImportBaseLease,""
pCopyAnaNameFrom,""
pLeaseMeasure,""
637,30
pType,"Budget/Forecast/Reporting"
pName,"Budget/Forecast Alt Name"
pYear,"Year"
pActMonth,"Actuals Month"
pFcstVer,"Reporting Forecast Version"
pPrFcstVer,"Reporting PriorForecast Version"
pFcstBudVer,"Reporting Forecast Budget Version"
pCurrency,"Reporting Default Currency"
pScale,"Reporting Default Scale"
pMeasure,"Reporting Default Measure"
pChartVer,"Reporting Default Chart Version"
pChartCpVer,"Reporting Default Chart Comparison Version"
pChartMonth,"Reporting Default Chart Month"
pInputGLA,"Input Templates GLA Subset Selection"
pInputSubAcct,"Input Templates SubAccount Subset Selection"
pInputTenureID,"Input Templates TenureID Subset Selection"
pCopyPlan,"Yes/No Copy to Version within Plan Cube"
pUpdateActuals,"Yes/No Update the Actual Months in Forecast Version"
pCopyAnalysis,"Yes (E1 or Portfolio)/No Copy Plan to Analysis Version"
pCopyAnaName,"Analysis Name to Copy To"
pCompany,"Company to Copy"
pReportingGLA,"Reporting GLA Subset Selection"
pReportingSubAcct,"Reporting SubAcct Subset Selection"
pReportingTenureID,"Reporting TenureID Subset Selection"
pLeaseCalculation,"Leases Calculation"
pCopyAnalysisArchive,"Leases Archive Versions"
pReportingBusUnits,"Reporting BusUnits Subset Selection"
pImportBaseLease,"Import Base Lease Data"
pCopyAnaNameFrom,"Analysis Name to Copy From"
pLeaseMeasure,"Copy to analysis cube"
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,204

#****Begin: Generated Statements***
#****End: Generated Statements****


if ((pCopyAnaName@='Forecast' % pCopyAnaName@='Budget' % pCopyAnaName@='Actuals' % pCopyAnaName@='')
	& pCopyAnalysis@<>'No');
	vMSG = 'Process failed: Leases analysis target name is invalid';
	AttrPutS(vMSG, '}Processes', 'LeaseCalcs_0Base', 'Failure');
	CubeSaveData('ElementAttributes_}Processes');
	ItemReject(vMSG);
endif;


#Invalid selection combinations: 
if (pType@='BudgetA1' % pType@='ForecastA1');
	if (pImportBaseLease @= 'Yes' % pCopyPlan@='Yes' % pUpdateActuals@='Yes') ;
		vMSG = 'Process failed: Import Base Lease Data or To Leases Cube Forecast can not be Yes if Plan name is BudgetA1 or ForecastA1';
		AttrPutS(vMSG, '}Processes', 'LeaseCalcs_0Base', 'Failure');
		CubeSaveData('ElementAttributes_}Processes');
		ItemReject(vMSG);
	endif;
endif;

vCube = 'Global Control';
dVerPM = 'Versions_PM';
dVer = 'Versions';
dFiscalMon = 'Fiscal Months';
dYear = 'Fiscal Years'; 

pCompany=DimensionElementPrincipalName('Company', pCompany);

sProcessNm = getProcessName();
sLogFilePath = CellGetS(vCube, 'Export Folder', 'String');
sLogFile = sLogFilePath | sProcessNm | '.csv';


if (pInputTenureID@='InputTemplate');
	vInputSubsetElement = 'AHIT';
elseif(pInputTenureID@='TenureKey');
	vInputSubsetElement = 'AHG';
else;
	vInputSubsetElement = SUBST( pInputTenureID, 1, 3 );
endif;

###################################BUDGET##############################################################
IF(pType @= 'Budget' % pType@='BudgetA1');
	vActMonBud = STR((NUMBR(pYear) -1), 4, 0) | '12';
	vGrp = 'Bud';

	#Update Budget Base Year Attributes
	CellPutS(pYear, vCube, 'Lease Budget Year', 'String');
	CellPutS(pYear, vCube, 'Lease Base Year', 'String');
	ExecuteProcess('ProcessUpdateSubsetFiscalMonthYear');

	sBudget=CellGetS('Global Control', 'Lease Load Budget File', 'String');

	IF(pImportBaseLease @= 'Yes' & sBudget@='No');
		ExecuteProcess('CopyVersion - LeasesCube', 'pSourceVersion', 'Actuals', 'pTargetVersion', pType,'pMonthStart','1','pMonthEnd','12','pMonths','No');
		ExecuteProcess('CopyVersion - LeasesFixedRates','pSourceVersion','Actuals','pTargetVersion',pType);
		ExecuteProcess('update_dim_eventname_subset','pVersion','Budget');
	ENDIF;

	IF(pLeaseCalculation@= 'Yes');
		ExecuteProcess('LeaseCalcs_0Base', 'pVersion', 'Budget','pNode','AL1');
		ExecuteProcess('LeaseCalcs_4Currency','pVersion','Budget');
	ENDIF;

	IF(pCopyPlan @= 'Yes');
		ExecuteProcess('CopyVersion - LeasesCube', 'pSourceVersion', pType, 'pTargetVersion', 'Forecast','pMonthStart','1','pMonthEnd','12','pMonths','Yes');
	ENDIF;

	IF(pCopyAnalysis @<> 'No' &  (pCopyAnaName @<> '' & pCopyAnaName @<> 'Actuals'));
		vCurrentYear = CellGetS(vCube, 'Lease Budget Year', 'String');
		vActFP = ATTRS(dVerPM, pType, 'ActualFiscalPeriod_Leases');
		vCopyAnalysis = DimensionElementPrincipalName('Indicator_Leases', pCopyAnalysis );
		CellPutS(vCopyAnalysis, vCube, 'Lease Currency Filter', 'String');
		ExecuteProcess('CopyVersion - Leases to Leases Analysis', 'pSourceVersion', pType, 'pCompany', pCompany, 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear, 'pTargetVersion', pCopyAnaName,'pLeaseMeasure',pLeaseMeasure);

		#Update Versions Attributes
		AttrPutS(vActFP, dVer, pCopyAnaName, 'ActualFiscalPeriod_Leases');
		AttrPutS(pYear, dVer, pCopyAnaName, 'CurrentFiscalYr_Leases');
		AttrPutS(vGrp, dVer, pCopyAnaName, 'ForecastGrp');
	ENDIF;


	IF(pCopyAnalysisArchive @= 'Yes' & (pCopyAnaName @<> '' & pCopyAnaName @<> 'Actuals'));
		vCurrentYear = CellGetS(vCube, 'Lease Budget Year', 'String');
		ExecuteProcess('CopyVersion - LeasesAnalysisCube', 'pCompany',pCompany,'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear, 'pTargetVersion', pCopyAnaName,'pSourceVersion', pCopyAnaNameFrom);
	ENDIF;


	CellPutS(pInputGLA, vCube, 'Lease Bud Input GLA Subset', 'String');
	CellPutS(pInputSubAcct, vCube, 'Lease Bud Input SubAcct Subset', 'String');
	CellPutS(pInputTenureID, vCube, 'Lease Bud Input TenureID Subset', 'String');

	ExecuteProcess('ProcessUpdateLeaseInputSubsets','pInputSubAcct',pInputSubAcct,'pInputTenureID',pInputTenureID,'pType','Budget');

	AttrPutS(pName, dVerPM, pType, 'AltName_Leases');
	AttrPutS(vActMonBud, dVerPM, pType, 'ActualFiscalPeriod_Leases');
	AttrPutS(pYear, dVerPM, pType, 'CurrentFiscalYr_Leases');

ENDIF;

###################################FORECAST##############################################################
IF(pType @= 'Forecast' % pType@='ForecastA1');
	vMon = DimensionElementPrincipalName(dFiscalMon, pActMonth);
	vActMon = pYear |  SUBST(vMon, 2, 2);
	vGrp = 'Fcst';

	#Update Forecast Base Year Attributes
	CellPutS(pYear, vCube, 'Lease Forecast Year', 'String');
	CellPutS(pYear, vCube, 'Lease Base Year', 'String');
	ExecuteProcess('ProcessUpdateSubsetFiscalMonthYear');

	sForecast=CellGetS('Global Control', 'Lease Load Forecast File', 'String');

	IF(pImportBaseLease @= 'Yes' & sForecast@='No');

		ExecuteProcess('CopyVersion - LeasesCube', 'pSourceVersion', 'Actuals', 'pTargetVersion', pType,'pMonthStart','1','pMonthEnd','12','pMonths','No');
		ExecuteProcess('CopyVersion - LeasesFixedRates','pSourceVersion','Actuals','pTargetVersion',pType);
		ExecuteProcess('update_dim_eventname_subset','pVersion','Forecast');
	ENDIF;

	IF(pLeaseCalculation@= 'Yes');
		ExecuteProcess('LeaseCalcs_0Base', 'pVersion', pType,'pNode','AL1');
		ExecuteProcess('LeaseCalcs_4Currency','pVersion',pType);
	ENDIF;

	IF(pCopyPlan @= 'Yes');
		ExecuteProcess('CopyVersion - LeasesCube', 'pSourceVersion', pType, 'pTargetVersion', 'PriorForecast','pMonthStart','1','pMonthEnd','12','pMonths','Yes');
	ENDIF;


	IF(pCopyAnalysis @<> 'No' & (pCopyAnaName @<> '' & pCopyAnaName @<> 'Actuals'));
		vCurrentYear = CellGetS(vCube, 'Lease Forecast Year', 'String');
		vActFP = ATTRS(dVerPM, pType, 'ActualFiscalPeriod_Leases');
		vCopyAnalysis = DimensionElementPrincipalName('Indicator_Leases', pCopyAnalysis );
		CellPutS(vCopyAnalysis, vCube, 'Lease Currency Filter', 'String');
		ExecuteProcess('CopyVersion - Leases to Leases Analysis', 'pSourceVersion', pType, 'pCompany', pCompany, 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear, 'pTargetVersion', pCopyAnaName,'pLeaseMeasure',pLeaseMeasure);

		#Update Versions Attributes
		AttrPutS(vActFP, dVer, pCopyAnaName, 'ActualFiscalPeriod_Leases');
		AttrPutS(vCurrentYear, dVer, pCopyAnaName, 'CurrentFiscalYr_Leases');
		AttrPutS(vGrp, dVer, pCopyAnaName, 'ForecastGrp');
	ENDIF;

	IF(pCopyAnalysisArchive @= 'Yes' & (pCopyAnaName @<> '' & pCopyAnaName @<> 'Actuals'));
		vCurrentYear = CellGetS(vCube, 'Lease Forecast Year', 'String');
		ExecuteProcess('CopyVersion - LeasesAnalysisCube', 'pCompany',pCompany,'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear, 'pTargetVersion', pCopyAnaName,'pSourceVersion',pCopyAnaNameFrom);
	ENDIF;


	CellPutS(vMon, vCube, 'Lease Actuals Month', 'String');
	CellPutS(pInputGLA, vCube, 'Lease Fcst Input GLA Subset', 'String');
	CellPutS(pInputSubAcct, vCube, 'Lease Fcst Input SubAcct Subset', 'String');
	CellPutS(pInputTenureID, vCube, 'Lease Fcst Input TenureID Subset', 'String');

	ExecuteProcess('ProcessUpdateLeaseInputSubsets','pInputSubAcct',pInputSubAcct,'pInputTenureID',pInputTenureID,'pType','Forecast');

	#Update Versions_PM Attributes
	AttrPutS(pName, dVerPM, pType, 'AltName_Leases');
	AttrPutS(vActMon, dVerPM, pType, 'ActualFiscalPeriod_Leases');
	AttrPutS(pYear, dVerPM, pType, 'CurrentFiscalYr_Leases');


	IF(pUpdateActuals @= 'Yes');
		vActEndMon = NumberToString(CellGetN(vCube, 'Lease Actuals Month', 'Value'));
		IF (vActEndMon@<>'0');
			ExecuteProcess('CopyVersion - LeasesCube', 'pSourceVersion', 'Actuals', 'pTargetVersion', 'Forecast', 'pMonthStart', '1', 'pMonthEnd', vActEndMon,'pMonths','Yes');
		ENDIF;
	ENDIF;

ENDIF;
###################################REPORTING##################################################
IF(pType @= 'Reporting');
	vMon = DimensionElementPrincipalName(dFiscalMon, pActMonth);
	vCMon = DimensionElementPrincipalName(dFiscalMon, pChartMonth);

	CellPutS(pYear, vCube, 'Lease Reporting Year', 'String');
	CellPutS(vMon, vCube, 'Lease Reporting Actuals Month', 'String');
	CellPutS(pFcstVer, vCube, 'Lease Reporting Comparison Version 1', 'String');
	CellPutS(pPrFcstVer, vCube, 'Lease Reporting Comparison Version 2', 'String');
	CellPutS(pFcstBudVer, vCube, 'Lease Reporting Budget Version', 'String');
	CellPutS(pCurrency, vCube, 'Lease Reporting Currency', 'String');
	CellPutS(pScale, vCube, 'Lease Reporting Scale', 'String');
	CellPutS(pMeasure, vCube, 'Lease Reporting Measure', 'String');
	CellPutS(pChartVer, vCube, 'Lease Reporting Chart Version', 'String');
	CellPutS(pChartCpVer, vCube, 'Lease Reporting Chart Comparison Version', 'String');
	CellPutS(vCMon, vCube, 'Lease Reporting Chart Month', 'String');
	CellPutS(pReportingGLA, vCube, 'Lease Reporting GLA Subset', 'String');
	CellPutS(pReportingSubAcct, vCube, 'Lease Reporting SubAcct Subset', 'String');
	CellPutS(pReportingTenureID, vCube, 'Lease Reporting TenureID Subset', 'String');
	CellPutS(pReportingBusUnits, vCube, 'Lease Reporting BusUnits Subset', 'String');

	vTenureMDX = '{TM1DRILLDOWNMEMBER( {[Tenure ID].['|vInputSubsetElement|']}, ALL, RECURSIVE )}';
	SubsetMDXSet( 'Tenure ID', 'Lease Report Subset', vTenureMDX );

	ExecuteProcess('ProcessUpdateLeaseReportSubsets','pReportingBusUnits',pReportingBusUnits,'pReportingSubAcct',pReportingSubAcct,'pReportingTenureID',pReportingTenureID);

ENDIF;

###################################EXPORT#######################################################
ASCIIOutput(sLogFile, pType, vActMon, vActMonBud, vMon, pActMonth, pYear, pFcstVer, pPrFcstVer, pFcstBudVer);
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,6

#****Begin: Generated Statements***
#****End: Generated Statements****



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
920,50000
921,""
922,""
923,0
924,""
925,""
926,""
927,""
