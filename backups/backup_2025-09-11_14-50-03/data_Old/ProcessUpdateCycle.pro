601,100
602,"ProcessUpdateCycle"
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
560,32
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
pReviewGLA
pReviewSubAcct
pCopyPlan
pUpdateActuals
pCopyAnalysis
pCopyAnaName
pCompany
pInputSubledger
pReportingGLA
pReportingSubledger
pCopyDetailToPlan
pReportingSubAcct
pReportingVendor
pInputVendor
pSubledgertoGL
pRunAllocation
pCopyLeasestoPlan
561,32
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
2
2
590,32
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
pReviewGLA,""
pReviewSubAcct,""
pCopyPlan,""
pUpdateActuals,""
pCopyAnalysis,""
pCopyAnaName,""
pCompany,""
pInputSubledger,""
pReportingGLA,""
pReportingSubledger,""
pCopyDetailToPlan,""
pReportingSubAcct,""
pReportingVendor,""
pInputVendor,""
pSubledgertoGL,""
pRunAllocation,""
pCopyLeasestoPlan,""
637,32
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
pReviewGLA,"Review Templates GLA Subset Selection"
pReviewSubAcct,"Review Templates SubAccount Subset Selection"
pCopyPlan,"Yes/No Copy to Version within Plan Cube"
pUpdateActuals,"Yes/No Update the Actual Months in Forecast Version"
pCopyAnalysis,"Yes/No Copy Plan to Analysis Version"
pCopyAnaName,"Analysis Name to copy to"
pCompany,"Company to Copy"
pInputSubledger,"Input Templates Subledger Subset Selection"
pReportingGLA,"Reporting GLA Subset Selection"
pReportingSubledger,"Reporting Subledger Subset Selection"
pCopyDetailToPlan,"Copy Detail to Plan"
pReportingSubAcct,"Reporting SubAcct Subset Selection"
pReportingVendor,"Reporting Vendor Subset Selection"
pInputVendor,"Input Template Vendor Subset Selection"
pSubledgertoGL,"DFAT ONLY - Map Subledger to GL Account"
pRunAllocation,"Yes/No to run allocationfor consolidation level plan"
pCopyLeasestoPlan,"Yes/No to copy leases into FM"
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,295

#****Begin: Generated Statements***
#****End: Generated Statements****

if (pCopyAnaName@='Forecast' % pCopyAnaName@='Budget' % pCopyAnaName@='Actuals');
	ProcessError;
endif;


vNumberYears = StringToNumber(CellGetS('Global Control', 'FM Years', 'String'));

vCube = 'Global Control';
dVerPM = 'Versions_PM';
dVer = 'Versions';
dFiscalMon = 'Fiscal Months';
dYear = 'Fiscal Years'; 
vClientType = CellGetN(vCube, 'Client Model Type', 'Value');

cConsolidationPlanning='No';
IF(DIMIX('Global Control Items','Consolidated level planning')<>0);
	cConsolidationPlanning=CellGetS('Global Control','Consolidated level planning','String');
ENDIF;

vClientCorrigo='No';
IF(DIMIX('Global Control Items','Client Corrigo')<>0);
	vClientCorrigo=CellGetS(vCube, 'Client Corrigo', 'String');
ENDIF;

sProcessNm = getProcessName();
sLogFilePath = CellGetS(vCube, 'Export Folder', 'String');
sLogFile = sLogFilePath | sProcessNm | '.csv';
vFMYear = CellGetN('Global Control', 'FM Years','Value');

IF(pType @= 'Budget');
	SubsetDeleteAllElements( 'Fiscal Years', 'FMBudget' );
	vBudget = CellGetS('Global Control', 'Budget Year', 'String');
	nIndex = 1;
	WHILE( nIndex <= vNumberYears );
		SubsetElementInsert( 'Fiscal Years', 'FMBudget', vBudget, 0 );
		vBudget = DNEXT( 'Fiscal Years', vBudget );
		nIndex = nIndex + 1;
	END;

	vActMonBud = STR((NUMBR(pYear) -1), 4, 0) | '12';
	vGrp = 'Bud';
