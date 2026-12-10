601,100
602,"update_data_opex_detail_standard_budget_sub_accumulate"
562,"CHARACTERDELIMITED"
586,"E:\TM1Models\PlanOpex47711\DataSources\Imports\Detail_Bgt_Load.csv"
585,"E:\TM1Models\PlanOpex47711\DataSources\Imports\Detail_Bgt_Load.csv"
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
560,11
pDebug
pZeroCube
pZeroCompany
pZeroBusUnits
pZeroGL_Accounts
pZeroFiscalMonths
pZeroFiscalYears
pZeroSubLedger
pZeroVendor
pEmail
pEmailFile
561,11
1
1
2
2
2
2
2
2
2
2
2
590,11
pDebug,0
pZeroCube,0
pZeroCompany,""
pZeroBusUnits,""
pZeroGL_Accounts,""
pZeroFiscalMonths,""
pZeroFiscalYears,""
pZeroSubLedger,""
pZeroVendor,""
pEmail,"tm1admin@am.jll.com"
pEmailFile,"No"
637,11
pDebug,"1 to Debug"
pZeroCube,"1 to Zero Cube"
pZeroCompany,"Company: If pZeroCube = 1, "" "" is all elements, entering a parent will take all children of parent.  entering a single child or multiple children using + between will set those children"
pZeroBusUnits,"BusUnits: If pZeroCube = 1, "" "" is all elements, entering a parent will take all children of parent.  entering a single child or multiple children using + between will set those children"
pZeroGL_Accounts,"GL: If pZeroCube = 1, "" "" is all elements, entering a parent will take all children of parent.  entering a single child or multiple children using + between will set those children"
pZeroFiscalMonths,"Fiscal Months: If pZeroCube = 1, "" "" is all elements, entering a parent will take all children of parent.  entering a single child or multiple children using + between will set those children"
pZeroFiscalYears,"Fiscal Years: If pZeroCube = 1, "" "" is all elements, entering a parent will take all children of parent.  entering a single child or multiple children using + between will set those children"
pZeroSubLedger,"SubLedger: If pZeroCube = 1, "" "" is all elements, entering a parent will take all children of parent.  entering a single child or multiple children using + between will set those children"
pZeroVendor,"Vendor: If pZeroCube = 1, "" "" is all elements, entering a parent will take all children of parent.  entering a single child or multiple children using + between will set those children"
pEmail,"Enter client core team email"
pEmailFile,"Do you want to sent email and file? Yes or No"
577,19
vVersion
vYear
vBusUnits
vAccountNumberSource
vCompany
vSubLedger
vVendor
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
578,19
2
2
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
579,19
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
18
19
580,19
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
0
0
581,19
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
0
0
582,22
VarType=32ColType=827
VarType=32ColType=827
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
VarName=sSubTypeVarType=32ColType=827VarFormula=sSubType =:CELLGETS('Global Control','Client SubAcct Type', 'String');:VarFormulaDestination=BOTH
VarName=cTrimSubAccountNumberVarType=32ColType=827VarFormula=cTrimSubAccountNumber=:IF(sSubType @= 'Sub',:Subst(vAccountNumberSource,8,3 ),:'NA');:VarFormulaDestination=BOTH
VarName=vAccountNumberVarType=32ColType=827VarFormula=vAccountNumber=:      IF(sSubType @= 'Sub',:          Subst(vAccountNumberSource,1,6 ),:      vAccountNumberSource);:VarFormulaDestination=BOTH
603,0
572,780

#****Begin: Generated Statements***
#****End: Generated Statements****

########################Update 6/217 CM
#The purpose of the process is to allow zero out selections at a child or consolidation level and then load the data
#Notes:
# When selecting children a "+" can be used.  Example  ABC+BCD+CDE
# When selecting the parent of a section all children under the selection will be used
# When selecting nothing " " all elements will be used
# Currently Measure and Version_PM are restricted to the "Value" and "Budget" but flexible code has been added.


#####Constants
cClient = CELLGETS('Global Control', 'Client Name', 'String');
cClientServerName = CELLGETS('Global Control', 'Client Server Name', 'String');
cImportPath = CELLGETS('Global Control','Import Folder', 'String');  
cExportPath = CELLGETS('Global Control','Export Folder', 'String');                                      
vFileName = 'E1loadfile.csv';
sFullExportPath = cExportPath|vFileName;
pVersion = 'Budget';
cVersion = pVersion;
cCurrency = 'Local';
pMeasure = 'Value';
cMeasure = pMeasure;
cFileName = 'Detail_Bgt_Load.csv';
sFullPath = cImportPath|cFileName;
cProcessName = GetProcessName();
cTimeStamp = TimST(Now,'\Y\m\d\h\i\s');
sRandomInt = NumbertoString( INT( RAND() * 1000));
cDebugFile  = GetProcessErrorFileDirectory|cProcessName|'.'|cTimeStamp;
cTrimAccountNumber =  Subst(vAccountNumberSource,1,6 );
cTrimSubAccountNumber =  Subst(vAccountNumberSource,8,3 );
nRecordProcessedCount = 0;
nRecordPostedCount = 0;
cProcessName = GetProcessName();
pSubsetZero = cProcessName|' Zero';
cCube = 'Opex Detail Cube';
sViewZero = cProcessName|' Zero';
pDelimiter = '+';
pBusAH = CELLGETN('Global Control', 'BusUnits AH Hierarchies', 'Value');
pGLAH = CELLGETN('Global Control', 'GA Accounts AH Hierarchies', 'Value');
pSubAH = CELLGETN('Global Control', 'SubAccounts AH Hierarchies', 'Value');
pSubLedgerAH = CELLGETN('Global Control', 'SubLedger AH Hierarchies', 'Value');
pVendorAH = CELLGETN('Global Control', 'Vendor AH Hierarchies', 'Value');
sYR = 'Fiscal Years';
sAllYR = 'All Fiscal Years';
sBU = 'BusUnits';
sABU = '}ElementAttributes_BusUnits';
sUnassignedBU = 'Unassigned BusUnits' ;
sGL ='GL_Accounts' ;
sAGL = '}ElementAttributes_GL_Accounts';
sUnassignedAcct = 'Unassigned GL' ;
sUnassignedAcctBS = 'Unassigned GL Balance Sheet' ;
sUnassignedAcctPL = 'Unassigned GL PL Account' ;
sUnassignedAcctST = 'Unassigned GL Statistical' ;
sCO ='Company' ;
sACO = '}ElementAttributes_Company';
sUnassignedCompany = 'Unassigned Company';
sSA ='SubAccounts' ;
sASA = '}ElementAttributes_SubAccounts';
sUnassignedSub = 'Unassigned SubAccount';  
sSubLdg  = 'SubLedger';
sASubLdg = '}ElementAttributes_SubLedger';
sUnassignedSubLd = 'Unassigned SubLedger';  
sVendor  = 'Vendor';
sAVendor = '}ElementAttributes_Vendor';
sUnassignedVend = 'Unassigned Vendor';  
sDateAttr = 'CreationDate';


                      





#######################################Set Debug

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
   AsciiOutput( sDebugFile, '           cCube                                  : '| cCube);
   AsciiOutput( sDebugFile, '           Company Paramter               : '| pZeroCompany);
   AsciiOutput( sDebugFile, '           BusUnits Paramter               : '| pZeroBusUnits);
   AsciiOutput( sDebugFile, '           GL Account Paramter           : '| pZeroGL_Accounts);
   AsciiOutput( sDebugFile, '           Years Paramter                     : '| pZeroFiscalYears);
   AsciiOutput( sDebugFile, '           Months Paramter                   : '| pZeroFiscalMonths);
   AsciiOutput( sDebugFile, '           Version Paramter                   : '| pVersion);
   AsciiOutput( sDebugFile, '           SubLedger Paramter              : '| pZeroSubLedger);
   AsciiOutput( sDebugFile, '           Vendor Paramter                   : '| pVersion);
   AsciiOutput( sDebugFile, '           Measure Paramter                 : '| pZeroVendor);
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


##########################################Destroy View if preent


 IF( ViewExists(cCube, sViewZero ) = 1);
    ViewDestroy( cCube, sViewZero );
EndIf;

###########################################################################################################################################################################################Company

############Delete subset if it exists

IF(SubsetExists('Company', pSubsetZero) = 1);
     SubsetDestroy('Company', pSubsetZero);
EndIf;


#########################################Consolidation Value

#############Undefined Parameter
IF(pZeroCompany @=' ');
    sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Company] )}, 0)}';
    SubsetCreatebyMDX(pSubsetZero, sMDX);
EndIf;

#############Consolidated Parameter
IF(pZeroCompany @<>' ' & ELLEV('Company',pZeroCompany)<>0);
    sMDX = '{TM1FILTERBYLEVEL( {TM1DRILLDOWNMEMBER( {[Company].['| pZeroCompany |']}, ALL, RECURSIVE )}, 0)}';
    SubsetCreatebyMDX(pSubsetZero, sMDX);
EndIf;

############Child Elements (Multiple Selection)

## Insert elements ###

IF(SubsetExists('Company', pSubsetZero) = 0);
     SubsetCreate('Company', pSubsetZero);
EndIf;

nSubsetIndex = 1;
sElements = pZeroCompany;
nDelimIndex = 1;

# Split filter into seperate dimensions
While( nDelimIndex <> 0 & Long( sElements ) > 0 );

  nDelimIndex = Scan( pDelimiter, sElements );
  If( nDelimIndex <> 0 );
    sElement = Trim( SubSt( sElements, 1, nDelimIndex - 1 ) );
    sElements = Trim( SubSt( sElements, nDelimIndex + Long( pDelimiter ), Long( sElements ) ) );
  Else;
    sElement = Trim( sElements );
  EndIf;

  If( DimIx( 'Company', sElement ) <> 0 );
       IF(
       ELLEV( 'Company', sElement) = 0);
       SubsetElementInsert( 'Company',pSubsetZero, sElement, nSubsetIndex );
      ENDIF;
    EndIf;
    nSubsetIndex = nSubsetIndex + 1;
End;


####################################################################################################################################################################################################BusUnits

############Delete subset if it exists

IF(SubsetExists('BusUnits', pSubsetZero) = 1);
     SubsetDestroy('BusUnits', pSubsetZero);
EndIf;


#########################################Consolidation Value

#############Undefined Parameter
IF(pZeroBusUnits @=' ');
    sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [BusUnits] )}, 0)}';
    SubsetCreatebyMDX(pSubsetZero, sMDX);
EndIf;

#############Consolidated Parameter
IF(pZeroBusUnits @<>' ' & ELLEV('BusUnits',pZeroBusUnits)<>0);
    sMDX = '{TM1FILTERBYLEVEL( {TM1DRILLDOWNMEMBER( {[BusUnits].['| pZeroBusUnits |']}, ALL, RECURSIVE )}, 0)}';
    SubsetCreatebyMDX(pSubsetZero, sMDX);
EndIf;

############Child Elements (Multiple Selection)

## Insert elements ###

IF(SubsetExists('BusUnits', pSubsetZero) = 0);
     SubsetCreate('BusUnits', pSubsetZero);
EndIf;

nSubsetIndex = 1;
sElements = pZeroBusUnits;
nDelimIndex = 1;

# Split filter into seperate dimensions
While( nDelimIndex <> 0 & Long( sElements ) > 0 );

  nDelimIndex = Scan( pDelimiter, sElements );
  If( nDelimIndex <> 0 );
    sElement = Trim( SubSt( sElements, 1, nDelimIndex - 1 ) );
    sElements = Trim( SubSt( sElements, nDelimIndex + Long( pDelimiter ), Long( sElements ) ) );
  Else;
    sElement = Trim( sElements );
  EndIf;

  If( DimIx( 'BusUnits', sElement ) <> 0 );
       IF(
       ELLEV( 'BusUnits', sElement) = 0);
       SubsetElementInsert( 'BusUnits', pSubsetZero, sElement, nSubsetIndex );
      ENDIF;
    EndIf;
    nSubsetIndex = nSubsetIndex + 1;
End;


################################################################################################################################################################################################GL Accounts

############Delete subset if it exists
 

IF(SubsetExists('GL_Accounts', pSubsetZero) = 1);
     SubsetDestroy('GL_Accounts', pSubsetZero);
EndIf;


#########################################Consolidation Value

#############Undefined Parameter
IF(pZeroGL_Accounts @=' ');
    sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [GL_Accounts] )}, 0)}';
    SubsetCreatebyMDX(pSubsetZero, sMDX);
