601,100
602,"sProcessElementSecurity"
562,"VIEW"
586,"}ElementSecurity_}ElementAttributes_GL_Accounts"
585,"}ElementSecurity_}ElementAttributes_GL_Accounts"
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
570,ElementSecurity_GLAttrs
571,
569,0
592,0
599,1000
560,2
pDim
pDebug
561,2
2
1
590,2
pDim,"}ElementAttributes_BusUnits"
pDebug,0
637,2
pDim,"Enter a dimension to process security"
pDebug,"Set to 1 to export log file"
577,6
vDimElements
vGrp
vAccess
NVALUE
SVALUE
VALUE_IS_STRING
578,6
2
2
2
1
2
1
579,6
1
2
3
0
0
0
580,6
0
0
0
0
0
0
581,6
0
0
0
0
0
0
582,3
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,57

#****Begin: Generated Statements***
#****End: Generated Statements****

#####Define Variables#####
sProcessNm = getProcessName();
sView = 'VE-' | sProcessNm | '-' | pDim;
sSub = 'VE-' | sProcessNm | '-' | pDim;
cCube = '}ElementSecurity_' | pDim;
dGrp = '}Groups';


CubeSetLogChanges(cCube, 0);

#####Destroy previous views and subsets#####
IF(ViewExists(cCube, sView)= 1); 
     ViewDestroy(cCube, sView);
ENDIF;

IF(SubsetExists(pDim, sSub)= 1);
     SubsetDestroy(pDim, sSub);
ENDIF;

IF(SubsetExists(dGrp, sSub)= 1);
     SubsetDestroy(dGrp, sSub);
ENDIF;

#####Create Dim Subset#####
sMDX = '{ HIERARCHIZE( {TM1SUBSETALL( [' | pDim | '] )} ) }}';
SubsetCreatebyMDX(sSub, sMDX);


######Create Groups#####
sMDX= '{ EXCEPT( {TM1SUBSETALL( ['|dGrp|'] )}, { ['|dGrp|'].[ADMIN], ['|dGrp|'].[SecurityAdmin], ['|dGrp|'].[DataAdmin], ['|dGrp|'].[OperationsAdmin] }) }';
SubsetCreatebyMDX( sSub, sMDX);


#####Create View#####
ViewCreate(cCube, sView);
ViewSubsetAssign(cCube, sSub, pDim, sView);
ViewSubsetAssign(cCube, sSub, dGrp, sView);
ViewRowDimensionSet(cCube, sSub, pDim, 1);
ViewColumnDimensionSet(cCube, sSub, dGrp,1);


#####Set View Filters#####
ViewExtractSkipCalcsSet(cCube, sView, 0);
ViewExtractSkipZeroesSet(cCube, sView, 0);


#####Zero Out View####
VIEWZEROOUT(cCube, sView ) ;


#####Set new views as the datasource#####
    DatasourceNameForServer = cCube;
    DatasourceCubeView = sView;
573,5

#****Begin: Generated Statements***
#****End: Generated Statements****


574,169

#****Begin: Generated Statements***
#****End: Generated Statements****



#####PROCESS SUMMARY#####
# Allow Write back access for WB & DA & QA groups
#Allow Read Only access  for RO & ProcR groups
#Default balance to NONE including the 'Everyone' group


#####DEFINE VARIABLES#####
cCube='Global Control';
vClient = LOWER(CellGetS(cCube, 'Client Name', 'String'));
vSecurityGroup1 = LOWER(CellGetS(cCube, 'Security Group 1', 'String'));
vSecurityGroup2 = LOWER(CellGetS(cCube, 'Security Group 2', 'String'));
vSecurityGroup3 = LOWER(CellGetS(cCube, 'Security Group 3', 'String'));
vCorp = LOWER('CorpTM1 PlanOpex');
eGrp = LOWER(ATTRS(dGrp, vGrp, '}TM1_DefaultDisplayValue'));


#####DEFINE PATH#####
vPath = LOWER(CellGetS(cCube, 'Export Folder', 'String'));
vFile = vPath | vClient | sProcessNm | '.csv';


#####ASSIGN SECURITY#####
cCube = '}ElementSecurity_' | pDim;