######DFAT ONLY#############
# IF(pSubledgertoGL@= 'Yes' % pCopyPlan@='Yes' % pCopyDetailtoPlan@='Yes' % pCopyAnalysis@='Yes');
#	vCurrentYear = CellGetS(vCube, 'Budget Year', 'String');
#	ExecuteProcess('CopyVersion - OpexDetail Subledger-GL', 'pSourceVersion',pType, 'pTargetVersion',pType,'pSourceYear',vCurrentYear,'pTargetYear',vCurrentYear, 'pMonthStart', '1', 'pMonthEnd', '12');
#ENDIF;

	IF(pRunAllocation@='Yes' & cConsolidationPlanning@='Yes');
		ExecuteProcess('update_data_allocate','pNode','AC1','pVersion','Budget','pYear',pYear);
	ENDIF;

	IF(pCopyPlan @= 'Yes');
		vCurrentYear = CellGetS(vCube, 'Budget Year', 'String');
		nIndex = 1;
		WHILE( nIndex <= vFMYear );
			ExecuteProcess('CopyVersion - OpexDetail Values', 'pSourceVersion', pType, 'pTargetVersion', 'Forecast', 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear, 'pMonthStart', '1', 'pMonthEnd', '12');
			ExecuteProcess('CopyVersion - OpexDetail Text', 'pSourceVersion', pType, 'pTargetVersion', 'Forecast', 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear);
			ExecuteProcess('CopyVersion - OpexPlan Values', 'pSourceVersion', pType, 'pTargetVersion', 'Forecast', 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear, 'pMonthStart', '1', 'pMonthEnd', '12');
			ExecuteProcess('CopyVersion - OpexPlan Text', 'pSourceVersion', pType, 'pTargetVersion', 'Forecast', 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear);
			vCurrentYear = NumberToString(StringToNumber(vCurrentYear) + 1);
			nIndex = nIndex + 1;
		END;
	ENDIF;

          
	IF(pCopyDetailToPlan @= 'Yes');
		vCurrentYear = CellGetS(vCube, 'Budget Year', 'String');
		nIndex = 1;
		WHILE( nIndex <= vFMYear );
			ExecuteProcess('CopyVersion - OpexDetail to OpexPlan Value', 'pSourceVersion',pType, 'pCompany','All Companies', 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear,'pTargetVersion', pType);
			vCurrentYear = NumberToString(StringToNumber(vCurrentYear) + 1);
			nIndex = nIndex + 1;
		END;
	ENDIF;


	IF(pCopyAnalysis @= 'Yes' & (pCopyAnaName @<> '' & pCopyAnaName @<> 'Actuals'));
		vCurrentYear = CellGetS(vCube, 'Budget Year', 'String');
		vActFP = ATTRS(dVerPM, pType, 'ActualFiscalPeriod');
		nIndex = 1;
		WHILE( nIndex <= vFMYear );
			ExecuteProcess('CopyVersion - OpexDetail to OpexDetailAnalysis Value', 'pSourceVersion', pType, 'pCompany', pCompany, 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear, 'pTargetVersion', pCopyAnaName);
			ExecuteProcess('CopyVersion - OpexDetail to OpexDetailAnalysis Text', 'pSourceVersion', pType, 'pCompany', pCompany, 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear, 'pTargetVersion', pCopyAnaName);
			ExecuteProcess('CopyVersion - OpexPlan to OpexAnalysis Value', 'pSourceVersion', pType, 'pCompany', pCompany, 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear, 'pTargetVersion', pCopyAnaName);
			ExecuteProcess('CopyVersion - OpexPlan to OpexAnalysis Text', 'pSourceVersion', pType, 'pCompany', pCompany, 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear, 'pTargetVersion', pCopyAnaName);
			vCurrentYear = NumberToString(StringToNumber(vCurrentYear) + 1);
			nIndex = nIndex + 1;
		END;

		#Update Versions Attributes	
		AttrPutS(vActFP, dVer, pCopyAnaName, 'ActualFiscalPeriod');
		AttrPutS(pYear, dVer, pCopyAnaName, 'CurrentFiscalYr');
		AttrPutS(vGrp, dVer, pCopyAnaName, 'ForecastGrp');
	ENDIF;

	 
	IF(pCopyLeasestoPlan@='Yes');
		vCurrentYear = CellGetS(vCube, 'Budget Year', 'String');
		nIndex = 1;
		WHILE( nIndex <= vFMYear );
			ExecuteProcess('CopyVersion - Leases to Plan Cube','pSourceVersion',pType,'pCompany',pCOmpany,'pSourceYear',vCurrentYear,'pTargetYear',vCUrrentYear);
			IF(vClientType=0);
				ExecuteProcess('CopyVersion - OpexDetail to OpexPlan Value', 'pSourceVersion',pType, 'pCompany','All Companies', 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear,'pTargetVersion', pType);
 			ENDIF;
			vCurrentYear = NumberToString(StringToNumber(vCurrentYear) + 1);
			nIndex = nIndex + 1;
		END;
	ENDIF;


	CellPutS(pYear, vCube, 'Budget Year', 'String');
	CellPutS(pInputGLA, vCube, 'Bud Input GLA Subset', 'String');
	CellPutS(pInputSubAcct, vCube, 'Bud Input SubAcct Subset', 'String');
	CellPutS(pInputSubledger, vCube, 'Bud Input Subledger Subset', 'String');
	CellPutS(pInputVendor, vCube, 'Bud Input Vendor Subset', 'String');
	CellPutS(pReviewGLA, vCube, 'Bud Review GLA Subset', 'String');
	CellPutS(pReviewSubAcct, vCube, 'Bud Review SubAcct Subset', 'String');
	AttrPutS(pName, dVerPM, pType, 'AltName');
	AttrPutS(vActMonBud, dVerPM, pType, 'ActualFiscalPeriod');
	AttrPutS(pYear, dVerPM, pType, 'CurrentFiscalYr');

