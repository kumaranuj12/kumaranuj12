601,100
602,"CubeExtractAll_Currency Exchange"
562,"VIEW"
586,"Currency Exchange Cube"
585,"Currency Exchange Cube"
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
570,VE-Currency Exchange Cube-Export
571,
569,0
592,0
599,1000
560,3
pEmailFile
pSendTo
pVersion
561,3
2
2
2
590,3
pEmailFile,"No"
pSendTo,""
pVersion,""
637,3
pEmailFile,"Yes Email file"
pSendTo,"Input Email Distirbution and or Email address as needed"
pVersion,"Leave Blank to Export all Versions"
577,12
vVer
vCo
vCurType
vCurFrom
vCurTo
vFY
vCM
vFM
vValue
NVALUE
SVALUE
VALUE_IS_STRING
578,12
2
2
2
2
2
2
2
2
1
1
2
1
579,12
1
2
3
4
5
7
8
8
9
0
0
0
580,12
0
0
0
0
0
0
0
0
0
0
0
0
581,12
0
0
0
0
0
0
0
0
0
0
0
0
582,9
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=33ColType=827
603,0
572,91

#****Begin: Generated Statements***
#****End: Generated Statements****

CubeName = 'Currency Exchange Cube';
ViewNameTransfer =  'VE-' | CubeName | '-Export' ;
vUseHeader= 'yes' ;


DATASOURCEASCIIQUOTECHARACTER = '';


#  Destroy previous views and subsets for forecast transfer (in case they currently exist)
ViewDestroy (CubeName, ViewNameTransfer);
SubsetDestroy ('Versions', ViewNameTransfer);
SubsetDestroy ('Company', ViewNameTransfer);
SubsetDestroy ('Currency Type', ViewNameTransfer);
SubsetDestroy ('Currency From', ViewNameTransfer);
SubsetDestroy ('Currency To', ViewNameTransfer);
SubsetDestroy ('Fiscal Months', ViewNameTransfer);
SubsetDestroy ('Fiscal Years', ViewNameTransfer);
SubsetDestroy ('Currency Measures', ViewNameTransfer);

# Create views and subsets for Export
#Create Version

IF(pVersion@='');
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Versions] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX( ViewNameTransfer, sMDX);

ELSE;
SubsetCreate ('Versions', ViewNameTransfer);
SubsetElementInsert ( 'Versions',  ViewNameTransfer,pVersion, 1);

ENDIF;

#Create Company
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Company] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX( ViewNameTransfer, sMDX);

#Create Currency Type
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Currency Type] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX( ViewNameTransfer, sMDX);

#Create Currency From
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Currency From] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX( ViewNameTransfer, sMDX);

#Create Currency To
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Currency To] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX( ViewNameTransfer, sMDX);

#Create Months
SubsetCreate ('Fiscal Months', ViewNameTransfer);
SubsetElementInsert ( 'Fiscal Months',  ViewNameTransfer, 'Total Months', 1);

# create year
sMDX='{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Fiscal Years] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX( ViewNameTransfer, sMDX);

#Create Meassure
sMDX='{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Currency Measures] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX( ViewNameTransfer, sMDX);


ViewCreate( CubeName, ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'Versions', ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'Company', ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'Currency Type', ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'Currency From', ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'Currency To', ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'Fiscal Months', ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'Fiscal Years', ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'Currency Measures', ViewNameTransfer);
ViewColumnDimensionSet(CubeName, ViewNameTransfer, 'Fiscal Months',1);
ViewRowDimensionSet(CubeName, ViewNameTransfer,  'Versions', 1);
ViewRowDimensionSet (CubeName, ViewNameTransfer, 'Company', 2);
ViewRowDimensionSet (CubeName, ViewNameTransfer, 'Currency Type', 3);
ViewRowDimensionSet (CubeName, ViewNameTransfer, 'Currency From', 4);
ViewRowDimensionSet (CubeName, ViewNameTransfer, 'Currency To', 5);
ViewRowDimensionSet(CubeName, ViewNameTransfer, 'Fiscal Years', 6);
ViewRowDimensionSet (CubeName, ViewNameTransfer, 'Currency Measures',7);

ViewExtractSkipCalcsSet(CubeName, ViewNameTransfer, 0);
ViewExtractSkipZeroesSet(CubeName, ViewNameTransfer, 1);
ViewExtractSkipRuleValuesSet (CubeName, ViewNameTransfer, 1);

