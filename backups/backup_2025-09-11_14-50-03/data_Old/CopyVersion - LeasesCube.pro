601,100
602,"CopyVersion - LeasesCube"
562,"VIEW"
586,"Leases Cube"
585,"Leases Cube"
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
570,VE-Leases Cube-zSource
571,
569,0
592,0
599,1000
560,5
pSourceVersion
pTargetVersion
pMonthStart
pMonthEnd
pMonths
561,5
2
2
2
2
2
590,5
pSourceVersion,"Actuals"
pTargetVersion,"Forecast"
pMonthStart,"1"
pMonthEnd,"12"
pMonths,"No"
637,5
pSourceVersion,"Source Version"
pTargetVersion,"Target Version"
pMonthStart,"Input start month"
pMonthEnd,"Input end month"
pMonths,"Yes/No"
577,10
Versions_PM
Currency
Attribute
Company
SubAccounts
GL_Accounts
BusUnits
TenureID
Measures
Value
578,10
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
579,10
1
2
3
4
5
6
7
8
9
10
580,10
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
581,10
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
582,10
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
572,280
#****Begin: Generated Statements***
#****End: Generated Statements****



###This code is for TA & DA to execute cycle panel jobs against contributor objects##
CubeLockOverride(1);
########################################################################

# Updated with multi level text required month select to be removed tmk

RC = 0;

CubeName = 'Leases Cube';
ViewNameSource = 'VE-' | CubeName | '-zSource' ;
ViewNameTarget =  'VE-' | CubeName | '-zLoad' ;

vTargetVersionYear = pTargetVersion;
if (pTargetVersion@='ForecastA1');
	vTargetVersionYear = 'Forecast';
endif;

vBaseYear = StringtoNumber(CellGetS('Global Control', 'Lease '|vTargetVersionYear|' Year', 'String')); 


CUBESETLOGCHANGES(CubeName, 0);

#  Destroy previous views and subsets for forecast transfer 

ViewDestroy (CubeName, ViewNameTarget);
SubsetDestroy ('Versions_PM', ViewNameTarget);
SubsetDestroy ('Currency_PM', ViewNameTarget);
SubsetDestroy ('Fiscal Month Year', ViewNameTarget);
SubsetDestroy ('Company', ViewNameTarget);
SubsetDestroy ('SubAccounts', ViewNameTarget);
SubsetDestroy ('GL_Accounts', ViewNameTarget);
SubsetDestroy ('BusUnits', ViewNameTarget);
SubsetDestroy ('Tenure ID', ViewNameTarget);
SubsetDestroy ('Leases Measures', ViewNameTarget);

# Create views and subsets to Zero out

SubsetCreate ('Versions_PM', ViewNameTarget);
SubsetElementInsert ( 'Versions_PM',  ViewNameTarget, pTargetVersion, 1);

# Create Currency
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Currency_PM] )}, 0)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

sDim = 'Fiscal Month Year';

# Create Fiscal Month Year
IF(pSourceVersion@='Actuals' & pMonths@='Yes');
	if (pTargetVersion @= 'Budget');
		vSubsetFiscalMonth = 'FiscalMonthsDetail';
	elseif(pTargetVersion @= 'Forecast' % pTargetVersion @= 'ForecastA1' );
		vSubsetFiscalMonth = 'FiscalMonthsDetailF';
	endif;
	SubsetCreate ('Fiscal Month Year', ViewNameTarget);
	sSub = vSubsetFiscalMonth;
	nMax = stringtonumber(pMonthEnd);
	nCtr = 1;
	WHILE(nCtr <= nMax);
		sEl = SubsetGetElementName(sDim,sSub,nCtr);
		SubsetElementInsert(sDim,ViewNameTarget,sEl,0);
		nCtr = nCtr + 1;
	END;
ENDIF;

IF(pSourceVersion@<>'Actuals' & pMonths@='Yes');
	SubsetCreate ('Fiscal Month Year', ViewNameTarget);
	SubsetElementInsert ( sDim,  ViewNameTarget, 'Attribute',0);
	sSub = 'level0';
	nMax = SubsetGetSize(sDim,sSub);
	nCtr = 2;
	WHILE(nCtr <= nMax);
		sEl = SubsetGetElementName(sDim,sSub,nCtr);
		SubsetElementInsert(sDim,ViewNameTarget,sEl,0);
		nCtr = nCtr + 1;
	END;
ENDIF;

IF(pMonths@='No');
	sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Month Year] )}, 0)}';
	SubsetCreatebyMDX( ViewNameTarget, sMDX);
ENDIF;

# Create Company
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Company] )}, 0)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

# Create SubAccounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [SubAccounts] )}, 0)}';
SubsetCreatebyMDX(ViewNameTarget, sMDX);

