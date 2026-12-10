601,100
602,"sProcessSecurityApplication"
562,"VIEW"
586,"}ApplicationSecurity"
585,"}ApplicationSecurity"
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
570,VE-sProcessSecurityApplication
571,
569,0
592,0
599,1000
560,1
pDebug
561,1
1
590,1
pDebug,0
637,1
pDebug,"1 to output process to log files"
577,6
vAppEnt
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
572,75

#****Begin: Generated Statements***
#****End: Generated Statements****


#####Define Variables#####
sProcessNm = getProcessName();
sView = 'VE-' | sProcessNm;
sSub = 'VE-' | sProcessNm;
cCube = '}ApplicationSecurity';
dGrp = '}Groups';
dAppEnt='}ApplicationEntries';

CubeSetLogChanges(cCube, 0);

#####Destroy previous views and subsets#####
IF(ViewExists(cCube, sView)= 1); 
     ViewDestroy(cCube, sView);
ENDIF;

#####Create View#####
ViewCreate( cCube, sView);

iDimCnt1 = 1;

WHILE(TABDIM(cCube, iDimCnt1)@<> '');
     vDim = TABDIM(cCube, iDimCnt1);
     IF(SubsetExists(vDim, sSub)=1);
          SubsetDestroy(vDim, sSub);
     ENDIF;
     iDimCnt1 = iDimCnt1 + 1;
END;

#####Create Dim Subsets#####

iDimCnt = 1;

WHILE(TabDim(cCube, iDimCnt) @<> '');

     vDim = TabDim(cCube, iDimCnt);

     IF(vDim @= dAppEnt);

          sMDX = ' {TM1SUBSETALL( [}ApplicationEntries] ) }';
          SubsetCreatebyMDX(sSub, sMDX);
          ViewSubsetAssign(cCube, sView, vDim, sSub);
          ViewRowDimensionSet(cCube, sView, vDim, 1);

     ELSEIF(vDim @= dGrp);

          sMDX= '{ EXCEPT( {TM1SUBSETALL( ['|dGrp|'] )}, { ['|dGrp|'].[ADMIN], ['|dGrp|'].[SecurityAdmin], ['|dGrp|'].[DataAdmin], ['|dGrp|'].[OperationsAdmin] }) }';
          SubsetCreatebyMDX(sSub, sMDX);
          ViewSubsetAssign(cCube, sView, vDim, sSub);
          ViewColumnDimensionSet(cCube, sView, vDim,1);

     ENDIF;

     iDimCnt = iDimCnt + 1;

END;

#####Set View Filters#####
ViewExtractSkipCalcsSet(cCube, sView, 0);
ViewExtractSkipZeroesSet(cCube, sView, 0);

#####Zero Out View#####
VIEWZEROOUT(cCube, sView ) ;

#####Set new views as the datasource#####
    DatasourceNameForServer = cCube;
    DatasourceCubeView = sView;



vLine =0;
573,13

#****Begin: Generated Statements***
#****End: Generated Statements****


######APPLICATION FOLDER SECURITY REQUIRES THIS TO RUN FIRST TO WORK#######
CELLPUTS( 'NONE', cCube, vAppEnt, vGrp);






574,143

#****Begin: Generated Statements***
#****End: Generated Statements****

if (vLine=0);
	ViewZeroOut(cCube,sView);
	vLine = vLine +1;
endif;

#####PROCESS SUMMARY#####
#Allow Read ALL access to the DA group
#Allow Read access to Template folders for WB groups
#Allow Read to Reporting folders for all client groups
#Default balance to NONE including the 'Everyone' group


#####DEFINE VARIABLES#####
cCube='Global Control';
vCorp = LOWER('CorpTM1 PlanOpex');
vClient = LOWER(CellGetS(cCube, 'Client Name', 'String'));
vClientSubAcctType= LOWER(CellGetS(cCube, 'Client SubAcctType', 'String'));
vClientModelType = LOWER(CellGetS(cCube, 'Client Model Type', 'String'));
vSecurityGroup1 = LOWER(CellGetS(cCube, 'Security Group 1', 'String'));
vSecurityGroup2 = LOWER(CellGetS(cCube, 'Security Group 2', 'String'));
vSecurityGroup3 = LOWER(CellGetS(cCube, 'Security Group 3', 'String'));
vTenureFlag= CellGetN(cCube, 'Client Tenure Type', 'Value');

dAppEnt = '}ApplicationEntries';
dGrp = '}Groups';
eGrp = LOWER(ATTRS('}Groups', vGrp, '}TM1_DefaultDisplayValue'));
eApp = '}Applications';


#####DEFINE PATH#####
vPath = LOWER(CellGetS(cCube, 'Export Folder', 'String'));
vFile = vPath | vClient | sProcessNm | '.csv';


#####ASSIGN SECURITY#####


cCube = '}ApplicationSecurity';

IF(SCAN(vClient, eGrp) <> 0 
% SCAN(vCorp, eGrp) <> 0
% SCAN(vSecurityGroup1, eGrp) <> 0
% SCAN(vSecurityGroup2, eGrp) <> 0
% SCAN(vSecurityGroup3, eGrp) <> 0);