EndIf;

#############Consolidated Parameter
IF(pZeroGL_Accounts @<>' ' & ELLEV('GL_Accounts',pZeroGL_Accounts)<>0);
    sMDX = '{TM1FILTERBYLEVEL( {TM1DRILLDOWNMEMBER( {[GL_Accounts].['| pZeroGL_Accounts |']}, ALL, RECURSIVE )}, 0)}';
    SubsetCreatebyMDX(pSubsetZero, sMDX);
EndIf;

############Child Elements (Multiple Selection)

## Insert elements ###

IF(SubsetExists('GL_Accounts', pSubsetZero) = 0);
     SubsetCreate('GL_Accounts', pSubsetZero);
EndIf;

nSubsetIndex = 1;
sElements = pZeroGL_Accounts;
nDelimIndex = 1;

# Split filter into seperate dimensions
While( nDelimIndex <> 0 & Long( sElements ) > 0 );

  nDelimIndex = Scan( pDelimiter, sElements );
  If( nDelimIndex <> 0 );
    sElement = Trim( SubSt( sElements, 1, nDelimIndex - 1 ) );
    sElements = Trim( SubSt( sElements, nDelimIndex + Long( pDelimiter ), Long( sElements ) ) );
  Else;
    sElement = Trim( sElements );
  EndIf;

  If( DimIx( 'GL_Accounts', sElement ) <> 0 );
       IF(
       ELLEV( 'GL_Accounts', sElement) = 0);
       SubsetElementInsert( 'GL_Accounts', pSubsetZero, sElement, nSubsetIndex );
      ENDIF;
    EndIf;
    nSubsetIndex = nSubsetIndex + 1;
End;



##################################################################################################################################################################################################Fiscal Months
 
############Delete subset if it exists
 

IF(SubsetExists('Fiscal Months', pSubsetZero) = 1);
     SubsetDestroy('Fiscal Months', pSubsetZero);
EndIf;


#########################################Consolidation Value

#############Undefined Parameter
IF(pZeroFiscalMonths @=' ');
    sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Months] )}, 0)}';
    SubsetCreatebyMDX(pSubsetZero, sMDX);
EndIf;

#############Consolidated Parameter
IF(pZeroFiscalMonths @<>' ' & ELLEV('Fiscal Months',pZeroFiscalMonths)<>0);
    sMDX = '{TM1FILTERBYLEVEL( {TM1DRILLDOWNMEMBER( {[Fiscal Months].['| pZeroFiscalMonths |']}, ALL, RECURSIVE )}, 0)}';
    SubsetCreatebyMDX(pSubsetZero, sMDX);
EndIf;

############Child Elements (Multiple Selection)

## Insert elements ###

IF(SubsetExists('Fiscal Months', pSubsetZero) = 0);
     SubsetCreate('Fiscal Months', pSubsetZero);
EndIf;

nSubsetIndex = 1;
sElements = pZeroFiscalMonths;
nDelimIndex = 1;

# Split filter into seperate dimensions
While( nDelimIndex <> 0 & Long( sElements ) > 0 );

  nDelimIndex = Scan( pDelimiter, sElements );
  If( nDelimIndex <> 0 );
    sElement = Trim( SubSt( sElements, 1, nDelimIndex - 1 ) );
    sElements = Trim( SubSt( sElements, nDelimIndex + Long( pDelimiter ), Long( sElements ) ) );
  Else;
    sElement = Trim( sElements );
  EndIf;

  If( DimIx( 'Fiscal Months', sElement ) <> 0 );
       IF(
       ELLEV( 'Fiscal Months', sElement) = 0);
       SubsetElementInsert( 'Fiscal Months', pSubsetZero, sElement, nSubsetIndex );
      ENDIF;
    EndIf;
    nSubsetIndex = nSubsetIndex + 1;
End;

########################################################################################################################################################################################Fiscal Years

############Delete subset if it exists
pDimension4 = 'Fiscal Years';
pElements4 = pZeroFiscalYears; 

IF(SubsetExists('Fiscal Years', pSubsetZero) = 1);
     SubsetDestroy('Fiscal Years', pSubsetZero);
EndIf;


#########################################Consolidation Value

#############Undefined Parameter
IF(pZeroFiscalYears @=' ');
    sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Years] )}, 0)}';
    SubsetCreatebyMDX(pSubsetZero, sMDX);
EndIf;

#############Consolidated Parameter
IF(pZeroFiscalYears @<>' ' & ELLEV('Fiscal Years',pZeroFiscalYears)<>0);
    sMDX = '{TM1FILTERBYLEVEL( {TM1DRILLDOWNMEMBER( {[Fiscal Years].['|pZeroFiscalYears|']}, ALL, RECURSIVE )}, 0)}';
    SubsetCreatebyMDX(pSubsetZero, sMDX);
EndIf;

############Child Elements (Multiple Selection)

## Insert elements ###

IF(SubsetExists('Fiscal Years', pSubsetZero) = 0);
     SubsetCreate('Fiscal Years', pSubsetZero);
EndIf;

nSubsetIndex = 1;
sElements = pZeroFiscalYears;
nDelimIndex = 1;

# Split filter into seperate dimensions
While( nDelimIndex <> 0 & Long( sElements ) > 0 );

  nDelimIndex = Scan( pDelimiter, sElements );
  If( nDelimIndex <> 0 );
    sElement = Trim( SubSt( sElements, 1, nDelimIndex - 1 ) );
    sElements = Trim( SubSt( sElements, nDelimIndex + Long( pDelimiter ), Long( sElements ) ) );
  Else;
    sElement = Trim( sElements );
  EndIf;

  If( DimIx( 'Fiscal Years', sElement ) <> 0 );
       IF(
       ELLEV( 'Fiscal Years', sElement) = 0);
       SubsetElementInsert( 'Fiscal Years', pSubsetZero, sElement, nSubsetIndex );
      ENDIF;
    EndIf;
    nSubsetIndex = nSubsetIndex + 1;
End;




########################################################################################################################################################################################SubLedger

############Delete subset if it exists

IF(SubsetExists('Subledger', pSubsetZero) = 1);
     SubsetDestroy('Subledger', pSubsetZero);
EndIf;


#########################################Consolidation Value

#############Undefined Parameter
IF(pZeroSubLedger @=' ');
    sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Subledger] )}, 0)}';
    SubsetCreatebyMDX(pSubsetZero, sMDX);
EndIf;

#############Consolidated Parameter
IF(pZeroSubLedger @<>' ' & ELLEV('Subledger',pZeroSubLedger)<>0);
    sMDX = '{TM1FILTERBYLEVEL( {TM1DRILLDOWNMEMBER( {[Subledger].['| pZeroSubLedger |']}, ALL, RECURSIVE )}, 0)}';
    SubsetCreatebyMDX(pSubsetZero, sMDX);
EndIf;

############Child Elements (Multiple Selection)

## Insert elements ###

IF(SubsetExists('Subledger', pSubsetZero) = 0);
     SubsetCreate('Subledger', pSubsetZero);
EndIf;

nSubsetIndex = 1;
sElements = pZeroSubLedger;
nDelimIndex = 1;

# Split filter into seperate dimensions
While( nDelimIndex <> 0 & Long( sElements ) > 0 );

  nDelimIndex = Scan( pDelimiter, sElements );
  If( nDelimIndex <> 0 );
    sElement = Trim( SubSt( sElements, 1, nDelimIndex - 1 ) );
    sElements = Trim( SubSt( sElements, nDelimIndex + Long( pDelimiter ), Long( sElements ) ) );
  Else;
    sElement = Trim( sElements );
  EndIf;

  If( DimIx( 'Subledger', sElement ) <> 0 );
       IF(
       ELLEV( 'Subledger', sElement) = 0);
       SubsetElementInsert( 'Subledger', pSubsetZero, sElement, nSubsetIndex );
      ENDIF;
    EndIf;
    nSubsetIndex = nSubsetIndex + 1;
End;



########################################################################################################################################################################################Vendor

############Delete subset if it exists

IF(SubsetExists('Vendor', pSubsetZero) = 1);
     SubsetDestroy('Vendor', pSubsetZero);
EndIf;


#########################################Consolidation Value

#############Undefined Parameter
IF(pZeroVendor @=' ');
    sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Vendor] )}, 0)}';
    SubsetCreatebyMDX(pSubsetZero, sMDX);
EndIf;

#############Consolidated Parameter
IF(pZeroVendor @<>' ' & ELLEV('Vendor',pZeroVendor)<>0);
    sMDX = '{TM1FILTERBYLEVEL( {TM1DRILLDOWNMEMBER( {[Vendor].['| pZeroVendor |']}, ALL, RECURSIVE )}, 0)}';
    SubsetCreatebyMDX(pSubsetZero, sMDX);
EndIf;

############Child Elements (Multiple Selection)

## Insert elements ###

IF(SubsetExists('Vendor', pSubsetZero) = 0);
     SubsetCreate('Vendor', pSubsetZero);
EndIf;

nSubsetIndex = 1;
sElements = pZeroVendor;
nDelimIndex = 1;

# Split filter into seperate dimensions
While( nDelimIndex <> 0 & Long( sElements ) > 0 );

  nDelimIndex = Scan( pDelimiter, sElements );
  If( nDelimIndex <> 0 );
    sElement = Trim( SubSt( sElements, 1, nDelimIndex - 1 ) );
    sElements = Trim( SubSt( sElements, nDelimIndex + Long( pDelimiter ), Long( sElements ) ) );
  Else;
    sElement = Trim( sElements );
  EndIf;

  If( DimIx( 'Subledger', sElement ) <> 0 );
       IF(
       ELLEV( 'Subledger', sElement) = 0);
       SubsetElementInsert( 'Vendor', pSubsetZero, sElement, nSubsetIndex );
      ENDIF;
    EndIf;
    nSubsetIndex = nSubsetIndex + 1;
End;



################################################################################################################################################################################################Measure

############Delete subset if it exists
 
IF(SubsetExists('Detail Measures', pSubsetZero) = 1);
     SubsetDestroy('Detail Measures', pSubsetZero);
EndIf;


#########################################Consolidation Value

#############Undefined Parameter
IF(pMeasure @=' ');
    sMDX = '{[Detail Measures].[Value]}';
    SubsetCreatebyMDX(pSubsetZero, sMDX);
EndIf;

#############Consolidated Parameter
IF(pMeasure @<>' ' & ELLEV('Plan Measures',pMeasure)<>0);
    sMDX = '{TM1FILTERBYLEVEL( {TM1DRILLDOWNMEMBER( {[Detail Measures].['|pMeasure|']}, ALL, RECURSIVE )}, 0)}';
    SubsetCreatebyMDX(pSubsetZero, sMDX);
EndIf;

############Child Elements (Multiple Selection)

## Insert elements ###

IF(SubsetExists('Detail Measures', pSubsetZero) = 0);
     SubsetCreate('Detail Measures', pSubsetZero);
EndIf;

nSubsetIndex = 1;
sElements = pMeasure;
nDelimIndex = 1;

# Split filter into seperate dimensions
While( nDelimIndex <> 0 & Long( sElements ) > 0 );

  nDelimIndex = Scan( pDelimiter, sElements );
  If( nDelimIndex <> 0 );
    sElement = Trim( SubSt( sElements, 1, nDelimIndex - 1 ) );
    sElements = Trim( SubSt( sElements, nDelimIndex + Long( pDelimiter ), Long( sElements ) ) );
  Else;
    sElement = Trim( sElements );
  EndIf;

  If( DimIx( 'Detail Measures', sElement ) <> 0 );
       IF(
       ELLEV( 'Plan Measures', sElement) = 0);
       SubsetElementInsert( 'Detail Measures', pSubsetZero, sElement, nSubsetIndex );
      ENDIF;
    EndIf;
    nSubsetIndex = nSubsetIndex + 1;
End;


############################################################################################################################################################################################Version

############Delete subset if it exists

IF(SubsetExists('Versions_PM', pSubsetZero) = 1);
     SubsetDestroy('Versions_PM', pSubsetZero);
EndIf;


#########################################Consolidation Value

#############Undefined Parameter
IF(pVersion @=' ');
    sMDX = '{[Versions_PM].[Actuals]}';
    SubsetCreatebyMDX(pSubsetZero, sMDX);
EndIf;