# Create GL Accounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [GL_Accounts] )}, 0)}';
SubsetCreatebyMDX(ViewNameTarget, sMDX);

# Create BusUnits
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [BusUnits] )}, 0)}';
SubsetCreatebyMDX(ViewNameTarget, sMDX);

# Create Tenure ID
IF(pMonths@='No');
	sMDX = '{FILTER( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [Tenure ID] )}, 0)}, [Tenure ID].[Source] = "")}';
ELSE;
	sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Tenure ID] )}, 0)}';
ENDIF;
SubsetCreatebyMDX(ViewNameTarget, sMDX);

# Create Leases Measures
IF(pMonths@='No');
	sMDX = '{ EXCEPT( {TM1SUBSETALL( [Leases Measures] )}, { [Leases Measures].[ExtensionOption], [Leases Measures].[BudgetEndDate], 
    		[Leases Measures].[Event Type], [Leases Measures].[Event Dates], [Leases Measures].[Assumption Category],[Leases Measures].[Assumption Rate],
            [Leases Measures].[Rate],[Leases Measures].[Lease Value],[Leases Measures].[BlueSkyValue],[Leases Measures].[Adjustment]
            }) }';
	SubsetCreatebyMDX( ViewNameTarget, sMDX);
ELSE;
	sMDX = '{ EXCEPT( {TM1SUBSETALL( [Leases Measures] )}, { [Leases Measures].[ExtensionOption], [Leases Measures].[BudgetEndDate] }) }';
	SubsetCreatebyMDX( ViewNameTarget, sMDX);
endif;

ViewCreate( CubeName, ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Versions_PM', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Currency_PM', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Fiscal Month Year', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Company', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'SubAccounts', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'GL_Accounts', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'BusUnits', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Tenure ID', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Leases Measures', ViewNameTarget);
ViewRowDimensionSet(CubeName, ViewNameTarget,  'Versions_PM', 1);
ViewRowDimensionSet (CubeName, ViewNameTarget, 'Currency_PM', 2);
ViewRowDimensionSet (CubeName, ViewNameTarget, 'Fiscal Month Year', 3);
ViewRowDimensionSet(CubeName, ViewNameTarget, 'Company',4);
ViewRowDimensionSet(CubeName, ViewNameTarget, 'SubAccounts',5);
ViewRowDimensionSet(CubeName, ViewNameTarget, 'GL_Accounts',6);
ViewRowDimensionSet(CubeName, ViewNameTarget, 'BusUnits',7);
ViewRowDimensionSet(CubeName, ViewNameTarget, 'Tenure ID',8);
ViewRowDimensionSet (CubeName, ViewNameTarget, 'Leases Measures',9);

# Zero out the Target values
VIEWZEROOUT(CubeName, ViewNameTarget);

#Delete view to create source version 

ViewDestroy (CubeName, ViewNameSource);
SubsetDestroy ('Versions_PM', ViewNameSource);
SubsetDestroy ('Currency_PM', ViewNameSource);
SubsetDestroy ('Fiscal Month Year', ViewNameSource);
SubsetDestroy ('Company', ViewNameSource);
SubsetDestroy ('SubAccounts', ViewNameSource);
SubsetDestroy ('GL_Accounts', ViewNameSource);
SubsetDestroy ('BusUnits', ViewNameSource);
SubsetDestroy ('Tenure ID', ViewNameSource);
SubsetDestroy ('Leases Measures', ViewNameSource);

SubsetCreate ('Versions_PM', ViewNameSource);
SubsetElementInsert ( 'Versions_PM',  ViewNameSource, pSourceVersion, 1);

# Create Currency
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Currency_PM] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

# Create Fiscal Month Year
sDim = 'Fiscal Month Year';

IF(pSourceVersion@='Actuals' & pMonths@='Yes');
	if (pTargetVersion @= 'Budget');
		vSubsetFiscalMonth = 'FiscalMonthsDetail';
	elseif(pTargetVersion @= 'Forecast' % pTargetVersion @= 'ForecastA1');
		vSubsetFiscalMonth = 'FiscalMonthsDetailF';
	endif;
	SubsetCreate ('Fiscal Month Year', ViewNameSource);
	sSub = vSubsetFiscalMonth;
	nMax = stringtonumber(pMonthEnd);
	nCtr = 1;
	WHILE(nCtr <= nMax);
		sEl = SubsetGetElementName(sDim,sSub,nCtr);
		SubsetElementInsert(sDim,ViewNameSource,sEl,0);
		nCtr = nCtr + 1;
	END;
ENDIF;

