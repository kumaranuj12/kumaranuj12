601,100
602,"CopyVersion - CopyDetailAnalysis - Text"
562,"VIEW"
586,"Opex Detail Analysis Cube"
585,"Opex Detail Analysis Cube"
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
570,Opex Detail Analysis Cube
571,
569,0
592,0
599,1000
560,4
pSourceVersion
pTargetVersion
pSourceYear
pTargetYear
561,4
2
2
2
2
590,4
pSourceVersion,"Forecast 2019 9+3"
pTargetVersion,"Forecast"
pSourceYear,"2019"
pTargetYear,"2020"
637,4
pSourceVersion,"Version to copy"
pTargetVersion,"Version to paste"
pSourceYear,"Year to copy"
pTargetYear,"Year to Paste"
577,16
vFY
vCo
vCur
vBU
vGLA
vSub
vVer
vVendor
vSM
vDM
vSBL
vFM
vValue
NVALUE
SVALUE
VALUE_IS_STRING
578,16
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
2
1
2
1
579,16
3
5
2
9
7
6
1
10
11
12
8
4
13
0
0
0
580,16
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
0
581,16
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
0
582,13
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
VarType=32ColType=827
603,0
572,224

#****Begin: Generated Statements***
#****End: Generated Statements****

####### Set variables #####

SourceCubeName = 'Opex Detail Analysis Cube';
ViewNameSource =  'VE-' | SourceCubeName | '-zSource' ;
CubeName = 'Opex Detail Cube';
ViewNameZero =  'VE-' | CubeName | '-zZero' ;
vSM = 'No Scale';
vRC = 0;
vFileName = 'CopyVersionValues.csv';
vOutput = '..\DataSources\Exports\' | vFileName;
DimMeasures='Detail Measures';

CUBESETLOGCHANGES(SourceCubeName, 0);
CUBESETLOGCHANGES(CubeName, 0);

##### ZeroOut View ######

ViewDestroy (CubeName, ViewNameZero);
SubsetDestroy ('Versions_PM', ViewNameZero);
SubsetDestroy ('Company', ViewNameZero);
SubsetDestroy ('Currency_PM', ViewNameZero);
SubsetDestroy ('Fiscal Months', ViewNameZero);
SubsetDestroy ('Fiscal Years', ViewNameZero);
SubsetDestroy ('SubAccounts', ViewNameZero);
SubsetDestroy ('GL_Accounts', ViewNameZero);
SubsetDestroy ('BusUnits', ViewNameZero);
SubsetDestroy ('Subledger', ViewNameZero);
SubsetDestroy ('Vendor', ViewNameZero);
SubsetDestroy ('Detail Measures', ViewNameZero);

# create Version
SubsetCreate ('Versions_PM', ViewNameZero);
SubsetElementInsert ( 'Versions_PM',  ViewNameZero, pTargetVersion, 1);

#Create Company
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Company] )}, 0)}';
SubsetCreatebyMDX( ViewNameZero, sMDX);

#Create currency
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Currency_PM] )}, 0)}';
SubsetCreatebyMDX( ViewNameZero, sMDX);

# create Year
SubsetCreate ('Fiscal Years', ViewNameZero);
SubsetElementInsert ( 'Fiscal Years',  ViewNameZero, pTargetYear, 1);

#Create Fiscal Months
sDim = 'Fiscal Months';
sSub= ViewNameZero;
SubsetCreate(sDim, sSub);
nMax = DIMSIZ(sDim);
nCtr = 1;
WHILE(nCtr <= nMax);
	sEl = DIMNM(sDim, nCtr);
	sLvl = ELLEV(sDim, sEl);
	IF(sLvl=0 % sEl@='Total Months');
		SubsetElementInsert( sDim, sSub, sEl, 0 );
	ENDIF;
	nCtr = nCtr + 1;
END;

#Create SubAccounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [SubAccounts] )}, 0)}';
SubsetCreatebyMDX( ViewNameZero, sMDX);

#Create GL_Accounts
sMDX = '{TM1SUBSETALL( [GL_Accounts] )}';
SubsetCreatebyMDX( ViewNameZero, sMDX);

#Create BusUnits
sMDX = '{TM1SUBSETALL( [BusUnits] )}';
SubsetCreatebyMDX( ViewNameZero, sMDX);

#Create Subledger
sMDX = ' {TM1SUBSETALL( [Subledger] )}';
SubsetCreatebyMDX( ViewNameZero, sMDX);

#Create Vendor
sMDX = ' {TM1SUBSETALL( [Vendor] )}';
SubsetCreatebyMDX( ViewNameZero, sMDX);

#Create Detail Measures
sMDX = ' {TM1FILTERBYLEVEL( {TM1SUBSETALL( [Detail Measures] )}, 0)}';
SubsetCreatebyMDX( ViewNameZero, sMDX);

