601,100
602,"DWPush - Lease Analysis Cube"
562,"VIEW"
586,"Leases Analysis Cube"
585,"Leases Analysis Cube"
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
570,VE-Leases Analysis Cube-DWPush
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
pDebug,""
577,15
vVersion
vCurrency
vCompany
vFYear
vBusUnit
vGLAccount
vSubAccount
vTenureID
vScale
vMeasure
vFMonth
Value
NVALUE
SVALUE
VALUE_IS_STRING
578,15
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
2
1
2
1
579,15
1
2
5
3
8
7
6
9
10
11
4
12
0
0
0
580,15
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
0
0
0
581,15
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
VarType=32ColType=827
603,0
572,128

#****Begin: Generated Statements***
#****End: Generated Statements****


vExportForEveryxRecords = 50;
CubeName = 'Leases Analysis Cube';
ViewNameTransfer =  'VE-' | CubeName | '-DWPush' ;

vDebugFileName = '..\logs\System\DWPush - Analysis Cube.txt';
vDataBase= 'BudgetWB';
vUser ='delphiprd\[Global Dev Cognos TM1]';
#vUser='';
vPassword = '';
vTable = '[ssdi].[LeaseAnalysisCube]';
vClientID = CellGetS('Global Control','Client Server Name','String');
sClientID = ''''|vClientID|'''';
ODBCOPEN('BudgetWB','TM1_readonly','tm1readonly');



#  Destroy previous views and subsets for forecast transfer (in case they currently exist)
ViewDestroy (CubeName, ViewNameTransfer);
SubsetDestroy ('Versions', ViewNameTransfer);
SubsetDestroy ('Currency', ViewNameTransfer);
SubsetDestroy ('Fiscal Years', ViewNameTransfer);
SubsetDestroy ('Fiscal Months', ViewNameTransfer);
SubsetDestroy ('Company', ViewNameTransfer);
SubsetDestroy ('SubAccounts', ViewNameTransfer);
SubsetDestroy ('GL_Accounts', ViewNameTransfer);
SubsetDestroy ('BusUnits', ViewNameTransfer);
SubsetDestroy ('Scale Measure', ViewNameTransfer);
SubsetDestroy ('Tenure ID', ViewNameTransfer);
SubsetDestroy ('Leases Measures', ViewNameTransfer);


# Create views and subsets for Export
#Create Version
SubsetCreate ('Versions', ViewNameTransfer);
pDim = 'Versions';
pSub = 'All Members';
subsetSize =  SubsetGetSize(pDim,pSub);
enumerator=1;
while (enumerator <= subsetSize);
	eVersion = SubsetGetElementName(pDim,pSub,enumerator);
	if (ATTRS( 'Versions' , eVersion, 'DW Flag')@='Yes');
		SubsetElementInsert ( 'Versions',  ViewNameTransfer, eVersion, 1);
	endif;
	enumerator=enumerator+1;
end;

#Create Company
sMDX = '{TM1SORT( { HIERARCHIZE( {TM1SUBSETALL( [Company] )} ) }, ASC)}';
SubsetCreatebyMDX( ViewNameTransfer, sMDX);

#Create currency
sMDX='{TM1SORT( { HIERARCHIZE( {TM1SUBSETALL( [Currency] )} ) }, ASC)}';
SubsetCreatebyMDX( ViewNameTransfer, sMDX);

#Create BusUnits
sMDX = '{TM1SORT( { HIERARCHIZE( {TM1SUBSETALL( [BusUnits] )} ) }, ASC)}';
SubsetCreatebyMDX( ViewNameTransfer, sMDX);

# create SubAccounts
sMDX='{TM1SORT( { HIERARCHIZE( {TM1SUBSETALL( [SubAccounts] )} ) }, ASC)}';
SubsetCreatebyMDX( ViewNameTransfer, sMDX);

#Create GL_Accounts
sMDX='{TM1SORT( { HIERARCHIZE( {TM1SUBSETALL( [GL_Accounts] )} ) }, ASC)}';
SubsetCreatebyMDX( ViewNameTransfer, sMDX);

# create year
sMDX='{TM1SORT( { HIERARCHIZE( {TM1SUBSETALL( [Fiscal Years] )} ) }, ASC)}';
SubsetCreatebyMDX( ViewNameTransfer, sMDX);

#Create Months
sMDX='{TM1SORT( { HIERARCHIZE( {TM1SUBSETALL( [Fiscal Months] )} ) }, ASC)}';
SubsetCreatebyMDX( ViewNameTransfer, sMDX);

#Create Tenure
sMDX='{TM1SORT( { HIERARCHIZE( {TM1SUBSETALL( [Tenure ID] )} ) }, ASC)}';
SubsetCreatebyMDX( ViewNameTransfer, sMDX);

#Create Scale
SubSetCreate('Scale Measure', ViewNameTransfer);
SubsetElementInsert ( 'Scale Measure',  ViewNameTransfer, 'No Scale', 1);

#Create Measure
sMDX='{TM1SORT( { HIERARCHIZE( {TM1SUBSETALL( [Leases Measures] )} ) }, ASC)}';
SubsetCreatebyMDX( ViewNameTransfer, sMDX);