IF(pSourceVersion@<>'Actuals' & pMonths@='Yes');
	SubsetCreate ('Fiscal Month Year', ViewNameSource);
	SubsetElementInsert ( sDim,  ViewNameSource, 'Attribute', 1);
	sSub = 'level0';
	nMax = SubsetGetSize(sDim,sSub);
	nCtr = 2;
	WHILE(nCtr <= nMax);
		sEl = SubsetGetElementName(sDim,sSub,nCtr);
		SubsetElementInsert(sDim,ViewNameSOurce,sEl,0);
		nCtr = nCtr + 1;
	END;
ENDIF;

IF(pMonths@='No');
	sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal MOnth Year] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);
ENDIF;

# Create Company
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Company] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

# Create SubAccounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [SubAccounts] )}, 0)}';
SubsetCreatebyMDX(ViewNameSource, sMDX);

# Create GL Accounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [GL_Accounts] )}, 0)}';
SubsetCreatebyMDX(ViewNameSource, sMDX);

# Create BusUnits
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [BusUnits] )}, 0)}';
SubsetCreatebyMDX(ViewNameSource, sMDX);

# Create Tenure ID
IF(pMonths@='No');
	sMDX = '{FILTER( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [Tenure ID] )}, 0)}, [Tenure ID].[Source] = "")}';
ELSE;
	sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Tenure ID] )}, 0)}';
ENDIF;
SubsetCreatebyMDX(ViewNameSource, sMDX);

# Create Leases Measures
IF(pMonths@='No');
	sMDX = '{ EXCEPT( {TM1SUBSETALL( [Leases Measures] )}, { [Leases Measures].[ExtensionOption], [Leases Measures].[BudgetEndDate], 
    		[Leases Measures].[Event Type], [Leases Measures].[Event Dates], [Leases Measures].[Assumption Category],[Leases Measures].[Assumption Rate],
            [Leases Measures].[Rate],[Leases Measures].[Lease Value],[Leases Measures].[BlueSkyValue],[Leases Measures].[Adjustment]
            }) }';
	SubsetCreatebyMDX( ViewNameSource, sMDX);
ELSE;
	sMDX = '{ EXCEPT( {TM1SUBSETALL( [Leases Measures] )}, { [Leases Measures].[ExtensionOption], [Leases Measures].[BudgetEndDate]}) }';
	SubsetCreatebyMDX( ViewNameSource, sMDX);
endif;


# Create the Source view
ViewCreate( CubeName, ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Versions_PM', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Currency_PM', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Fiscal Month Year', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Company', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'SubAccounts', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'GL_Accounts', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'BusUnits', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Tenure ID', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Leases Measures', ViewNameSource);
ViewRowDimensionSet(CubeName, ViewNameSource,  'Versions_PM', 1);
ViewRowDimensionSet (CubeName, ViewNameSource, 'Currency_PM', 2);
ViewRowDimensionSet (CubeName, ViewNameSource, 'Fiscal Month Year', 3);
ViewRowDimensionSet(CubeName, ViewNameSource, 'Company',4);
ViewRowDimensionSet(CubeName, ViewNameSource, 'SubAccounts',5);
ViewRowDimensionSet(CubeName, ViewNameSource, 'GL_Accounts',6);
ViewRowDimensionSet(CubeName, ViewNameSource, 'BusUnits',7);
ViewRowDimensionSet(CubeName, ViewNameSource, 'Tenure ID',8);
ViewRowDimensionSet (CubeName, ViewNameSource, 'Leases Measures',9);

ViewExtractSkipCalcsSet(CubeName, ViewNameSource, 0);
ViewExtractSkipZeroesSet(CubeName, ViewNameSource, 1);

# Set new views as the datasource:
    DatasourceNameForServer = CubeName;
    DatasourceCubeView = ViewNameSource;



if (pTargetVersion@='Budget');
	if ( 1  <  CellGetN('Global Control','Leases First Month','Value'));
		vFirstPeriod =  'M01 '| (STR(NUMBR(CellGetS('Global Control','Lease Budget Year','String'))-1,4,0));
	else;
		vFirstPeriod =  'M01 '| CellGetS('Global Control','Lease Budget Year','String');
	endif;
elseif(pTargetVersion@='Forecast');
	vFirstPeriod = ATTRS('Fiscal Month Year',CellGetS('Global Control','Lease Actuals Month Year','String'),'NextMonth');
endif;
573,2
#****Begin: Generated Statements***
#****End: Generated Statements****
574,57
#****Begin: Generated Statements***
#****End: Generated Statements****


# Copy from source Version to Target Version
vMeasureType = DType('Leases Measures', Measures);
IF (vMeasureType @='S' & CellIsUpdateable(CubeName, pTargetVersion, Currency, Attribute, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, Measures)=1);
	CellPutS (Value, CubeName, pTargetVersion,Currency, Attribute, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, Measures);