#######Leases NONE Access#####
if (ATTRS('}ApplicationEntries',vAppEnt,'Leases')@='Y' & vTenureFlag=0);
	CELLPUTS('NONE', cCube, vAppEnt, vGrp);
endif;

#####Assign READ Access#####
#Opex DA Group QA Group, & TA Group
IF(SCAN('opexda', eGrp) <> 0 % SCAN('opexta', eGrp) <> 0 % SCAN('opexqa', eGrp) <> 0);


	IF(vTenureFlag=1);
	CELLPUTS('READ', cCube, vAppEnt, vGrp);
      	ENDIF;

	IF(vTenureFlag=0 & (SCAN('Leases',vAppEnt)=0 ));
     	 CELLPUTS('READ', cCube, vAppEnt, vGrp);
      	ENDIF;

ENDIF;

#Opex FA Group
IF(SCAN('opexfa', eGrp) <> 0);
	IF(vTenureFlag=1 & (SCAN('Dimension Management',vAppEnt)<>0 % SCAN('Reporting',vAppEnt)<>0 % SCAN('Templates',vAppEnt)<>0));
     	CELLPUTS('READ', cCube, vAppEnt, vGrp);
	ENDIF;

	IF(vTenureFlag=0 & (SCAN('Dimension Management',vAppEnt)<>0 % SCAN('Reporting',vAppEnt)<>0 % SCAN('Templates',vAppEnt)<>0) & SCAN('Leases',vAppEnt)=0);
     	CELLPUTS('READ', cCube, vAppEnt, vGrp);
	ENDIF;

ENDIF;


#Opex WB Group 
IF(SCAN('opexwb', eGrp) <> 0);
	IF(vTenureFlag=1 & (SCAN('Templates',vAppEnt)<>0 % SCAN('Reporting',vAppEnt)<>0));
    	 CELLPUTS('READ', cCube, vAppEnt, vGrp);
	ENDIF;

	IF(vTenureFlag=0 & (SCAN('Templates',vAppEnt)<>0 % SCAN('Reporting',vAppEnt)<>0) & SCAN('Leases',vAppEnt)=0);
    	 CELLPUTS('READ', cCube, vAppEnt, vGrp);
	ENDIF;

ENDIF;

#Opex EC Group
IF(SCAN('opexec', eGrp) <> 0);
	IF(vTenureFlag=1 & (SCAN('Templates',vAppEnt)<>0 % SCAN('Reporting',vAppEnt)<>0));
    	 CELLPUTS('READ', cCube, vAppEnt, vGrp);
	ENDIF;

	IF(vTenureFlag=0 & (SCAN('Templates',vAppEnt)<>0 % SCAN('Reporting',vAppEnt)<>0) & SCAN('Leases',vAppEnt)=0);
    	 CELLPUTS('READ', cCube, vAppEnt, vGrp);
	ENDIF;

ENDIF;


#Opex ProcR Group
IF(SCAN('opexprocr', eGrp) <> 0);
	IF(vTenureFlag=1);
    	 CELLPUTS('READ', cCube, vAppEnt, vGrp);
	ENDIF;

	IF(vTenureFlag=0 & SCAN('Leases',vAppEnt)=0);
    	 CELLPUTS('READ', cCube, vAppEnt, vGrp);
	ENDIF;

ENDIF;

#Opex RO Group
     IF(SCAN('opexro', eGrp) <> 0);
	IF(vTenureFlag=1);
    	 CELLPUTS('READ', cCube, vAppEnt, vGrp);
	ENDIF;

	IF(vTenureFlag=0 & SCAN('Leases',vAppEnt)=0);
    	 CELLPUTS('READ', cCube, vAppEnt, vGrp);
	ENDIF;

ENDIF;

#####Assign NONE Access#####
ELSE;
     CELLPUTS( 'NONE', cCube, vAppEnt, vGrp);

ENDIF;


#####EXPORT ISSUE LOG#####
     vReport = 'Yes';
IF(pDebug = 1);
ASCIIOUTPUT(vFile, vCorp, vClient, eGrp, vAppEnt, vGrp, vReport);
ENDIF;
575,34

#****Begin: Generated Statements***
#****End: Generated Statements****

##### Add Read at top levels for applications #######

eGrp='CAMID("::Everyone")';
top_AppEnt='}Applications';
client_AppEnt=ELCOMP(dAppEnt,top_AppEnt,1);
CELLPUTS('READ', cCube, top_AppEnt, eGrp);
CELLPUTS('READ', cCube, client_AppEnt, eGrp);

#####Cleanup Views & Subsets#####

CubeSetLogChanges(cCube, 1);

IF(pDebug <> 1);
IF(ViewExists(cCube, sView)= 1); 
     ViewDestroy(cCube, sView);
ENDIF;

iDimCnt1 = 1;

WHILE(TABDIM(cCube, iDimCnt1) @<> '');
     vDim = TABDIM(cCube, iDimCnt1);
     IF(SubsetExists(vDim, sSub)=1);
          SubsetDestroy(vDim, sSub);
     ENDIF;
     iDimCnt1 = iDimCnt1 + 1;
END;

ENDIF;

#SecurityRefresh;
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
