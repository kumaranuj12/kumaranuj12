601,100
602,"update_data_allocate_detail"
562,"VIEW"
586,"Opex Detail Cube"
585,"Opex Detail Cube"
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
570,All
571,
569,0
592,0
599,1000
560,3
pVersion
pYear
pNode
561,3
2
2
2
590,3
pVersion,"FOrecast"
pYear,"2020"
pNode,"Administrative Approval Hierarchy"
637,3
pVersion,"Pick a Version"
pYear,"Pick a Year"
pNode,"Pick a Node"
577,15
vVersions
vCompany
vCurrency
vFiscalYears
vSubAccounts
vGLAccounts
vSubledger
vVendor
vDetailMeasures
vCompBusUnits
vFiscalMonths
vValue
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
1
1
2
1
579,15
1
5
2
3
6
7
8
10
11
9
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
VarType=33ColType=827
603,0
572,275

#****Begin: Generated Statements***
#****End: Generated Statements****


CUBESETLOGCHANGES('Opex Detail Cube', 0);

CubeLockOverride(1);
if (ServerActiveSandBoxGet()@<>'');
	ServerSandboxMerge(ServerActiveSandBoxGet(),'');
endif;

CubeName = 'Opex Detail Cube';
ViewNameSource = 'VE-' | GetProcessName() | 'zSource' ;
ViewNameTarget =  'VE-' | GetProcessName() | 'zVZO' ;
vCur = 'Local';
cDimName = 'BusUnits';
cAllocationDimName = 'Allocation_BusUnits';
RC=0;
cLevelSelectPlan=CellGetS('Global Control','Select Level of Planning','String');


# create Source view to copy from
# Delete view prior to creating the source
#ViewDestroy (CubeName, ViewNameSource);
SubsetDestroy ('Versions_PM', ViewNameSource);
SubsetDestroy ('Company', ViewNameSource);
SubsetDestroy ('Currency_PM', ViewNameSource);
SubsetDestroy ('Fiscal Months', ViewNameSource);
SubsetDestroy ('Fiscal Years', ViewNameSource);
SubsetDestroy ('SubAccounts', ViewNameSource);
SubsetDestroy ('GL_Accounts', ViewNameSource);
SubsetDestroy ('BusUnits', ViewNameSource);
SubsetDestroy ('Subledger', ViewNameSource);
SubsetDestroy ('Vendor', ViewNameSource);
SubsetDestroy ('Detail Measures', ViewNameSource);

# create Versions_PM
SubsetCreate ('Versions_PM', ViewNameSource);
SubsetElementInsert ( 'Versions_PM',  ViewNameSource, pVersion, 1);

#Create Company
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Company] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create currency
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Currency_PM] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create Fiscal Months
if (pVersion@='Budget');
	sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Months] )}, 0)}';
	SubsetCreatebyMDX( ViewNameSource, sMDX);
else;
	vMonthStart = CellGetN('Global Control', 'Actuals Month', 'Value')+1;
	vMonthEnd = 12 ;
	
	#Create Months
	enum = vMonthStart ;
	vMonthNum ='' ;
	sMDX = '{ ' ;
	WHILE ( enum <=  vMonthEnd ) ;
	   IF ( enum <10 ) ;
	        vMonthNum = 'M0' | NUMBERTOSTRING ( enum ) ;
	     ELSE ;
	        vMonthNum = 'M' | NUMBERTOSTRING ( enum ) ;
	     ENDIF;
	    sMDX = sMDX | '[Fiscal Months].[' | vMonthNum  | '] ' ;
	    enum = enum + 1 ;
	    IF ( enum <= vMonthEnd ) ;
	        sMDX = sMDX | ' , ' ; 
	    ENDIF ;  
	END;
	sMDX = sMDX | ' } ' ;
	SubsetCreatebyMDX( ViewNameSource, sMDX);
endif;


# create year
sMDX = '{ [Fiscal Years].[' | pYear | '] }' ;
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create SubAccounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [SubAccounts] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create GL_Accounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [GL_Accounts] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create BusUnits
sMDX='{TM1FILTERBYLEVEL({TM1DRILLDOWNMEMBER( {[BusUnits].['|pNode|']}, ALL, RECURSIVE ) }] , 0)} ';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create Subledger
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Subledger] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create Vendor
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Vendor] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create Detail Measures
sMDX = ' {FILTER( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [Detail Measures] )}, 0)}, [Detail Measures].[MeasureType] = "Value")}';
SubsetCreatebyMDX( ViewNameSource, sMDX);