ViewCreate( CubeName, ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'Versions_PM', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'Company', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'Currency_PM', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'Fiscal Years', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'Fiscal Months', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'SubAccounts', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'GL_Accounts', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'BusUnits', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'Subledger', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'Vendor', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'Detail Measures', ViewNameZero);


##### Source view ######

#  Destroy previous views and subsets for forecast transfer
ViewDestroy (SourceCubeName, ViewNameSource);
SubsetDestroy ('Versions', ViewNameSource);
SubsetDestroy ('Company', ViewNameSource);
SubsetDestroy ('Currency', ViewNameSource);
SubsetDestroy ('Fiscal Months', ViewNameSource);
SubsetDestroy ('Fiscal Years', ViewNameSource);
SubsetDestroy ('SubAccounts', ViewNameSource);
SubsetDestroy ('GL_Accounts', ViewNameSource);
SubsetDestroy ('Subledger', ViewNameSource);
SubsetDestroy ('Vendor', ViewNameSource);
SubsetDestroy ('BusUnits', ViewNameSource);
SubsetDestroy ('Scale Measure', ViewNameSource);
SubsetDestroy ('Detail Measures', ViewNameSource);

#Create Version
SubsetCreate ('Versions', ViewNameSource);
SubsetElementInsert ( 'Versions',  ViewNameSource, pSourceVersion, 1);

#Create Company
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Company] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create currency
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Currency] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create Fiscal Months
sDim = 'Fiscal Months';
sSub= ViewNameSource;
SubsetCreate( sDim, sSub );
nMax = DIMSIZ(sDim);
nCtr = 1;
WHILE(nCtr <= nMax);
	sEl = DIMNM(sDim, nCtr);
	sLvl = ELLEV(sDim, sEl);
	IF(sLvl=0 % sEl@='Total Months');
		SubsetElementInsert( sDim, sSub, sEl, 0 );
	ENDIF;
	nCtr = nCtr + 1;
END;

# create year
SubsetCreate ('Fiscal Years', ViewNameSource);
SubsetElementInsert ( 'Fiscal Years',  ViewNameSource, pSourceYear, 1);

# create SubAccounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [SubAccounts] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create GL_Accounts
sMDX = '{TM1SUBSETALL( [GL_Accounts] )}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create Subledger
sMDX = '{TM1SUBSETALL( [Subledger] )}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create Vendor
sMDX = '{TM1SUBSETALL( [Vendor] )}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create BusUnits
sMDX = '{TM1SUBSETALL( [BusUnits] )}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create Scale Measure
sMDX = '{ [Scale Measure].[No Scale]}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create Plan Measures
sDim = 'Detail Measures';
sSub= ViewNameSource;
SubsetCreate(sDim, sSub);
#SubsetElementInsert( sDim, sSub, 'Value', 0 );
SubsetElementInsert( sDim, sSub, 'Assumptions', 0 );
SubsetElementInsert( sDim, sSub, 'Variance Explanations Bud to Act', 0 );
SubsetElementInsert( sDim, sSub, 'Variance Explanations Bud to Bud', 0 );
SubsetElementInsert( sDim, sSub, 'Variance Explanations Bud to FCST', 0 );
SubsetElementInsert( sDim, sSub, 'Variance Explanations FCST to Act', 0 );
SubsetElementInsert( sDim, sSub, 'Variance Explanations FCST to Bud', 0 );
SubsetElementInsert( sDim, sSub, 'Variance Explanations FCST to FCST', 0 );

ViewCreate( SourceCubeName, ViewNameSource);
ViewSubsetAssign (SourceCubeName, ViewNameSource, 'Versions', ViewNameSource);
ViewSubsetAssign (SourceCubeName, ViewNameSource, 'Company', ViewNameSource);
ViewSubsetAssign (SourceCubeName, ViewNameSource, 'Currency', ViewNameSource);
ViewSubsetAssign (SourceCubeName, ViewNameSource, 'SubAccounts', ViewNameSource);
ViewSubsetAssign (SourceCubeName, ViewNameSource, 'GL_Accounts', ViewNameSource);
ViewSubsetAssign (SourceCubeName, ViewNameSource, 'Subledger', ViewNameSource);
ViewSubsetAssign (SourceCubeName, ViewNameSource, 'Vendor', ViewNameSource);
ViewSubsetAssign (SourceCubeName, ViewNameSource, 'Fiscal Years', ViewNameSource);
ViewSubsetAssign (SourceCubeName, ViewNameSource, 'Fiscal Months', ViewNameSource);
ViewSubsetAssign (SourceCubeName, ViewNameSource, 'BusUnits', ViewNameSource);
ViewSubsetAssign (SourceCubeName, ViewNameSource, 'Scale Measure', ViewNameSource);
ViewSubsetAssign (SourceCubeName, ViewNameSource, 'Detail Measures', ViewNameSource);
ViewRowDimensionSet(SourceCubeName, ViewNameSource, 'Fiscal Years', 1);
ViewRowDimensionSet (SourceCubeName, ViewNameSource, 'Company', 2);
ViewTitleDimensionSet (SourceCubeName, ViewNameSource, 'Currency_PM');
ViewTitleDimensionSet (SourceCubeName, ViewNameSource, 'BusUnits');
ViewTitleDimensionSet (SourceCubeName, ViewNameSource, 'GL_Accounts');
ViewTitleDimensionSet (SourceCubeName, ViewNameSource, 'SubAccounts');
ViewTitleDimensionSet(SourceCubeName, ViewNameSource,  'Versions');
ViewTitleDimensionSet (SourceCubeName, ViewNameSource, 'Vendor');
ViewTitleDimensionSet(SourceCubeName, ViewNameSource, 'Scale Measure');
ViewTitleDimensionSet (SourceCubeName, ViewNameSource, 'Detail Measures');
ViewTitleDimensionSet (SourceCubeName, ViewNameSource, 'Subledger');
ViewTitleDimensionSet(SourceCubeName, ViewNameSource, 'Fiscal Months');

