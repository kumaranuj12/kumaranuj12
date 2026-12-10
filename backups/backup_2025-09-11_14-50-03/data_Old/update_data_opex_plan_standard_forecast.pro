601,100
602,"update_data_opex_plan_standard_forecast"
562,"CHARACTERDELIMITED"
586,"E:\TM1Models\PlanOpex47468\DataSources\Imports\Frcst Load.csv"
585,"E:\TM1Models\PlanOpex47468\DataSources\Imports\Frcst Load.csv"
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
570,
571,
569,1
592,0
599,1000
560,4
pDebug
pZeroCube
pZeroCubeVersion
pZeroYear
561,4
1
1
2
2
590,4
pDebug,0
pZeroCube,1
pZeroCubeVersion,"Forecast"
pZeroYear,"All Fiscal Years"
637,4
pDebug,"1 to ASCII output process information to log file"
pZeroCube,"1 to zero out the cube view"
pZeroCubeVersion,"Which Version do you want zero Out?"
pZeroYear,"Which Year do you want to zero out?  If ""All Fiscal Years"", all years"
577,17
vVersion
vYear
vBusUnits
vAccountNumber
vCompany
nM01
nM02
nM03
nM04
nM05
nM06
nM07
nM08
nM09
nM10
nM11
nM12
578,17
2
2
2
2
2
1
1
1
1
1
1
1
1
1
1
1
1
579,17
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
11
12
13
14
15
16
17
580,17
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
0
581,17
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
0
582,19
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=33ColType=827
VarType=33ColType=827
VarType=33ColType=827
VarType=33ColType=827
VarType=33ColType=827
VarType=33ColType=827
VarType=33ColType=827
VarType=33ColType=827
VarType=33ColType=827
VarType=33ColType=827
VarType=33ColType=827
VarType=33ColType=827
VarName=cTrimAccountNumberVarType=32ColType=827VarFormula=cTrimAccountNumber=:Subst(vAccountNumber,1,6 );:VarFormulaDestination=BOTH
VarName=cTrimSubAccountNumberVarType=32ColType=827VarFormula=cTrimSubAccountNumber=:Subst(vAccountNumber,8,3 );:VarFormulaDestination=BOTH
603,0
572,260

#****Begin: Generated Statements***
#****End: Generated Statements****

###################################################Constants

cCube = 'Opex Plan Cube';
sCurrency = 'Local';
sMeasure = 'Value';
cVersion = 'Forecast';
cClient = CELLGETS('Global Control', 'Client Name', 'String');
cClientServerName = CELLGETS('Global Control', 'Client Server Name', 'String');
cImportPath = CELLGETS('Global Control','Import Folder', 'String');  
cFileName = 'Frcst Load.csv';
sFullPath = cImportPath|cFileName;
cProcessName = GetProcessName();
cTimeStamp = TimST(Now,'\Y\m\d\h\i\s');
sRandomInt = NumbertoString( INT( RAND() * 1000));
cDebugFile  = GetProcessErrorFileDirectory|cProcessName|'.'|cTimeStamp;
sViewZero = cProcessName| cCube;

nRecordProcessedCount = 0;
nRecordPostedCount = 0;

########################Start Debug

nMetaCount = 0;
nDataCount  = 0;

IF( pDebug >=1);
   sFulPath = cImportPath|cFileName;
   #Set Debug file name
   sDebugFile = cDebugFile|'Prolog.debug';
   
   #Log start time
   AsciiOutput( sDebugFile,'Process Started: '|Timst( Now, '\d-\m-\Y\h:\i:\s') );

   #Log Variables, Constants and Strings
   AsciiOutput( sDebugFile, 'Constants: cClientServerName      : '|cImportPath|cFileName);
   AsciiOutput( sDebugFile, '           cFileName                           : '| cFileName);
   AsciiOutput( sDebugFile, '           sFullPath                             : '| sFullPath);
   AsciiOutput( sDebugFile, '           cCube                                 : '| cCube);
   AsciiOutput( sDebugFile, '           sCurrency                           : '| cCube);
   AsciiOutput( sDebugFile, '           sMeasure                           : '| cCube);