# Create the Source view
ViewCreate( CubeName, ViewNameSource, 1);
ViewSubsetAssign (CubeName, ViewNameSource, 'Versions_PM', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Company', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Currency_PM', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Fiscal Months', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Fiscal Years', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'BusUnits', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'SubAccounts', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'GL_Accounts', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Subledger', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Vendor', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Detail Measures', ViewNameSource);

ViewRowDimensionSet (CubeName, ViewNameSource, 'BusUnits', 1);
ViewColumnDimensionSet(CubeName, ViewNameSource, 'Fiscal Months',1);

ViewTitleDimensionSet(CubeName, ViewNameSource,  'Versions_PM' );
ViewTitleDimensionSet (CubeName, ViewNameSource, 'Company');
ViewTitleDimensionSet (CubeName, ViewNameSource, 'Currency_PM');
ViewTitleDimensionSet(CubeName, ViewNameSource, 'Fiscal Years');
ViewTitleDimensionSet (CubeName, ViewNameSource, 'SubAccounts');
ViewTitleDimensionSet (CubeName, ViewNameSource, 'GL_Accounts');
ViewTitleDimensionSet (CubeName, ViewNameSource, 'Subledger');
ViewTitleDimensionSet (CubeName, ViewNameSource, 'Vendor');


ViewTitleDimensionSet (CubeName, ViewNameSource, 'Detail Measures');


ViewExtractSkipCalcsSet(CubeName, ViewNameSource, 1);
ViewExtractSkipZeroesSet(CubeName, ViewNameSource, 1);

# Set new views as the datasource:
DatasourceNameForServer = CubeName;
DatasourceCubeView = ViewNameSource;




# delete view prior to creation
#ViewDestroy (CubeName, ViewNameTarget);
SubsetDestroy ('Versions_PM', ViewNameTarget);
SubsetDestroy ('Company', ViewNameTarget);
SubsetDestroy ('Currency_PM', ViewNameTarget);
SubsetDestroy ('Fiscal Months', ViewNameTarget);
SubsetDestroy ('Fiscal Years', ViewNameTarget);
SubsetDestroy ('SubAccounts', ViewNameTarget);
SubsetDestroy ('GL_Accounts', ViewNameTarget);
SubsetDestroy ('BusUnits', ViewNameTarget);
SubsetDestroy ('Subledger', ViewNameTarget);
SubsetDestroy ('Vendor', ViewNameTarget);
SubsetDestroy ('Detail Measures', ViewNameTarget);

# Create views and subsets to Zero out

SubsetCreate ('Versions_PM', ViewNameTarget);
SubsetElementInsert ( 'Versions_PM',  ViewNameTarget, pVersion, 1);

#Create Company
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Company] )}, 0)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create currency
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Currency_PM] )}, 0)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create Fiscal Months
if (pVersion@='Budget');
	sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Months] )}, 0)}';
	SubsetCreatebyMDX( ViewNameTarget, sMDX);
else;
	vMonthStart = CellGetN('Global Control', 'Actuals Month', 'Value')+1;
	vMonthEnd = 12 ;
	
	#Create Months
	enum = vMonthStart ;
	vMonthNum ='' ;
	sMDX = '{ ' ;
	WHILE ( enum <=  vMonthEnd ) ;
	   IF ( enum <10 ) ;
	        vMonthNum = 'M0' | NUMBERTOSTRING ( enum ) ;
	     ELSE ;
	        vMonthNum = 'M' | NUMBERTOSTRING ( enum ) ;
	     ENDIF;
	    sMDX = sMDX | '[Fiscal Months].[' | vMonthNum  | '] ' ;
	    enum = enum + 1 ;
	    IF ( enum <= vMonthEnd ) ;
	        sMDX = sMDX | ' , ' ; 
	    ENDIF ;  
	END;
	sMDX = sMDX | ' } ' ;
	SubsetCreatebyMDX( ViewNameTarget, sMDX);
endif;

# create year
sMDX = '{ [Fiscal Years].[' | pYear | '] }' ;
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create SubAccounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [SubAccounts] )}, 0)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create GL_Accounts

sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [GL_Accounts] )}, 0)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create BusUnits
sMDXEle = '';
sDim='BusUnits';
sSub= ViewNameSource;
nMax=SubsetGetSize(sDim, sSub);
nCtr=1;
WHILE(nCtr<=nMax);
	sEl=SubsetGetElementName(sDim, sSub, nCtr);
	vAllocElement = ATTRS(cDimName, sEl, 'Allocation Component');
	if (nCtr = nMax);
		sMDXEle = sMDXEle | ' [BusUnits].['|vAllocElement|']';		
	else;
		sMDXEle = sMDXEle | ' [BusUnits].['|vAllocElement|'],';	
	endif;
	nCtr=nCtr+1;	
