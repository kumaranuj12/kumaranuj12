601,100
602,"ProcessUpdateCycleLeases_LoadFile"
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
560,4
pDebug
pVersion
pEmailFile
pDataSource
561,4
1
2
2
2
590,4
pDebug,0
pVersion,"Budget"
pEmailFile,"No"
pDataSource,"Leases"
637,4
pDebug,"1 to Debug"
pVersion,""
pEmailFile,""
pDataSource,"Leases / BlueSky / Adjustment?"
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,119
#****Begin: Generated Statements***
#****End: Generated Statements****


##Leases_Adjustment_Load
##Adjustment
vProcess = GetProcessName();
vPA = '}Processes';
AttrPutS('',vPA,vProcess,'Failure');
cClientTenureType = CellGetS('Global Control','Client Tenure Type','String');

IF(pDataSource@='Portfolio Leases Load File');
	pDataSource='Portfolio';
ENDIF;

### Invalid options BlueSky
IF(pVersion@='Actuals' & pDataSource@='BlueSky');
	vMessage='Process failed: Invalid selection Actuals and BlueSky.';
	AttrPutS(vMessage,vPA,vProcess,'Failure');
	ProcessQuit;
ENDIF;

IF(pVersion@='Actuals' & pDataSource@='Adjustment');
	vMessage='Process failed: Invalid selection Actuals and Adjustment.';
	AttrPutS(vMessage,vPA,vProcess,'Failure');
	ProcessQuit;
ENDIF;

sBudget=CellGetS('Global Control', 'Lease Load Budget File', 'String');
sForecast=CellGetS('Global Control', 'Lease Load Forecast File', 'String');

IF(pVersion@='Budget' & sBudget@<>'Yes' & pDataSource@='Portfolio');
	vMessage='Process failed: Budget is enabled for calculations.';
	AttrPutS(vMessage,vPA,vProcess,'Failure');
	ProcessQuit;
ELSEIF(pVersion@='Forecast' & sForecast@<>'Yes' & pDataSource@='Portfolio');
	vMessage='Process failed: Forecast is enabled for calculations.';
	AttrPutS(vMessage,vPA,vProcess,'Failure');
	ProcessQuit;
ENDIF;

### Former Parameters
pZeroCube = 0;
pZeroCompany ='';
pZeroBusUnits='';
PZeroGL_Accounts='';
pZeroFiscalMonths='';
pZeroFiscalYears='';
pEmail =  CellGetS('Global Control','Core Team Email','String');
pIncrement = 1;

### Processes
vCheckFileProcessLeases = 'update_manual_leases_check';
vZeroProcess = 'update_manual_leases_zeroout';
vLoadProcessLeases= 'update_manual_leases';
vLoadProcess = vLoadProcessLeases;

IF(pDataSource@='BlueSky');
	cFileName = 'Leases_BlueSky_Load.csv';
ELSEIF(pDataSource@='Adjustment');
	cFileName = 'Leases_Adjustment_Load.csv';
	vCheckFileProcessLeases = 'update_manual_leases_check_adjustment';
ELSE;
	cFileName = 'Leases_Load.csv';
ENDIF;

### File Check


return = ExecuteProcess(vCheckFileProcessLeases,'pVersion',pVersion,'cFileName',cFileName,'pDataSource',pDataSource);
IF(return = ProcessExitByQuit % return = ProcessExitMinorError());

	vError = 1;
ENDIF;

