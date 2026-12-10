601,100
602,"ProcessUpdateCycleLeasesA1"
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
560,8
pType
pLeaseCalculation
pCopyAnalysis
pLeaseMeasure
pCopyAnaName
pCompany
pYear
pUpdateACtuals
561,8
2
2
2
2
2
2
2
2
590,8
pType,""
pLeaseCalculation,""
pCopyAnalysis,""
pLeaseMeasure,""
pCopyAnaName,""
pCompany,""
pYear,""
pUpdateACtuals,"No"
637,8
pType,""
pLeaseCalculation,""
pCopyAnalysis,""
pLeaseMeasure,""
pCopyAnaName,""
pCompany,""
pYear,""
pUpdateACtuals,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,67

#****Begin: Generated Statements***
#****End: Generated Statements****

vCube = 'Global Control';
dVerPM = 'Versions_PM';
dVer = 'Versions';
dFiscalMon = 'Fiscal Months';
dYear = 'Fiscal Years'; 

asciioutput('..\testa1.txt',pCopyAnalysis, pType);
if ((pCopyAnalysis @<> 'No') & (pCopyAnaName@='Forecast' % pCopyAnaName@='Budget' % pCopyAnaName@='Actuals' % pCopyAnaName@=''));
	vMSG = 'Process failed: Leases analysis target name is invalid';
	AttrPutS(vMSG, '}Processes', 'LeaseCalcs_0Base', 'Failure');
	CubeSaveData('ElementAttributes_}Processes');
	ItemReject(vMSG);
endif;

ExecuteProcess('ProcessUpdateSubsetFiscalMonthYear');

IF(pType @= 'BudgetA1');
	vGrp = 'Bud';
	IF(pLeaseCalculation@= 'Yes');
		ExecuteProcess('LeaseCalcs_0Base', 'pVersion', pType,'pNode','AL1');
		ExecuteProcess('LeaseCalcs_4Currency','pVersion',pType);
	ENDIF;

	IF(pCopyAnalysis @<> 'No');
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
elseif(pType @= 'ForecastA1');
	vGrp = 'Fcst';
	IF(pLeaseCalculation@= 'Yes');
		ExecuteProcess('LeaseCalcs_0Base', 'pVersion', pType,'pNode','AL1');
		ExecuteProcess('LeaseCalcs_4Currency','pVersion',pType);
	ENDIF;

	IF(pUpdateActuals @= 'Yes');
		vActEndMon = NumberToString(CellGetN(vCube, 'Lease Actuals Month', 'Value'));
		IF (vActEndMon@<>'0');
			ExecuteProcess('CopyVersion - LeasesCube', 'pSourceVersion', 'Actuals', 'pTargetVersion', 'ForecastA1', 'pMonthStart', '1', 'pMonthEnd', vActEndMon,'pMonths','Yes');
		ENDIF;
	ENDIF;

	IF(pCopyAnalysis @<> 'No');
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

endif;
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