IF(SCAN(vClient, eGrp) <> 0 
% SCAN(vCorp, eGrp) <> 0
% SCAN(vSecurityGroup1, eGrp) <> 0
% SCAN(vSecurityGroup2, eGrp) <> 0
% SCAN(vSecurityGroup3, eGrp) <> 0);

	vWriteValue = 'WRITE';
	#Global Control Items
	if (pDim @= 'Global Control Items');
		if (ATTRS('Global Control Items',vDimElements,'Unlock')@='');
			vWriteValue='Read';
		endif;
                                IF(SCAN('opexwb_', eGrp) <> 0 % SCAN('opexfa_', eGrp) <> 0 % SCAN('opexec_', eGrp) <> 0);
                                                ElementSecurityPut('READ',pDim ,vDimElements, vGrp);
                                endif;
	endif;
	
	#Assign DA & TA Group Access
	IF(SCAN('opexda_', eGrp) <> 0 %  SCAN('opexta_', eGrp) <> 0 %  SCAN('opexqa_', eGrp) <> 0) ;
		IF(SUBST(pDim,1,1)@='}');
			IF(ATTRS(pDim,vDimElements,'Security')@='READ');
				ElementSecurityPut('READ',pDim ,vDimElements, vGrp);
			ELSE;
				ElementSecurityPut(vWriteValue,pDim ,vDimElements, vGrp);
			ENDIF;
		ENDIF;
	ENDIF;
	
	IF(SUBST(pDim,1,1)@<>'}');
		IF(SCAN('opexda_', eGrp) <> 0 %  SCAN('opexta_', eGrp) <> 0 %  SCAN('opexqa_', eGrp) <> 0) ;
			IF( Ellev(pDim, vDimElements ) = 0 );
				ElementSecurityPut(vWriteValue,pDim , vDimElements, vGrp);
			ELSE;
				ElementSecurityPut('READ',pDim , vDimElements, vGrp);
			ENDIF;
		ENDIF;
	ENDIF;
	
	IF(SCAN('opexda_', eGrp) <> 0 %  SCAN('opexta_', eGrp) <> 0 %  SCAN('opexqa_', eGrp) <> 0) ;
		IF(pDim@='Currency_PM');
			ElementSecurityPut('WRITE',pDim ,'Local', vGrp);
			ElementSecurityPut('READ',pDim , vDimElements, vGrp);
		ENDIF;
	ENDIF;
	
	
	#Assign WB & FA & EC Group Access
	IF(SCAN('opexwb_', eGrp) <> 0 % SCAN('opexfa_', eGrp) <> 0 % SCAN('opexec_', eGrp) <> 0);
		IF(SUBST(pDim,1,1)@='}');
			ElementSecurityPut('READ',pDim ,vDimElements, vGrp);
		ENDIF;	
	ENDIF;
	
	
	IF(SCAN('opexfa_', eGrp) <> 0 );
		IF(pDim@='BusUnits');
			ElementSecurityPut('READ',pDim ,vDimElements, vGrp);
		ENDIF;
	ENDIF;
	
	
	IF(pDim @='Leases Measures');
		
		IF(SCAN('opexwb_', eGrp) <> 0 % SCAN('opexfa_', eGrp) <> 0 % SCAN('opexda_', eGrp) <> 0 % SCAN('opexta_', eGrp) <> 0 %  SCAN('opexqa_', eGrp) <> 0);
			IF(ATTRS(pDim,vDimElements,'WB Security')@='WRITE');
				ElementSecurityPut('WRITE',pDim ,vDimElements, vGrp);
			ELSE;
				ElementSecurityPut('READ',pDim ,vDimElements, vGrp);
			ENDIF;
		ENDIF;
		
		IF(SCAN('opexec_', eGrp) <> 0 );
			IF(ATTRS(pDim,vDimElements,'EC Security')@='WRITE');
				ElementSecurityPut('WRITE',pDim ,vDimElements, vGrp);
			ELSE;
				ElementSecurityPut('READ',pDim ,vDimElements, vGrp);
			ENDIF;
		ENDIF;
	
	ENDIF;

	IF(pDim @='Fixed Rates Measures');
		
		IF(SCAN('opexwb_', eGrp) <> 0 % SCAN('opexfa_', eGrp) <> 0 % SCAN('opexda_', eGrp) <> 0 % SCAN('opexta_', eGrp) <> 0 %  SCAN('opexqa_', eGrp) <> 0);
			IF(ATTRS(pDim,vDimElements,'Security')@='WRITE');
				ElementSecurityPut('WRITE',pDim ,vDimElements, vGrp);
			ELSE;
				ElementSecurityPut('READ',pDim ,vDimElements, vGrp);
			ENDIF;
		ENDIF;
		
		IF(SCAN('opexec_', eGrp) <> 0 );
			ElementSecurityPut('READ',pDim ,vDimElements, vGrp);
		ENDIF;
	
	ENDIF;
	
	#####Assign READ Access#####
	IF(SCAN('opexro_',  eGrp ) <> 0 % SCAN('opexprocr_', eGrp ) <> 0) ;
		ElementSecurityPut('READ',pDim , vDimElements, vGrp);
	ENDIF;
	
	
	#####Assign GL_Accounts###########################
	IF(pDim @='GL_Accounts' % pDim @='Subledger' % pDim @='Currency_PM');
		#Assign WB & FA & EC Group Access
		IF(SCAN('opexwb_', eGrp) <> 0 % SCAN('opexfa_', eGrp) <> 0 % SCAN('opexec_', eGrp) <> 0);
			IF(pDim@='GL_Accounts' & ATTRS('GL_Accounts',vDimElements,'CT_Acct_Only')@<>'Yes');
				ElementSecurityPut('WRITE',pDim , vDimElements, vGrp);
			
			ELSEIF(pDim@='Subledger' & ATTRS('Subledger',vDimElements,'CT_Subledger_Only')@<>'Yes');
				ElementSecurityPut('WRITE',pDim , vDimElements, vGrp);
			
			ELSEIF(pDim@='Currency_PM');
				ElementSecurityPut('WRITE',pDim ,'Local', vGrp);
				ElementSecurityPut('READ',pDim , vDimElements, vGrp);
			
			ELSE;
				ElementSecurityPut('READ',pDim , vDimElements, vGrp);
		ENDIF;
		
		ENDIF;
	ENDIF;
	
	IF(pDim @='GL_Accounts');
	
		ElementSecurityPut('NONE',pDim , 'NA', vGrp);
		
		ElementSecurityPut('NONE',pDim , 'Total GL', vGrp);
	
	ENDIF;
	
	##############################################
	#####Assign NONE Access#####
	ELSE;
		ElementSecurityPut('NONE',pDim , vDimElements, vGrp);
