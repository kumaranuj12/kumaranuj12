601,100
602,"sProcessSecurityCubes"
562,"VIEW"
586,"}CubeSecurity"
585,"}CubeSecurity"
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
570,VE-sProcessSecurityCubes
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
572,60

#****Begin: Generated Statements***
#****End: Generated Statements****

#####Define Variables#####
sProcessNm = getProcessName();
sView = 'VE-' | sProcessNm;
sSub = 'VE-' | sProcessNm;
cCube = '}CubeSecurity';
dGrp = '}Groups';
dDim='}Cubes';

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
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [' | dDim | '] )}, 0)}, ASC)}';
SubsetCreatebyMDX(sSub, sMDX);


######Create Groups#####
sMDX= '{ EXCEPT( {TM1SUBSETALL( ['|dGrp|'] )}, { ['|dGrp|'].[ADMIN], ['|dGrp|'].[SecurityAdmin], ['|dGrp|'].[DataAdmin], ['|dGrp|'].[OperationsAdmin] }) }';
SubsetCreatebyMDX(sSub, sMDX);


#####Create View#####
ViewCreate(cCube, sView);
ViewSubsetAssign(cCube, sView,dDim, sView);
ViewSubsetAssign(cCube, sView,dGrp, sView);
ViewRowDimensionSet(cCube, sView,dDim, 1);
ViewColumnDimensionSet(cCube, sView,dGrp,1);


#####Set View Filters#####
ViewExtractSkipCalcsSet(cCube, sView, 0);
ViewExtractSkipZeroesSet(cCube, sView, 0);


#####Zero Out View#####
VIEWZEROOUT(cCube, sView ) ;


#####Set new views as the datasource#####
    DatasourceNameForServer = cCube;
    DatasourceCubeView = sView;
573,9

#****Begin: Generated Statements***
#****End: Generated Statements****






574,123

#****Begin: Generated Statements***
#****End: Generated Statements****


#####PROCESS SUMMARY#####
#Allow Write back access for WB, QA, DA groups
#Allow Read Only access  for RO & ProcR groups
#Default balance to NONE including the 'Everyone' group


#####DEFINE VARIABLES#####
cCube='Global Control';
vClient = LOWER(CellGetS(cCube, 'Client Name', 'String'));
vSecurityGroup1 = LOWER(CellGetS(cCube, 'Security Group 1', 'String'));
vSecurityGroup2 = LOWER(CellGetS(cCube, 'Security Group 2', 'String'));
vSecurityGroup3 = LOWER(CellGetS(cCube, 'Security Group 3', 'String'));
vTenureFlag=0;
if (DIMIX('Global Control Items','Client Tenure Type')<>0);
	vTenureFlag= CellGetN(cCube, 'Client Tenure Type', 'Value');
endif;
vCorrigoFlag='';
if (DIMIX('Global Control Items','Client Corrigo Name')<>0);
	vCorrigoFlag= CellGetS(cCube, 'Client Corrigo Name', 'String');
endif;
vCorp = LOWER('CorpTM1 PlanOpex');
eGrp = LOWER(ATTRS(dGrp, vGrp, '}TM1_DefaultDisplayValue'));


#####DEFINE PATH#####
vPath = LOWER(CellGetS(cCube, 'Export Folder', 'String'));
vFile = vPath | vClient | sProcessNm | '.csv';

#####ASSIGN SECURITY#####

cCube = '}CubeSecurity';

IF(SCAN(vClient, eGrp) <> 0 
% SCAN(vCorp, eGrp) <> 0
% SCAN(vSecurityGroup1, eGrp) <> 0
% SCAN(vSecurityGroup2, eGrp) <> 0
% SCAN(vSecurityGroup3, eGrp) <> 0);