EndIf;

##############################################################Check to make sure file path exists

  IF( FileExists ( sFullPath ) = 0);
    nError = 1;
    sMessage = 'Location or File does not exist: Please review';
    If( pDebug >=1 );
      AsciiOutput ( sDebugFile, sMessage );
    EndIf;
    DataSourceType = 'NULL';
    ItemReject ( sMessage );
  EndIf;

##############################################################Check if Cube Constant Exists
   IF( Trim( cCube ) @=' ');
     nErrors = 1;
     sMessage = 'No Cube named in Constant Section of Process';
     If( pDebug >= 1);
      AsciiOutput ( sDebugFile, sMessage );
     EndIf;    
     DatSourceType = 'NULL';   
     ItemReject (sMessage);
   EndIf;

###############################################################Check Version Constant Exists and is spelled correctly
#   IF( Long( vVersion ) =0);
#     nErrors = 1;
 #    sMessage = 'No Currency named in Constant Section of Process';
#     If( pDebug >= 1);
#      AsciiOutput ( sDebugFile, sMessage );
#     EndIf;    
#     DatSourceType = 'NULL';   
#     ItemReject (sMessage);
#   EndIf;



#   IF( Trim(vVersion) @<> Trim(cVersion ));
#     nErrors = 1;
#     sMessage = 'Version is not spelled correctly.  Please revise file';
#     If( pDebug >= 1);
#      AsciiOutput ( sDebugFile, sMessage );
#     EndIf;    
#     DatSourceType = 'NULL';   
#     ItemReject (sMessage);
#   EndIf;




##############################################################Check if Dimension Element Constant Exists
   IF( Trim( sCurrency ) @=' ');
     nErrors = 1;
     sMessage = 'No Currency named in Constant Section of Process';
     If( pDebug >= 1);
      AsciiOutput ( sDebugFile, sMessage );
     EndIf;    
       ProcessQuit;
   EndIf;

   IF( Trim( sMeasure ) @=' ');
     nErrors = 1;
     sMessage = 'No Measure named in Constant Section of Process';
     If( pDebug >= 1);
      AsciiOutput ( sDebugFile, sMessage );
     EndIf;    
       ProcessQuit;
   EndIf;

#################################################Create View and Zero Out Cube

##############################################Create subsets for views
############Create Company

   IF( SubsetExists( 'Company',cProcessName|' '|'Company' ) = 0 );
    sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Company] )}, 0)}';
    SubsetCreatebyMDX( cProcessName|' '|'Company', sMDX);
   EndIf;

################Create Currency_PM

   IF( SubsetExists( 'Currency_PM', cProcessName|' '|'Currency_PM' ) = 0 );
       sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Currency_PM] )}, 0)}';
      SubsetCreatebyMDX( cProcessName|' '|'Currency_PM', sMDX);
   EndIf;

#################################### Create SubAccounts

   IF( SubsetExists( 'SubAccounts', cProcessName|' '|'SubAccounts' ) = 0 );
        sMDX='{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [SubAccounts] )} ) }, 0)}, ASC)}';
        SubsetCreatebyMDX( cProcessName|' '|'SubAccounts', sMDX);
    EndIf;

##################################Create GL_Accounts

   IF( SubsetExists( 'GL_Accounts', cProcessName|' '|'GL_Accounts' ) = 0 );
        sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [GL_Accounts] )} ) }, 0)}, ASC)}';
        SubsetCreatebyMDX( cProcessName|' '|'GL_Accounts', sMDX);
   EndIf;

################################Create Fiscal Year 

IF(pZeroYear @= 'All Fiscal Years') ;
    sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Fiscal Years] )} ) }, 0)}, ASC)}';
ELSE;
    sMDX = '{TM1FILTERBYPATTERN( {TM1SUBSETALL( [Fiscal Years] )}, "' |  pZeroYear | '")}';
ENDIF;
SubsetCreatebyMDX( cProcessName|' '|'Fiscal Years', sMDX);