ViewCreate( CubeName, ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'Versions', ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'Currency', ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'Company', ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'SubAccounts', ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'GL_Accounts', ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'Fiscal Years', ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'Fiscal Months', ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'BusUnits', ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'Tenure ID', ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'Scale Measure', ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer, 'Leases Measures', ViewNameTransfer);

ViewColumnDimensionSet(CubeName, ViewNameTransfer, 'Fiscal Months',1);
ViewRowDimensionSet(CubeName, ViewNameTransfer,  'Versions', 1);
ViewRowDimensionSet (CubeName, ViewNameTransfer, 'Currency', 2);
ViewRowDimensionSet (CubeName, ViewNameTransfer, 'Company', 3);
ViewRowDimensionSet(CubeName, ViewNameTransfer, 'Fiscal Years', 4);
ViewRowDimensionSet (CubeName, ViewNameTransfer, 'BusUnits', 5);
ViewRowDimensionSet (CubeName, ViewNameTransfer, 'GL_Accounts', 6);
ViewRowDimensionSet (CubeName, ViewNameTransfer, 'SubAccounts',7);
ViewRowDimensionSet (CubeName, ViewNameTransfer, 'Tenure ID',8);
ViewRowDimensionSet (CubeName, ViewNameTransfer, 'Scale Measures',9);
ViewRowDimensionSet (CubeName, ViewNameTransfer, 'Leases Measures',10);

ViewExtractSkipCalcsSet(CubeName, ViewNameTransfer, 1);
ViewExtractSkipZeroesSet(CubeName, ViewNameTransfer, 1);
ViewExtractSkipRuleValuesSet(CubeName, ViewNameTransfer, 0);

# Set new views as the datasource:
DatasourceNameForServer = CubeName;
DatasourceCubeView = ViewNameTransfer;

vSQLQuery = '';
vRecord = 1;

573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,63

#****Begin: Generated Statements***
#****End: Generated Statements****

sVersion = ''''|vVersion|'''';
sCurrency = ''''|vCurrency|'''';
sCompany = ''''|vCompany|'''';
sFYear = ''''|vFYear|'''';
sBusUnit = ''''|vBusUnit|'''';
sGLAccount = ''''|vGLAccount|'''';
sSubAccount = ''''|vSubAccount|'''';
sScale = ''''|vScale|'''';
sSubLedger = '';
sVendor = '';
sMeasures = ''''|vMeasure|'''';
sTenureID = ''''|vTenureID|'''';
sFMonth = ''''|vFMonth|'''';
vLastUpdated=TODAY(1);

if (VALUE_IS_STRING=1);
#Handling apostrophe(delimeter)
zValue = '';
nCounter = Long ( sValue );
While ( nCounter > 0 );
sCharacter = SubSt ( sValue, nCounter, 1 );
If ( sCharacter @= '''' );
sCharacter = '''''';
EndIf;
zValue = sCharacter | zValue;
nCounter = nCounter - 1;
End;
	vValueFinal = ''''|zVALUE|'''';
else;
	vValueFinal = ''''|NumberToString(NVALUE)|'''';
endif;



IF( vSQLQuery @='');
    vSQLQuery = 'INSERT INTO '|vTable|' VALUES';
ENDIF;

vRecordToAdd ='('|sClientID|','|sVersion|','|sCurrency|','|sFYear|','|sFMonth|','|sCompany|','|sSubAccount|','|sGLAccount|','|sTenureID|','|sBusUnit|','|sScale|','|sMeasures|','|vValueFinal|',''' |vLastUpdated|''')';

if (pDebug=1);
	asciioutput(vDebugFileName,vRecordToAdd);
endif;
 
vSQLQuery = vSQLQuery | IF( vRecord > 1 , ',' ,'') | vRecordToAdd ;

IF( vRecord = vExportForEveryxRecords );
	ODBCOutput( vDataBase, vSQLQuery);
	if (pDebug=1);
		asciioutput(vDebugFileName,'Query Executed');
		asciioutput(vDebugFileName, vSQLQuery);
	endif;
	vRecord = 1;

	vSQLQuery ='';
ELSE;
	vRecord = vRecord + 1;
ENDIF; 

575,24

#****Begin: Generated Statements***
#****End: Generated Statements****

IF( vSQLQuery @<>'');
	ODBCOutput(vDataBase, vSQLQuery);
ENDIF;


ViewDestroy (CubeName, ViewNameTransfer);
SubsetDestroy ('Versions', ViewNameTransfer);
SubsetDestroy ('Currency', ViewNameTransfer);
SubsetDestroy ('Fiscal Years', ViewNameTransfer);
SubsetDestroy ('Fiscal Months', ViewNameTransfer);
SubsetDestroy ('Company', ViewNameTransfer);
SubsetDestroy ('SubAccounts', ViewNameTransfer);
SubsetDestroy ('GL_Accounts', ViewNameTransfer);
SubsetDestroy ('BusUnits', ViewNameTransfer);
SubsetDestroy ('Scale Measure', ViewNameTransfer);
SubsetDestroy ('Tenure ID', ViewNameTransfer);
SubsetDestroy ('Leases Measures', ViewNameTransfer);

ODBCClose(vDataBase);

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
920,0
921,""
922,""
923,0
924,""
925,""
926,""
927,""
