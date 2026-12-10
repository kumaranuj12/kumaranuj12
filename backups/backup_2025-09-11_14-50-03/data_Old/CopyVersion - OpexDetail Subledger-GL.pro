601,100
602,"CopyVersion - OpexDetail Subledger-GL"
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
589,
568,""""
570,Opex Detail Cube
571,
569,0
592,0
599,1000
560,6
pSourceVersion
pTargetVersion
pSourceYear
pTargetYear
pMonthStart
pMonthEnd
561,6
2
2
2
2
2
2
590,6
pSourceVersion,"Budget"
pTargetVersion,"Budget"
pSourceYear,"2018"
pTargetYear,"2018"
pMonthStart,"1"
pMonthEnd,"12"
637,6
pSourceVersion,"Source Version"
pTargetVersion,"Target Version"
pSourceYear,"Source Year"
pTargetYear,"Target Year"
pMonthStart,"Input Start Month"
pMonthEnd,"Input End Month"
577,15
vFY
vBU
vGLA
vSub
vCo
vVendor
vVer
vCur
vDM
vSBL
vFM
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
572,160

#****Begin: Generated Statements***
#****End: Generated Statements****



vFileName = 'DetailCubeNoVendorLoadValue.csv';
vOuputLocationString = '..\DataSources\Exports\' | vFileName;
# This process will copy the all the source Version values to another for the specified Year and range of Months
# Add the Target Version to the "Version_PM" dim first before executing this process

CubeName = 'Opex Detail Cube';
ViewNameSource = 'VE-' | CubeName | '-zSource' ;
ViewNameZero =  'VE-' | CubeName | '-Zero' ;
vSCur = 'Local';
vRecNo = 0;

CUBESETLOGCHANGES(CubeName, 0);

# create source view

#  Destroy previous views and subsets for forecast transfer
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

# Create views and subsets
#Create Version
SubsetCreate ('Versions_PM', ViewNameSource);
SubsetElementInsert ( 'Versions_PM',  ViewNameSource, pSourceVersion, 1);


#Create Company
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Company] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create currency
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Currency_PM] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);


#Create Fiscal Months

vMonthStart = STRINGTONUMBER ( pMonthStart ) ;
vMonthEnd = STRINGTONUMBER ( pMonthEnd ) ;

#Create Months
i = vMonthStart ;
vMonthNum ='' ;
sMDX = '{ ' ;
WHILE ( i<= vMonthEnd ) ;
     IF ( i <10 ) ;
        vMonthNum = 'M0' | NUMBERTOSTRING ( i ) ;
     ELSE ;
        vMonthNum = 'M' | NUMBERTOSTRING ( i ) ;
     ENDIF;
    sMDX = sMDX | '[Fiscal Months].[' | vMonthNum  | '] ' ;
    i = i + 1 ;
    IF ( i <= vMonthEnd ) ;
        sMDX = sMDX | ' , ' ; 
    ENDIF ;
END;
sMDX = sMDX | ' } ' ;
SubsetCreatebyMDX( ViewNameSource, sMDX);

# create year
SubsetCreate ('Fiscal Years', ViewNameSource);
SubsetElementInsert ( 'Fiscal Years',  ViewNameSource, pSourceYear, 1);

# create SubAccounts
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [SubAccounts] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

# create GL Accounts
SubsetCreate ('GL_Accounts', ViewNameSource);
SubsetElementInsert ( 'GL_Accounts',  ViewNameSource, 'Total GL', 1);

#Create BusUnits
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [BusUnits] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

# create Subledger
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Subledger] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

# create Vendor
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Vendor] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

sMDX = '{FILTER( {TM1SUBSETALL( [Detail Measures] )},[Detail Measures].[MeasureType] = "Value")}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

ViewCreate( CubeName, ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Versions_PM', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Company', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Currency_PM', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Fiscal Years', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Fiscal Months', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'SubAccounts', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'GL_Accounts', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'BusUnits', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Subledger', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Vendor', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Detail Measures', ViewNameSource);

ViewExtractSkipCalcsSet(CubeName, ViewNameSource, 0);
ViewExtractSkipZeroesSet(CubeName, ViewNameSource, 1);

# Set new views as the datasource:
    DatasourceNameForServer = CubeName;
    DatasourceCubeView = ViewNameSource;


#------------------Create Zero out view 

#  Destroy previous views and subsets for forecast transfer (in case they currently exist)
ViewDestroy (CubeName, ViewNameZero);
SubsetDestroy ('Versions_PM', ViewNameZero);
SubsetDestroy ('Fiscal Years', ViewNameZero);
SubsetDestroy ('GL_Accounts', ViewNameZero);


# create Version
SubsetCreate ('Versions_PM', ViewNameZero);
SubsetElementInsert ( 'Versions_PM',  ViewNameZero, pTargetVersion, 1);

# create Year
SubsetCreate ('Fiscal Years', ViewNameZero);
SubsetElementInsert ( 'Fiscal Years',  ViewNameZero, pTargetYear, 1);


# create GL Accounts
sMDX = '{FILTER( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [GL_Accounts] )}, 0)}, [GL_Accounts].[AcctType] = "Expense")}+ {FILTER( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [GL_Accounts] )}, 0)}, [GL_Accounts].[AcctType] = "BalanceSheet")}';
SubsetCreatebyMDX( ViewNameZero, sMDX);

ViewCreate( CubeName, ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'Versions_PM', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'Company', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameZero, 'Currency_PM', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameZero, 'Fiscal Years', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'Fiscal Months', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameZero, 'SubAccounts', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameZero, 'GL_Accounts',ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'BusUnits', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameZero, 'Subledger', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameZero, 'Vendor', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameZero, 'Detail Measures', ViewNameSource);


ViewZeroOut(CubeName, ViewNameZero);

573,7

#****Begin: Generated Statements***
#****End: Generated Statements****




574,39

#****Begin: Generated Statements***
#****End: Generated Statements****


vdim='Subledger';
sGL=ATTRS(vdim,vSBL,'GL_Account');

IF(sGL@='' % DIMIX('GL_Accounts',sGL ) = 0);
itemskip;
ENDIF;


IF(CellIsUpdateable(CubeName, pTargetVersion,vCur,pTargetYear,vFM,vCo,vSub,sGL,vSBL,vBU,vVendor,vDM )=1);

IF (VALUE_IS_STRING=0);


  CELLPUTN(vValue, CubeName, pTargetVersion,vCur,pTargetYear,vFM,vCo,vSub,sGL,vSBL,vBU,vVendor,vDM );


ENDIF;
ENDIF;

IF ( 1=1);
IF (vRecNo = 0 );

      ASCIIOUTPUT(vOuputLocationString,'Version','Currency','Fiscal Year','Fiscal Month','Company','Sub Account','GL Account', 'Subledger', 'Bus Unit', 'Vendor','Measure', 'Value' );

ENDIF;

      ASCIIOUTPUT(vOuputLocationString,pTargetVersion,vCo,vCur,vFM,pTargetYear,vSub,vGLA,vSBL,vBU,vVendor,vDM, NumberToString(vValue) );

ENDIF;

vRecNo = vRecNo + 1;



575,26

#****Begin: Generated Statements***
#****End: Generated Statements****


CUBESETLOGCHANGES(CubeName, 1);


IF( 1 = 1 );
#  Destroy previous views and subsets for forecast transfer
ViewDestroy (CubeName, ViewNameSource);
ViewDestroy (CubeName, ViewNameZero);
SubsetDestroy ('Versions_PM', ViewNameSource);
SubsetDestroy ('Company', ViewNameSource);
SubsetDestroy ('Currency_PM', ViewNameSource);
SubsetDestroy ('Fiscal Years', ViewNameSource);
SubsetDestroy ('Fiscal Months', ViewNameSource);
SubsetDestroy ('SubAccounts', ViewNameSource);
SubsetDestroy ('GL_Accounts', ViewNameSource);
SubsetDestroy ('BusUnits', ViewNameSource);
SubsetDestroy ('Subledger', ViewNameSource);
SubsetDestroy ('Detail Measures', ViewNameSource);
SubsetDestroy ('Versions_PM', ViewNameZero);
SubsetDestroy ('Fiscal Years', ViewNameZero);
SubsetDestroy ('GL_Accounts', ViewNameZero);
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