####################################Create Fiscal Months

   IF( SubsetExists( 'Fiscal Months', cProcessName|' '|'Fiscal Months' ) = 0 );
      sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Fiscal Months] )} ) }, 0)}, ASC)}';
      SubsetCreatebyMDX( cProcessName|' '|'Fiscal Months' , sMDX);
   EndIf;

#####################################Create BusUnits

   IF( SubsetExists( 'BusUnits', cProcessName|' '|'BusUnits' ) = 0 );
      sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [BusUnits] )} ) }, 0)}, ASC)}';
      SubsetCreatebyMDX( cProcessName|' '|'BusUnits' , sMDX);
   EndIf;

######################################Create Version

   IF( SubsetExists( 'Versions_PM', cProcessName|' '|'Versions_PM' ) = 0);
        SubsetCreate ('Versions_PM', cProcessName|' '|'Versions_PM');
        SubsetElementInsert ( 'Versions_PM',  cProcessName|' '|'Versions_PM', pZeroCubeVersion, 1);
    EndIf;

#######################################Create Plan Measure

   IF( SubsetExists( 'Plan Measures', cProcessName|' '|'Plan Measures' ) = 0 );
      SubsetCreate( 'Plan Measures', cProcessName|' '|'Plan Measures' );
      SubsetElementInsert( 'Plan Measures', cProcessName|' '|'Plan Measures' , sMeasure,1);
   EndIf;

##########################################CreateView and Assign Subsets  for Zero Out

########################Destroy View if exists

IF( ViewExists(cCube, sViewZero ) = 1);
   ViewDestroy( cCube, sViewZero );
EndIf;
   
###############################CreateView

ViewCreate( cCube, sViewZero );

################################Assign Dimensions and Subsets to View for Zero Out

ViewColumnDimensionSet(cCube, sViewZero, 'Fiscal Months',1);
ViewRowDimensionSet( cCube, sViewZero, 'BusUnits',1);
ViewTitleDimensionSet(cCube, sViewZero, 'Company' ) ;
ViewTitleDimensionSet(cCube, sViewZero,  'Currency_PM' );
ViewTitleDimensionSet(cCube, sViewZero,  'SubAccounts' );
ViewTitleDimensionSet(cCube, sViewZero,  'GL_Accounts' );
ViewTitleDimensionSet(cCube, sViewZero, 'Fiscal Years' );
ViewTitleDimensionSet(cCube, sViewZero, 'Versions_PM' ) ;
ViewTitleDimensionSet(cCube, sViewZero, 'Plan Measures' ) ;

ViewSubsetAssign(cCube, sViewZero,  'BusUnits', cProcessName|' '|'BusUnits' );
ViewSubsetAssign(cCube, sViewZero, 'Company',cProcessName|' '|'Company' ) ;
ViewSubsetAssign(cCube, sViewZero,  'Currency_PM', cProcessName|' '|'Currency_PM' );
ViewSubsetAssign(cCube, sViewZero,  'SubAccounts', cProcessName|' '|'SubAccounts' );
ViewSubsetAssign(cCube, sViewZero,  'GL_Accounts', cProcessName|' '|'GL_Accounts' );
ViewSubsetAssign(cCube, sViewZero,'Fiscal Months', cProcessName|' '|'Fiscal Months' );
ViewSubsetAssign(cCube, sViewZero,'Fiscal Years', cProcessName|' '|'Fiscal Years' );
ViewSubsetAssign(cCube, sViewZero, 'Versions_PM', cProcessName|' '|'Versions_PM' ) ;
ViewSubsetAssign(cCube, sViewZero, 'Plan Measures', cProcessName|' '|'Plan Measures' ) ;

IF(pZeroCube = 1);
   VIEWZEROOUT(cCube,sViewZero);
EndIf;



