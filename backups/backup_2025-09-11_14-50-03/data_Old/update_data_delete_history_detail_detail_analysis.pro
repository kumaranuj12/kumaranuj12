601,100
602,"update_data_delete_history_detail_detail_analysis"
562,"NULL"
586,
585,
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
589,
568,""""
570,
571,
569,0
592,0
599,1000
560,0
561,0
590,0
637,0
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,271

#****Begin: Generated Statements***
#****End: Generated Statements****

############Constants
cClient = CELLGETS('Global Control', 'Client Name', 'String');
cClientServerName = CELLGETS('Global Control', 'Client Server Name', 'String');
cProcessName = GetProcessName();
cTimeStamp = TimST(Now,'\Y\m\d\h\i\s');
sRandomInt = NumbertoString( INT( RAND() * 1000));
cDebugFile  = GetProcessErrorFileDirectory|cProcessName|'.'|cTimeStamp;
sZeroData = cProcessName|' Zero';
sMonth = 'M03';
sMonthP = DimensionElementPrincipalName('Fiscal Months','M01');
sMonthName = ATTRS('Fiscal Months',sMonthP,'Name');
#######Define Time


sCurrentYear = SUBST(today(1),1,4);
sNextYear = STR(NUMBR(SUBST(today(1),1,4))+1,4,0);

IF(sMonthName@='Nov' % sMonthName@='Dec' % sMonthName@='Jan' );
    sYear = sCurrentYear;
   Else;
    sYear = sNextYear;
EndIf;

sPriorYear = STR(NUMBR(sYear)-2,4,0);
sPriorYear1 = STR(NUMBR(sYear)-3,4,0);
sPriorYear2 = STR(NUMBR(sYear)-4,4,0);
sPriorYear3 = STR(NUMBR(sYear)-5,4,0);
sPriorYear4 = STR(NUMBR(sYear)-6,4,0);




#########Check Actuals have been loaded into parameter month for current year
sCYActuals = CELLGETN('Opex Detail Cube','Actuals','Local',sYear,sMonth,'All Companies','SH1','SH1','SH1','SH1','Total','Total Amount')
                     +CELLGETN('Opex Detail Cube','Actuals','USD',sYear,sMonth,'All Companies','SH1','SH1','SH1','SH1','Total','Total Amount')
                     +CELLGETN('Opex Detail Cube','Actuals','AUD',sYear,sMonth,'All Companies','SH1','SH1','SH1','SH1','Total','Total Amount');
sCYActuals2 = CELLGETN('Opex Detail Analysis Cube','Actuals','All Currency',sYear,sMonth,'All Companies','SH1','SH1','SH1','SH1','SH1','No Scale','Total Amount');




#Clear out Views
IF( ViewExists('Opex Detail Cube', sZeroData ) = 1);
ViewDestroy( 'Opex Detail Cube', sZeroData );
EndIf;

IF( ViewExists('Opex Detail Analysis Cube', sZeroData ) = 1);
ViewDestroy( 'Opex Detail Analysis Cube', sZeroData );
EndIf;




################Define Subsets to Delete

#############Subset Parameters
#Fiscal Years

IF(SubsetExists('Fiscal Years', sZeroData) = 1);
     SubsetDestroy('Fiscal Years', sZeroData);
EndIf;

sMDX = '{[Fiscal Years].['|sPriorYear|'],[Fiscal Years].['|sPriorYear1|'],[Fiscal Years].['|sPriorYear2|'],[Fiscal Years].['|sPriorYear3|'],[Fiscal Years].['|sPriorYear4|']}';

SubsetCreatebyMDX( sZeroData, sMDX);

# create SubAccounts
IF(SubsetExists('SubAccounts', sZeroData) = 1);
     SubsetDestroy('SubAccounts', sZeroData);
EndIf;

sMDX = '{TM1SUBSETALL( [SubAccounts] )}';
SubsetCreatebyMDX( sZeroData, sMDX);

# create GL Accounts

IF(SubsetExists('GL_Accounts', sZeroData) = 1);
     SubsetDestroy('GL_Accounts', sZeroData);
EndIf;

sMDX = '{TM1SUBSETALL( [GL_Accounts] )}';
SubsetCreatebyMDX( sZeroData, sMDX);


#Create BusUnits
IF(SubsetExists('BusUnits', sZeroData) = 1);
     SubsetDestroy('BusUnits', sZeroData);
EndIf;

sMDX = '{TM1SUBSETALL( [BusUnits] )}';
SubsetCreatebyMDX( sZeroData, sMDX);

# create Subledger
IF(SubsetExists('Subledger', sZeroData) = 1);
     SubsetDestroy('Subledger', sZeroData);
EndIf;


sMDX = '{TM1SUBSETALL( [Subledger] )}';
SubsetCreatebyMDX( sZeroData, sMDX);

# create Vendor
IF(SubsetExists('Vendor', sZeroData) = 1);
     SubsetDestroy('Vendor', sZeroData);
EndIf;

sMDX = '{TM1SUBSETALL( [Vendor] )}';
SubsetCreatebyMDX( sZeroData, sMDX);

# create Company
IF(SubsetExists('Company', sZeroData) = 1);
     SubsetDestroy('Company', sZeroData);
EndIf;

sMDX = '{TM1SUBSETALL( [Company] )}';
SubsetCreatebyMDX( sZeroData, sMDX);

# create Versions_PM
IF(SubsetExists('Versions_PM', sZeroData) = 1);
     SubsetDestroy('Versions_PM', sZeroData);
EndIf;

sMDX = '{TM1SUBSETALL( [Versions_PM] )}';
SubsetCreatebyMDX( sZeroData, sMDX);

# create Versions
IF(SubsetExists('Versions', sZeroData) = 1);
     SubsetDestroy('Versions', sZeroData);
EndIf;


sMDX = '{TM1SUBSETALL( [Versions] )}';
SubsetCreatebyMDX( sZeroData, sMDX);

# create Currency_PM
IF(SubsetExists('Currency_PM', sZeroData) = 1);
     SubsetDestroy('Currency_PM', sZeroData);
EndIf;

 
sMDX = '{TM1SUBSETALL( [Currency_PM] )}';
SubsetCreatebyMDX( sZeroData, sMDX);

# create Currency
IF(SubsetExists('Currency', sZeroData) = 1);
     SubsetDestroy('Currency', sZeroData);
EndIf;

sMDX = '{TM1SUBSETALL( [Currency] )}';
SubsetCreatebyMDX( sZeroData, sMDX);

# create Fiscal Months
IF(SubsetExists('Fiscal Months', sZeroData) = 1);
     SubsetDestroy('Fiscal Months', sZeroData);
EndIf;

sMDX = '{TM1SUBSETALL( [Fiscal Months] )}';
SubsetCreatebyMDX( sZeroData, sMDX);

# create Detail Measures
IF(SubsetExists('Detail Measures', sZeroData) = 1);
     SubsetDestroy('Detail Measures', sZeroData);
EndIf;

sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Detail Measures] )} ) }, 0)}, ASC)}';

SubsetCreatebyMDX( sZeroData, sMDX);

# create Scale Measures
IF(SubsetExists('Scale Measure', sZeroData) = 1);
     SubsetDestroy('Scale Measure', sZeroData);
EndIf;

sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Scale Measure] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX( sZeroData, sMDX);


###############Detail Cube


IF(DIMIX('Fiscal Years',sCurrentYear) >0 & sCYActuals <>0);
    cCube = 'Opex Detail Cube'; 
 ####Destroy View if preent
IF( ViewExists(cCube, sZeroData ) = 1);
   ViewDestroy( cCube, sZeroData );
EndIf;

####CreateView for Detail Cube
ViewCreate( cCube, sZeroData );
ViewExtractSkipZeroesSet (cCube, sZeroData, 1);
ViewExtractSkipRuleValuesSet (cCube, sZeroData, 1);
ViewRowSuppressZeroesSet(cCube, sZeroData, 1);
ViewColumnSuppressZeroesSet(cCube, sZeroData, 1);
ViewSuppressZeroesSet(cCube, sZeroData, 1);

ViewSubsetAssign (cCube, sZeroData, 'Versions_PM', sZeroData);
ViewSubsetAssign (cCube, sZeroData, 'Company', sZeroData);
ViewSubsetAssign (cCube, sZeroData, 'Currency_PM', sZeroData);
ViewSubsetAssign (cCube, sZeroData, 'Fiscal Years', sZeroData);
ViewSubsetAssign (cCube, sZeroData, 'Fiscal Months', sZeroData);
ViewSubsetAssign (cCube, sZeroData, 'SubAccounts', sZeroData);
ViewSubsetAssign (cCube, sZeroData, 'GL_Accounts', sZeroData);
ViewSubsetAssign (cCube, sZeroData, 'BusUnits', sZeroData);
ViewSubsetAssign (cCube, sZeroData, 'Subledger', sZeroData);
ViewSubsetAssign (cCube, sZeroData, 'Vendor', sZeroData);
ViewSubsetAssign (cCube, sZeroData, 'Detail Measures', sZeroData);

ViewColumnDimensionSet(cCube, sZeroData, 'Detail Measures',1);
ViewRowDimensionSet(cCube, sZeroData, 'Versions_PM',1);
ViewRowDimensionSet(cCube, sZeroData, 'Currency_PM',2);
ViewRowDimensionSet(cCube, sZeroData, 'GL_Accounts',3);
ViewRowDimensionSet(cCube, sZeroData, 'SubLedger',4);
ViewRowDimensionSet(cCube, sZeroData, 'Vendor',5);
ViewRowDimensionSet(cCube, sZeroData, 'Company',6);
ViewRowDimensionSet(cCube, sZeroData, 'Fiscal Months',7);
ViewRowDimensionSet(cCube, sZeroData, 'Fiscal Years',8);
ViewRowDimensionSet(cCube, sZeroData, 'SubAccounts',9);
ViewRowDimensionSet(cCube, sZeroData, 'BusUnits',10);

 VIEWZEROOUT(cCube,sZeroData);
EndIf;

###############
IF(DIMIX('Fiscal Years',sCurrentYear) >0 & sCYActuals2 <>0);
    cCube = 'Opex Detail Analysis Cube'; 
 ####Destroy View if preent
IF( ViewExists(cCube, sZeroData ) = 1);
   ViewDestroy( cCube, sZeroData );
EndIf;
   ####CreateView
ViewCreate( cCube, sZeroData );
ViewExtractSkipZeroesSet (cCube, sZeroData, 1);
ViewExtractSkipRuleValuesSet (cCube, sZeroData, 1);
ViewRowSuppressZeroesSet(cCube, sZeroData, 1);
ViewColumnSuppressZeroesSet(cCube, sZeroData, 1);
ViewSuppressZeroesSet(cCube, sZeroData, 1);

ViewSubsetAssign (cCube, sZeroData, 'Versions', sZeroData);
ViewSubsetAssign (cCube, sZeroData, 'Company', sZeroData);
ViewSubsetAssign (cCube, sZeroData, 'Currency', sZeroData);
ViewSubsetAssign (cCube, sZeroData, 'Fiscal Years', sZeroData);
ViewSubsetAssign (cCube, sZeroData, 'Fiscal Months', sZeroData);
ViewSubsetAssign (cCube, sZeroData, 'SubAccounts', sZeroData);
ViewSubsetAssign (cCube, sZeroData, 'GL_Accounts', sZeroData);
ViewSubsetAssign (cCube, sZeroData, 'BusUnits', sZeroData);
ViewSubsetAssign (cCube, sZeroData, 'Subledger', sZeroData);
ViewSubsetAssign (cCube, sZeroData, 'Vendor', sZeroData);
ViewSubsetAssign (cCube, sZeroData, 'Detail Measures', sZeroData);
ViewSubsetAssign (cCube, sZeroData, 'Scale Measure', sZeroData);

ViewColumnDimensionSet(cCube, sZeroData, 'Detail Measures',1);
ViewRowDimensionSet(cCube, sZeroData, 'Versions',1);
ViewRowDimensionSet(cCube, sZeroData, 'Currency',2);
ViewRowDimensionSet(cCube, sZeroData, 'GL_Accounts',3);
ViewRowDimensionSet(cCube, sZeroData, 'SubLedger',4);
ViewRowDimensionSet(cCube, sZeroData, 'Vendor',5);
ViewRowDimensionSet(cCube, sZeroData, 'Scale Measure',6);
ViewRowDimensionSet(cCube, sZeroData, 'Company',6);
ViewRowDimensionSet(cCube, sZeroData, 'Fiscal Months',7);
ViewRowDimensionSet(cCube, sZeroData, 'Fiscal Years',8);
ViewRowDimensionSet(cCube, sZeroData, 'SubAccounts',9);
ViewRowDimensionSet(cCube, sZeroData, 'BusUnits',10);

VIEWZEROOUT(cCube,sZeroData);


EndIf;
573,4

#****Begin: Generated Statements***
#****End: Generated Statements****

574,4

#****Begin: Generated Statements***
#****End: Generated Statements****

575,93

#****Begin: Generated Statements***
#****End: Generated Statements****

############Delete View and Subset

IF(1=1);

IF( ViewExists(cCube, sZeroData ) = 1);
     ViewDestroy( 'Opex Detail Cube', sZeroData );
EndIf;

IF( ViewExists(cCube, sZeroData ) = 1);
     ViewDestroy( 'Opex Detail Analysis Cube', sZeroData );
EndIf;




#Fiscal Years

#IF(SubsetExists('Fiscal Years', sZeroData) = 1);
#     SubsetDestroy('Fiscal Years', sZeroData);
#EndIf;

# create SubAccounts
IF(SubsetExists('SubAccounts', sZeroData) = 1);
     SubsetDestroy('SubAccounts', sZeroData);
EndIf;
 
# create GL Accounts

IF(SubsetExists('GL_Accounts', sZeroData) = 1);
     SubsetDestroy('GL_Accounts', sZeroData);
EndIf;

#Create BusUnits
IF(SubsetExists('BusUnits', sZeroData) = 1);
     SubsetDestroy('BusUnits', sZeroData);
EndIf;

# create Subledger
IF(SubsetExists('Subledger', sZeroData) = 1);
     SubsetDestroy('Subledger', sZeroData);
EndIf;

# create Vendor
IF(SubsetExists('Vendor', sZeroData) = 1);
     SubsetDestroy('Vendor', sZeroData);
EndIf;

# create Company
IF(SubsetExists('Company', sZeroData) = 1);
     SubsetDestroy('Company', sZeroData);
EndIf;

# create Versions_PM
IF(SubsetExists('Versions_PM', sZeroData) = 1);
     SubsetDestroy('Versions_PM', sZeroData);
EndIf;
 
# create Versions
IF(SubsetExists('Versions', sZeroData) = 1);
     SubsetDestroy('Versions', sZeroData);
EndIf;

# create Currency_PM
IF(SubsetExists('Currency_PM', sZeroData) = 1);
     SubsetDestroy('Currency_PM', sZeroData);
EndIf;

# create Currency
IF(SubsetExists('Currency', sZeroData) = 1);
     SubsetDestroy('Currency', sZeroData);
EndIf;

# create Fiscal Months
IF(SubsetExists('Fiscal Months', sZeroData) = 1);
     SubsetDestroy('Fiscal Months', sZeroData);
EndIf;

# create Detail Measures
IF(SubsetExists('Detail Measures', sZeroData) = 1);
     SubsetDestroy('Detail Measures', sZeroData);
EndIf;

 
# create Scale Measures
IF(SubsetExists('Scale Measure', sZeroData) = 1);
     SubsetDestroy('Scale Measure', sZeroData);
EndIf;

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