#####Assign WRITE######
#Assign DA & TA Group
IF(SCAN('da_all', eGrp) <> 0 % SCAN('ta_all', eGrp) <> 0 % SCAN('qa_all', eGrp) <> 0);
    IF(ATTRS(dDim,vDimElements,'DA Security')@='WRITE');
        CELLPUTS( 'WRITE', cCube, vDimElements, vGrp);
    ELSEIF( SUBST ( vDimElements, 1,1 ) @= '}' %  ATTRS(dDim,vDimElements,'DA Security')@='READ');
        CELLPUTS( 'READ', cCube, vDimElements, vGrp);
    ELSE ;
        CELLPUTS( 'NONE', cCube, vDimElements, vGrp);
    ENDIF; 
ENDIF;

#Assign FA Group
IF(SCAN('fa_', eGrp) <> 0);
    IF(ATTRS(dDim,vDimElements,'FA Security')@='WRITE');
        CELLPUTS( 'WRITE', cCube, vDimElements, vGrp);
    ELSEIF( SUBST ( vDimElements, 1,1 ) @= '}' %  ATTRS(dDim,vDimElements,'FA Security')@='READ' );
        CELLPUTS( 'READ', cCube, vDimElements, vGrp);
    ELSE ;
        CELLPUTS( 'NONE', cCube, vDimElements, vGrp);
    ENDIF; 
ENDIF;


#Assign WB Group
IF(SCAN('wb_', eGrp)<>0);
    IF ( SUBST ( vDimElements, 1,1 ) @<> '}'  & ATTRS(dDim,vDimElements,'WB Security')@='WRITE' );
        CELLPUTS( 'WRITE', cCube, vDimElements, vGrp);

    ELSEIF ( SUBST ( vDimElements, 1,1 ) @<> '}'  & ATTRS(dDim,vDimElements,'WB Security')@='READ' );
        CELLPUTS( 'READ', cCube, vDimElements, vGrp);

    ELSEIF( SUBST ( vDimElements, 1,1 ) @= '}');
        CELLPUTS( 'READ', cCube, vDimElements, vGrp);
    ELSE ;
        CELLPUTS( 'NONE', cCube, vDimElements, vGrp);
    ENDIF; 
ENDIF;


#Assign EC Group
IF(SCAN('ec_', eGrp)<>0);
    IF ( SUBST ( vDimElements, 1,1 ) @<> '}'  & ATTRS(dDim,vDimElements,'EC Security')@='WRITE' );
        CELLPUTS( 'WRITE', cCube, vDimElements, vGrp);

    ELSEIF ( SUBST ( vDimElements, 1,1 ) @<> '}'  & ATTRS(dDim,vDimElements,'EC Security')@='READ' );
        CELLPUTS( 'READ', cCube, vDimElements, vGrp);

    ELSEIF( SUBST ( vDimElements, 1,1 ) @= '}');
        CELLPUTS( 'READ', cCube, vDimElements, vGrp);
    ELSE ;
        CELLPUTS( 'NONE', cCube, vDimElements, vGrp);
    ENDIF; 
ENDIF;


#####Assign READ Access#####
IF(SCAN('opexro_',  eGrp ) <> 0 % SCAN('opexprocr_', eGrp ) <> 0);
       CELLPUTS('READ',cCube, vDimElements, vGrp);
ENDIF;

#####Assign NONE Access#####
ELSE;
     CELLPUTS( 'NONE', cCube, vDimElements, vGrp);

ENDIF;

IF(vTenureFlag=0 & ATTRS(dDim,vDimElements,'SecurityType')@='Leases');
     CELLPUTS( 'NONE', cCube, vDimElements, vGrp);
ENDIF;

IF(vCorrigoFlag@='' & ATTRS(dDim,vDimElements,'SecurityType')@='Corrigo');
     CELLPUTS( 'NONE', cCube, vDimElements, vGrp);
ENDIF;

#####EXPORT ISSUE LOG#####
IF(pDebug = 1);
ASCIIOUTPUT(vFile, vClient, eGrp, cCube, vGrp, vAccess);
ENDIF;
575,31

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


CellPutS('Read','}CubeSecurity','}ClientGroups','CorpTM1 PlanOpexRO_ALL');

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