####Sort Dimensions - used for adding new element if they don't exists in the metadata load but are in the data load
DIMENSIONSORTORDER('Versions_PM','BYNAME','ASCENDING','BYHIERARCHY','ASCENDING');
DIMENSIONSORTORDER('Fiscal Years','BYNAME','ASCENDING','BYHIERARCHY','ASCENDING');
DIMENSIONSORTORDER('BusUnits','BYNAME','ASCENDING','BYHIERARCHY','ASCENDING');
DIMENSIONSORTORDER('GL_Accounts','BYNAME','ASCENDING','BYHIERARCHY','ASCENDING');
DIMENSIONSORTORDER('SubAccounts','BYNAME','ASCENDING','BYHIERARCHY','ASCENDING');
DIMENSIONSORTORDER('Company','BYNAME','ASCENDING','BYHIERARCHY','ASCENDING');
DIMENSIONSORTORDER('Fiscal Months','BYNAME','ASCENDING','BYHIERARCHY','ASCENDING');
DIMENSIONSORTORDER('Currency_PM','BYNAME','ASCENDING','BYHIERARCHY','ASCENDING');
DIMENSIONSORTORDER('Plan Measures','BYNAME','ASCENDING','BYHIERARCHY','ASCENDING');
 
 #################################################Delete View and Subset From Zero Out
 
        ViewDestroy( cCube, sViewZero );
        SubsetDestroy ('Company', cProcessName|' '|'Company');
        SubsetDestroy ('Currency_PM', cProcessName|' '|'Currency_PM');
        SubsetDestroy ('SubAccounts', cProcessName|' '|'SubAccounts');
        SubsetDestroy ('GL_Accounts', cProcessName|' '|'GL_Accounts');
        SubsetDestroy ('Fiscal Years', cProcessName|' '|'Fiscal Years');
        SubsetDestroy ('Fiscal Months', cProcessName|' '|'Fiscal Months');
        SubsetDestroy ('BusUnits', cProcessName|' '|'BusUnits');
        SubsetDestroy ('Versions_PM', cProcessName|' '|'Versions_PM');
        SubsetDestroy ('Plan Measures', cProcessName|' '|'Plan Measures');

######################################################## Assign DataSource 

DataSourceType = 'CHARACTERDELIMITED';
DataSourceNameForServer = sFullPath;
DataSourceNameForClient = sFullPath;
DataSourceASCIIHeaderRows = 1;





 

573,137

#****Begin: Generated Statements***
cTrimAccountNumber=
Subst(vAccountNumber,1,6 );
cTrimSubAccountNumber=
Subst(vAccountNumber,8,3 );
#****End: Generated Statements****

###############################################Continue Debug

If( pDebug >=1 );
   #Set Debug File
   sDebugFile = cDebugFile | 'MetaData.debug';
EndIf;

##########################IF Elements exist in the data load file that do not exist in the dimension load file - add the elements under a review parent within the dimension - Chris to discuss with  Suresh 112516

IF( pDebug <= 1 );


##############################################Unassigned Elements
###########Constants
sYR = 'Fiscal Years';
sAllYR = 'All Fiscal Years';
sBU = 'BusUnits';
vUnassignedBU = 'Unassigned BusUnits' ;
sGL ='GL_Accounts' ;
vUnassignedAcct = 'Unassigned GL' ;
sCO ='Company' ;
vUnassignedCompany = 'Unassigned Company';
sSA ='SubAccounts' ;
vUnassignedSub = 'Unassigned SubAccount';  

############################################ACII OUT Undefined Elements
#################Unassigned Elements Review FIle
IF(DIMIX(sBU, vBusUnits ) = 0);
   #Set Unasigned File
   sDebugFile = cDebugFile | 'UnassignedBusUnits.debug';
   ASCIIOUTPUT (sDebugFile, 'Review BusUnits Elements.','BusUnits',vBusUnits);
EndIf;

IF(DIMIX(sGL, vAccountNumber ) = 0);
   #Set Unasigned File
   sDebugFile = cDebugFile | 'UnassignedGLAccounts.debug';
   ASCIIOUTPUT (sDebugFile, 'Review GL_Accounts Elements.','GL_Accounts',vAccountNumber);
EndIf;

