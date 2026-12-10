601,100
602,"ProcessUpdateCycle_LoadFile"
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
560,5
pDebug
pVersion
pYear
pEmailFile
pSourceData
561,5
1
2
2
2
2
590,5
pDebug,1
pVersion,"Budget"
pYear,"2021"
pEmailFile,"no"
pSourceData,"FM"
637,5
pDebug,"1 to Debug"
pVersion,""
pYear,""
pEmailFile,""
pSourceData,"Facility Management or BlueSky"
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,120

#****Begin: Generated Statements***
#****End: Generated Statements****

vProcess = GetProcessName();
vPA = '}Processes';
AttrPutS('',vPA,vProcess,'Failure');

pIncrement = 0;
pEmail =  CellGetS('Global Control','Core Team Email','String');
cClientType =  CellGetS('Global Control','Client Model Type','String');

cClientSubAcctType = CellGetS('Global Control','Client SubAcct Type','String');


## Validate Options Blue Sky
IF (pVersion@='Actuals' & pSourceData@='BlueSky');
	vMessage='Process failed: Invalid selection Actuals and BlueSky.';
	AttrPutS(vMessage,vPA,vProcess,'Failure');
	ProcessQuit;
ENDIF;




# Processes

vCheckFileProcessBalance = 'update_manual_opex_plan_check';
vLoadProcessOpexPlanZeroOut='update_manual_opex_plan_zeroout';
vLoadProcessOpexPlan = 'update_manual_opex_plan';

vCheckFileProcessDetail = 'update_manual_opex_detail_check';
vLoadProcessOpexDetailZeroOut='update_manual_opex_detail_zeroout';
vLoadProcessOpexDetail = 'update_manual_opex_detail';

pZeroCube=0;
pZeroCompany ='';
pZeroBusUnits='';
pZeroGL_Accounts='';
pZeroFiscalMonths='';
pZeroFiscalYears='';
pZeroSubLedger='';
pZeroVendor='';
pEmail = CellGetS('Global Control','Core Team Email','String');
pZeroAssumptions=0;
pIncrement=1;
pVersion=pVersion;
IF (cClientType@='Balances');
	vBlueSkyProcess  = 'update_manual_opex_plan_bluesky_business_units';
	IF (pVersion@='Actuals');
		vCheckProcess = vCheckFileProcessDetail;
		vZeroProcess= vLoadProcessOpexDetailZeroOut;
		vLoadProcess = vLoadProcessOpexDetail;
		cFileName = 'Opex_Actual_Load.csv';
	ELSE;
		vCheckProcess = vCheckFileProcessBalance;
		vZeroProcess= vLoadProcessOpexPlanZeroOut;
		vLoadProcess = vLoadProcessOpexPlan;
		IF(pSourceData @='BlueSky');
			pZeroCube=1;
			pZeroAssumptions=1;
			pZeroFiscalYears=pYear;
			cFileName = 'BlueSky_Plan_Load.csv';
		ELSE;
			cFileName = 'Opex_Plan_Load.csv';
		ENDIF;
	ENDIF;
	
ELSEIF (cClientType@='Detail');
	vBlueSkyProcess  = 'update_manual_opex_bluesky_business_units';
	IF (pVersion@='Actuals');
		vCheckProcess = vCheckFileProcessDetail;
		vZeroProcess= vLoadProcessOpexDetailZeroOut;
		vLoadProcess = vLoadProcessOpexDetail;
		cFileName = 'Opex_Actual_Load.csv';
	ELSE;
		vCheckProcess = vCheckFileProcessDetail;
		vZeroProcess= vLoadProcessOpexDetailZeroOut;
		vLoadProcess = vLoadProcessOpexDetail;
		IF(pSourceData @='BlueSky');
			pZeroCube=1;
			pZeroAssumptions=1;
			pZeroFiscalYears=pYear;
			cFileName = 'BlueSky_Detail_Load.csv';
		ELSE;
			cFileName = 'Opex_Detail_Load.csv';
		ENDIF;
	ENDIF;
ENDIF;
#################### Adding condition to handle the Opex_Actual_Load file which will have only 1 Year data 
IF (pVersion@='Actuals');
     vCantYears  = 1;
ELSE;
     vCantYears  = CellGetN('Global Control','FM Years','Value');
ENDIF;

#################### File Check
vError = 0;
return = ExecuteProcess(vCheckProcess,'pVersion',pVersion,'cFileName',cFileName,'pYear',pYear,'pSourceData',pSourceData,'pCantYears',vCantYears);
IF(return = ProcessExitByQuit % return = ProcessExitMinorError());
	vError = 1;
ENDIF;