ViewExtractSkipCalcsSet(SourceCubeName, ViewNameSource, 0);
ViewExtractSkipZeroesSet(SourceCubeName, ViewNameSource, 1);
ViewExtractSkipRuleValuesSet(SourceCubeName, ViewNameSource,1);


# Set new views as the datasource:
DatasourceNameForServer = SourceCubeName;
DatasourceCubeView = ViewNameSource;


573,7

#****Begin: Generated Statements***
#****End: Generated Statements****




574,26

#****Begin: Generated Statements***
#****End: Generated Statements****



vCur_Co=AttrS('Company',vCo,'Currency');
IF(vCur@=vCur_Co);
	IF(DTYPE(DimMeasures, vDM)@='N'); 
		IF(CellIsUpdateable(CubeName, pTargetVersion, 'Local', pTargetYear, vFM, vCo, vSub, vGLA,  vSBL, vBU, vVendor, vDM) =1);
			CELLPUTN(StringtoNumber(vValue), CubeName, pTargetVersion, 'Local', pTargetYear, vFM, vCo, vSub, vGLA,  vSBL, vBU, vVendor, vDM);
		ENDIF;
	ELSEIF(DTYPE(DimMeasures, vDM)@='S'); 
		CELLPUTS(vValue, CubeName,pTargetVersion, 'Local', pTargetYear, vFM, vCo, vSub, vGLA,  vSBL, vBU, vVendor, vDM);
	ENDIF;

	IF (vRC=0);
		ASCIIOUTPUT(vOutput,'Version','Currency','Fiscal Year','Fiscal Month','Company', 'Sub Account','GL Account','Subledger', 'Bus Unit', 'Vendor', 'Measure', 'Value' );
	ELSE;
		IF( (DTYPE(DimMeasures, vDM)@='N' & CellIsUpdateable(CubeName, pTargetVersion, 'Local', pTargetYear, vFM, vCo, vSub, vGLA,  vSBL, vBU, vVendor, vDM)=1 )
		% DTYPE(DimMeasures, vDM)@='S'); 
			ASCIIOUTPUT(vOutput,pTargetVersion, 'Local', pTargetYear, vFM, vCo, vSub, vGLA,  vSBL, vBU, vVendor, vDM, vValue);
		ENDIF;
		vRC=vRC+1;
	ENDIF;
ENDIF;
575,34

#****Begin: Generated Statements***
#****End: Generated Statements****


CUBESETLOGCHANGES(CubeName, 1);

#  Destroy previous views and subsets for forecast transfer
ViewDestroy (SourceCubeName, ViewNameSource);
SubsetDestroy ('Versions', ViewNameSource);
SubsetDestroy ('Company', ViewNameSource);
SubsetDestroy ('Currency', ViewNameSource);
SubsetDestroy ('Fiscal Months', ViewNameSource);
SubsetDestroy ('Fiscal Years', ViewNameSource);
SubsetDestroy ('SubAccounts', ViewNameSource);
SubsetDestroy ('GL_Accounts', ViewNameSource);
SubsetDestroy ('Subledger', ViewNameSource);
SubsetDestroy ('Vendor', ViewNameSource);
SubsetDestroy ('BusUnits', ViewNameSource);
SubsetDestroy ('Scale Measure', ViewNameSource);
SubsetDestroy ('Detail Measures', ViewNameSource);

ViewDestroy (CubeName, ViewNameZero);
SubsetDestroy ('Versions_PM', ViewNameZero);
SubsetDestroy ('Company', ViewNameZero);
SubsetDestroy ('Currency_PM', ViewNameZero);
SubsetDestroy ('Fiscal Months', ViewNameZero);
SubsetDestroy ('Fiscal Years', ViewNameZero);
SubsetDestroy ('SubAccounts', ViewNameZero);
SubsetDestroy ('GL_Accounts', ViewNameZero);
SubsetDestroy ('BusUnits', ViewNameZero);
SubsetDestroy ('Detail Measures', ViewNameZero);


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
