601,100
602,"zTK Cleanup Clients"
562,"VIEW"
586,"}ClientSecurity"
585,"}ClientSecurity"
564,
565,"sxNiFhJbsZb1RMIQIL]aIwQ;ngnvfRi4E=JNCduA`?`uIheq9jqdnWx>oel>mgic^pl0YVA3uUgYr=ti>es\vRk3SitHynq?K8ID63fE^J2iCNVGNQYuLj_nzZqQiw5H_ZRPPRs\[9WzZJMY;6=7Dm>xmDnQY2vfWXSTSh1TJ\MKVN3M5=Peji_Ol>SuR9AFif7o@zl9"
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
589,
568,""""
570,VE-zTK Cleanup Clients
571,VE-}ClientSecurity-Get
569,0
592,0
599,1000
560,5
pCubeName
pDimName
pDimName2
pRun
pENV
561,5
2
2
2
1
2
590,5
pCubeName,"}ClientSecurity"
pDimName,"}Clients"
pDimName2,"}Groups"
pRun,0
pENV,"Prod"
637,5
pCubeName,"Do not change cube"
pDimName,"Do not change clients"
pDimName2,"Do not change groups"
pRun,"input 1 to run"
pENV,"input Prod if that environment"
577,6
vDim
vGroup
Value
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
572,43

#****Begin: Generated Statements***
#****End: Generated Statements****



sProcessNM = getProcessName();
ViewTransfer = 'VE-' | sProcessNM;

CubeSetLogChanges(pCubeName, 0);

#  Destroy previous views and subsets for forecast transfer
ViewDestroy (pCubeName, ViewTransfer);
SubsetDestroy (pDimName, ViewTransfer);
SubsetDestroy (pDimName2, ViewTransfer);

#Create Dimensions
sMDX = '{ HIERARCHIZE( {TM1SUBSETALL( [' | pDimName | '] )} ) }}';
SubsetCreatebyMDX( ViewTransfer, sMDX);

# create Groups
sMDX= '{TM1SORT( { EXCEPT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [}Groups] )}, 0)}, { [}Groups].[ADMIN], [}Groups].[SecurityAdmin], [}Groups].[DataAdmin] }) }, ASC)}';
SubsetCreatebyMDX( ViewTransfer, sMDX);


ViewCreate( pCubeName, ViewTransfer);
ViewSubsetAssign (pCubeName, ViewTransfer, pDimName, ViewTransfer);
ViewSubsetAssign (pCubeName, ViewTransfer, pDimName2, ViewTransfer);
ViewRowDimensionSet (pCubeName, ViewTransfer, pDimName, 1);
ViewColumnDimensionSet (pCubeName, ViewTransfer, pDimName2,1);

ViewExtractSkipCalcsSet(pCubeName, ViewTransfer, 0);
ViewExtractSkipZeroesSet(pCubeName, ViewTransfer, 0);

# Set new views as the datasource:
#    DatasourceNameForServer = CubeName;
    DatasourceCubeView = ViewTransfer;






573,20

#****Begin: Generated Statements***
#****End: Generated Statements****

IF( 1 =  pRun);
vPath= '..\datasources\exports\DeleteClients.csv' ;
# prod developer
vDevPrd1 = 'Mitchell, Anna';
# non prod developers
IF( pENV @<> 'Prod');
vDev1 = 'Petrovik, John';
ENDIF;
IF( DIMIX ( pDimName, vDim) > 0);
vCurUser = ATTRS(pDimName, vDim, '}TM1_DefaultDisplayValue' ) ;
IF ( SCAN('Klerekoper, Tod', vCurUser) = 0 &  SCAN( vDevPrd1, vCurUser) = 0  &  SCAN(vDev1, vCurUser) = 0 &  SCAN('Admin', vCurUser) = 0 & SCAN('Admin', vDim )=0 )  ;
     DeleteClient( vDim  );
ASCIIOUTPUT ( vPath, pDimName, vCurUser, vDim );
ENDIF;
ENDIF;
ENDIF;
574,5

#****Begin: Generated Statements***
#****End: Generated Statements****


575,13

#****Begin: Generated Statements***
#****End: Generated Statements****


CubeSetLogChanges(pCubeName, 1);

IF ( 1 = 1 );
#  Destroy previous views and subsets for forecast transfer
ViewDestroy (pCubeName, ViewTransfer);
SubsetDestroy (pDimName, ViewTransfer);
SubsetDestroy (pDimName2, ViewTransfer);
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
