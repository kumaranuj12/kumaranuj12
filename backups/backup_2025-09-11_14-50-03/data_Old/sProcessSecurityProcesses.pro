601,100
602,"sProcessSecurityProcesses"
562,"VIEW"
586,"}ProcessSecurity"
585,"}ProcessSecurity"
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
570,VE-sProcessSecurityProcesses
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
pDebug,"1 to output process to log files and not delete view "
577,3
vDimElements
vGrp
vAccess
578,3
2
2
2
579,3
1
2
3
580,3
0
0
0
581,3
0
0
0
582,3
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,64
#****Begin: Generated Statements***
#****End: Generated Statements****

sProcessNm = getProcessName();
sView = 'VE-' | sProcessNm;
sSub = 'VE-' | sProcessNm;
cCube = '}ProcessSecurity';
dGrp = '}Groups';
vDim='}Processes';

CubeSetLogChanges(cCube, 0);

#####Destroy previous views and subsets#####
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


#####Create Dim Subset#####
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [}Processes] )}, 0)}, ASC)}';
SubsetCreatebyMDX(sView, sMDX);


######Create Groups#####
sMDX= '{ EXCEPT( {TM1SUBSETALL( ['|dGrp|'] )}, { ['|dGrp|'].[ADMIN], ['|dGrp|'].[SecurityAdmin], ['|dGrp|'].[DataAdmin] ,  ['|dGrp|'].[OperationsAdmin]}) }';
SubsetCreatebyMDX(sView, sMDX);


#####Create View#####
ViewCreate(cCube, sView);
ViewSubsetAssign(cCube, sView,vDim, sView);
ViewSubsetAssign(cCube, sView,dGrp, sView);
ViewRowDimensionSet(cCube, sView,vDim, 1);
ViewColumnDimensionSet(cCube, sView,dGrp,1);


#####Set View Filters#####
ViewExtractSkipCalcsSet(cCube, sView, 0);
ViewExtractSkipZeroesSet(cCube, sView, 0);


#####Zero Out View#####
VIEWZEROOUT(cCube, sView ) ;


#####Set new views as the datasource#####
    DatasourceNameForServer = cCube;
    DatasourceCubeView = sView;






573,13
#****Begin: Generated Statements***
#****End: Generated Statements****











574,89
#****Begin: Generated Statements***
#****End: Generated Statements****


#####PROCESS SUMMARY#####
#Allow Read Only access  for Process Group & DA (this allows you to execute a process)
#Allow Read Only access for Everyone group access to control processes (needed for end users to use the tools in contributor)
#Default balance to NONE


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

cCube = '}ProcessSecurity';

IF(SCAN(vClient, eGrp) <> 0 
% SCAN(vCorp, eGrp) <> 0
% SCAN(vSecurityGroup1, eGrp) <> 0
% SCAN(vSecurityGroup2, eGrp) <> 0
% SCAN(vSecurityGroup3, eGrp) <> 0);


#####Assign READ Access#####
#Assign DA, QA Group
IF(SCAN('opexda_', eGrp) <> 0 % SCAN('opexqa_', eGrp) <> 0);
        CELLPUTS( 'READ', cCube, vDimElements, vGrp);
ENDIF;

#Assign ProcR Group
IF(SCAN('opexprocr_', eGrp ) <> 0) ;
       CELLPUTS('READ',cCube, vDimElements, vGrp);
ENDIF;


#Assign WB Group
IF(SCAN('opexwb_', eGrp ) <> 0) ;
	if (vDimElements@='LeaseCalcs_0Base');
		CELLPUTS('READ',cCube,vDimElements, vGrp);
	endif;
ENDIF;

#Assign FA Group
IF(SCAN('opexfa_', eGrp ) <> 0) ;
sProcess='ProcessUpdateCycleQtrlyReport';
       CELLPUTS('READ',cCube,sProcess, vGrp);
ENDIF;

#####Assign NONE Access#####

ELSE;
     CELLPUTS( 'NONE', cCube, vDimElements, vGrp);

ENDIF;


####Everyone Access#####
#Assign Everyone group
IF(SCAN('everyone', eGrp) <> 0);
    IF( SUBST ( vDimElements, 1,1 ) @= '}' );
        CELLPUTS( 'READ', cCube, vDimElements, vGrp);
    ELSE ;
        CELLPUTS( 'NONE', cCube, vDimElements, vGrp);
    ENDIF;
    #Allocation process
    if (vDimElements@='update_data_allocate');
			CELLPUTS( 'READ', cCube, vDimElements, vGrp);
		endif;
ENDIF;



#####EXPORT ISSUE LOG#####
IF(pDebug = 1);
ASCIIOUTPUT(vFile, vClient, eGrp, cCube, vGrp, vAccess);
ENDIF;

575,39
#****Begin: Generated Statements***
#****End: Generated Statements****

#####Cleanup Views & Subsets#####

CubeSetLogChanges(cCube, 1);

IF(pDebug <> 1);
IF(ViewExists(cCube, sView)= 1); 
     ViewDestroy(cCube, sView);
ENDIF;

#ViewCreate( cCube, sView);

iDimCnt1 = 1;

WHILE(TABDIM(cCube, iDimCnt1) @<> '');
     vDim = TABDIM(cCube, iDimCnt1);
     IF(SubsetExists(vDim, sSub)=1);
          SubsetDestroy(vDim, sSub);
     ENDIF;
     iDimCnt1 = iDimCnt1 + 1;
END;

ENDIF;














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
920,0
921,""
922,""
923,0
924,""
925,""
926,""
927,""