#############Consolidated Parameter
IF(pVersion @<>' ' & ELLEV('Versions_PM',pVersion)<>0);
    sMDX = '{TM1FILTERBYLEVEL( {TM1DRILLDOWNMEMBER( {[Versions_PM].['| pVersion |']}, ALL, RECURSIVE )}, 0)}';
    SubsetCreatebyMDX(pSubsetZero, sMDX);
EndIf;

############Child Elements (Multiple Selection)

## Insert elements ###

IF(SubsetExists('Versions_PM', pSubsetZero) = 0);
     SubsetCreate('Versions_PM', pSubsetZero);
EndIf;

nSubsetIndex = 1;
sElements = pVersion;
nDelimIndex = 1;

# Split filter into seperate dimensions
While( nDelimIndex <> 0 & Long( sElements ) > 0 );

  nDelimIndex = Scan( pDelimiter, sElements );
  If( nDelimIndex <> 0 );
    sElement = Trim( SubSt( sElements, 1, nDelimIndex - 1 ) );
    sElements = Trim( SubSt( sElements, nDelimIndex + Long( pDelimiter ), Long( sElements ) ) );
  Else;
    sElement = Trim( sElements );
  EndIf;

  If( DimIx( 'Versions_PM', sElement ) <> 0 );
       IF(
       ELLEV( 'Versions_PM', sElement) = 0);
       SubsetElementInsert( 'Versions_PM', pSubsetZero, sElement, nSubsetIndex );
      ENDIF;
    EndIf;
    nSubsetIndex = nSubsetIndex + 1;
End;


########################################################################################################################################################################Create Zero View
###########################Assign Dimensions and Subsets to View for Zero Out


#EndIf;
   ####CreateView
ViewCreate( cCube, sViewZero );

ViewColumnDimensionSet(cCube, sViewZero, 'Fiscal Months',1);
ViewRowDimensionSet( cCube, sViewZero, 'BusUnits',1);
ViewTitleDimensionSet(cCube, sViewZero, 'Company' ) ;
ViewTitleDimensionSet(cCube, sViewZero,  'Currency_PM' );
ViewTitleDimensionSet(cCube, sViewZero,  'SubAccounts' );
ViewTitleDimensionSet(cCube, sViewZero,  'GL_Accounts' );
ViewTitleDimensionSet(cCube, sViewZero, 'Fiscal Years' );
ViewTitleDimensionSet(cCube, sViewZero, 'Versions_PM' ) ;
ViewTitleDimensionSet(cCube, sViewZero, 'Plan Measures' ) ;

ViewSubsetAssign(cCube, sViewZero,  'BusUnits',pSubsetZero);
ViewSubsetAssign(cCube, sViewZero, 'Company',pSubsetZero) ;
#ViewSubsetAssign(cCube, sViewZero,  'Currency_PM', pSubsetZero);
#ViewSubsetAssign(cCube, sViewZero,  'SubAccounts', pSubsetZero );
ViewSubsetAssign(cCube, sViewZero,  'GL_Accounts', pSubsetZero );
ViewSubsetAssign(cCube, sViewZero,'Fiscal Months', pSubsetZero );
ViewSubsetAssign(cCube, sViewZero,'Fiscal Years', pSubsetZero);
ViewSubsetAssign(cCube, sViewZero, 'Versions_PM', pSubsetZero) ;
ViewSubsetAssign(cCube, sViewZero, 'Detail Measures', pSubsetZero) ;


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
DIMENSIONSORTORDER('Detail Measures','BYNAME','ASCENDING','BYHIERARCHY','ASCENDING');





#################################################Delete View and Subset From Zero Out
 IF(1=1);
        ViewDestroy( cCube, sViewZero );
        SubsetDestroy ('Company', pSubsetZero);
        SubsetDestroy ('Currency_PM', pSubsetZero);
        SubsetDestroy ('SubAccounts', pSubsetZero);
        SubsetDestroy ('GL_Accounts', pSubsetZero);
        SubsetDestroy ('Fiscal Years', pSubsetZero);
        SubsetDestroy ('Fiscal Months', pSubsetZero);
        SubsetDestroy ('BusUnits', pSubsetZero);
        SubsetDestroy ('Versions_PM', pSubsetZero);
        SubsetDestroy ('Detail Measures', pSubsetZero);
EndIf;


#################Add Attributes if they don't exist to track issue creation date

IF(DIMIX(sABU,sDateAttr) = 0);
   AttrInsert(sBU,'Name',sDateAttr,'S');
EndIf;

IF(DIMIX(sAGL,sDateAttr) = 0);
   AttrInsert(sGL,'Name','CreationDate','S');
EndIf;

IF(DIMIX(sACO,sDateAttr) = 0);
   AttrInsert(sCO,'Name','CreationDate','S');
EndIf;
 
IF(DIMIX(sASA,sDateAttr) = 0);
   AttrInsert(sSA,'Name','CreationDate','S');
EndIf;
 
IF(DIMIX(sASubLdg,sDateAttr) = 0);
   AttrInsert(sSubLdg,'Name','CreationDate','S');
EndIf;
 
#Per discussion with Cindy and Jenn Oct 2017 we will not update Vendor
IF(1=0);
IF(DIMIX(sAVendor,sDateAttr) = 0);
   AttrInsert(sVendor ,'Name','CreationDate','S');
EndIf;
EndIf;


############################################################ Assign DataSource 

DataSourceType = 'CHARACTERDELIMITED';
DataSourceNameForServer = sFullPath;
DataSourceNameForClient = sFullPath;
DataSourceASCIIHeaderRows = 1;

 
























573,690

#****Begin: Generated Statements***
sSubType =
CELLGETS('Global Control','Client SubAcct Type', 'String');
cTrimSubAccountNumber=
IF(sSubType @= 'Sub',
Subst(vAccountNumberSource,8,3 ),
'NA');
vAccountNumber=
IF(sSubType @= 'Sub',
Subst(vAccountNumberSource,1,6 ),
vAccountNumberSource);
#****End: Generated Statements****

############################Continue Debug

If( pDebug >=1 );
   #Set Debug File
   sDebugFile = cDebugFile | 'MetaData.debug';
EndIf;

##########################IF Elements exist in the data load file that do not exist in the dimension load file - add the elements under a review parent within the dimension - Chris to discuss with  Suresh 112516

IF( pDebug <= 1 );

##############################################Unassigned Elements (reference from prolog tab)

#################################################################################################Update Elements in Dimension
###Elements coming in from load file will be added to unassigned buckets under each hierarchy.  Vendor is the exception.  Vendor dimension elements will be rejected.

###########Update Year Dimension   
IF(DIMIX(sYR, vYear ) = 0);

   DIMENSIONELEMENTINSERT(sYR,'',vYear,'n');
   DIMENSIONELEMENTCOMPONENTADD(sYR,sAllYR,vYear,1);
EndIf;