ENDIF;


575,29

#****Begin: Generated Statements***
#****End: Generated Statements****

#####Cleanup Views & Subsets#####

CubeSetLogChanges(cCube, 1);

IF(pDebug <> 1);
cCube = '}ElementSecurity_' | pDim;

IF(1=1);

IF(ViewExists(cCube, sView)= 1); 
     ViewDestroy(cCube, sView);
ENDIF;

IF(SubsetExists(pDim, sSub)= 1);
     SubsetDestroy(pDim, sSub);
ENDIF;

IF(SubsetExists(dGrp, sSub)= 1);
     SubsetDestroy(dGrp, sSub);
ENDIF;
ENDIF;



ENDIF;
576,CubeAction=1511DataAction=1503CubeLogChanges=0_DeployParams={&quotdimensionConflictResolutions&quot:{}&#044&quotclass&quot:&quotDeployParams&quot&#044&quotdataAction&quot:&quotACCUMULATE&quot}_ParseParams={&quotskipRows&quot:&quot0&quot&#044&quotlocale&quot:{&quotlanguange&quot:&quoten&quot&#044&quotvariant&quot:&quot&quot&#044&quotcountry&quot:&quotUS&quot}&#044&quotdimensions&quot:[]&#044&quotmeasures&quot:[]&#044&quotnumColumns&quot:&quot3&quot&#044&quothasHeader&quot:&quottrue&quot}_importSourceDefinition={"sourceType":"CUBE_VIEW","originalColumns":null,"cubeViewSource":{"cubeName":"}ElementSecurity_Company","originalColumns":[],"viewName":"","excludedColumns":[],"columns":[{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vDimElement","maxLength":0,"minLength":10,"columnName":"vDimElement","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":0},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vGrp","maxLength":0,"minLength":10,"columnName":"vGrp","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":1},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"Value","maxLength":0,"minLength":10,"columnName":"Value","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":2}]},"locale":{"localeIsDefault":false,"localeCurrencySymbol":"$","languageCode":"en","languageDisplay":"English","thousandsSeparator":",","localeCode":"en_US","localeCurrencyCode":"$","localeDisplay":"English (United States)","countryDisplay":"United States","countryCode":"US","decimalSeparator":"."},"excludedColumns":[],"processName":"sProcessElementSecurity","columns":[{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vDimElement","maxLength":0,"minLength":10,"columnName":"vDimElement","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":0},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vGrp","maxLength":0,"minLength":10,"columnName":"vGrp","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":1},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"Value","maxLength":0,"minLength":10,"columnName":"Value","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":2}],"sourceTypeHasBeenChanged":false}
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