### Cube Load
IF (vError = 0);
	IF(pDataSource@='BlueSky');
		return_BU = ExecuteProcess('update_manual_leases_bluesky_business_units','pDebug',pdebug);
		IF(return_BU = ProcessExitMinorError());
			sMessage = 'The file has failed validation and has not uploaded. Please verify BU hierarchy within the file.';
			AttrPutS (sMessage,vPA,vProcess,'Failure');
			CubeSaveData('}ElementAttributes_Processes');
			ProcessQuit();
		ENDIF;
		return_Tenure = ExecuteProcess('update_manual_leases_bluesky_tenure','pDebug',pdebug);
		IF(return_Tenure=ProcessExitMinorError());
			sMessage = 'The file has failed validation and has not uploaded. Please verify Tenure hierarchy within the file.';
			AttrPutS (sMessage,vPA,vProcess,'Failure');
			CubeSaveData('}ElementAttributes_Processes');
			ProcessQuit();
		ENDIF;
	
		pZeroCube=1;
		ExecuteProcess(vLoadProcessLeases,'pDebug',pDebug,'pZeroCube',pZeroCube,'pZeroCompany',pZeroCompany,'pZeroBusUnits',pZeroBusUnits,'pZeroGL_Accounts',pZeroGL_Accounts,
		'pZeroFiscalMonths',pZeroFiscalMonths,'pZeroFiscalYears',pZeroFiscalYears,'pEmail',pEmail,'pEmailFile',pEmailFile,'pIncrement',pIncrement,'pVersion',pVersion,
		'pDataSource',pDataSource);

	ELSEIF(pDataSource@='Adjustment');

		ExecuteProcess(vZeroProcess,'pVersion',pVersion,'pFileName',cFileName,'pDataSource',pDataSource);
		ExecuteProcess('update_manual_leases_adjustment','pDebug',pDebug,'pZeroCube',pZeroCube,'pZeroCompany',pZeroCompany,'pZeroBusUnits',pZeroBusUnits,'pZeroGL_Accounts',pZeroGL_Accounts,
		'pZeroFiscalMonths',pZeroFiscalMonths,'pZeroFiscalYears',pZeroFiscalYears,'pEmail',pEmail,'pEmailFile',pEmailFile,'pIncrement',pIncrement,'pVersion',pVersion,
		'pDataSource',pDataSource,'pFileName',cFileName);

	ELSE;
		ExecuteProcess(vZeroProcess,'pVersion',pVersion,'pFileName',cFileName,'pDataSource',pDataSource);
		ExecuteProcess(vLoadProcessLeases,'pDebug',pDebug,'pZeroCube',pZeroCube,'pZeroCompany',pZeroCompany,'pZeroBusUnits',pZeroBusUnits,'pZeroGL_Accounts',pZeroGL_Accounts,
		'pZeroFiscalMonths',pZeroFiscalMonths,'pZeroFiscalYears',pZeroFiscalYears,'pEmail',pEmail,'pEmailFile',pEmailFile,'pIncrement',pIncrement,'pVersion',pVersion,
		'pDataSource',pDataSource);
	ENDIF;
ELSE;
	sMessage = 'The file has failed validation and has not uploaded. Please verify file content and start the file upload process again. Contact your FSL lead if you have any questions.';
	AttrPutS (sMessage,vPA,vProcess,'Failure');
	CubeSaveData('}ElementAttributes_Processes');
	ProcessQuit();
ENDIF;


573,1

574,1

575,21
#****Begin: Generated Statements***
#****End: Generated Statements****

pNode = 'SH1';
if (SubsetGetSize( 'GL_Accounts','Calculated-Account' ) >0);
  IF(pDataSource@='BlueSky');
      if(DIMIX('Leases Measures','BlueSkyValue')>0);
          ExecuteProcess('LeaseCalcs_Calculated','pVersion',pVersion,'pBusUnit',pNode,'pMeasure','BlueSkyValue' );
      endif;
  ELSEIF(pDataSource@='Adjustment');
      if(DIMIX('Leases Measures','Adjustment')>0);
          ExecuteProcess('LeaseCalcs_Calculated','pVersion',pVersion,'pBusUnit',pNode,'pMeasure','Adjustment' );
      endif;

      if(DIMIX('Leases Measures','Incremental')>0);
          ExecuteProcess('LeaseCalcs_Calculated','pVersion',pVersion,'pBusUnit',pNode,'pMeasure','Incremental' );
      endif;
  endif;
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