ENDIF;

IF(pType @= 'Forecast');
	vMon = DimensionElementPrincipalName(dFiscalMon, pActMonth);
	vActMon = pYear |  SUBST(vMon, 2, 2);
	vGrp = 'Fcst';
    
	SubsetDeleteAllElements( 'Fiscal Years', 'FMForecast' );
	vForecast  = CellGetS('Global Control', 'Forecast Year', 'String');
	nIndex = 1;
	WHILE( nIndex <= vNumberYears );
		SubsetElementInsert( 'Fiscal Years', 'FMForecast', vForecast, 0 );
		vForecast = DNEXT( 'Fiscal Years', vForecast );
		nIndex = nIndex + 1;
	END;
	
	####DFAT ONLY
	#  IF(pSubledgertoGL@= 'Yes' % pCopyPlan@='Yes' % pCopyDetailtoPlan@='Yes' % pCopyAnalysis@='Yes');
	#     vFcstMonStart = NumberToString(CellGetN(vCube, 'Actuals Month', 'Value')+1);
	#   vCurrentYear = CellGetS(vCube, 'Forecast Year', 'String');
	# ExecuteProcess('CopyVersion - OpexDetail Subledger-GL', 'pSourceVersion',pType, 'pTargetVersion',pType,'pSourceYear',vCurrentYear,'pTargetYear',vCurrentYear, 'pMonthStart',vFcstMonStart, 'pMonthEnd', '12');
	#ENDIF;
	
    IF(pRunAllocation@='Yes' & cConsolidationPlanning@='Yes');
		ExecuteProcess('update_data_allocate','pNode','AC1','pVersion','Forecast','pYear',pYear);
	ENDIF;
	
	
	IF(pCopyPlan @= 'Yes');
		vCurrentYear = CellGetS(vCube, 'Forecast Year', 'String');
		nIndex = 1;
		WHILE( nIndex <= vFMYear );
			ExecuteProcess('CopyVersion - OpexDetail Values', 'pSourceVersion', pType, 'pTargetVersion', 'PriorForecast', 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear, 'pMonthStart', '1', 'pMonthEnd', '12');
			ExecuteProcess('CopyVersion - OpexDetail Text', 'pSourceVersion', pType, 'pTargetVersion', 'PriorForecast', 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear);
			ExecuteProcess('CopyVersion - OpexPlan Values', 'pSourceVersion', pType, 'pTargetVersion', 'PriorForecast', 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear, 'pMonthStart', '1', 'pMonthEnd', '12');
			ExecuteProcess('CopyVersion - OpexPlan Text', 'pSourceVersion', pType, 'pTargetVersion', 'PriorForecast', 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear);
			vCurrentYear = NumberToString(StringToNumber(vCurrentYear) + 1);
			nIndex = nIndex + 1;
		END;

		
	ENDIF;
	
	IF(pCopyDetailToPlan@= 'Yes');
		vCurrentYear = CellGetS(vCube, 'Forecast Year', 'String');
		nIndex = 1;
		WHILE( nIndex <= vFMYear );
			ExecuteProcess('CopyVersion - OpexDetail to OpexPlan Value', 'pSourceVersion',pType, 'pCompany','All Companies', 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear,'pTargetVersion',pType);
			vCurrentYear = NumberToString(StringToNumber(vCurrentYear) + 1);
			nIndex = nIndex + 1;
		END;
		
	ENDIF;
	
	IF(pCopyAnalysis @= 'Yes' & (pCopyAnaName @<> '' & pCopyAnaName @<> 'Actuals'));
		vCurrentYear = CellGetS(vCube, 'Forecast Year', 'String');
		vActFP = ATTRS(dVerPM, pType, 'ActualFiscalPeriod');
		nIndex = 1;
		WHILE( nIndex <= vFMYear );
			ExecuteProcess('CopyVersion - OpexDetail to OpexDetailAnalysis Value', 'pSourceVersion', pType, 'pCompany', pCompany, 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear, 'pTargetVersion', pCopyAnaName);
			ExecuteProcess('CopyVersion - OpexDetail to OpexDetailAnalysis Text', 'pSourceVersion', pType, 'pCompany', pCompany, 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear, 'pTargetVersion', pCopyAnaName);
			ExecuteProcess('CopyVersion - OpexPlan to OpexAnalysis Value', 'pSourceVersion', pType, 'pCompany', pCompany, 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear, 'pTargetVersion', pCopyAnaName);
			ExecuteProcess('CopyVersion - OpexPlan to OpexAnalysis Text', 'pSourceVersion', pType, 'pCompany', pCompany, 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear, 'pTargetVersion', pCopyAnaName);
			vCurrentYear = NumberToString(StringToNumber(vCurrentYear) + 1);
			nIndex = nIndex + 1;
		END;
		
		#Update Versions Attributes
		AttrPutS(vActFP, dVer, pCopyAnaName, 'ActualFiscalPeriod');
		AttrPutS(vCurrentYear, dVer, pCopyAnaName, 'CurrentFiscalYr');
		AttrPutS(vGrp, dVer, pCopyAnaName, 'ForecastGrp');
	ENDIF;

		
	CellPutS(pYear, vCube, 'Forecast Year', 'String');
	CellPutS(vMon, vCube, 'Actuals Month', 'String');
	CellPutS(pInputGLA, vCube, 'Fcst Input GLA Subset', 'String');
	CellPutS(pInputSubAcct, vCube, 'Fcst Input SubAcct Subset', 'String');
	CellPutS(pInputSubledger, vCube, 'Fcst Input Subledger Subset', 'String');
	CellPutS(pInputVendor, vCube, 'Fcst Input Vendor Subset', 'String');
	CellPutS(pReviewGLA, vCube, 'Fcst Review GLA Subset', 'String');
	CellPutS(pReviewSubAcct, vCube, 'Fcst Review SubAcct Subset', 'String');
	
	#Update Versions_PM Attributes
	AttrPutS(pName, dVerPM, pType, 'AltName');
	AttrPutS(vActMon, dVerPM, pType, 'ActualFiscalPeriod');
	AttrPutS(pYear, dVerPM, pType, 'CurrentFiscalYr');
	
	IF(pUpdateActuals @= 'Yes');
		vActEndMon = NumberToString(CellGetN(vCube, 'Actuals Month', 'Value'));

		vFcstMon = ATTRS('Fiscal Months',CellGetS(vCube, 'Actuals Month', 'String'),'NextMonth');

		IF(SUBST(vFcstMon,2,1)@='0');
			vFcstMonN=SUBST(vFcstMon,3,1);
		ELSE;
			vFcstMonN=SUBST(vFcstMon,2,2);
		ENDIF;
		
		vCurrentYear = CellGetS(vCube, 'Forecast Year', 'String');	
		IF(vActEndMon@<>'0');
			IF(vClientType=1);
				#Opex Detail
				ExecuteProcess('CopyVersion - OpexDetail Values', 'pSourceVersion', 'Actuals', 'pTargetVersion', 'Forecast', 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear, 'pMonthStart', '1', 'pMonthEnd', vActEndMon);
			ELSE;
				#Opex Plan
				ExecuteProcess('CopyVersion - OpexDetail Values', 'pSourceVersion', 'Actuals', 'pTargetVersion', 'Forecast', 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear, 'pMonthStart', '1', 'pMonthEnd', vActEndMon);
				ExecuteProcess('CopyVersion - OpexPlan Values', 'pSourceVersion', 'Actuals', 'pTargetVersion', 'Forecast', 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear, 'pMonthStart', '1', 'pMonthEnd', vActEndMon);
			ENDIF;

		ENDIF;

		IF(vClientCorrigo@='Yes');
			IF(vClientType=1);
				#Opex Detail
				ExecuteProcess('CopyVersion - OpexDetailMTDActuals', 'pSourceVersion', 'Actuals', 'pTargetVersion', 'Forecast', 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear, 'pMonthStart',vFcstMonN, 'pMonthEnd',vFcstMonN);
				IF(DIMIX('Global Control Items','Client Corrigo Name')<>0 & CellGetS('Global Control','Client Corrigo Name','String')@<>'');
					ExecuteProcess('CopyVersion - OpexWorkOrder to OpexDetail Values', 'pSourceVersion','Forecast','pCompany','All Companies', 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear,'pTargetVersion', 'Forecast', 'pMonthStart',vFcstMonN, 'pMonthEnd', vFcstMonN);
				ENDIF;
			ELSE;
				#Opex Plan
				ExecuteProcess('CopyVersion - OpexDetailMTDActuals', 'pSourceVersion', 'Actuals', 'pTargetVersion', 'Forecast', 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear, 'pMonthStart',vFcstMonN, 'pMonthEnd',vFcstMonN);
				ExecuteProcess('CopyVersion - OpexPlanMTDActuals', 'pSourceVersion', 'Actuals', 'pTargetVersion', 'Forecast', 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear, 'pMonthStart',vFcstMonN, 'pMonthEnd',vFcstMonN);
				IF(DIMIX('Global Control Items','Client Corrigo Name')<>0 & CellGetS('Global Control','Client Corrigo Name','String')@<>'');
					ExecuteProcess('CopyVersion - OpexWorkOrder to OpexPlan Values', 'pSourceVersion','Forecast','pCompany','All Companies', 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear,'pTargetVersion', 'Forecast', 'pMonthStart',vFcstMonN, 'pMonthEnd', vFcstMonN);
				ENDIF;
			ENDIF;
		ENDIF;
	ENDIF;

	IF(pCopyLeasestoPlan@='Yes');

		vCurrentYear = CellGetS(vCube, 'Forecast Year', 'String');
		nIndex = 1;
		WHILE( nIndex <= vFMYear );
			ExecuteProcess('CopyVersion - Leases to Plan Cube','pSourceVersion',pType,'pCompany',pCOmpany,'pSourceYear',vCurrentYear,'pTargetYear',vCUrrentYear);
			IF(vClientType=0);
				ExecuteProcess('CopyVersion - OpexDetail to OpexPlan Value', 'pSourceVersion',pType, 'pCompany','All Companies', 'pSourceYear', vCurrentYear, 'pTargetYear', vCurrentYear,'pTargetVersion', pType);
 			ENDIF;
			vCurrentYear = NumberToString(StringToNumber(vCurrentYear) + 1);
			nIndex = nIndex + 1;
		END;
	endif;