IF(DIMIX(sSA, cTrimSubAccountNumber ) = 0);
   #Set Unasigned File
   sDebugFile = cDebugFile | 'UnassignedSubAccounts.debug';
   ASCIIOUTPUT (sDebugFile, 'Review SubAccounts Elements.','SubAccounts',cTrimSubAccountNumber);
EndIf;


IF(DIMIX(sCO, vCompany ) = 0);
   #Set Unasigned File
   sDebugFile = cDebugFile | 'UnassignedCompany.debug';
   ASCIIOUTPUT (sDebugFile, 'Review Company Elements.','Company',vCompany);
EndIf;

###########Update Year Dimension   
IF(DIMIX(sYR, vYear ) = 0);
   DIMENSIONELEMENTINSERT(sYR,'',vYear,'n');
   DIMENSIONELEMENTCOMPONENTADD(sYR,sAllYR,vYear,1);
EndIf;

###########Update Business Units
#Insert unassigned BusUnit
IF(DIMIX(sBU, vBusUnits ) = 0);
  DimensionElementInsert(sBU, '',  vBusUnits, 'N');
#  IF(DIMIX(sBU, vUnassignedBU ) = 0);
  DimensionElementInsert(sBU, '', vUnassignedBU , 'C');   
#  EndIf;
  DimensionElementComponentAdd(sBU, vUnassignedBU, vBusUnits, 1);
  ENDIF;


###########Update General Ledger
#Insert unassigned General Ledger
IF(DIMIX(sGL, cTrimAccountNumber ) = 0);
  DimensionElementInsert(sGL, '', cTrimAccountNumber, 'N');
#  IF(DIMIX(sGL, vUnassignedAcct ) = 0);
      DimensionElementInsert(sGL, '', vUnassignedAcct , 'C');  
#   EndIf;
  DimensionElementComponentAdd(sGL, vUnassignedAcct,cTrimAccountNumber, 1);
ENDIF;


###########Update Company

IF(DIMIX(sCO, vCompany ) = 0);
   DimensionElementInsert(sCO,'',vCompany,'n');
#  IF(DIMIX(sCO, vUnassignedCompany ) = 0);
  DimensionElementInsert(sCO, '', vUnassignedCompany, 'C');  
#  EndIf;
  DimensionElementComponentAdd(sCO, vUnassignedCompany,vCompany, 1);
ENDIF;


###########Update SubAccount
IF(DIMIX(sSA, cTrimSubAccountNumber ) = 0);
    DIMENSIONELEMENTINSERT(sSA,'',cTrimSubAccountNumber,'n');
#  IF(DIMIX(sSA, vUnassignedSub ) = 0);
      DimensionElementInsert(sSA, '', vUnassignedSub , 'C');  
#  EndIf;
  DimensionElementComponentAdd(sSA, vUnassignedSub,cTrimSubAccountNumber, 1);
ENDIF;
ENDIF;


###############################if pDebut is set to 1 ASCII  OUT

If( pDebug >=1 );
   ASCIIOUTPUT (sDebugFile, 'Review Version Elements.','Versions_PM',vVersion);
   ASCIIOUTPUT (sDebugFile, 'Review Year Elements.','Fiscal Year',vYear);
   ASCIIOUTPUT (sDebugFile, 'Review BusUnits Elements.','BusUnits',vBusUnits);
   ASCIIOUTPUT (sDebugFile, 'Review GL_Accounts Elements.','GL_Accounts',cTrimAccountNumber);
   ASCIIOUTPUT (sDebugFile, 'Review SubAccounts Elements.','SubAccounts',cTrimSubAccountNumber);
   ASCIIOUTPUT (sDebugFile, 'Review Company Elements.','Company',vCompany);
   ASCIIOUTPUT (sDebugFile, 'Review CurrencyPM Elements.','Currency_PM',sCurrency);
   ASCIIOUTPUT (sDebugFile, 'Review Plan Measure Elements.','Plan Measures',sMeasure);
   ASCIIOUTPUT (sDebugFile, 'Review M01 Elements.','Fiscal Months','M01');
   ASCIIOUTPUT (sDebugFile, 'Review M02 Elements.','Fiscal Months','M02');
   ASCIIOUTPUT (sDebugFile, 'Review M03 Elements.','Fiscal Months','M03');
   ASCIIOUTPUT (sDebugFile, 'Review M04 Elements.','Fiscal Months','M04');
   ASCIIOUTPUT (sDebugFile, 'Review M05 Elements.','Fiscal Months','M05');
   ASCIIOUTPUT (sDebugFile, 'Review M06 Elements.','Fiscal Months','M06');
   ASCIIOUTPUT (sDebugFile, 'Review M07 Elements.','Fiscal Months','M07');
   ASCIIOUTPUT (sDebugFile, 'Review M08 Elements.','Fiscal Months','M08');
   ASCIIOUTPUT (sDebugFile, 'Review M09 Elements.','Fiscal Months','M09');
   ASCIIOUTPUT (sDebugFile, 'Review M10 Elements.','Fiscal Months','M010');
   ASCIIOUTPUT (sDebugFile, 'Review M11 Elements.','Fiscal Months','M011');
   ASCIIOUTPUT (sDebugFile, 'Review M12 Elements.','Fiscal Months','M012');
