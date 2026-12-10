601,100
602,"CubeExtract - OpexDetail"
562,"VIEW"
586,"Opex Detail Cube"
585,"Opex Detail Cube"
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
589,","
568,""""
570,Opex Detail Cube
571,
569,0
592,0
599,1000
560,7
pSourceVersion
pCompany
pYear
pLedgerType
pEmailFile
pSendTo
pCurrency
561,7
2
2
2
2
2
2
2
590,7
pSourceVersion,"Budget"
pCompany,"All Companies"
pYear,"2019"
pLedgerType,"B1"
pEmailFile,"No"
pSendTo,"TM1Admin@am.jll.com"
pCurrency,"Local"
637,7
pSourceVersion,"Version to export"
pCompany,"Company to export"
pYear,"Year to export"
pLedgerType,"Input Ledger Type"
pEmailFile,"Yes Email file"
pSendTo,"Input Email Distirbution and or Email address as needed"
pCurrency,"Currency to Export"
577,12
vYr
vBU
vAccts
vSubs
vCo
vVendor
vVer
vCur
vDM
vSBL
vMons
vAMT
578,12
2
2
2
2
2
2
2
2
2
2
2
1
579,12
3
9
7
6
5
10
1
2
11
8
4
12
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
582,12
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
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
572,284
#****Begin: Generated Statements***
#****End: Generated Statements****

####Jenn Tomini Added 10.29.17#####################
E1Year = CELLGETS('Global Control','E1 Calendar', 'String');  

cSubAccount = CELLGETN('Global Control', 'Client SubAcct Type','Value');
############################################

####################################### Define Variables #######################################
cubGlobalControl = 'Global Control';
vVendorType=CELLGETN(cubGlobalControl, 'Client Vendor Type', 'Value');
vSubledgerType=CELLGETN(cubGlobalControl, 'Client Subledger Type', 'Value');
sBlueSky=CELLGETS(cubGlobalControl, 'Client BlueSky', 'String');
CubeName = 'Opex Detail Cube';
ViewNameTransfer =  'VE-' | CubeName | '-Export' ;
vUseHeader= 'yes';
cImportPath = CELLGETS('Global Control','Export Folder', 'String');  
vFileName = 'E1loadfile.csv';
sFullPath = cImportPath|vFileName;

################################################
ExecuteProcess('Cube Extract - OpexDetail - SetFlag',
	'pSourceVersion', pSourceVersion, 'pCompany', pCompany,'pYear',pYear,
	'pLedgerType',pLedgerType, 'pEmailFIle', pEMailFile, 'pSendTo', pSendTo,
	'pCurrency',pCurrency);
################################################

######## ProcessQuit for Version that Contains Zero Data #######
cMonths = 'Total Months';
cSub='SH1';
cGL='SH1';
cBU='SH1';
cSBL =IF(vSubledgerType=1,'Total','All Subledger and Other');
cVendor = IF(vVendorType=1,'Total Vendor','All Vendor and Other');
cMeasure='Total Amount';
cTotalData = CellGetN(CubeName,pSourceVersion,pCurrency,pYear,cMonths,pCompany,cSub,cGL,cSBL,cBU,cVendor,cMeasure);
ASCIIOUTPUT(cImportPath|'TestCubeExtractOpexDetail_Total.txt',NumberToString(cTotalData));

IF (cTotalData = 0);
	ProcessQuit;
ENDIF;



##################################### Export to E1 #################################################
DATASOURCEASCIIQUOTECHARACTER = '';

#  Destroy previous views and subsets for forecast transfer (in case they currently exist)
ViewDestroy (CubeName, ViewNameTransfer);
SubsetDestroy ('Versions_PM', ViewNameTransfer);
SubsetDestroy ('Company', ViewNameTransfer);
SubsetDestroy ('Currency_PM', ViewNameTransfer);
SubsetDestroy ('Fiscal Months', ViewNameTransfer);
SubsetDestroy ('Fiscal Years', ViewNameTransfer);
SubsetDestroy ('SubAccounts', ViewNameTransfer);
SubsetDestroy ('GL_Accounts', ViewNameTransfer);
SubsetDestroy ('Subledger', ViewNameTransfer);
SubsetDestroy ('Vendor', ViewNameTransfer);
SubsetDestroy ('BusUnits', ViewNameTransfer);
SubsetDestroy ('Detail Measures', ViewNameTransfer);

# Create views and subsets for Export
# Create Version
SubsetCreate ('Versions_PM', ViewNameTransfer);
SubsetElementInsert ( 'Versions_PM',  ViewNameTransfer, pSourceVersion, 1);

# Create Company
IF(pCompany @= 'All Companies') ;
    sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Company] )} ) }, 0)}, ASC)}';
ELSE;
    sMDX = '{TM1FILTERBYPATTERN( {TM1SUBSETALL( [Company] )}, "' |  pCompany | '")}';
ENDIF;
SubsetCreatebyMDX( ViewNameTransfer, sMDX);

# Create currency
SubsetCreate ('Currency_PM', ViewNameTransfer);
SubsetElementInsert ( 'Currency_PM',  ViewNameTransfer,pCurrency, 1);


# Create BusUnits
#Create BusUnits
cPlanningLevel='No';
if (DIMIX('Global Control Items','Consolidated Level Planning')>0);
  cPlanningLevel=CellGetS('Global Control','Consolidated Level Planning','String');
endif;

if (cPlanningLevel@='Yes');
  sMDX = '{EXCEPT ({TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [BusUnits] )}, 0)}, ASC)},
          {FILTER( {TM1SUBSETALL( [BusUnits] )}, [BusUnits].[Allocation] = "Y")})}';
else;
    sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [BusUnits] )} ) }, 0)}, ASC)}';
endif;

SubsetCreatebyMDX( ViewNameTransfer, sMDX);

# Create SubAccounts
sMDX='{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [SubAccounts] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX( ViewNameTransfer, sMDX);


# Create GL_Accounts
sMDX='EXCEPT({TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [GL_Accounts] )} ) }, 0)}, ASC)}, {[GL_Accounts].[TOTAL GL]})';
SubsetCreatebyMDX( ViewNameTransfer, sMDX);

# Create Subledger
IF(vSubledgerType=1);
	sMDX='EXCEPT({TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Subledger] )} ) }, 0)}, ASC)}, {[Subledger].[All Subledger and Other]})';
ELSE;
	sMDX= '{[Subledger].[All Subledger and Other]})';
ENDIF;
SubsetCreatebyMDX( ViewNameTransfer, sMDX);

# Create Vendor
IF(vVendorType=1);
	sMDX='{[Vendor].[Total Vendor]})';
ELSE;
	sMDX= '{[Vendor].[All Vendor and Other]})';
ENDIF;

SubsetCreatebyMDX( ViewNameTransfer, sMDX);

# create year
SubsetCreate ('Fiscal Years', ViewNameTransfer);
SubsetElementInsert ( 'Fiscal Years',  ViewNameTransfer, pYear, 1);

# Create Months
SubsetCreate ('Fiscal Months', ViewNameTransfer);
SubsetElementInsert ( 'Fiscal Months',  ViewNameTransfer, 'Total Months', 1);

# Create Meassure
SubsetCreate ('Detail Measures', ViewNameTransfer);
SubsetElementInsert ( 'Detail Measures',  ViewNameTransfer, 'Flag' , 1);

ViewCreate( CubeName, ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'Versions_PM', ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'Currency_PM', ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'Company', ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'SubAccounts', ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'GL_Accounts', ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'Fiscal Years', ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'Fiscal Months', ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'BusUnits', ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'Subledger', ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'Vendor', ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'Detail Measures', ViewNameTransfer);
ViewColumnDimensionSet(CubeName, ViewNameTransfer, 'Fiscal Months',1);
ViewRowDimensionSet(CubeName, ViewNameTransfer,  'Versions_PM', 1);
ViewRowDimensionSet (CubeName, ViewNameTransfer, 'Currency_PM', 2);
ViewRowDimensionSet (CubeName, ViewNameTransfer, 'Company', 3);
ViewRowDimensionSet(CubeName, ViewNameTransfer, 'Fiscal Years', 4);
ViewRowDimensionSet (CubeName, ViewNameTransfer, 'BusUnits', 5);
ViewRowDimensionSet (CubeName, ViewNameTransfer, 'GL_Accounts', 6);
ViewRowDimensionSet (CubeName, ViewNameTransfer, 'SubAccounts',7);
ViewRowDimensionSet (CubeName, ViewNameTransfer, 'Subledger',8);
ViewRowDimensionSet (CubeName, ViewNameTransfer, 'Vendor',9);
ViewRowDimensionSet (CubeName, ViewNameTransfer, 'Detail Measures',10);

ViewExtractSkipCalcsSet(CubeName, ViewNameTransfer, 0);
ViewExtractSkipZeroesSet(CubeName, ViewNameTransfer, 1);

# Set new views as the datasource:
DatasourceNameForServer = CubeName;
DatasourceCubeView = ViewNameTransfer;

#####################################################
# ViewZeroOut for Flag 
ViewZeroOutFlag='ViewZeroOutFlag';

#  Destroy previous views and subsets for forecast transfer (in case they currently exist)
ViewDestroy (CubeName, ViewZeroOutFlag);
SubsetDestroy ('Versions_PM', ViewZeroOutFlag);
SubsetDestroy ('Company', ViewZeroOutFlag);
SubsetDestroy ('Currency_PM', ViewZeroOutFlag);
SubsetDestroy ('Fiscal Months', ViewZeroOutFlag);
SubsetDestroy ('Fiscal Years', ViewZeroOutFlag);
SubsetDestroy ('SubAccounts', ViewZeroOutFlag);
SubsetDestroy ('GL_Accounts', ViewZeroOutFlag);
SubsetDestroy ('Subledger', ViewZeroOutFlag);
SubsetDestroy ('Vendor', ViewZeroOutFlag);
SubsetDestroy ('BusUnits', ViewZeroOutFlag);
SubsetDestroy ('Detail Measures', ViewZeroOutFlag);

# Create views and subsets for Export
# Create Version
SubsetCreate ('Versions_PM', ViewZeroOutFlag);
SubsetElementInsert ( 'Versions_PM',  ViewZeroOutFlag, pSourceVersion, 1);

# Create Company
IF(pCompany @= 'All Companies') ;
	sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Company] )} ) }, 0)}, ASC)}';
ELSE;
	sMDX = '{TM1FILTERBYPATTERN( {TM1SUBSETALL( [Company] )}, "' |  pCompany | '")}';
ENDIF;
SubsetCreatebyMDX( ViewZeroOutFlag, sMDX);

# Create currency
SubsetCreate ('Currency_PM', ViewZeroOutFlag);
SubsetElementInsert ( 'Currency_PM',  ViewZeroOutFlag,pCurrency, 1);

# Create BusUnits
#Create BusUnits
cPlanningLevel='No';
if (DIMIX('Global Control Items','Consolidated Level Planning')>0);
  cPlanningLevel=CellGetS('Global Control','Consolidated Level Planning','String');
endif;

if (cPlanningLevel@='Yes');
  sMDX = '{EXCEPT ({TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [BusUnits] )}, 0)}, ASC)},
          {FILTER( {TM1SUBSETALL( [BusUnits] )}, [BusUnits].[Allocation] = "Y")})}';
else;
    sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [BusUnits] )} ) }, 0)}, ASC)}';
endif;

SubsetCreatebyMDX( ViewZeroOutFlag, sMDX);

# Create SubAccounts
sMDX='{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [SubAccounts] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX( ViewZeroOutFlag, sMDX);

# Create GL_Accounts
sMDX='EXCEPT({TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [GL_Accounts] )} ) }, 0)}, ASC)}, {[GL_Accounts].[TOTAL GL]})';
SubsetCreatebyMDX( ViewZeroOutFlag, sMDX);

# Create Subledger
IF(vSubledgerType=1);
	sMDX='EXCEPT({TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Subledger] )} ) }, 0)}, ASC)}, {[Subledger].[All Subledger and Other]})';
ELSE;
	sMDX= '{[Subledger].[All Subledger and Other]})';
ENDIF;
SubsetCreatebyMDX( ViewZeroOutFlag, sMDX);

# Create Vendor
IF(vVendorType=1);
	sMDX='{[Vendor].[Total Vendor]})';
ELSE;
	sMDX= '{[Vendor].[All Vendor and Other]})';
ENDIF;

SubsetCreatebyMDX( ViewZeroOutFlag, sMDX);

# create year
SubsetCreate ('Fiscal Years', ViewZeroOutFlag);
SubsetElementInsert ( 'Fiscal Years',  ViewZeroOutFlag, pYear, 1);

# Create Months
#SubsetCreate ('Fiscal Months', ViewZeroOutFlag);
#SubsetElementInsert ( 'Fiscal Months',  ViewZeroOutFlag, 'Total Months', 1);
sMDX='{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Months] )}, 0)}'; 
SubsetCreatebyMDX( ViewZeroOutFlag, sMDX);

#Create Meassure
SubsetCreate ('Detail Measures', ViewZeroOutFlag);
SubsetElementInsert ( 'Detail Measures',  ViewZeroOutFlag, 'Total Amount' , 1);


ViewCreate( CubeName, ViewZeroOutFlag);
ViewSubsetAssign (CubeName, ViewZeroOutFlag, 'Versions_PM', ViewZeroOutFlag);
ViewSubsetAssign (CubeName, ViewZeroOutFlag, 'Currency_PM', ViewZeroOutFlag);
ViewSubsetAssign (CubeName, ViewZeroOutFlag, 'Company', ViewZeroOutFlag);
ViewSubsetAssign (CubeName, ViewZeroOutFlag, 'SubAccounts', ViewZeroOutFlag);
ViewSubsetAssign (CubeName, ViewZeroOutFlag, 'GL_Accounts', ViewZeroOutFlag);
ViewSubsetAssign (CubeName, ViewZeroOutFlag, 'Fiscal Years', ViewZeroOutFlag);
ViewSubsetAssign (CubeName, ViewZeroOutFlag, 'Fiscal Months', ViewZeroOutFlag);
ViewSubsetAssign (CubeName, ViewZeroOutFlag, 'BusUnits', ViewZeroOutFlag);
ViewSubsetAssign (CubeName, ViewZeroOutFlag, 'Subledger', ViewZeroOutFlag);
ViewSubsetAssign (CubeName, ViewZeroOutFlag, 'Vendor', ViewZeroOutFlag);
ViewSubsetAssign (CubeName, ViewZeroOutFlag, 'Detail Measures', ViewZeroOutFlag);
ViewColumnDimensionSet(CubeName, ViewZeroOutFlag, 'Fiscal Months',1);
ViewRowDimensionSet(CubeName, ViewZeroOutFlag,  'Versions_PM', 1);
ViewRowDimensionSet (CubeName, ViewZeroOutFlag, 'Currency_PM', 2);
ViewRowDimensionSet (CubeName, ViewZeroOutFlag, 'Company', 3);
ViewRowDimensionSet(CubeName, ViewZeroOutFlag, 'Fiscal Years', 4);
ViewRowDimensionSet (CubeName, ViewZeroOutFlag, 'BusUnits', 5);
ViewRowDimensionSet (CubeName, ViewZeroOutFlag, 'GL_Accounts', 6);
ViewRowDimensionSet (CubeName, ViewZeroOutFlag, 'SubAccounts',7);
ViewRowDimensionSet (CubeName, ViewZeroOutFlag, 'Subledger',8);
ViewRowDimensionSet (CubeName, ViewZeroOutFlag, 'Vendor',9);
ViewRowDimensionSet (CubeName, ViewZeroOutFlag, 'Detail Measures',10);

ViewExtractSkipCalcsSet(CubeName, ViewZeroOutFlag, 0);
ViewExtractSkipZeroesSet(CubeName, ViewZeroOutFlag, 1);


573,5
#****Begin: Generated Statements***
#****End: Generated Statements****



574,174
#****Begin: Generated Statements***
#****End: Generated Statements****

vCubeName = 'Opex Detail Cube';
vDM='Total Amount';
vSBLType = AttrS('SubLedger',vSBL,'Type');



########## BlueskyVaule

IF (sBlueSky@='Yes');
	vDMBlueSky='BlueSkyValue';

	vMb01 = CellGetN (vCubeName, vVer, vCur,vYr, 'M01', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDMBlueSky );
	vMb02 = CellGetN (vCubeName, vVer, vCur,vYr, 'M02', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDMBlueSky );
	vMb03 =  CellGetN (vCubeName, vVer, vCur,vYr, 'M03', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDMBlueSky );
	vMb04 =  CellGetN (vCubeName, vVer, vCur,vYr, 'M04', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDMBlueSky );
	vMb05 =  CellGetN (vCubeName, vVer, vCur,vYr, 'M05', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDMBlueSky );
	vMb06 =  CellGetN (vCubeName, vVer, vCur,vYr, 'M06', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDMBlueSky );
	vMb07 =  CellGetN (vCubeName, vVer, vCur,vYr, 'M07', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDMBlueSky );
	vMb08 =  CellGetN (vCubeName, vVer, vCur,vYr, 'M08', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDMBlueSky );
	vMb09 =  CellGetN (vCubeName, vVer, vCur,vYr, 'M09', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDMBlueSky );
	vMb10 =  CellGetN (vCubeName, vVer, vCur,vYr, 'M10', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDMBlueSky );
	vMb11 =  CellGetN (vCubeName, vVer, vCur,vYr, 'M11', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDMBlueSky );
	vMb12 =  CellGetN (vCubeName, vVer, vCur,vYr, 'M12', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDMBlueSky );
	vbTotal =  CellGetN (vCubeName, vVer, vCur,vYr, 'Total Months', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDMBlueSky );

##### Totral Without BlueSkyValue

	vM01 = (CellGetN (vCubeName, vVer, vCur,vYr, 'M01', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDM )- vMb01);
	vM02 = (CellGetN (vCubeName, vVer, vCur,vYr, 'M02', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDM )- vMb02 );
	vM03 = (CellGetN (vCubeName, vVer, vCur,vYr, 'M03', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDM )- vMb03);
	vM04 = (CellGetN (vCubeName, vVer, vCur,vYr, 'M04', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDM )- vMb04);
	vM05 = (CellGetN (vCubeName, vVer, vCur,vYr, 'M05', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDM )- vMb05);
	vM06 = (CellGetN (vCubeName, vVer, vCur,vYr, 'M06', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDM )- vMb06);
	vM07 = (CellGetN (vCubeName, vVer, vCur,vYr, 'M07', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDM )- vMb07);
	vM08 = (CellGetN (vCubeName, vVer, vCur,vYr, 'M08', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDM )- vMb08);
	vM09 = (CellGetN (vCubeName, vVer, vCur,vYr, 'M09', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDM )- vMb09);
	vM10 = (CellGetN (vCubeName, vVer, vCur,vYr, 'M10', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDM )- vMb10);
	vM11 = (CellGetN (vCubeName, vVer, vCur,vYr, 'M11', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDM )- vMb11);
	vM12 = (CellGetN (vCubeName, vVer, vCur,vYr, 'M12', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDM )- vMb12);
	vTotal =(CellGetN (vCubeName, vVer, vCur,vYr, 'Total Months', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDM )- vbTotal);

## BlueskyVaule
	sMb01 = trim(STR(vMb01, 20,2));
	sMb02 = trim(STR(vMb02, 20,2));
	sMb03 = trim(STR(vMb03, 20,2));
	sMb04 = trim(STR(vMb04, 20,2));
	sMb05 = trim(STR(vMb05, 20,2));
	sMb06 = trim(STR(vMb06, 20,2));
	sMb07 = trim(STR(vMb07, 20,2));
	sMb08 = trim(STR(vMb08, 20,2));
	sMb09 = trim(STR(vMb09, 20,2));
	sMb10 = trim(STR(vMb10, 20,2));
	sMb11 = trim(STR(vMb11, 20,2));
	sMb12 = trim(STR(vMb12, 20,2));
	sbTotal = trim(STR(vbTotal, 20,2));
# Total Amount
	sM01 = trim(STR(vM01, 20,2));
	sM02 = trim(STR(vM02, 20,2));
	sM03 = trim(STR(vM03, 20,2));
	sM04 = trim(STR(vM04, 20,2));
	sM05 = trim(STR(vM05, 20,2));
	sM06 = trim(STR(vM06, 20,2));
	sM07 = trim(STR(vM07, 20,2));
	sM08 = trim(STR(vM08, 20,2));
	sM09 = trim(STR(vM09, 20,2));
	sM10 = trim(STR(vM10, 20,2));
	sM11 = trim(STR(vM11, 20,2));
	sM12 = trim(STR(vM12, 20,2));
	sTotal = trim(STR(vTotal, 20,2));
ELSE;
##### Total Amount

	vM01 = CellGetN (vCubeName, vVer, vCur,vYr, 'M01', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDM );
	vM02 = CellGetN (vCubeName, vVer, vCur,vYr, 'M02', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDM );
	vM03 = CellGetN (vCubeName, vVer, vCur,vYr, 'M03', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDM );
	vM04 = CellGetN (vCubeName, vVer, vCur,vYr, 'M04', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDM );
	vM05 = CellGetN (vCubeName, vVer, vCur,vYr, 'M05', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDM );
	vM06 = CellGetN (vCubeName, vVer, vCur,vYr, 'M06', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDM );
	vM07 = CellGetN (vCubeName, vVer, vCur,vYr, 'M07', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDM );
	vM08 = CellGetN (vCubeName, vVer, vCur,vYr, 'M08', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDM );
	vM09 = CellGetN (vCubeName, vVer, vCur,vYr, 'M09', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDM );
	vM10 = CellGetN (vCubeName, vVer, vCur,vYr, 'M10', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDM );
	vM11 = CellGetN (vCubeName, vVer, vCur,vYr, 'M11', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDM );
	vM12 = CellGetN (vCubeName, vVer, vCur,vYr, 'M12', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDM );
	vTotal =CellGetN (vCubeName, vVer, vCur,vYr, 'Total Months', vCo, vSubs, vAccts, vSBL, vBU,vVendor, vDM );
	
	sM01 = trim(STR(vM01, 20,2));
	sM02 = trim(STR(vM02, 20,2));
	sM03 = trim(STR(vM03, 20,2));
	sM04 = trim(STR(vM04, 20,2));
	sM05 = trim(STR(vM05, 20,2));
	sM06 = trim(STR(vM06, 20,2));
	sM07 = trim(STR(vM07, 20,2));
	sM08 = trim(STR(vM08, 20,2));
	sM09 = trim(STR(vM09, 20,2));
	sM10 = trim(STR(vM10, 20,2));
	sM11 = trim(STR(vM11, 20,2));
	sM12 = trim(STR(vM12, 20,2));
	sTotal = trim(STR(vTotal, 20,2));



ENDIF;

IF(ATTRS('Fiscal Months','M01','Name')@<>'Jan');
	sPriorYear=StringToNumber(vYr)-1;
	sYear=NumberToString( sPriorYear);
ELSE;
	sYear=vYr;
ENDIF;
 
vAccExport = vAccts;
if (cSubAccount=0);
	vAccExport = SUBST(vAccts,1,6);
	vSubs = SUBST(vAccts,8,3);
endif;

vCSubs = IF( vSubs @= 'NA', '',vSubs);
vCYr = SUBST(sYear,3,2);
vBlank = '';
vLocation = '..\DataSources\Exports\' ;
vFileName = 'E1loadfile.csv';
if (vCSubs@='');
	vConcat = vBU | '.' | vAccExport;
else;
	vConcat = vBU | '.' | vAccExport |'.'| vCSubs;
endif;
 

########## Replace the string Total Amount to Value
IF(vDM@='Total Amount');
vDM='Value';
ENDIF;
vCheckReg=(abs(vM01)+abs(vM02)+abs(vM03)+abs(vM04)+abs(vM05)+abs(vM06)+abs(vM07)+abs(vM08)+abs(vM09)+abs(vM10)+abs(vM11)+abs(vM12));
IF(sBlueSky@='Yes');
	vCheckBlueSky =(abs(vMb01)+abs(vMb02)+abs(vMb03)+abs(vMb04)+abs(vMb05)+abs(vMb06)+abs(vMb07)+abs(vMb08)+abs(vMb09)+abs(vMb10)+abs(vMb11)+abs(vMb12));
ENDIF;


	
IF (vSubledgerType=1);
	IF( vUseHeader @= 'yes' ) ;
		vUseHeader = 'no';
		ASCIIOUTPUT(sFullPath, 'BusinessUnit.Object.Sub','Year','LedgerType', 'Period1', 'Period2', 'Period3' , 'Period4', 'Period5' , 'Period6' , 'Period7' , 'Period8', 'Period9', 'Period10',  'Period11' ,  'Period12', 'Subledger','Subledger Type','Measure');
	ENDIF ;
	IF (vCheckReg>0 );
		ASCIIOUTPUT(sFullPath,vConcat,vCYr, pLedgerType, sM01,sM02,sM03,sM04,sM05,sM06,sM07,sM08,sM09,sM10,sM11,sM12,vSBL,vSBLType,vDM);

	ENDIF;
	If (vCheckBlueSky>0 & sBlueSky@='Yes' );
		ASCIIOUTPUT(sFullPath,vConcat,vCYr, pLedgerType, sMb01,sMb02,sMb03,sMb04,sMb05,sMb06,sMb07,sMb08,sMb09,sMb10,sMb11,sMb12,vSBL,vSBLType,vDMBlueSky);

	ENDIF;

ELSE;
	IF( vUseHeader @= 'yes' ) ;
		vUseHeader = 'no';
		ASCIIOUTPUT(sFullPath, 'BusinessUnit.Object.Sub','Year','LedgerType', 'Period1', 'Period2', 'Period3' , 'Period4', 'Period5' , 'Period6' , 'Period7' , 'Period8', 'Period9', 'Period10',  'Period11' ,  'Period12','Measure');
	ENDIF ;
	IF (vCheckReg>0  );
		ASCIIOUTPUT(sFullPath,vConcat,vCYr, pLedgerType, sM01,sM02,sM03,sM04,sM05,sM06,sM07,sM08,sM09,sM10,sM11,sM12,vDM);
	ENDIF;

	If (vCheckBlueSky>0  & sBlueSky@='Yes');	
		ASCIIOUTPUT(sFullPath,vConcat,vCYr, pLedgerType, sMb01,sMb02,sMb03,sMb04,sMb05,sMb06,sMb07,sMb08,sMb09,sMb10,sMb11,sMb12,vDMBlueSky);



	ENDIF;
ENDIF;

575,39
#****Begin: Generated Statements***
#****End: Generated Statements****


CubeName = 'Opex Detail Cube';
ViewNameTransfer =  'VE-' | CubeName | '-Export' ;
ViewZeroOutFlag='ViewZeroOutFlag';

IF( 1 = 1);
#  Destroy previous views and subsets for forecast transfer
ViewDestroy (CubeName, ViewNameTransfer);
SubsetDestroy ('Versions_PM', ViewNameTransfer);
SubsetDestroy ('Company', ViewNameTransfer);
SubsetDestroy ('Currency_PM', ViewNameTransfer);
SubsetDestroy ('Fiscal Months', ViewNameTransfer);
SubsetDestroy ('Fiscal Years', ViewNameTransfer);
SubsetDestroy ('SubAccounts', ViewNameTransfer);
SubsetDestroy ('GL_Accounts', ViewNameTransfer);
SubsetDestroy ('BusUnits', ViewNameTransfer);
SubsetDestroy ('Subledger', ViewNameTransfer);
SubsetDestroy ('Vendor', ViewNameTransfer);
SubsetDestroy ('Detail Measures', ViewNameTransfer);

ENDIF;

#email file
IF( Lower( pEmailFile) @='yes'  ) ;
    vProcess = 'ProcessEmailWFile' ;
    ExecuteProcess(vProcess,'pSendTo', pSendTo,
	'pSubject', 'File Processed from the TM1 Production server',
	'pBody', 'TM1 Processing File - email tm1admin with any questions',
	'pFilename', 'E1loadfile.csv' );

ENDIF;

###################################
ViewZeroOut( CubeName, ViewZeroOutFlag );
ViewDestroy (CubeName, ViewZeroOutFlag);
###################################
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