ENDIF;

IF(pType @= 'Reporting');
     vMon = DimensionElementPrincipalName(dFiscalMon, pActMonth);
     vCMon = DimensionElementPrincipalName(dFiscalMon, pChartMonth);

     CellPutS(pYear, vCube, 'Reporting Year', 'String');
     CellPutS(vMon, vCube, 'Reporting Actuals Month', 'String');
     CellPutS(pFcstVer, vCube, 'Reporting Forecast Version', 'String');
     CellPutS(pPrFcstVer, vCube, 'Reporting PriorForecast Version', 'String');
     CellPutS(pFcstBudVer, vCube, 'Reporting Forecast Budget Version', 'String');
     CellPutS(pCurrency, vCube, 'Reporting Currency', 'String');
     CellPutS(pScale, vCube, 'Reporting Scale', 'String');
     CellPutS(pMeasure, vCube, 'Reporting Measure', 'String');
     CellPutS(pChartVer, vCube, 'Reporting Chart Version', 'String');
     CellPutS(pChartCpVer, vCube, 'Reporting Chart Comparison Version', 'String');
     CellPutS(vCMon, vCube, 'Reporting Chart Month', 'String');
     CellPutS(pReportingGLA, vCube, 'Reporting GLA Subset', 'String');
     CellPutS(pReportingSubledger, vCube, 'Reporting Subledger Subset', 'String');
     CellPutS(pReportingSubAcct, vCube, 'Reporting SubAcct Subset', 'String');
     CellPutS(pReportingVendor, vCube, 'Reporting Vendor Subset', 'String');

    ExecuteProcess('ProcessUpdateReportSubsets','pReportingSubAcct',pReportingSubAcct,'pReportingSubledger',pReportingSubledger);