# Set new views as the datasource:
    DatasourceNameForServer = CubeName;
    DatasourceCubeView = ViewNameTransfer;

573,6

#****Begin: Generated Statements***
#****End: Generated Statements****



574,52

#****Begin: Generated Statements***
#****End: Generated Statements****



vCubeName = 'Currency Exchange Cube';

vM01 = CellGetN (vCubeName, vVer, vCo, vCurType, vCurFrom,vCurTo, 'M01', vFY,  vCM );
vM02 = CellGetN (vCubeName, vVer, vCo, vCurType, vCurFrom,vCurTo, 'M02', vFY,  vCM );
vM03 = CellGetN (vCubeName, vVer, vCo, vCurType, vCurFrom,vCurTo, 'M03', vFy, vCM );
vM04 = CellGetN (vCubeName, vVer, vCo, vCurType, vCurFrom, vCurTo, 'M04', vFY, vCM );
vM05 = CellGetN (vCubeName, vVer, vCo, vCurType, vCurFrom,vCurTo, 'M05', vFY, vCM );
vM06 = CellGetN (vCubeName, vVer, vCo, vCurType, vCurFrom, vCurTo, 'M06', vFY, vCM );
vM07 = CellGetN (vCubeName, vVer, vCo, vCurType, vCurFrom, vCurTo, 'M07', vFY, vCM );
vM08 = CellGetN (vCubeName, vVer, vCo, vCurType, vCurFrom, vCurTo, 'M08', vFY, vCM );
vM09 = CellGetN (vCubeName, vVer, vCo, vCurType, vCurFrom, vCurTo, 'M09', vFY, vCM );
vM10 = CellGetN (vCubeName, vVer, vCo, vCurType, vCurFrom, vCurTo,  'M10', vFY, vCM );
vM11 = CellGetN (vCubeName, vVer, vCo, vCurType, vCurFrom, vCurTo, 'M11', vFY, vCM );
vM12 = CellGetN (vCubeName, vVer, vCo, vCurType,vCurFrom, vCurTo,'M12', vFY, vCM );

sM01 = NumbertoString(vM01);
sM02 = NumbertoString(vM02);
sM03 = NumbertoString(vM03);
sM04 = NumbertoString(vM04);
sM05 = NumbertoString(vM05);
sM06 = NumbertoString(vM06);
sM07 = NumbertoString(vM07);
sM08 = NumbertoString(vM08);
sM09 = NumbertoString(vM09);
sM10 = NumbertoString(vM10);
sM11 = NumbertoString(vM11);
sM12 = NumbertoString(vM12);





vBlank = '';
vFileName = 'Currency Exchange Export.csv';
vLocation = '..\DataSources\Exports\' ;

IF( vUseHeader @= 'yes' ) ;
    vUseHeader = 'no';
   ASCIIOUTPUT(vLocation|vFilename, 'Version','Year', 'Company', 'Currency From', 'CurrencyTo', 'CurrencyType', 'M01','M02','M03','M04','M05','M06','M07','M08','M09','M10','M11','M12') ;

ENDIF ;

ASCIIOUTPUT(vLocation|vFilename,vVer, vFY, vCo, vCurFrom, vCurTo, vCurType, sM01,sM02,sM03,sM04,sM05,sM06,sM07,sM08,sM09,sM10,sM11,sM12);



575,25

#****Begin: Generated Statements***
#****End: Generated Statements****


CubeName = 'Opex Plan Cube';
ViewNameTransfer =  'VE-' | CubeName | '-Export' ;

#  Destroy previous views and subsets for forecast transfer
ViewDestroy (CubeName, ViewNameTransfer);
SubsetDestroy ('Versions', ViewNameTransfer);
SubsetDestroy ('Company', ViewNameTransfer);
SubsetDestroy ('Currency Type', ViewNameTransfer);
SubsetDestroy ('Currency From', ViewNameTransfer);
SubsetDestroy ('Currency To', ViewNameTransfer);
SubsetDestroy ('Fiscal Months', ViewNameTransfer);
SubsetDestroy ('Fiscal Years', ViewNameTransfer);
SubsetDestroy ('Currency Measures', ViewNameTransfer);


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