END;

sMDX='{TM1FILTERBYLEVEL({TM1DRILLDOWNMEMBER( { '|sMDXEle|'}, ALL, RECURSIVE ) }] , 0)} ';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create Subledger
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Subledger] )}, 0)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create Vendor
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Vendor] )}, 0)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create Detail Measures
sMDX = ' {FILTER( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [Detail Measures] )}, 0)}, [Detail Measures].[MeasureType] = "Value")}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);


ViewCreate( CubeName, ViewNameTarget, 1);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Versions_PM', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Company', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Currency_PM', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Fiscal Months', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Fiscal Years', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'BusUnits', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'SubAccounts', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'GL_Accounts', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Subledger', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Vendor', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Detail Measures', ViewNameTarget);
ViewRowDimensionSet (CubeName, ViewNameTarget, 'BusUnits', 1);
ViewColumnDimensionSet(CubeName, ViewNameTarget, 'Fiscal Months',1);

ViewTitleDimensionSet(CubeName, ViewNameTarget,  'Versions_PM');
ViewTitleDimensionSet (CubeName, ViewNameTarget, 'Company');
ViewTitleDimensionSet (CubeName, ViewNameTarget, 'Currency_PM');
ViewTitleDimensionSet(CubeName, ViewNameTarget, 'Fiscal Years');
ViewTitleDimensionSet (CubeName, ViewNameTarget, 'SubAccounts');
ViewTitleDimensionSet (CubeName, ViewNameTarget, 'GL_Accounts');
ViewTitleDimensionSet (CubeName, ViewNameTarget, 'Vendor');
ViewTitleDimensionSet (CubeName, ViewNameTarget, 'Subledger');
ViewTitleDimensionSet (CubeName, ViewNameTarget, 'Detail Measures');
# Zero out the Target values
VIEWZEROOUT(CubeName, ViewNameTarget);

573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,19

#****Begin: Generated Statements***
#****End: Generated Statements****

#Get number of elements
sSub = vCompBusUnits;
vCant = SubsetGetSize(cAllocationDimName,sSub);
sDim='BusUnits';
vValue_Allocate=vValue\vCant;

nCtr = 1;
WHILE(nCtr <= vCant);
	sBusUnits = SubsetGetElementName(cAllocationDimName,sSub,nCtr);
	CellPutN(vValue_Allocate, 'Opex Detail Cube', pVersion ,vCurrency, vFiscalYears, vFiscalMonths, vCompany, vSubAccounts, vGLAccounts, vSubledger, sBusUnits, vVendor, vDetailMeasures);
	nCtr = nCtr + 1;
END;
#


575,35

#****Begin: Generated Statements***
#****End: Generated Statements****

#

CUBESETLOGCHANGES(CubeName, 1);


ViewDestroy (CubeName, ViewNameSource);
SubsetDestroy ('Versions_PM', ViewNameSource);
SubsetDestroy ('Company', ViewNameSource);
SubsetDestroy ('Currency_PM', ViewNameSource);
SubsetDestroy ('Fiscal Months', ViewNameSource);
SubsetDestroy ('Fiscal Years', ViewNameSource);
SubsetDestroy ('SubAccounts', ViewNameSource);
SubsetDestroy ('GL_Accounts', ViewNameSource);
SubsetDestroy ('BusUnits', ViewNameSource);
SubsetDestroy ('Subledger', ViewNameSource);
SubsetDestroy ('Vendor', ViewNameSource);
SubsetDestroy ('Detail Measures', ViewNameSource);

ViewDestroy (CubeName, ViewNameTarget);
SubsetDestroy ('Versions_PM', ViewNameTarget);
SubsetDestroy ('Company', ViewNameTarget);
SubsetDestroy ('Currency_PM', ViewNameTarget);
SubsetDestroy ('Fiscal Months', ViewNameTarget);
SubsetDestroy ('Fiscal Years', ViewNameTarget);
SubsetDestroy ('SubAccounts', ViewNameTarget);
SubsetDestroy ('GL_Accounts', ViewNameTarget);
SubsetDestroy ('BusUnits', ViewNameTarget);
SubsetDestroy ('Subledger', ViewNameTarget);
SubsetDestroy ('Vendor', ViewNameTarget);
SubsetDestroy ('Detail Measures', ViewNameTarget);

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