ENDIF;

ASCIIOutput(sLogFile, pType, vActMon, vActMonBud, vMon, pActMonth, pYear, pFcstVer, pPrFcstVer, pFcstBudVer);
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,44

#****Begin: Generated Statements***
#****End: Generated Statements****


vNumberYears = CellGetN('Global Control', 'FM Years', 'Value');

if (SubsetExists( 'Fiscal Years', 'FMReport' )=0);
	SubsetCreate( 'Fiscal Years', 'FMReport');
else;
	SubsetDeleteAllElements( 'Fiscal Years', 'FMReport' );
endif;

if (SubsetExists( 'Fiscal Years', 'FMBudget' )=0);
	SubsetCreate( 'Fiscal Years', 'FMBudget');
else;
	SubsetDeleteAllElements( 'Fiscal Years', 'FMBudget' );
endif;

if (SubsetExists( 'Fiscal Years', 'FMForecast' )=0);
	SubsetCreate( 'Fiscal Years', 'FMForecast');
else;
	SubsetDeleteAllElements( 'Fiscal Years', 'FMForecast' );
endif;

vBudget = CellGetS('Global Control', 'Budget Year', 'String');
vForecast  = CellGetS('Global Control', 'Forecast Year', 'String');
vReport = CellGetS('Global Control', 'Reporting Year', 'String');
nIndex = 1;
WHILE( nIndex <= vNumberYears );
	SubsetElementInsert( 'Fiscal Years', 'FMBudget', vBudget, 0 );
	SubsetElementInsert( 'Fiscal Years', 'FMForecast', vForecast, 0 );
	SubsetElementInsert( 'Fiscal Years', 'FMReport', vReport, 0 );
	vBudget = DNEXT( 'Fiscal Years', vBudget );
	vForecast = DNEXT( 'Fiscal Years', vForecast );
	vReport = DNEXT( 'Fiscal Years', vReport );
	nIndex = nIndex + 1;
END;

SubsetAliasSet( 'Fiscal Years', 'FMBudget', 'AltName' );
SubsetAliasSet( 'Fiscal Years', 'FMForecast', 'AltName' );
SubsetAliasSet( 'Fiscal Years', 'FMReport', 'AltName' );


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
