601,100
602,"CubeExtractAll_ElementAttributes_Versions"
562,"VIEW"
586,"}ElementAttributes_Versions"
585,"}ElementAttributes_Versions"
564,
565,"jrSZD6;XYpaod]cgPQ5g7h=SKgm?\y=R5P@T607:8J28huZqKk=oUJjGIww6zl7X58TsCN2a:xh=6;ghC=uhmqDo7mILZvzUbg\T=Nr?5^89Y2Pl]_MqNvcko?LmMn`NdErDzd@`?>>H4=bEumB>ina;Vo9S\27DQX]D\N^8Dzzp_\ZFWh1c13b=jJL1s4fh9K9nS8Fw"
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
570,VE-}ElementAttributes_Versions-Export
571,
569,0
592,0
599,1000
560,3
pEmailFile
pSendTo
pDim
561,3
2
2
2
590,3
pEmailFile,"No"
pSendTo,""
pDim,"Versions"
637,3
pEmailFile,"Yes Email file"
pSendTo,"Input Email Distirbution and or Email address as needed"
pDim,"Input Dimension Name"
577,6
Dim
Attributes
vValue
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
572,45

#****Begin: Generated Statements***
#****End: Generated Statements****

CubeName ='}ElementAttributes_'|pDim;
ViewNameTransfer =  'VE-' | CubeName | '-Export' ;
vUseHeader= 'yes' ;
vDim='}ElementAttributes_'|pDim;

DATASOURCEASCIIQUOTECHARACTER = '';


#  Destroy previous views and subsets for forecast transfer (in case they currently exist)
ViewDestroy (CubeName, ViewNameTransfer);
SubsetDestroy (pDim, ViewNameTransfer);
SubsetDestroy (vDim, ViewNameTransfer);


# Create views and subsets for Export
#Create Versions
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( ['| pDim |'] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX( ViewNameTransfer, sMDX);


#Create }ElementAttributes_Versions
SubsetCreate (vDim, ViewNameTransfer);
SubsetElementInsert ( vDim,  ViewNameTransfer, 'CodeName' , 1);

ViewCreate( CubeName, ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer,pDim, ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer,vDim, ViewNameTransfer);

ViewColumnDimensionSet(CubeName, ViewNameTransfer,vDim,1);
ViewRowDimensionSet(CubeName, ViewNameTransfer, pDim, 1);


ViewExtractSkipCalcsSet(CubeName, ViewNameTransfer, 1);
ViewExtractSkipZeroesSet(CubeName, ViewNameTransfer, 1);

# Set new views as the datasource:
    DatasourceNameForServer = CubeName;
    DatasourceCubeView = ViewNameTransfer;

#############Set Delimiter
DataSourceAsciiDelimiter = ';';
573,6

#****Begin: Generated Statements***
#****End: Generated Statements****



574,35

#****Begin: Generated Statements***
#****End: Generated Statements****

vCubeName ='}ElementAttributes_'|pDim;

vName=CellGetS (vCubeName, Dim, 'Name' );
vVersionStatus=CellGetS (vCubeName, Dim, 'VersionStatus' );
vStartDate=CellGetS (vCubeName, Dim, 'StartDate' );
vSecurityGrp=CellGetS (vCubeName, Dim, 'SecurityGrp' );
vLoadData=CellGetS (vCubeName, Dim, 'LoadData' );
vInputStatus=CellGetS (vCubeName, Dim, 'InputStatus' );
vForecastGrp=CellGetS (vCubeName, Dim, 'ForecastGrp' );
vEndDate=CellGetS (vCubeName, Dim, 'EndDate' );
vCurrentReportPeriod=CellGetS (vCubeName, Dim, 'CurrentReportPeriod' );
vCurrentFiscalYr=CellGetS (vCubeName, Dim, 'CurrentFiscalYr' );
vCompany=CellGetS (vCubeName, Dim, 'Company' );
vBaselineDate=CellGetS (vCubeName, Dim, 'BaselineDate' );
vAltName=CellGetS (vCubeName, Dim, 'AltName' );
vActualFiscalPeriod=CellGetS (vCubeName, Dim, 'ActualFiscalPeriod' );

###############CM Changed file to .txt for comma export issues 21418

vBlank = '';
vFileName = pDim|' Export.txt';
vLocation = '..\DataSources\Exports\' ;

IF( vUseHeader @= 'yes' ) ;
    vUseHeader = 'no';
   ASCIIOUTPUT(vLocation|vFilename,'Name', 'VersionStatus','StartDate','SecurityGrp','LoadData','InputStatus','ForecastGrp','EndDate','CurrentReportPeriod','CurrentFiscalYr','Company','BaselineDate','AltName','ActualFiscalPeriod');


ENDIF ;

   ASCIIOUTPUT(vLocation|vFilename,Dim, vVersionStatus,vStartDate,vSecurityGrp,vLoadData,vInputStatus,vForecastGrp,vEndDate,vCurrentReportPeriod,vCurrentFiscalYr,vCompany,vBaselineDate,vAltName,vActualFiscalPeriod);
575,20

#****Begin: Generated Statements***
#****End: Generated Statements****


ViewNameTransfer =  'VE-' | CubeName | '-Export' ;

#  Destroy previous views and subsets for forecast transfer

ViewDestroy (CubeName, ViewNameTransfer);
SubsetDestroy (pDim, ViewNameTransfer);
SubsetDestroy (vDim, ViewNameTransfer);



#email file
IF( Lower( pEmailFile) @='yes'  ) ;
    vProcess = 'ProcessEmailWFile' ;
    ExecuteProcess(vProcess,'pSendTo', pSendTo,'pFilename',vFileName );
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