ENDIF;



574,90

#****Begin: Generated Statements***
cTrimAccountNumber=
Subst(vAccountNumber,1,6 );
cTrimSubAccountNumber=
Subst(vAccountNumber,8,3 );
#****End: Generated Statements****


#################################################################Continue Debug
If( pDebug >=1 );
   #Set Debug File
   sDebugFile = cDebugFile | 'Data.debug';
EndIf;

##############################################################Set Record Counter
nRecordProcessedCount = nRecordProcessedCount +1;

##############################################################Update Numeric Data

IF( pDebug <= 1 );
   IF(CELLISUPDATEABLE( cCube,vVersion,vCompany,sCurrency,'M01',vYear,cTrimSubAccountNumber,cTrimAccountNumber,vBusUnits,sMeasure)=1);
       CellPutN(nM01, cCube ,vVersion , vCompany , sCurrency , 'M01' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure);
    EndIf;

    IF(CELLISUPDATEABLE( cCube ,vVersion , vCompany , sCurrency , 'M02' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure)=1);
        CellPutN(nM02, cCube ,vVersion , vCompany , sCurrency , 'M02' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure);
    EndIf;

    IF(CELLISUPDATEABLE( cCube ,vVersion , vCompany , sCurrency , 'M03' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure)=1);
        CellPutN(nM03, cCube ,vVersion , vCompany , sCurrency , 'M03' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure);
    EndIf;

    IF(CELLISUPDATEABLE( cCube ,vVersion , vCompany , sCurrency , 'M04' , vYear ,cTrimSubAccountNumber ,cTrimAccountNumber, vBusUnits , sMeasure)=1);
        CellPutN(nM04, cCube ,vVersion , vCompany , sCurrency , 'M04' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure);
     EndIf;

    IF(CELLISUPDATEABLE( cCube ,vVersion , vCompany , sCurrency , 'M05' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure)=1);
        CellPutN(nM05, cCube ,vVersion , vCompany , sCurrency , 'M05' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure);
     EndIf;

    IF(CELLISUPDATEABLE( cCube ,vVersion , vCompany , sCurrency , 'M06' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure)=1);
        CellPutN(nM06, cCube ,vVersion , vCompany , sCurrency , 'M06' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure);
     EndIf;

    IF(CELLISUPDATEABLE( cCube ,vVersion , vCompany , sCurrency , 'M07' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure)=1);
        CellPutN(nM07, cCube ,vVersion , vCompany , sCurrency , 'M07' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure);
    EndIf;

    IF(CELLISUPDATEABLE( cCube ,vVersion , vCompany , sCurrency , 'M08' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure)=1);
        CellPutN(nM08, cCube ,vVersion , vCompany , sCurrency , 'M08' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure);
     EndIf;

    IF(CELLISUPDATEABLE( cCube ,vVersion , vCompany , sCurrency , 'M09' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure)=1);
        CellPutN(nM09, cCube ,vVersion , vCompany , sCurrency , 'M09' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber, vBusUnits , sMeasure);
    EndIf;

    IF(CELLISUPDATEABLE( cCube ,vVersion , vCompany , sCurrency , 'M10' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber, vBusUnits , sMeasure)=1);
        CellPutN(nM10, cCube ,vVersion , vCompany , sCurrency , 'M10' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure);
    EndIf;

   IF(CELLISUPDATEABLE( cCube ,vVersion , vCompany , sCurrency , 'M11' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure)=1);
       CellPutN(nM11, cCube ,vVersion , vCompany , sCurrency , 'M11' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure);
   EndIf;

   IF(CELLISUPDATEABLE( cCube ,vVersion , vCompany , sCurrency , 'M12' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure)=1);
       CellPutN(nM12, cCube ,vVersion , vCompany , sCurrency , 'M12' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure);
   EndIf;