ELSEIF (vMeasureType@='N' & CellIsUpdateable(CubeName, pTargetVersion,Currency, Attribute, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, Measures)=1);
	ValueN = StringToNumber(Value);
	#asciioutput('..\test.txt','entra',Measures,Attribute,pMonths,NumberToString(ValueN),BusUnits);
	if (pSourceVersion@='Actuals' & (pTargetVersion@='Forecast' % pTargetVersion@='Budget') & Measures@='Cost Amount' & Attribute@<>'Attribute' & pMonths@='No');
		vPrevMonth = ATTRS('Fiscal Month Year',Attribute,'PrevMonth');
		vFlag = CellGetS(CubeName, pSourceVersion,Currency, vPrevMonth , Company, SubAccounts, GL_Accounts, BusUnits, TenureID, 'Flag');
		if (pTargetVersion@='Forecast' & (Attribute@=vFirstPeriod % (vFlag@='X' & vPrevMonth@=vFirstPeriod)));
			CellPutN (ValueN, CubeName, pTargetVersion,Currency, Attribute, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, Measures);
			sDimName = 'Fiscal Month Year';
			sSubsetName = 'FiscalMonthsDetailF';
			nSubsetCount = SubsetMDXSet( sDimName, sSubsetName, '' );
			nSubsetIndex = 1;
			WHILE( nSubsetIndex <= nSubsetCount );
				sSubsetElement = SubsetGetElementName( sDimName, sSubsetName, nSubsetIndex );
				#if (dimix('Fiscal Month Year',sSubsetElement) > dimix('Fiscal Month Year',vFirstPeriod));
				CellPutN (ValueN, CubeName, pTargetVersion,Currency, sSubsetElement, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, Measures);
				#endif;
				nSubsetIndex = nSubsetIndex + 1;
			END;
			
		endif;	

		if (pTargetVersion@='Budget' & (Attribute@=vFirstPeriod % (vFlag@='X' & vPrevMonth@=vFirstPeriod)));
			CellPutN (ValueN, CubeName, pTargetVersion,Currency, Attribute, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, Measures);
			sDimName = 'Fiscal Month Year';
			sSubsetName = 'FiscalMonthsDetail';
			nSubsetCount = SubsetMDXSet( sDimName, sSubsetName, '' );
			nSubsetIndex = 1;
			WHILE( nSubsetIndex <= nSubsetCount );
				sSubsetElement = SubsetGetElementName( sDimName, sSubsetName, nSubsetIndex );
				#if (dimix('Fiscal Month Year',sSubsetElement) > dimix('Fiscal Month Year',vFirstPeriod));
					CellPutN (ValueN, CubeName, pTargetVersion,Currency, sSubsetElement, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, Measures);
				#endif;
				nSubsetIndex = nSubsetIndex + 1;
			END;
		endif;	

	else;
		CellPutN (ValueN, CubeName, pTargetVersion,Currency, Attribute, Company, SubAccounts, GL_Accounts, BusUnits, TenureID, Measures);		
	endif;
ENDIF;

# Copy Version Log
IF (RC = 0);
	asciioutput ( '..\datasources\exports\CopyVersion.csv', 'TargetVersion','Company','SubAccounts','GLAccounts','BusUnits','TenureID', 'LeasesMeasures','Value');
	RC = RC+ 1;
ENDIF;
asciioutput ( '..\datasources\exports\CopyVersion.csv', pTargetVersion, Company,SubAccounts,GL_Accounts,BusUnits,TenureID,Measures, Value);

575,28
#****Begin: Generated Statements***
#****End: Generated Statements****

CUBESETLOGCHANGES(CubeName, 1);

if (1=0);
ViewDestroy (CubeName, ViewNameSource);
SubsetDestroy ('Versions_PM', ViewNameSource);
SubsetDestroy ('Currency_PM', ViewNameSource);
SubsetDestroy ('Fiscal Month Year', ViewNameSource);
SubsetDestroy ('Company', ViewNameSource);
SubsetDestroy ('SubAccounts', ViewNameSource);
SubsetDestroy ('GL_Accounts', ViewNameSource);
SubsetDestroy ('BusUnits', ViewNameSource);
SubsetDestroy ('Tenure ID', ViewNameSource);
SubsetDestroy ('Leases Measures', ViewNameSource);

ViewDestroy (CubeName, ViewNameTarget);
SubsetDestroy ('Versions_PM', ViewNameTarget);
SubsetDestroy ('Currency_PM', ViewNameTarget);
SubsetDestroy ('Fiscal Month Year', ViewNameTarget);
SubsetDestroy ('Company', ViewNameTarget);
SubsetDestroy ('SubAccounts', ViewNameTarget);
SubsetDestroy ('GL_Accounts', ViewNameTarget);
SubsetDestroy ('BusUnits', ViewNameTarget);
SubsetDestroy ('Tenure ID', ViewNameTarget);
SubsetDestroy ('Leases Measures', ViewNameTarget);
endif;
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