###########Update Business Units
#Insert unassigned BusUnit
    IF(DIMIX(sBU, vBusUnits ) = 0 & pBusAH = 10);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'SH1' , 'C');
    DimensionElementComponentAdd(sBU, 'SH1', sUnassignedBU|' '|'SH1', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH1' , 'C');
    DimensionElementComponentAdd(sBU, 'AH1', sUnassignedBU|' '|'AH1', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH2' , 'C');
    DimensionElementComponentAdd(sBU, 'AH2', sUnassignedBU|' '|'AH2', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH3' , 'C');
    DimensionElementComponentAdd(sBU, 'AH3', sUnassignedBU|' '|'AH3', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH4' , 'C');
    DimensionElementComponentAdd(sBU, 'AH4', sUnassignedBU|' '|'AH4', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH5' , 'C');
    DimensionElementComponentAdd(sBU, 'AH5', sUnassignedBU|' '|'AH5', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH6' , 'C');
    DimensionElementComponentAdd(sBU, 'AH6', sUnassignedBU|' '|'AH6', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH7' , 'C');
    DimensionElementComponentAdd(sBU, 'AH7', sUnassignedBU|' '|'AH7', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH8' , 'C');
    DimensionElementComponentAdd(sBU, 'AH8', sUnassignedBU|' '|'AH8', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH9' , 'C');
    DimensionElementComponentAdd(sBU, 'AH9', sUnassignedBU|' '|'A9', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH10' , 'C');
    DimensionElementComponentAdd(sBU, 'AH10', sUnassignedBU|' '|'AH10', 1);
    ENDIF;

    IF(DIMIX(sBU, vBusUnits ) = 0 & pBusAH = 10);
    DimensionElementInsert(sBU, '',  vBusUnits, 'N');
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'SH1',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH1',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH2',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH3',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH4',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH5',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH6',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH7',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH8',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH9',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH10',vBusUnits,1);

EndIf;

    IF(DIMIX(sBU, vBusUnits ) = 0 & pBusAH = 9);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'SH1' , 'C');
    DimensionElementComponentAdd(sBU, 'SH1', sUnassignedBU|' '|'SH1', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH1' , 'C');
    DimensionElementComponentAdd(sBU, 'AH1', sUnassignedBU|' '|'AH1', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH2' , 'C');
    DimensionElementComponentAdd(sBU, 'AH2', sUnassignedBU|' '|'AH2', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH3' , 'C');
    DimensionElementComponentAdd(sBU, 'AH3', sUnassignedBU|' '|'AH3', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH4' , 'C');
    DimensionElementComponentAdd(sBU, 'AH4', sUnassignedBU|' '|'AH4', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH5' , 'C');
    DimensionElementComponentAdd(sBU, 'AH5', sUnassignedBU|' '|'AH5', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH6' , 'C');
    DimensionElementComponentAdd(sBU, 'AH6', sUnassignedBU|' '|'AH6', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH7' , 'C');
    DimensionElementComponentAdd(sBU, 'AH7', sUnassignedBU|' '|'AH7', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH8' , 'C');
    DimensionElementComponentAdd(sBU, 'AH8', sUnassignedBU|' '|'AH8', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH9' , 'C');
    DimensionElementComponentAdd(sBU, 'AH9', sUnassignedBU|' '|'A9', 1);
    ENDIF;

    IF(DIMIX(sBU, vBusUnits ) = 0 & pBusAH = 9);
    DimensionElementInsert(sBU, '',  vBusUnits, 'N');
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'SH1',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH1',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH2',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH3',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH4',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH5',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH6',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH7',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH8',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH9',vBusUnits,1);
EndIf;

    IF(DIMIX(sBU, vBusUnits ) = 0 & pBusAH = 8);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'SH1' , 'C');
    DimensionElementComponentAdd(sBU, 'SH1', sUnassignedBU|' '|'SH1', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH1' , 'C');
    DimensionElementComponentAdd(sBU, 'AH1', sUnassignedBU|' '|'AH1', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH2' , 'C');
    DimensionElementComponentAdd(sBU, 'AH2', sUnassignedBU|' '|'AH2', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH3' , 'C');
    DimensionElementComponentAdd(sBU, 'AH3', sUnassignedBU|' '|'AH3', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH4' , 'C');
    DimensionElementComponentAdd(sBU, 'AH4', sUnassignedBU|' '|'AH4', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH5' , 'C');
    DimensionElementComponentAdd(sBU, 'AH5', sUnassignedBU|' '|'AH5', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH6' , 'C');
    DimensionElementComponentAdd(sBU, 'AH6', sUnassignedBU|' '|'AH6', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH7' , 'C');
    DimensionElementComponentAdd(sBU, 'AH7', sUnassignedBU|' '|'AH7', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH8' , 'C');
    DimensionElementComponentAdd(sBU, 'AH8', sUnassignedBU|' '|'AH8', 1);
    ENDIF;

    IF(DIMIX(sBU, vBusUnits ) = 0 & pBusAH = 8);
    DimensionElementInsert(sBU, '',  vBusUnits, 'N');
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'SH1',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH1',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH2',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH3',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH4',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH5',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH6',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH7',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH8',vBusUnits,1);
EndIf;
 
    IF(DIMIX(sBU, vBusUnits ) = 0 & pBusAH = 7);
    AttrPutS(cTimeStamp,sBU,vBusUnits,sDateAttr );
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'SH1' , 'C');
    DimensionElementComponentAdd(sBU, 'SH1', sUnassignedBU|' '|'SH1', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH1' , 'C');
    DimensionElementComponentAdd(sBU, 'AH1', sUnassignedBU|' '|'AH1', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH2' , 'C');
    DimensionElementComponentAdd(sBU, 'AH2', sUnassignedBU|' '|'AH2', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH3' , 'C');
    DimensionElementComponentAdd(sBU, 'AH3', sUnassignedBU|' '|'AH3', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH4' , 'C');
    DimensionElementComponentAdd(sBU, 'AH4', sUnassignedBU|' '|'AH4', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH5' , 'C');
    DimensionElementComponentAdd(sBU, 'AH5', sUnassignedBU|' '|'AH5', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH6' , 'C');
    DimensionElementComponentAdd(sBU, 'AH6', sUnassignedBU|' '|'AH6', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH7' , 'C');
    DimensionElementComponentAdd(sBU, 'AH7', sUnassignedBU|' '|'AH7', 1);
    ENDIF;

    IF(DIMIX(sBU, vBusUnits ) = 0 & pBusAH = 7);
    DimensionElementInsert(sBU, '',  vBusUnits, 'N');
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'SH1',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH1',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH2',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH3',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH4',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH5',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH6',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH7',vBusUnits,1);
EndIf;

    IF(DIMIX(sBU, vBusUnits ) = 0 & pBusAH = 6);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'SH1' , 'C');
    DimensionElementComponentAdd(sBU, 'SH1', sUnassignedBU|' '|'SH1', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH1' , 'C');
    DimensionElementComponentAdd(sBU, 'AH1', sUnassignedBU|' '|'AH1', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH2' , 'C');
    DimensionElementComponentAdd(sBU, 'AH2', sUnassignedBU|' '|'AH2', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH3' , 'C');
    DimensionElementComponentAdd(sBU, 'AH3', sUnassignedBU|' '|'AH3', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH4' , 'C');
    DimensionElementComponentAdd(sBU, 'AH4', sUnassignedBU|' '|'AH4', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH5' , 'C');
    DimensionElementComponentAdd(sBU, 'AH5', sUnassignedBU|' '|'AH5', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH6' , 'C');
    DimensionElementComponentAdd(sBU, 'AH6', sUnassignedBU|' '|'AH6', 1);
    ENDIF;

    IF(DIMIX(sBU, vBusUnits ) = 0 & pBusAH = 6);
    DimensionElementInsert(sBU, '',  vBusUnits, 'N');
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'SH1',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH1',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH2',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH3',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH4',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH5',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH6',vBusUnits,1);
EndIf;

    IF(DIMIX(sBU, vBusUnits ) = 0 & pBusAH = 5);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'SH1' , 'C');
    DimensionElementComponentAdd(sBU, 'SH1', sUnassignedBU|' '|'SH1', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH1' , 'C');
    DimensionElementComponentAdd(sBU, 'AH1', sUnassignedBU|' '|'AH1', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH2' , 'C');
    DimensionElementComponentAdd(sBU, 'AH2', sUnassignedBU|' '|'AH2', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH3' , 'C');
    DimensionElementComponentAdd(sBU, 'AH3', sUnassignedBU|' '|'AH3', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH4' , 'C');
    DimensionElementComponentAdd(sBU, 'AH4', sUnassignedBU|' '|'AH4', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH5' , 'C');
    DimensionElementComponentAdd(sBU, 'AH5', sUnassignedBU|' '|'AH5', 1);
    ENDIF;

    IF(DIMIX(sBU, vBusUnits ) = 0 & pBusAH = 5);
    DimensionElementInsert(sBU, '',  vBusUnits, 'N');
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'SH1',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH1',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH2',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH3',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH4',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH5',vBusUnits,1);
EndIf;

    IF(DIMIX(sBU, vBusUnits ) = 0 & pBusAH = 4);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'SH1' , 'C');
    DimensionElementComponentAdd(sBU, 'SH1', sUnassignedBU|' '|'SH1', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH1' , 'C');
    DimensionElementComponentAdd(sBU, 'AH1', sUnassignedBU|' '|'AH1', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH2' , 'C');
    DimensionElementComponentAdd(sBU, 'AH2', sUnassignedBU|' '|'AH2', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH3' , 'C');
    DimensionElementComponentAdd(sBU, 'AH3', sUnassignedBU|' '|'AH3', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH4' , 'C');
    DimensionElementComponentAdd(sBU, 'AH4', sUnassignedBU|' '|'AH4', 1);
    ENDIF;

    IF(DIMIX(sBU, vBusUnits ) = 0 & pBusAH = 4);
    DimensionElementInsert(sBU, '',  vBusUnits, 'N');
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'SH1',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH1',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH2',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH3',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH4',vBusUnits,1);
EndIf;
 
     IF(DIMIX(sBU, vBusUnits ) = 0 & pBusAH = 3);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'SH1' , 'C');
    DimensionElementComponentAdd(sBU, 'SH1', sUnassignedBU|' '|'SH1', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH1' , 'C');
    DimensionElementComponentAdd(sBU, 'AH1', sUnassignedBU|' '|'AH1', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH2' , 'C');
    DimensionElementComponentAdd(sBU, 'AH2', sUnassignedBU|' '|'AH2', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH3' , 'C');
    DimensionElementComponentAdd(sBU, 'AH3', sUnassignedBU|' '|'AH3', 1);
    ENDIF;

    IF(DIMIX(sBU, vBusUnits ) = 0 & pBusAH = 3);
    DimensionElementInsert(sBU, '',  vBusUnits, 'N');
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'SH1',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH1',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH2',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH3',vBusUnits,1);
EndIf;

     IF(DIMIX(sBU, vBusUnits ) = 0 & pBusAH = 2);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'SH1' , 'C');
    DimensionElementComponentAdd(sBU, 'SH1', sUnassignedBU|' '|'SH1', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH1' , 'C');
    DimensionElementComponentAdd(sBU, 'AH1', sUnassignedBU|' '|'AH1', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH2' , 'C');
    DimensionElementComponentAdd(sBU, 'AH2', sUnassignedBU|' '|'AH2', 1);
    ENDIF;

    IF(DIMIX(sBU, vBusUnits ) = 0 & pBusAH = 2);
    DimensionElementInsert(sBU, '',  vBusUnits, 'N');
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'SH1',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH1',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH2',vBusUnits,1);
EndIf;

     IF(DIMIX(sBU, vBusUnits ) = 0 & pBusAH = 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'SH1' , 'C');
    DimensionElementComponentAdd(sBU, 'SH1', sUnassignedBU|' '|'SH1', 1);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'AH1' , 'C');
    DimensionElementComponentAdd(sBU, 'AH1', sUnassignedBU|' '|'AH1', 1);
    ENDIF;

    IF(DIMIX(sBU, vBusUnits ) = 0 & pBusAH = 1);
    DimensionElementInsert(sBU, '',  vBusUnits, 'N');
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'SH1',vBusUnits,1);
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'AH1',vBusUnits,1);
EndIf;

     IF(DIMIX(sBU, vBusUnits ) = 0 & pBusAH = 0);
    DimensionElementInsert(sBU, '', sUnassignedBU|' '|'SH1' , 'C');
    DimensionElementComponentAdd(sBU, 'SH1', sUnassignedBU|' '|'SH1', 1);
    ENDIF;

    IF(DIMIX(sBU, vBusUnits ) = 0 & pBusAH = 0);
    DimensionElementInsert(sBU, '',  vBusUnits, 'N');
    DimensionElementComponentAdd(sBU, sUnassignedBU|' '|'SH1',vBusUnits,1);
EndIf;
 
 ################Add Hierarchy Attributes

IF(ELISPAR(sBU,sUnassignedBU|' '|'AH1',vBusUnits)=1);
       ATTRPUTS('yes',sBU,vBusUnits,'HierarchyStatus');
EndIf;


###########Update General Ledger
###########Update General Ledger

####################Balance Sheet
#BS 

IF(SUBST(vAccountNumber,1,1) @= '1' %
    SUBST(vAccountNumber,1,1) @= '2' %
    SUBST(vAccountNumber,1,1) @= '3');
   IF(DIMIX(sGL, vAccountNumber ) = 0 & pGLAH = 3);
    DimensionElementInsert(sGL, '', sUnassignedAcctBS|' '|'SH1' , 'C');
    DimensionElementComponentAdd(sGL, 'BS', sUnassignedAcctBS|' '|'SH1', 1);
    DimensionElementInsert(sGL, '', sUnassignedAcctBS|' '|'AH1' , 'C');
    DimensionElementComponentAdd(sGL, 'BS AH1', sUnassignedAcctBS|' '|'AH1', 1);
    DimensionElementInsert(sGL, '', sUnassignedAcctBS|' '|'AH2' , 'C');
    DimensionElementComponentAdd(sGL, 'BS AH2', sUnassignedAcctBS|' '|'AH2', 1);
    DimensionElementInsert(sGL, '', sUnassignedAcctBS|' '|'AH3' , 'C');
    DimensionElementComponentAdd(sGL, 'BS AH3', sUnassignedAcctBS|' '|'AH3', 1);
    ENDIF;

    IF(DIMIX(sGL, vAccountNumber ) = 0 & pGLAH = 3);
    DimensionElementInsert(sGL, '',  vAccountNumber, 'N');
    DimensionElementComponentAdd(sGL, sUnassignedAcctBS|' '|'SH1',vAccountNumber,1);
    DimensionElementComponentAdd(sGL, sUnassignedAcctBS|' '|'AH1',vAccountNumber,1);
    DimensionElementComponentAdd(sGL, sUnassignedAcctBS|' '|'AH2',vAccountNumber,1);
    DimensionElementComponentAdd(sGL, sUnassignedAcctBS|' '|'AH3',vAccountNumber,1);
EndIf;

     IF(DIMIX(sGL, vAccountNumber ) = 0 & pGLAH = 2);
    DimensionElementInsert(sGL, '', sUnassignedAcctBS|' '|'SH1' , 'C');
    DimensionElementComponentAdd(sGL, 'BS', sUnassignedAcctBS|' '|'SH1', 1);
    DimensionElementInsert(sGL, '', sUnassignedAcctBS|' '|'AH1' , 'C');
    DimensionElementComponentAdd(sGL, 'BS AH1', sUnassignedAcctBS|' '|'AH1', 1);
    DimensionElementInsert(sGL, '', sUnassignedAcct|' '|'AH2' , 'C');
    DimensionElementComponentAdd(sGL, 'BS AH2', sUnassignedAcctBS|' '|'AH2', 1);
    ENDIF;

    IF(DIMIX(sGL, vAccountNumber ) = 0 & pGLAH = 2);
    DimensionElementInsert(sGL, '',  vAccountNumber, 'N');
    DimensionElementComponentAdd(sGL, sUnassignedAcctBS|' '|'SH1',vAccountNumber,1);
    DimensionElementComponentAdd(sGL, sUnassignedAcctBS|' '|'AH1',vAccountNumber,1);
    DimensionElementComponentAdd(sGL, sUnassignedAcctBS|' '|'AH2',vAccountNumber,1);
EndIf;

     IF(DIMIX(sGL, vAccountNumber ) = 0 & pGLAH = 1);
    DimensionElementInsert(sGL, '', sUnassignedAcctBS|' '|'SH1' , 'C');
    DimensionElementComponentAdd(sGL, 'BS', sUnassignedAcctBS|' '|'SH1', 1);
    DimensionElementInsert(sGL, '', sUnassignedAcctBS|' '|'AH1' , 'C');
    DimensionElementComponentAdd(sGL, 'BS AH1', sUnassignedAcctBS|' '|'AH1', 1);
    ENDIF;

    IF(DIMIX(sGL, vAccountNumber ) = 0 & pGLAH = 1);
    DimensionElementInsert(sGL, '',  vAccountNumber, 'N');
    DimensionElementComponentAdd(sGL, sUnassignedAcctBS|' '|'SH1',vAccountNumber,1);
    DimensionElementComponentAdd(sGL, sUnassignedAcctBS|' '|'AH1',vAccountNumber,1);
EndIf;

     IF(DIMIX(sGL, vAccountNumber ) = 0 & pGLAH = 0);
    DimensionElementInsert(sGL, '', sUnassignedAcctBS|' '|'SH1' , 'C');
    DimensionElementComponentAdd(sGL, 'BS', sUnassignedAcctBS|' '|'SH1', 1);
    ENDIF;

    IF(DIMIX(sGL, vAccountNumber ) = 0 & pGLAH = 0);
    DimensionElementInsert(sGL, '',  vAccountNumber, 'N');
    DimensionElementComponentAdd(sGL, sUnassignedAcctBS|' '|'SH1',vAccountNumber,1);
EndIf;
EndIf;
####################PNL
#PL

IF(SUBST(vAccountNumber,1,1) @= '4' %
    SUBST(vAccountNumber,1,1) @= '5' %
    SUBST(vAccountNumber,1,1) @= '6' %
    SUBST(vAccountNumber,1,1) @= '7' %
    SUBST(vAccountNumber,1,1) @= '8' %
    SUBST(vAccountNumber,1,1) @= '9');

  IF(DIMIX(sGL, vAccountNumber ) = 0 & pGLAH = 3);
    DimensionElementInsert(sGL, '', sUnassignedAcctPL|' '|'SH1' , 'C');
    DimensionElementComponentAdd(sGL, 'PL', sUnassignedAcctPL|' '|'SH1', 1);
    DimensionElementInsert(sGL, '', sUnassignedAcctPL|' '|'AH1' , 'C');
    DimensionElementComponentAdd(sGL, 'PL AH1', sUnassignedAcctPL|' '|'AH1', 1);
    DimensionElementInsert(sGL, '', sUnassignedAcctPL|' '|'AH2' , 'C');
    DimensionElementComponentAdd(sGL, 'PL AH2', sUnassignedAcctPL|' '|'AH2', 1);
    DimensionElementInsert(sGL, '', sUnassignedAcctPL|' '|'AH3' , 'C');
    DimensionElementComponentAdd(sGL, 'PL AH3', sUnassignedAcctPL|' '|'AH3', 1);
    ENDIF;

    IF(DIMIX(sGL, vAccountNumber ) = 0 & pGLAH = 3);
    DimensionElementInsert(sGL, '',  vAccountNumber, 'N');
    DimensionElementComponentAdd(sGL, sUnassignedAcctPL|' '|'SH1',vAccountNumber,1);
    DimensionElementComponentAdd(sGL, sUnassignedAcctPL|' '|'AH1',vAccountNumber,1);
    DimensionElementComponentAdd(sGL, sUnassignedAcctPL|' '|'AH2',vAccountNumber,1);
    DimensionElementComponentAdd(sGL, sUnassignedAcctPL|' '|'AH3',vAccountNumber,1);
EndIf;

     IF(DIMIX(sGL, vAccountNumber ) = 0 & pGLAH = 2);
    DimensionElementInsert(sGL, '', sUnassignedAcctPL|' '|'SH1' , 'C');
    DimensionElementComponentAdd(sGL, 'PL', sUnassignedAcctPL|' '|'SH1', 1);
    DimensionElementInsert(sGL, '', sUnassignedAcctPL|' '|'AH1' , 'C');
    DimensionElementComponentAdd(sGL, 'PL AH1', sUnassignedAcctPL|' '|'AH1', 1);
    DimensionElementInsert(sGL, '', sUnassignedAcctPL|' '|'AH2' , 'C');
    DimensionElementComponentAdd(sGL, 'PL AH2', sUnassignedAcctPL|' '|'AH2', 1);
    ENDIF;

    IF(DIMIX(sGL, vAccountNumber ) = 0 & pGLAH = 2);
    DimensionElementInsert(sGL, '',  vAccountNumber, 'N');
    DimensionElementComponentAdd(sGL, sUnassignedAcctPL|' '|'SH1',vAccountNumber,1);
    DimensionElementComponentAdd(sGL, sUnassignedAcctPL|' '|'AH1',vAccountNumber,1);
    DimensionElementComponentAdd(sGL, sUnassignedAcctPL|' '|'AH2',vAccountNumber,1);
EndIf;

     IF(DIMIX(sGL, vAccountNumber ) = 0 & pGLAH = 1);
    DimensionElementInsert(sGL, '', sUnassignedAcctPL|' '|'SH1' , 'C');
    DimensionElementComponentAdd(sGL, 'PL', sUnassignedAcctPL|' '|'SH1', 1);
    DimensionElementInsert(sGL, '', sUnassignedAcctPL|' '|'AH1' , 'C');
    DimensionElementComponentAdd(sGL, 'PL AH1', sUnassignedAcctPL|' '|'AH1', 1);
    ENDIF;

    IF(DIMIX(sGL, vAccountNumber ) = 0 & pGLAH = 1);
    DimensionElementInsert(sGL, '',  vAccountNumber, 'N');
    DimensionElementComponentAdd(sGL, sUnassignedAcctPL|' '|'SH1',vAccountNumber,1);
    DimensionElementComponentAdd(sGL, sUnassignedAcctPL|' '|'AH1',vAccountNumber,1);
EndIf;

     IF(DIMIX(sGL, vAccountNumber ) = 0 & pGLAH = 0);
    DimensionElementInsert(sGL, '', sUnassignedAcctPL|' '|'SH1' , 'C');
    DimensionElementComponentAdd(sGL, 'PL', sUnassignedAcctPL|' '|'SH1', 1);
    ENDIF;

    IF(DIMIX(sGL, vAccountNumber ) = 0 & pGLAH = 0);
    DimensionElementInsert(sGL, '',  vAccountNumber, 'N');
    DimensionElementComponentAdd(sGL, sUnassignedAcctPL|' '|'SH1',vAccountNumber,1);
EndIf;
EndIf;
 
####STATISTICS
#ST
IF(SUBST(vAccountNumber,1,1) @<> '1' %
    SUBST(vAccountNumber,1,1) @<> '2' %
    SUBST(vAccountNumber,1,1) @<> '3' %
    SUBST(vAccountNumber,1,1) @<> '4' %
    SUBST(vAccountNumber,1,1) @<> '5' %
    SUBST(vAccountNumber,1,1) @<> '6' %
    SUBST(vAccountNumber,1,1) @<> '7' %
    SUBST(vAccountNumber,1,1) @<> '8' %
    SUBST(vAccountNumber,1,1) @<> '9');

 IF(DIMIX(sGL, vAccountNumber ) = 0 & pGLAH = 3);
    DimensionElementInsert(sGL, '', sUnassignedAcctST|' '|'SH1' , 'C');
    DimensionElementComponentAdd(sGL, 'ST', sUnassignedAcctST|' '|'SH1', 1);
    DimensionElementInsert(sGL, '', sUnassignedAcctST|' '|'AH1' , 'C');
    DimensionElementComponentAdd(sGL, 'ST AH1', sUnassignedAcctST|' '|'AH1', 1);
    DimensionElementInsert(sGL, '', sUnassignedAcctST|' '|'AH2' , 'C');
    DimensionElementComponentAdd(sGL, 'ST AH2', sUnassignedAcctST|' '|'AH2', 1);
    DimensionElementInsert(sGL, '', sUnassignedAcctST|' '|'AH3' , 'C');
    DimensionElementComponentAdd(sGL, 'ST AH3', sUnassignedAcctST|' '|'AH3', 1);
    ENDIF;

    IF(DIMIX(sGL, vAccountNumber ) = 0 & pGLAH = 3);
    DimensionElementInsert(sGL, '',  vAccountNumber, 'N');
    DimensionElementComponentAdd(sGL, sUnassignedAcctST|' '|'SH1',vAccountNumber,1);
    DimensionElementComponentAdd(sGL, sUnassignedAcctST|' '|'AH1',vAccountNumber,1);
    DimensionElementComponentAdd(sGL, sUnassignedAcctST|' '|'AH2',vAccountNumber,1);
    DimensionElementComponentAdd(sGL, sUnassignedAcctST|' '|'AH3',vAccountNumber,1);
EndIf;

     IF(DIMIX(sGL, vAccountNumber ) = 0 & pGLAH = 2);
    DimensionElementInsert(sGL, '', sUnassignedAcctST|' '|'SH1' , 'C');
    DimensionElementComponentAdd(sGL, 'ST', sUnassignedAcctST|' '|'SH1', 1);
    DimensionElementInsert(sGL, '', sUnassignedAcctST|' '|'AH1' , 'C');
    DimensionElementComponentAdd(sGL, 'ST AH1', sUnassignedAcctST|' '|'AH1', 1);
    DimensionElementInsert(sGL, '', sUnassignedAcctST|' '|'AH2' , 'C');
    DimensionElementComponentAdd(sGL, 'ST AH2', sUnassignedAcctST|' '|'AH2', 1);
    ENDIF;

    IF(DIMIX(sGL, vAccountNumber ) = 0 & pGLAH = 2);
    DimensionElementInsert(sGL, '',  vAccountNumber, 'N');
    DimensionElementComponentAdd(sGL, sUnassignedAcctST|' '|'SH1',vAccountNumber,1);
    DimensionElementComponentAdd(sGL, sUnassignedAcctST|' '|'AH1',vAccountNumber,1);
    DimensionElementComponentAdd(sGL, sUnassignedAcctST|' '|'AH2',vAccountNumber,1);
EndIf;

     IF(DIMIX(sGL, vAccountNumber ) = 0 & pGLAH = 1);
    DimensionElementInsert(sGL, '', sUnassignedAcctST|' '|'SH1' , 'C');
    DimensionElementComponentAdd(sGL, 'ST', sUnassignedAcctST|' '|'SH1', 1);
    DimensionElementInsert(sGL, '', sUnassignedAcctST|' '|'AH1' , 'C');
    DimensionElementComponentAdd(sGL, 'ST AH1', sUnassignedAcctST|' '|'AH1', 1);
    ENDIF;

    IF(DIMIX(sGL, vAccountNumber ) = 0 & pGLAH = 1);
    DimensionElementInsert(sGL, '',  vAccountNumber, 'N');
    DimensionElementComponentAdd(sGL, sUnassignedAcctST|' '|'SH1',vAccountNumber,1);
    DimensionElementComponentAdd(sGL, sUnassignedAcctST|' '|'AH1',vAccountNumber,1);
EndIf;

     IF(DIMIX(sGL, vAccountNumber ) = 0 & pGLAH = 0);
    DimensionElementInsert(sGL, '', sUnassignedAcctST|' '|'SH1' , 'C');
    DimensionElementComponentAdd(sGL, 'ST', sUnassignedAcctST|' '|'SH1', 1);
    ENDIF;

    IF(DIMIX(sGL, vAccountNumber ) = 0 & pGLAH = 0);
    DimensionElementInsert(sGL, '',  vAccountNumber, 'N');
    DimensionElementComponentAdd(sGL, sUnassignedAcctST|' '|'SH1',vAccountNumber,1);
EndIf;
EndIf;

###########Update Company

IF(DIMIX(sCO, vCompany ) = 0);
  DimensionElementInsert(sCO, '', sUnassignedCompany, 'C');  
  DimensionElementComponentAdd(sCO, 'All Companies',sUnassignedCompany, 1);
EndIf;
IF(DIMIX(sCO, vCompany ) = 0);
  DimensionElementInsert(sCO,'',vCompany,'n');
  DimensionElementComponentAdd(sCO, sUnassignedCompany,vCompany, 1);

ENDIF;

###########Update Company

IF(DIMIX(sCO, vCompany ) = 0);
  DimensionElementInsert(sCO, '', sUnassignedCompany, 'C');  
  DimensionElementComponentAdd(sCO, 'All Companies',sUnassignedCompany, 1);
EndIf;
IF(DIMIX(sCO, vCompany ) = 0);
  DimensionElementInsert(sCO,'',vCompany,'n');
  DimensionElementComponentAdd(sCO, sUnassignedCompany,vCompany, 1);

ENDIF;

###########Update SubAccount

     IF(DIMIX(sSA, cTrimSubAccountNumber ) = 0 & pSubAH = 1);
    DimensionElementInsert(sSA, '', sUnassignedSub|' '|'SH1' , 'C');
    DimensionElementComponentAdd(sSA, 'SH1', sUnassignedSub|' '|'SH1', 1);
    DimensionElementInsert(sSA, '', sUnassignedSub|' '|'AH1' , 'C');
    DimensionElementComponentAdd(sSA, 'AH1', sUnassignedSub|' '|'AH1', 1);
    ENDIF;

    IF(DIMIX(sSA, cTrimSubAccountNumber ) = 0 & pSubAH = 1);
    DimensionElementInsert(sSA, '',  cTrimSubAccountNumber, 'N');
    DimensionElementComponentAdd(sSA, sUnassignedSub|' '|'SH1',cTrimSubAccountNumber,1);
    DimensionElementComponentAdd(sSA, sUnassignedSub|' '|'AH1',cTrimSubAccountNumber,1);
EndIf;

     IF(DIMIX(sSA, cTrimSubAccountNumber ) = 0 & pSubAH = 0);
    DimensionElementInsert(sSA, '', sUnassignedSub|' '|'SH1' , 'C');
    DimensionElementComponentAdd(sSA, 'SH1', sUnassignedSub|' '|'SH1', 1);
    ENDIF;

    IF(DIMIX(sSA, cTrimSubAccountNumber ) = 0 & pSubAH = 0);
    DimensionElementInsert(sSA, '',  cTrimSubAccountNumber, 'N');
    DimensionElementComponentAdd(sSA, sUnassignedSub|' '|'SH1',cTrimSubAccountNumber,1);
ENDIF;

###########Update SubLedger

     IF(DIMIX(sSubLdg, vSubLedger ) = 0 & pSubLedgerAH = 1);
    DimensionElementInsert(sSubLdg, '', sUnassignedSubLd|' '|'SH1' , 'C');
    DimensionElementComponentAdd(sSubLdg, 'SH1', sUnassignedSubLd|' '|'SH1', 1);
    DimensionElementInsert(sSubLdg, '', sUnassignedSubLd|' '|'AH1' , 'C');
    DimensionElementComponentAdd(sSubLdg, 'AH1', sUnassignedSubLd|' '|'AH1', 1);
    ENDIF;

    IF(DIMIX(sSubLdg, vSubLedger ) = 0 & pSubLedgerAH = 1);
    DimensionElementInsert(sSubLdg, '',  vSubLedger, 'N');
    DimensionElementComponentAdd(sSubLdg, sUnassignedSubLd|' '|'SH1',vSubLedger,1);
    DimensionElementComponentAdd(sSubLdg, sUnassignedSubLd|' '|'AH1',vSubLedger,1);

EndIf;

     IF(DIMIX(sSubLdg, vSubLedger ) = 0 & pSubLedgerAH = 0);
    DimensionElementInsert(sSubLdg, '', sUnassignedSubLd|' '|'SH1' , 'C');
    DimensionElementComponentAdd(sSubLdg, 'SH1', sUnassignedSubLd|' '|'SH1', 1);
    ENDIF;

    IF(DIMIX(sSubLdg, vSubLedger ) = 0 & pSubLedgerAH = 0);
    DimensionElementInsert(sSubLdg, '',  vSubLedger, 'N');
    DimensionElementComponentAdd(sSubLdg, sUnassignedSubLd|' '|'SH1',vSubLedger,1);
EndIf;




###########Update Vendor

#######Per meeting with Cindy and Jenn Oct 2017 we will not update Vendor. We will load data to NA and send a message
If (1=1);
     IF(DIMIX(sVendor, vVendor ) = 0 & pVendorAH = 1);
       IF(DIMIX(sVendor, 'NA' ) = 0); 
           DimensionElementInsert(sVendor, '', 'NA', 'N');
           DimensionElementComponentAdd(sVendor, 'SH1', 'NA', 1);
           DimensionElementInsert(sVendor, '', 'NA'|' '|'AH1' , 'N');
           DimensionElementComponentAdd(sVendor, 'AH1', 'NA'|' '|'AH1', 1);
       ENDIF;
     ENDIF;

     IF(DIMIX(sVendor, vVendor ) = 0 & pVendorAH = 0);
       IF(DIMIX(sVendor, 'NA' ) = 0 );
           DimensionElementInsert(sVendor, '', 'NA', 'N');
           DimensionElementComponentAdd(sVendor, 'SH1', 'NA', 1);
       ENDIF;
    ENDIF;
  ENDIF;
ENDIF;



###############################if pDebut is set to 1 ASCII  OUT

If( pDebug >=1 );
   ASCIIOUTPUT (sDebugFile, 'Review Version Elements.','Versions_PM',vVersion);
   ASCIIOUTPUT (sDebugFile, 'Review Year Elements.','Fiscal Year',vYear);
   ASCIIOUTPUT (sDebugFile, 'Review BusUnits Elements.','BusUnits',vBusUnits);
   ASCIIOUTPUT (sDebugFile, 'Review GL_Accounts Elements.','GL_Accounts',vAccountNumber);
   ASCIIOUTPUT (sDebugFile, 'Review SubAccounts Elements.','SubAccounts',cTrimSubAccountNumber);
   ASCIIOUTPUT (sDebugFile, 'Review Company Elements.','Company',vCompany);
   ASCIIOUTPUT (sDebugFile, 'Review SubLedger Elements.','SubLedger',vSubLedger);
   ASCIIOUTPUT (sDebugFile, 'Review Vendor Elements.','Vendor',vVendor);
   ASCIIOUTPUT (sDebugFile, 'Review CurrencyPM Elements.','Currency_PM',cCurrency);
   ASCIIOUTPUT (sDebugFile, 'Review Detail Measure Elements.','Detail Measures',cMeasure);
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
































574,405

#****Begin: Generated Statements***
sSubType =
CELLGETS('Global Control','Client SubAcct Type', 'String');
cTrimSubAccountNumber=
IF(sSubType @= 'Sub',
Subst(vAccountNumberSource,8,3 ),
'NA');
vAccountNumber=
IF(sSubType @= 'Sub',
Subst(vAccountNumberSource,1,6 ),
vAccountNumberSource);
#****End: Generated Statements****




#######################################Continue Debug

If( pDebug >=1 );
   #Set Debug File
   sDebugFile = cDebugFile | 'Data.debug';
EndIf;

######Set Record Counter
nRecordProcessedCount = nRecordProcessedCount +1;
 
cTimeStamp2 = NumberToString(Now());


#####################################################################Add Creation Date to Elements

sDateAdd = TimST(Now,'\M\D\Y'); 
IF(DIMIX(sBU,sUnassignedBU|' '|'SH1')<>0);
  IF(ATTRS(sBU,vBusUnits,sDateAttr)@=' ');
   IF( ELISPAR(sBU,sUnassignedBU|' '|'SH1',vBusUnits)=1);
    AttrPutS(sDateAdd,sBU,vBusUnits,sDateAttr );
   EndIf;
  EndIf;
EndIf;

IF(DIMIX(sGL,sUnassignedAcctBS|' '|'SH1')<>0);
 IF(ATTRS(sGL,vAccountNumber,sDateAttr)@=' ');
   IF( ELISPAR(sGL,sUnassignedAcctBS|' '|'SH1',vAccountNumber)=1);
    AttrPutS(sDateAdd,sGL,vAccountNumber,sDateAttr );
   EndIf;
  EndIf;
EndIf;

IF(DIMIX(sGL,sUnassignedAcctPL|' '|'SH1')<>0);
 IF(ATTRS(sGL,vAccountNumber,sDateAttr)@=' ');
   IF( ELISPAR(sGL,sUnassignedAcctPL|' '|'SH1',vAccountNumber)=1);
    AttrPutS(sDateAdd,sGL,vAccountNumber,sDateAttr );
   EndIf;
  EndIf;
EndIf;

IF(DIMIX(sGL,sUnassignedAcctST|' '|'SH1')<>0);
 IF(ATTRS(sGL,vAccountNumber,sDateAttr)@=' ');
   IF( ELISPAR(sGL,sUnassignedAcctST|' '|'SH1',vAccountNumber)=1);
    AttrPutS(sDateAdd,sGL,vAccountNumber,sDateAttr );
   EndIf;
  EndIf;
EndIf;


IF(DIMIX(sCO,sUnassignedCompany)<>0);
   IF(ATTRS(sCO,vCompany,sDateAttr)@=' ');
     IF( ELISPAR(sCO,sUnassignedCompany,vCompany)=1);
        AttrPutS(sDateAdd,sCO,vCompany,sDateAttr );
    EndIf;
   EndIf;
EndIf;

IF(DIMIX(sSA,sUnassignedSub|' '|'SH1')<>0);
   IF(ATTRS(sSA,cTrimSubAccountNumber,sDateAttr)@=' ');
       IF( ELISPAR(sSA,sUnassignedSub|' '|'SH1',cTrimSubAccountNumber)=1);
          AttrPutS(sDateAdd,sSA,cTrimSubAccountNumber,sDateAttr );
       EndIf;
    EndIf;
EndIf;

IF(DIMIX(sSubLdg,sUnassignedSubLd|' '|'SH1')<>0);
   IF(ATTRS(sSubLdg,vSubLedger,sDateAttr)@=' ');
      IF( ELISPAR(sSubLdg,sUnassignedSubLd|' '|'SH1',vSubLedger)=1);
          AttrPutS(sDateAdd,sSubLdg,vSubLedger,sDateAttr );
      EndIf;
    EndIf;
EndIf;

#######Per meeting with Cindy and Jenn Oct 2017 we will not update Vendor.  The process will error.
IF(1=0);
IF(DIMIX(sVendor,sUnassignedVend|' '|'SH1')<>0);
   IF(ATTRS(sVendor,vVendor,sDateAttr)@=' ');
      IF( ELISPAR(sVendor,sUnassignedVend|' '|'SH1',vVendor)=1);
         AttrPutS(sDateAdd,sVendor,vVendor,sDateAttr );
     EndIf;
    EndIf;
EndIf;
EndIf;



##################################################################################################Add Unassigned Parent Attribute
#This is for dimenison management.  When the hierarchy is rebuilt the parents be updated as unassigned if the end user does not change them.

###########################################################BusUnits

IF(DIMIX(sBU,sUnassignedBU|' '|'SH1')<>0);
   IF( ELISPAR(sBU,sUnassignedBU|' '|'SH1',vBusUnits)=1);
    AttrPutS(sUnassignedBU|' '|'SH1',sBU,vBusUnits,'SH1Parent1' );
  EndIf;
EndIf;

IF(DIMIX(sBU,sUnassignedBU|' '|'AH1')<>0);
   IF( ELISPAR(sBU,sUnassignedBU|' '|'AH1',vBusUnits)=1);
    AttrPutS(sUnassignedBU|' '|'AH1',sBU,vBusUnits,'AH1Parent1' );
   EndIf;
EndIf;

IF(DIMIX(sBU,sUnassignedBU|' '|'AH2')<>0);
   IF( ELISPAR(sBU,sUnassignedBU|' '|'AH2',vBusUnits)=1);
    AttrPutS(sUnassignedBU|' '|'AH2',sBU,vBusUnits,'AH2Parent1' );
  EndIf;
EndIf;

IF(DIMIX(sBU,sUnassignedBU|' '|'AH3')<>0);
   IF( ELISPAR(sBU,sUnassignedBU|' '|'AH3',vBusUnits)=1);
    AttrPutS(sUnassignedBU|' '|'AH3',sBU,vBusUnits,'AH3Parent1' );
  EndIf;
EndIf;

IF(DIMIX(sBU,sUnassignedBU|' '|'AH4')<>0);
   IF( ELISPAR(sBU,sUnassignedBU|' '|'AH4',vBusUnits)=1);
    AttrPutS(sUnassignedBU|' '|'AH4',sBU,vBusUnits,'AH4Parent1' );
  EndIf;
EndIf;

IF(DIMIX(sBU,sUnassignedBU|' '|'AH5')<>0);
   IF( ELISPAR(sBU,sUnassignedBU|' '|'AH5',vBusUnits)=1);
    AttrPutS(sUnassignedBU|' '|'AH5',sBU,vBusUnits,'AH5Parent1' );
  EndIf;
EndIf;

IF(DIMIX(sBU,sUnassignedBU|' '|'AH6')<>0);
   IF( ELISPAR(sBU,sUnassignedBU|' '|'AH6',vBusUnits)=1);
    AttrPutS(sUnassignedBU|' '|'AH6',sBU,vBusUnits,'AH6Parent1' );
   EndIf;
EndIf;

IF(DIMIX(sBU,sUnassignedBU|' '|'AH7')<>0);
   IF( ELISPAR(sBU,sUnassignedBU|' '|'AH7',vBusUnits)=1);
    AttrPutS(sUnassignedBU|' '|'AH7',sBU,vBusUnits,'AH7Parent1' );
   EndIf;
EndIf;

IF(DIMIX(sBU,sUnassignedBU|' '|'AH8')<>0);
   IF( ELISPAR(sBU,sUnassignedBU|' '|'AH8',vBusUnits)=1);
    AttrPutS(sUnassignedBU|' '|'AH8',sBU,vBusUnits,'AH8Parent1' );
  EndIf;
EndIf;

IF(DIMIX(sBU,sUnassignedBU|' '|'AH9')<>0);
   IF( ELISPAR(sBU,sUnassignedBU|' '|'AH9',vBusUnits)=1);
    AttrPutS(sUnassignedBU|' '|'AH9',sBU,vBusUnits,'AH9Parent1' );
   EndIf;
EndIf;

IF(DIMIX(sBU,sUnassignedBU|' '|'AH10')<>0);
   IF( ELISPAR(sBU,sUnassignedBU|' '|'AH10',vBusUnits)=1);
    AttrPutS(sUnassignedBU|' '|'AH10',sBU,vBusUnits,'AH10Parent1' );
   EndIf;
EndIf;



###########################################################################GL

###Balance Sheet

IF(DIMIX(sGL,sUnassignedAcctBS|' '|'SH1')<>0);
   IF( ELISPAR(sGL,sUnassignedAcctBS|' '|'SH1',vAccountNumber)=1);
    AttrPutS(sUnassignedAcctBS|' '|'SH1',sGL,vAccountNumber,'SH1Parent1' );
  EndIf;
EndIf;

IF(DIMIX(sGL,sUnassignedAcctBS|' '|'AH1')<>0);
   IF( ELISPAR(sGL,sUnassignedAcctBS|' '|'AH1',vAccountNumber)=1);
    AttrPutS(sUnassignedAcctBS|' '|'AH1',sGL,vAccountNumber,'AH1Parent1' );
   EndIf;
EndIf;

IF(DIMIX(sGL,sUnassignedAcctBS|' '|'AH2')<>0);
   IF( ELISPAR(sGL,sUnassignedAcctBS|' '|'AH2',vAccountNumber)=1);
    AttrPutS(sUnassignedAcctBS|' '|'AH2',sGL,vAccountNumber,'AH2Parent1' );
  EndIf;
EndIf;

IF(DIMIX(sGL,sUnassignedAcctBS|' '|'AH3')<>0);
   IF( ELISPAR(sGL,sUnassignedAcctBS|' '|'AH3',vAccountNumber)=1);
    AttrPutS(sUnassignedAcctBS|' '|'AH3',sGL,vAccountNumber,'AH3Parent1' );
  EndIf;
EndIf;

IF(DIMIX(sGL,sUnassignedAcctBS|' '|'AH4')<>0);
   IF( ELISPAR(sGL,sUnassignedAcctBS|' '|'AH4',vAccountNumber)=1);
    AttrPutS(sUnassignedAcctBS|' '|'AH4',sGL,vAccountNumber,'AH4Parent1' );
  EndIf;
EndIf;
 
###PNL

IF(DIMIX(sGL,sUnassignedAcctPL|' '|'SH1')<>0);
   IF( ELISPAR(sGL,sUnassignedAcctPL|' '|'SH1',vAccountNumber)=1);
    AttrPutS(sUnassignedAcctPL|' '|'SH1',sGL,vAccountNumber,'SH1Parent1' );
  EndIf;
EndIf;

IF(DIMIX(sGL,sUnassignedAcctPL|' '|'AH1')<>0);
   IF( ELISPAR(sGL,sUnassignedAcctPL|' '|'AH1',vAccountNumber)=1);
    AttrPutS(sUnassignedAcctPL|' '|'AH1',sGL,vAccountNumber,'AH1Parent1' );
   EndIf;
EndIf;

IF(DIMIX(sGL,sUnassignedAcctPL|' '|'AH2')<>0);
   IF( ELISPAR(sGL,sUnassignedAcctPL|' '|'AH2',vAccountNumber)=1);
    AttrPutS(sUnassignedAcctPL|' '|'AH2',sGL,vAccountNumber,'AH2Parent1' );
  EndIf;
EndIf;

IF(DIMIX(sGL,sUnassignedAcctPL|' '|'AH3')<>0);
   IF( ELISPAR(sGL,sUnassignedAcctPL|' '|'AH3',vAccountNumber)=1);
    AttrPutS(sUnassignedAcctPL|' '|'AH3',sGL,vAccountNumber,'AH3Parent1' );
  EndIf;
EndIf;

IF(DIMIX(sGL,sUnassignedAcctPL|' '|'AH4')<>0);
   IF( ELISPAR(sGL,sUnassignedAcctPL|' '|'AH4',vAccountNumber)=1);
    AttrPutS(sUnassignedAcctPL|' '|'AH4',sGL,vAccountNumber,'AH4Parent1' );
  EndIf;
EndIf;


###Statistical
IF(DIMIX(sGL,sUnassignedAcctST|' '|'SH1')<>0);
   IF( ELISPAR(sGL,sUnassignedAcctST|' '|'SH1',vAccountNumber)=1);
    AttrPutS(sUnassignedAcctST|' '|'SH1',sGL,vAccountNumber,'SH1Parent1' );
  EndIf;
EndIf;

IF(DIMIX(sGL,sUnassignedAcctST|' '|'AH1')<>0);
   IF( ELISPAR(sGL,sUnassignedAcctST|' '|'AH1',vAccountNumber)=1);
    AttrPutS(sUnassignedAcctST|' '|'AH1',sGL,vAccountNumber,'AH1Parent1' );
   EndIf;
EndIf;

IF(DIMIX(sGL,sUnassignedAcctST|' '|'AH2')<>0);
   IF( ELISPAR(sGL,sUnassignedAcctST|' '|'AH2',vAccountNumber)=1);
    AttrPutS(sUnassignedAcctST|' '|'AH2',sGL,vAccountNumber,'AH2Parent1' );
  EndIf;
EndIf;

IF(DIMIX(sGL,sUnassignedAcctST|' '|'AH3')<>0);
   IF( ELISPAR(sGL,sUnassignedAcctST|' '|'AH3',vAccountNumber)=1);
    AttrPutS(sUnassignedAcctST|' '|'AH3',sGL,vAccountNumber,'AH3Parent1' );
  EndIf;
EndIf;

IF(DIMIX(sGL,sUnassignedAcctST|' '|'AH4')<>0);
   IF( ELISPAR(sGL,sUnassignedAcctST|' '|'AH4',vAccountNumber)=1);
    AttrPutS(sUnassignedAcctST|' '|'AH4',sGL,vAccountNumber,'AH4Parent1' );
  EndIf;
EndIf;

########################################################################################Company

IF(DIMIX(sCO,sUnassignedCompany|' '|'SH1')<>0);
   IF( ELISPAR(sCO,sUnassignedCompany,vCompany)=1);
    AttrPutS(sUnassignedCompany,sCO,vCompany,'All Companies' );
  EndIf;
EndIf;

###############################################################################SubAccount
IF(DIMIX(sSA,sUnassignedSub|' '|'SH1')<>0);
   IF( ELISPAR(sSA,sUnassignedSub|' '|'SH1',cTrimSubAccountNumber)=1);
    AttrPutS(sUnassignedSub|' '|'SH1',sSA,cTrimSubAccountNumber,'SH1Parent1' );
  EndIf;
EndIf;

IF(DIMIX(sSA,sUnassignedSub|' '|'AH1')<>0);
   IF( ELISPAR(sSA,sUnassignedSub|' '|'AH1',cTrimSubAccountNumber)=1);
    AttrPutS(sUnassignedSub|' '|'SH1',sSA,cTrimSubAccountNumber,'AH1Parent1' );
  EndIf;
EndIf;




####################################################################################SubLedger

IF(DIMIX(sBU,sUnassignedBU|' '|'SH1')<>0);
   IF( ELISPAR(sBU,sUnassignedBU|' '|'SH1',vBusUnits)=1);
    AttrPutS(sUnassignedBU|' '|'SH1',sBU,vBusUnits,'SH1Parent1' );
  EndIf;
EndIf;


########Vendor
########Per meeting with Cindy and Jenn Oct 2017 we will not update Vendor.  The process will error.

#################################################Update Numeric Data

#New cube order
#DB('Opex Detail Cube',!Versions_PM,!Currency_PM,!Fiscal Years,!Fiscal Months,!Company,!SubAccounts,!GL_Accounts,!Subledger,!BusUnits,!Vendor,!Detail Measures)
#New Code with variables
#(cCube,vVersion,cCurrency,vYear,'M01',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure)




IF( pDebug <= 1 );
   IF(CELLISUPDATEABLE(cCube,vVersion,cCurrency,vYear,'M01',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure)=1);
      NCellOldValueM01= CellGetN (cCube,vVersion,cCurrency,vYear,'M01',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure);
       CellPutN(nM01+NCellOldValueM01, cCube,vVersion,cCurrency,vYear,'M01',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure);
    EndIf;

    IF(CELLISUPDATEABLE(cCube,vVersion,cCurrency,vYear,'M02',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure)=1);
      NCellOldValueM02= CellGetN (cCube,vVersion,cCurrency,vYear,'M02',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure);
       CellPutN(nM02+NCellOldValueM02, cCube,vVersion,cCurrency,vYear,'M02',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure);
    EndIf;

    IF(CELLISUPDATEABLE(cCube,vVersion,cCurrency,vYear,'M03',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure)=1);
      NCellOldValueM03= CellGetN (cCube,vVersion,cCurrency,vYear,'M03',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure);
       CellPutN(nM03+NCellOldValueM03, cCube,vVersion,cCurrency,vYear,'M03',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure);
    EndIf;

    IF(CELLISUPDATEABLE(cCube,vVersion,cCurrency,vYear,'M04',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure)=1);
      NCellOldValueM04= CellGetN (cCube,vVersion,cCurrency,vYear,'M04',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure);
       CellPutN(nM04+NCellOldValueM04, cCube,vVersion,cCurrency,vYear,'M04',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure);
    EndIf;

    IF(CELLISUPDATEABLE(cCube,vVersion,cCurrency,vYear,'M05',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure)=1);
      NCellOldValueM05= CellGetN (cCube,vVersion,cCurrency,vYear,'M05',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure);
       CellPutN(nM05+NCellOldValueM05, cCube,vVersion,cCurrency,vYear,'M05',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure);
    EndIf;

    IF(CELLISUPDATEABLE(cCube,vVersion,cCurrency,vYear,'M06',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure)=1);
      NCellOldValueM06= CellGetN (cCube,vVersion,cCurrency,vYear,'M06',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure);
       CellPutN(nM06+NCellOldValueM06, cCube,vVersion,cCurrency,vYear,'M06',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure);
    EndIf;

    IF(CELLISUPDATEABLE(cCube,vVersion,cCurrency,vYear,'M07',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure)=1);
      NCellOldValueM07= CellGetN (cCube,vVersion,cCurrency,vYear,'M07',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure);
       CellPutN(nM07+NCellOldValueM07, cCube,vVersion,cCurrency,vYear,'M07',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure);
    EndIf;

    IF(CELLISUPDATEABLE(cCube,vVersion,cCurrency,vYear,'M08',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure)=1);
      NCellOldValueM08= CellGetN (cCube,vVersion,cCurrency,vYear,'M08',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure);
       CellPutN(nM08+NCellOldValueM08, cCube,vVersion,cCurrency,vYear,'M08',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure);
    EndIf;

    IF(CELLISUPDATEABLE(cCube,vVersion,cCurrency,vYear,'M09',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure)=1);
      NCellOldValueM09= CellGetN (cCube,vVersion,cCurrency,vYear,'M09',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure);
       CellPutN(nM09+NCellOldValueM09, cCube,vVersion,cCurrency,vYear,'M09',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure);
    EndIf;

    IF(CELLISUPDATEABLE(cCube,vVersion,cCurrency,vYear,'M10',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure)=1);
      NCellOldValueM10= CellGetN (cCube,vVersion,cCurrency,vYear,'M10',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure);
       CellPutN(nM10+NCellOldValueM10, cCube,vVersion,cCurrency,vYear,'M10',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure);
    EndIf;

    IF(CELLISUPDATEABLE(cCube,vVersion,cCurrency,vYear,'M11',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure)=1);
      NCellOldValueM11= CellGetN (cCube,vVersion,cCurrency,vYear,'M11',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure);
       CellPutN(nM11+NCellOldValueM11, cCube,vVersion,cCurrency,vYear,'M11',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure);
    EndIf;

    IF(CELLISUPDATEABLE(cCube,vVersion,cCurrency,vYear,'M12',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure)=1);
      NCellOldValueM12= CellGetN (cCube,vVersion,cCurrency,vYear,'M12',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure);
       CellPutN(nM12+NCellOldValueM12, cCube,vVersion,cCurrency,vYear,'M12',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure);
    EndIf;

ENDIF;

################# If pDebug is 1 then ASCII OUT

IF( pDebug >= 1 );
       Asciioutput(sDebugFile, cCube,vVersion,cCurrency,vYear,'M01',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure,NumberToString( nM01));
       Asciioutput(sDebugFile, cCube,vVersion,cCurrency,vYear,'M02',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure,NumberToString( nM02));
       Asciioutput(sDebugFile, cCube,vVersion,cCurrency,vYear,'M03',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure,NumberToString( nM03));
       Asciioutput(sDebugFile, cCube,vVersion,cCurrency,vYear,'M04',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure,NumberToString( nM04));
       Asciioutput(sDebugFile, cCube,vVersion,cCurrency,vYear,'M05',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure,NumberToString( nM05));
       Asciioutput(sDebugFile, cCube,vVersion,cCurrency,vYear,'M06',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure,NumberToString( nM06));
       Asciioutput(sDebugFile, cCube,vVersion,cCurrency,vYear,'M07',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure,NumberToString( nM07));
       Asciioutput(sDebugFile, cCube,vVersion,cCurrency,vYear,'M08',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure,NumberToString( nM08));
       Asciioutput(sDebugFile, cCube,vVersion,cCurrency,vYear,'M09',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure,NumberToString( nM09));
       Asciioutput(sDebugFile, cCube,vVersion,cCurrency,vYear,'M10',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure,NumberToString( nM10));
       Asciioutput(sDebugFile, cCube,vVersion,cCurrency,vYear,'M11',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure,NumberToString( nM11));
       Asciioutput(sDebugFile, cCube,vVersion,cCurrency,vYear,'M12',vCompany,cTrimSubAccountNumber,vAccountNumber,vSubledger,vBusUnits,vVendor,cMeasure,NumberToString( nM12));
ENDIF;


#Increase Record Count
  nRecordPostedCount = nRecordPostedCount +1;


575,146

#****Begin: Generated Statements***
#****End: Generated Statements****


#################Send Actuals from Planning Opex to Planning Analsysis - No Paremter for this Discuss with Suresh  2/12/17

#ExecuteProcess( 'update_data_opex_analysis_actuals_from_plan_initial_load');

##############Continue Debug for Epilog

IF( pDebug >=1);
   sFulPath = cImportPath|cFileName;
   #Set Debug file name
   sDebugFile = cDebugFile|'Epilog.debug';

 
###############Log Error information
   IF( nErrors <>0 );
        AsciiOutput(sDebugFile, 'Errors Occured. Review fiile data and code');
   EndIf;

################Log Finish Time
          AsciiOutput ( sDebugFile, 'Record Processed: ' | NumberToString ( nRecordProcessedCount ) );
          AsciiOutput ( sDebugFile, 'Record Load: ' |  NumberToString ( nRecordPostedCount) );
          AsciiOutPut ( sDebugFile, 'Process Finished: ' | TimSt ( Now, '\d-\m-\Y \h:\i:\s' ) );
   EndIf;

################If Errors Occur Quit the process
     IF( nError <> 0 );
         ProcessQuit;
     EndIf;


############### Email FIle

sHeader = 'Data Administrator - Please take appropriate action to update records for ';
sSubjectBU = sHeader|sBU;
sSubjectGL = sHeader|sGL;
sSubjectCO = sHeader|sCO;
sSubjectSA = sHeader|sSA;
sSubjectSubLdg = sHeader|sSubLdg;
sSubjectVendor = sHeader|sVendor;

sBodyBU = 'Action Required! The dimension '| sBU|' need attention. Please log into into TM1 web dimension management unassigned views to update.';
sBodyGL = 'Action Required! The dimension '| sGL|' contains Unassigned Accounts that need attention. Please log into intoTM1 web dimension management unassigned views to update.';
sBodyGLBS = 'Action Required! The dimension '| sGL|' contains Unassigned Balance Sheet Accounts that need attention. Please log into intoTM1 web dimension management unassigned views to update.';
sBodyGLPL = 'Action Required! The dimension '| sGL|'  contains Unassigned PNL Accounts that need attention. Please log into intoTM1 web dimension management unassigned views to update.';
sBodyGLST = 'Action Required! The dimension '| sGL|'  contains Unassigned Statistical Accounts that need attention. Please log into intoTM1 web dimension management unassigned views to update.';
sBodyCO = 'Action Required! The dimension '| sCO|' needs attention. Please log into into TM1 web dimension management unassigned views to update.';
sBodySA = 'Action Required! The dimension '| sSA|' need attention. Please log into into TM1 web dimension management unassigned views to update.';
sBodySubLdg = 'Action Required! The dimension '| sSubLdg|' need attention. Please log into into TM1 web dimension management unassigned views to update.';
sBodyVendor = 'Action Required! The dimension '| sVendor|' needs attention. Please log into into TM1 web dimension management unassigned views to update.';

###########BusUnits
IF(DIMIX(sBU,sUnassignedBU|' '|'SH1')<>0 % DIMIX(sBU,sUnassignedBU|' '|'AH1')<>0  % DIMIX(sBU,sUnassignedBU|' '|'AH2')<>0  % DIMIX(sBU,sUnassignedBU|' '|'AH3')<>0  
    % DIMIX(sBU,sUnassignedBU|' '|'AH4')<>0  % DIMIX(sBU,sUnassignedBU|' '|'AH5')<>0  % DIMIX(sBU,sUnassignedBU|' '|'AH6')<>0
     % DIMIX(sBU,sUnassignedBU|' '|'AH7')<>0  % DIMIX(sBU,sUnassignedBU|' '|'AH8')<>0  % DIMIX(sBU,sUnassignedBU|' '|'AH9')<>0  % DIMIX(sBU,sUnassignedBU|' '|'AH10')<>0);
IF( Lower( pEmailFile) @='yes'  ) ;
    vProcess = 'ProcessEmailWFileUnassigned' ;
    sSubject =sHeader|sBU;
    ExecuteProcess(vProcess,'pSendTo', pEmail,'pSubject', sSubjectBU,'pBody',sBodyBU,'pFileName','UnassignedBusUnits.csv');
ENDIF;
ENDIF;

###########GL

IF(DIMIX(sGL,sUnassignedAcctBS|' '|'SH1')<>0 % DIMIX(sGL,sUnassignedAcctBS|' '|'AH1')<>0 % DIMIX(sGL,sUnassignedAcctBS|' '|'AH2')<>0 % DIMIX(sGL,sUnassignedAcctBS|' '|'AH3')<>0 % DIMIX(sGL,sUnassignedAcctBS|' '|'AH4')<>0 
   %DIMIX(sGL,sUnassignedAcctPL|' '|'SH1')<>0 % DIMIX(sGL,sUnassignedAcctPL|' '|'AH1')<>0 % DIMIX(sGL,sUnassignedAcctPL|' '|'AH2')<>0 % DIMIX(sGL,sUnassignedAcctPL|' '|'AH3')<>0 % DIMIX(sGL,sUnassignedAcctPL|' '|'AH4')<>0
   %DIMIX(sGL,sUnassignedAcctST|' '|'SH1')<>0 % DIMIX(sGL,sUnassignedAcctST|' '|'AH1')<>0 % DIMIX(sGL,sUnassignedAcctST|' '|'AH2')<>0 % DIMIX(sGL,sUnassignedAcctST|' '|'AH3')<>0 % DIMIX(sGL,sUnassignedAcctST|' '|'AH4')<>0);
IF( Lower( pEmailFile) @='yes'  ) ;
    vProcess = 'ProcessEmailWFileUnassigned' ;
    sSubject =sHeader|sGL;
    ExecuteProcess(vProcess,'pSendTo', pEmail,'pSubject', sSubjectGL,'pBody',sBodyGL,'pFileName','UnassignedGLAccounts.csv');
ENDIF;
ENDIF;

IF(1=0);

#############Balance Sheet
IF(DIMIX(sGL,sUnassignedAcctBS|' '|'SH1')<>0 % DIMIX(sGL,sUnassignedAcctBS|' '|'AH1')<>0 % DIMIX(sGL,sUnassignedAcctBS|' '|'AH2')<>0 % DIMIX(sGL,sUnassignedAcctBS|' '|'AH3')<>0 % DIMIX(sGL,sUnassignedAcctBS|' '|'AH4')<>0 );
IF( Lower( pEmailFile) @='yes'  ) ;
    vProcess = 'ProcessEmailWFileUnassigned' ;
    sSubject =sHeader|sGL;
    ExecuteProcess(vProcess,'pSendTo', pEmail,'pSubject', sSubjectGL,'pBody',sBodyGLBS,'pFileName','UnassignedGLAccounts.csv');
ENDIF;
ENDIF;

####PNL
IF(DIMIX(sGL,sUnassignedAcctPL|' '|'SH1')<>0 % DIMIX(sGL,sUnassignedAcctPL|' '|'AH1')<>0 % DIMIX(sGL,sUnassignedAcctPL|' '|'AH2')<>0 % DIMIX(sGL,sUnassignedAcctPL|' '|'AH3')<>0 % DIMIX(sGL,sUnassignedAcctPL|' '|'AH4')<>0 );
IF( Lower( pEmailFile) @='yes'  ) ;
    vProcess = 'ProcessEmailWFileUnassigned' ;
    sSubject =sHeader|sGL;
    ExecuteProcess(vProcess,'pSendTo', pEmail,'pSubject', sSubjectGL,'pBody',sBodyGLPL,'pFileName','UnassignedGLAccounts.csv');
ENDIF;
ENDIF;

###Statistical
IF(DIMIX(sGL,sUnassignedAcctST|' '|'SH1')<>0 % DIMIX(sGL,sUnassignedAcctST|' '|'AH1')<>0 % DIMIX(sGL,sUnassignedAcctST|' '|'AH2')<>0 % DIMIX(sGL,sUnassignedAcctST|' '|'AH3')<>0 % DIMIX(sGL,sUnassignedAcctST|' '|'AH4')<>0 );
IF( Lower( pEmailFile) @='yes'  ) ;
    vProcess = 'ProcessEmailWFileUnassigned' ;
    sSubject =sHeader|sGL;
    ExecuteProcess(vProcess,'pSendTo', pEmail,'pSubject', sSubjectGL,'pBody',sBodyGLST,'pFileName','UnassignedGLAccounts.csv');
ENDIF;
ENDIF;

EndIf;

###########Company
IF(DIMIX(sCO,sUnassignedCompany)<>0);
IF( Lower( pEmailFile) @='yes'  ) ;
    vProcess = 'ProcessEmailWFileUnassigned' ;
    sSubject =sHeader|sCO;
    ExecuteProcess(vProcess,'pSendTo', pEmail,'pSubject',sSubjectCO,'pBody',sBodyCo,'pFileName', 'UnassignedCompany.csv');
ENDIF;
ENDIF;

##########SubAccounts
IF(DIMIX(sSA,sUnassignedSub|' '|'SH1')<>0 % DIMIX(sSA,sUnassignedSub|' '|'AH1')<>0 );
IF( Lower( pEmailFile) @='yes'  ) ;
    vProcess = 'ProcessEmailWFileUnassigned' ;
    sSubject =sHeader|sSA;
    ExecuteProcess(vProcess,'pSendTo', pEmail,'pSubject', sSubjectSA,'pBody',sBodySA,'pFileName', 'UnassignedSubAccounts.csv');
ENDIF;
ENDIF;

##########SubLedger
IF(DIMIX(sSubLdg,sUnassignedSubLd|' '|'SH1')<>0);
IF( Lower( pEmailFile) @='yes'  ) ;
    vProcess = 'ProcessEmailWFileUnassigned' ;
    sSubject =sHeader|sSubLdg;
    ExecuteProcess(vProcess,'pSendTo', pEmail,'pSubject', sSubjectSubLdg,'pBody',sBodySubLdg,'pFileName', 'UnassignedSubLedger.csv');
ENDIF;
ENDIF;

##########Vendor
IF(1=0);
IF(DIMIX(sVendor,sUnassignedVend|' '|'SH1')<>0);
IF( Lower( pEmailFile) @='yes'  ) ;
    vProcess = 'ProcessEmailWFileUnassigned' ;
    sSubject =sHeader|sVendor;
    ExecuteProcess(vProcess,'pSendTo', pEmail,'pSubject', sSubjectVendor,'pBody',sBodyVendor,'pFileName','UnassignedVendor.csv');
ENDIF;
ENDIF;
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
