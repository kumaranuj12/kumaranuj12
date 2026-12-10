601,100
602,"sProcessSecurityCapabilities"
562,"VIEW"
586,"}Capabilities"
585,"}Capabilities"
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
570,VE-sProcessSecurityCapabilities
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
577,7
vFeature
vPermission
vGrp
vAccess
NVALUE
SVALUE
VALUE_IS_STRING
578,7
2
2
2
2
1
2
1
579,7
1
2
3
4
0
0
0
580,7
0
0
0
0
0
0
0
581,7
0
0
0
0
0
0
0
582,4
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,79

#****Begin: Generated Statements***
#****End: Generated Statements****


#####Define Variables#####
sProcessNm = getProcessName();
sView = 'VE-' | sProcessNm;
sSub = 'VE-' | sProcessNm;
cCube = '}Capabilities';
dGrp = '}Groups';
dDim='}Permissions';
dDim2='}Features';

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

#####Create Features#####
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [' | dDim2 | '] )}, 0)}, ASC)}';
SubsetCreatebyMDX(sSub, sMDX);

#####Create Permission#####
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [' | dDim | '] )}, 0)}, ASC)}';
SubsetCreatebyMDX(sSub, sMDX);


######Create Groups#####
sMDX= '{ EXCEPT( {TM1SUBSETALL( ['|dGrp|'] )}, { ['|dGrp|'].[ADMIN], ['|dGrp|'].[SecurityAdmin], ['|dGrp|'].[DataAdmin] ,  ['|dGrp|'].[OperationsAdmin]}) }';
SubsetCreatebyMDX(sSub, sMDX);


#####Create View#####
ViewCreate(cCube, sView);
ViewSubsetAssign(cCube, sView,dDim, sView);
ViewSubsetAssign(cCube, sView,dDim2, sView);
ViewSubsetAssign(cCube, sView,dGrp, sView);

ViewRowDimensionSet(cCube, sView,dDim2, 1);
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








573,5

#****Begin: Generated Statements***
#****End: Generated Statements****


574,71

#****Begin: Generated Statements***
#****End: Generated Statements****

#####PROCESS SUMMARY#####
# DENY Access to Consolidation TypeIn Spreading, GRANT to all other capabilities
#Default balance to BLANK  including the 'Everyone' group


IF(1= 1);
#####DEFINE VARIABLES#####
cCube='Global Control';
vClient = CellGetS(cCube, 'Client Name', 'String');
vSecurityGroup1 = LOWER(CellGetS(cCube, 'Security Group 1', 'String'));
vSecurityGroup2 = LOWER(CellGetS(cCube, 'Security Group 2', 'String'));
vSecurityGroup3 = LOWER(CellGetS(cCube, 'Security Group 3', 'String'));
vCorp = 'JLL\CorpTM1';
eGrp = ATTRS(dGrp, vGrp, '}TM1_DefaultDisplayValue');
vExcludedFeature  =  '>>Consolidation TypeIn Spreading' ; 
vIncludedPermissions =  '>>WRITE>>EXECUTE' ;


#####DEFINE PATH#####
vPath = LOWER(CellGetS(cCube, 'Export Folder', 'String'));
vFile = vPath | vClient | sProcessNm | '.csv';


#####ASSIGN SECURITY#####

cCube = '}Capabilities';

IF (vFeature@='UsePersonalWorkspaceWritebackMode');
	ItemSkip;
ENDIF;

#####Assign WRITE######
IF(SCAN(vClient, eGrp) <> 0 
% SCAN(vCorp, eGrp) <> 0
% SCAN(vSecurityGroup1, eGrp) <> 0
% SCAN(vSecurityGroup2, eGrp) <> 0
% SCAN(vSecurityGroup3, eGrp) <> 0);
     IF(SCAN( '>>' | vFeature, vExcludedFeature ) = 0   &  SCAN('>>' | vPermission , vIncludedPermissions ) >0  );
          CELLPUTS( 'GRANT', cCube, vFeature, vPermission, vGrp);
     ELSEIF(SCAN( '>>' | vFeature, vExcludedFeature ) > 0    &  SCAN('>>' | vPermission , vIncludedPermissions ) >0  ) ;
          CELLPUTS( 'DENY', cCube, vFeature, vPermission, vGrp); 
     ENDIF;

# Everyone will be assigned a blank, not DENY
ELSEIF ( SCAN('::Everyone', vGrp) <>0 );
    CELLPUTS( '', cCube, vFeature, vPermission, vGrp);     
ELSE;
     CELLPUTS( '', cCube, vFeature, vPermission, vGrp); 
ENDIF;


ENDIF;

#####EXPORT ISSUE LOG#####
ASCIIOUTPUT(vFile, vClient, eGrp, cCube, vGrp, vAccess);












575,28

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