ENDIF;

###########################If pDebug is 1 then ASCII OUT

IF( pDebug >= 1 );
       Asciioutput(sDebugFile, cCube ,vVersion , vCompany , sCurrency , 'M01' , vYear ,cTrimSubAccountNumber ,cTrimAccountNumber, vBusUnits , sMeasure,NumberToString( nM01));
       Asciioutput(sDebugFile, cCube ,vVersion , vCompany , sCurrency , 'M02' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure, NumberToString(nM02));
       Asciioutput( sDebugFile, cCube ,vVersion , vCompany , sCurrency , 'M03' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure,NumberToString( nM03));
       Asciioutput(sDebugFile, cCube ,vVersion , vCompany , sCurrency , 'M04' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure, NumberToString(nM04));
       Asciioutput(sDebugFile, cCube ,vVersion , vCompany , sCurrency , 'M05' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure, NumberToString(nM05));
       Asciioutput(sDebugFile, cCube ,vVersion , vCompany , sCurrency , 'M06' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure, NumberToString(nM06));
       Asciioutput(sDebugFile, cCube ,vVersion , vCompany , sCurrency , 'M07' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure,NumberToString( nM07));
       Asciioutput(sDebugFile, cCube ,vVersion , vCompany , sCurrency , 'M08' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure, NumberToString(nM08));
       Asciioutput(sDebugFile, cCube ,vVersion , vCompany , sCurrency , 'M09' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber, vBusUnits , sMeasure,NumberToString( nM09));
       Asciioutput(sDebugFile, cCube ,vVersion , vCompany , sCurrency , 'M10' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure, NumberToString(nM10));
       Asciioutput(sDebugFile, cCube ,vVersion , vCompany , sCurrency , 'M11' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber, vBusUnits , sMeasure, NumberToString(nM11));
       Asciioutput(sDebugFile, cCube ,vVersion , vCompany , sCurrency , 'M12' , vYear , cTrimSubAccountNumber ,cTrimAccountNumber , vBusUnits , sMeasure, NumberToString(nM12));
ENDIF;


###############################Increase Record Count
  nRecordPostedCount = nRecordPostedCount +1;
575,29

#****Begin: Generated Statements***
#****End: Generated Statements****


########################################Continue Debug for Epilog

IF( pDebug >=1);
   sFulPath = cImportPath|cFileName;
   #Set Debug file name
   sDebugFile = cDebugFile|'Epilog.debug';

#############################################Log Error information

   IF( nErrors <>0 );
        AsciiOutput(sDebugFile, 'Errors Occured. Review fiile data and code');
   EndIf;

###################################################Log Finish Time

          AsciiOutput ( sDebugFile, 'Record Processed: ' | NumberToString ( nRecordProcessedCount ) );
          AsciiOutput ( sDebugFile, 'Record Load: ' |  NumberToString ( nRecordPostedCount) );
          AsciiOutPut ( sDebugFile, 'Process Finished: ' | TimSt ( Now, '\d-\m-\Y \h:\i:\s' ) );
   EndIf;

###################################################If Errors Occur Quit the process
     IF( nError <> 0 );
         ProcessQuit;
     EndIf;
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