####### Cube Load
IF (vError = 0);
 	IF(pSourceData @='BlueSky');
		ExecuteProcess(vBlueSkyProcess,'pFileName',cFileName);
	ELSE;
		ExecuteProcess(vZeroProcess,'pVersion',pVersion,'pFileName',cFileName,'pSourceData',pSourceData,'pCantYears',vCantYears);
	ENDIF;
	ExecuteProcess(vLoadProcess,'pDebug',pDebug,'pZeroCube',pZeroCube,'pZeroCompany',pZeroCompany,'pZeroBusUnits',pZeroBusUnits,'pZeroGL_Accounts',pZeroGL_Accounts,'pZeroFiscalMonths',pZeroFiscalMonths,'pZeroFiscalYears',pZeroFiscalYears,'pEmail',pEmail,'pEmailFile',pEmailFile,'pZeroAssumptions',pZeroAssumptions,'pIncrement',pIncrement,'pVersion',pVersion
	,'pFileName',cFileName,'pSourceData',pSourceData, 'pCantYears', vCantYears);
ELSE;
	sMessage = 'The file has failed validation and has not uploaded. Please verify file content and start the file upload process again. Contact your FSL lead if you have any questions.';
	AttrPutS (sMessage,vPA,vProcess,'Failure');
	CubeSaveData('}ElementAttributes_Processes'); 
	ProcessQuit;
ENDIF;
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,55

#****Begin: Generated Statements***
#****End: Generated Statements****

#if the version is Actuals, the process to transfer data to the cubes must be executed.
if (pVersion@='Actuals');
	#####################################Populate All Vendors & Other #################################################
	sProcessName='CopyActuals - OpexDetail All Vendor and Other';
	EXECUTEPROCESS(sProcessName,'pSourceVersion',pVersion,'pCompany','All Companies','pSourceYear',pYear,'pTargetYear',pYear,'pTargetVersion',pVersion);

	#####################################Populate All Subledger & Other #################################################
	sProcessName='CopyActuals - OpexDetail All Subledger and Other';
	EXECUTEPROCESS(sProcessName,'pSourceVersion',pVersion,'pCompany','All Companies','pSourceYear',pYear,'pTargetYear',pYear,'pTargetVersion',pVersion);

	#####################################Populate All GL & Other #################################################
	sProcessName='CopyActuals - OpexDetail All GL and Other';
	EXECUTEPROCESS(sProcessName,'pSourceVersion',pVersion,'pCompany','All Companies','pSourceYear',pYear,'pTargetYear',pYear,'pTargetVersion',pVersion);

	#####################################Populate Detail Analysis cube#################################################
	sProcessName='CopyVersion - OpexDetail to OpexDetailAnalysis Value';
	EXECUTEPROCESS(sProcessName,'pSourceVersion',pVersion,'pCompany','All Companies','pSourceYear',pYear,'pTargetYear',pYear,'pTargetVersion',pVersion);

	#####################################Populate Detail Analysis cube#################################################
	sProcessName='CopyVersion - OpexDetail to OpexDetailAnalysis Text';
	EXECUTEPROCESS(sProcessName,'pSourceVersion',pVersion,'pCompany','All Companies','pSourceYear',pYear,'pTargetYear',pYear,'pTargetVersion',pVersion);
	
	#####################################Populate Opex Plan cube#################################################
	sProcessName='CopyVersion - OpexDetail to OpexPlan Value';
	EXECUTEPROCESS(sProcessName,'pSourceVersion',pVersion,'pCompany','All Companies','pSourceYear',pYear,'pTargetYear',pYear,'pTargetVersion',pVersion);

	#####################################Populate Opex Analysis cube#################################################
	sProcessName='CopyVersion - OpexPlan to OpexAnalysis Value';
	EXECUTEPROCESS(sProcessName,'pSourceVersion',pVersion,'pCompany','All Companies','pSourceYear',pYear,'pTargetYear',pYear,'pTargetVersion',pVersion);
	

	#####################################Populate Opex Analysis cube#################################################
	sProcessName='CopyVersion - OpexPlan to OpexAnalysis Text';
	EXECUTEPROCESS(sProcessName,'pSourceVersion',pVersion,'pCompany','All Companies','pSourceYear',pYear,'pTargetYear',pYear,'pTargetVersion',pVersion);
	
	cFMorLeases='FM';
	IF(DIMIX('Global Control Items', 'Client Tenure Type')<>0);
		cClientIsLease=CellGetS('Global Control', 'Client Tenure Type', 'String');
		IF(cClientIsLease@='Tenure');
			cFMorLeases='Leases';
		ENDIF;
	ENDIF;
	
	if (cFMorLeases@='Leases');
		sProcessName='LeaseE1Actuals - LeasesCube';
		EXECUTEPROCESS(sProcessName);
	
	endif;

endif;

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
