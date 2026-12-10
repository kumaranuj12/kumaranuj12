601,100
602,"ProcessLoadE1Balances"
562,"ODBC"
586,"TM1RODW"
585,"TM1RODW"
564,"TM1_Readonly"
565,"bYlz3eyyzVKNZUatVO9CD6Oy:vmn7\[M_7yC252VFb5bJkmapdEFX9mnnt>7bolt;lu9ATH=U@oFpABpGJPIDwVy><koi23us_^FJ<ZlfEK>X<urY<JG[2L?H]7ZZvs=?CEgN[COOTmrd@9p\R\CqmNwBw5Lny<_NWmlhrghA=4LiA5meMWaCJ<pqw1k;iEsdGB6KdO\"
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
566,1
Select 1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18
567,","
588,"."
589,
568,""""
570,
571,
569,0
592,0
599,1000
560,9
pVersion
pEmail
pSubAccount
pCYear
pFYear
pGL4x
pLedger
bDebug
pCompany
561,9
2
2
1
2
2
1
2
1
2
590,9
pVersion,"Actuals"
pEmail,"TM1admin@am.jll.com"
pSubAccount,1
pCYear,"2017"
pFYear,"2017"
pGL4x,0
pLedger,"AA"
bDebug,1
pCompany,"All Companies"
637,9
pVersion,"Target Version"
pEmail,"Enter Email Address that should recieve the issue logs"
pSubAccount,"0 for No Sub Clients, 1 for Sub Clients"
pCYear,"Current Year DW Source"
pFYear,"Fiscal Year Target"
pGL4x,"0 to Exclude 4 Series GL Accounts, 1 to Include"
pLedger,"Data Warehouse Ledger AA or AZ"
bDebug,"1 to generage log files"
pCompany,"Input one company or leave at 'All Companies' to run all at once"
577,18
vCompany
vCurrency
vFY
vSub
vAccountNumber
vBusUnits
vM01
vM02
vM03
vM04
vM05
vM06
vM07
vM08
vM09
vM10
vM11
vM12
578,18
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
579,18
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
580,18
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
581,18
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
582,18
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
603,0
572,132

#****Begin: Generated Statements***
#****End: Generated Statements****

#######################################Define Variables#######################################
cubGlobalControl = 'Global Control';
vServer=CELLGETS(cubGlobalControl, 'Client Server Name', 'String');
vRecNo = 1;
vCubeName = 'Opex Plan Cube';
sProcess = getProcessName();
ViewTransfer = 'Source-' | sProcess;
CubeSetLogChanges(vCubeName, 0);
vPMeasure = 'Value';
vYear = pCYear;
vMetadataUpdate='';
bKickouts = 0;



########################################Check if Version Exists#################################
vDim='Versions_PM';
vElement=pVersion;
   IF(DIMIX(vDim, vElement)=0);
     sMessage = 'Version does not exist';  
     ItemReject (sMessage);
    ProcessQuit;
   EndIf;


vDim='Versions';
vElement=pVersion;
   IF(DIMIX(vDim, vElement)=0);
     sMessage = 'Version does not exist';  
     ItemReject (sMessage);
    ProcessQuit;
   EndIf;

######################################Define Version & Year####################################

vYear = IF(pFYear @= '', CELLGETS(cubGlobalControl, 'Forecast Year', 'String'), pFYear);

sYear = SUBST(pCYear, 3,2);

sVersion = pLedger;


######################################Create Company Loop####################################
dimCompany = 'Company';
subCompanyLevel0 = 'zCompanyLevel0';

SUBSETDESTROY(dimCompany, subCompanyLevel0);
     SUBSETCREATEBYMDX(subCompanyLevel0, '{TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [Company] )}, 0)}, ASC)}');
     # loop through the elements of the subset
      j=1;
      sCompanyString = '';
     WHILE(j<=SUBSETGETSIZE(dimCompany, subCompanyLevel0));

         vElem=SUBSETGETELEMENTNAME(dimCompany, subCompanyLevel0,j);
         sCompanyString = sCompanyString | '''' | vElem  | ''' ,';
         j=j+1;
     END;

IF(pCompany@='All Companies');
sCompanyString = SUBST(sCompanyString , 1, LONG(sCompanyString) - 1);
ELSE;
sCompanyString=pCompany;
ENDIF;

IF(bDebug=1);
ASCIIOUTPUT('..\logs\System\Debug.Company.txt' ,vYear, sCompanyString, sVersion);
ENDIF;

#####################################Cleanup Views & Subsets###################################
ViewDestroy (vCubeName, ViewTransfer);
SubsetDestroy ('Versions_PM', ViewTransfer);
SubsetDestroy ('Fiscal Years', ViewTransfer);
SubsetDestroy ('Plan Measures', ViewTransfer);
SubsetDestroy ('Company', ViewTransfer);

###################################Create View & Subsets#######################################
# Create views and subsets for Export
#Create Versions_PM
SubsetCreate ('Versions_PM', ViewTransfer);
SubsetElementInsert ( 'Versions_PM',  ViewTransfer, pVersion, 1);

#Create Year
SubsetCreate ('Fiscal Years', ViewTransfer);
SubsetElementInsert ( 'Fiscal Years',  ViewTransfer, vYear, 1);

#Create Measure
SubsetCreate ('Plan Measures', ViewTransfer);
SubsetElementInsert ( 'Plan Measures',  ViewTransfer, vPMeasure, 1);

#Create Company
SubsetCreate ('Company', ViewTransfer);

IF(pCompany@<>'All Companies');
SubsetElementInsert ( 'Company',  ViewTransfer, pCompany, 1);
ELSE;
SubsetIsAllSet( 'Company', ViewTransfer, 1 );
ENDIF;



#ViewSubsetAssign(Cube, ViewName, DimName, SubName);
ViewCreate( vCubeName, ViewTransfer);
ViewSubsetAssign (vCubeName, ViewTransfer, 'Versions_PM', ViewTransfer);
ViewSubsetAssign (vCubeName, ViewTransfer, 'Fiscal Years', ViewTransfer);
ViewSubsetAssign (vCubeName, ViewTransfer, 'Plan Measures', ViewTransfer);
ViewSubsetAssign (vCubeName, ViewTransfer, 'Company', ViewTransfer);

ViewZeroOut(vCubeName, ViewTransfer);


####################################Define Datasource Tab#####################################
sSQL =  'select [GBCO],[GBCRCX],[GBFY],[GBSUB],[GBOBJ],[GBMCU], [GBAN01],[GBAN02],[GBAN03],[GBAN04],[GBAN05],[GBAN06],[GBAN07],[GBAN08],[GBAN09],[GBAN10],[GBAN11],[GBAN12] 
from [Stage_E1].[PRODDTA].[F0902] with (readuncommitted)
where ltrim(rtrim([GBCO])) in (' | sCompanyString | ')
and ltrim(rtrim([GBFY])) =  ''' | sYear | '''  
and  ltrim(rtrim([GBLT])) = '''|sVersion|''' 
and (([GBAN01]) <>0 or ([GBAN02]) <>0 or ([GBAN03]) <>0 or ([GBAN04])<>0 or ([GBAN05])<>0 or ([GBAN06])<>0 or ([GBAN07])<>0 or ([GBAN08])<>0 or ([GBAN09])<>0 or ([GBAN10])<>0 or  ([GBAN11])<>0 or ([GBAN12])<>0)';


DataSourceType = 'ODBC';
DataSourceNameForServer = 'TM1RODW';
DataSourceUserName = 'TM1_Readonly';
DataSourcePassword = 'tm1readonly';
DataSourceQuery = sSQL;

IF(bDebug=1);
ASCIIOUTPUT('..\logs\System\Debug.sql.txt',vYear, sCompanyString, sVersion, sSQL);
ENDIF;
573,111

#****Begin: Generated Statements***
#****End: Generated Statements****


##############Trim Dimension Elements
vBusUnits = TRIM(vBusUnits);
vAccountNumber = TRIM(vAccountNumber);
vCompany = TRIM(vCompany);
vSub = TRIM(vSub);


#Define Variables
vSubAccount=IF(vSub@='','NA',vSub);
vGLASub=IF(vSubAccount@='NA',vAccountNumber,vAccountNumber|'-'|vSubAccount);

##############################################Unassigned Elements


###########Constants
sBU = 'BusUnits';
vUnassignedBU = 'Unassigned BusUnits' ;
sGL ='GL_Accounts' ;
vUnassignedAcct = 'Unassigned GL' ;
sCO ='Company' ;
vUnassignedCompany = 'Unassigned Company';
sSA ='SubAccounts' ;
vUnassignedSub = 'Unassigned SubAccount';  


###########Update Business Units
#SKIP when BU = Company
IF (vBusUnits@=vCompany) ;
   ITEMSKIP; 
ENDIF;

#Insert unassigned BusUnit
IF(DIMIX(sBU, vBusUnits ) = 0);
  DimensionElementInsert(sBU, '',  vBusUnits, 'N');
  IF(DIMIX(sBU, vUnassignedBU ) = 0);
  DimensionElementInsert(sBU, '', vUnassignedBU , 'C');   
  EndIf;
  DimensionElementComponentAdd(sBU, vUnassignedBU, vBusUnits, 1);
  ENDIF;


###########Update General Ledger
IF(pGL4x=0);
vSeries=4;
ELSE;
vSeries=3;
ENDIF;
#SKIP GL Accounts
IF ( NUMBR(SUBST(vAccountNumber,1,1)) <= vSeries ) ;
   ITEMSKIP; 
ENDIF;

vDim = 'GL_Accounts';
IF(pSubAccount=0);
vElement=vGLASub;
ELSE;
vElement = vAccountNumber;
ENDIF;

#Insert unassigned General Ledger
IF(DIMIX(sGL, vElement ) = 0);
  DimensionElementInsert(sGL, '', vElement, 'N');
  IF(DIMIX(sGL, vUnassignedAcct ) = 0);
      DimensionElementInsert(sGL, '', vUnassignedAcct , 'C');  
   EndIf;
  DimensionElementComponentAdd(sGL, vUnassignedAcct,vElement, 1);
ENDIF;


###########Update Company

IF(DIMIX(sCO, vCompany ) = 0);
   DimensionElementInsert(sCO,'',vCompany,'n');
  IF(DIMIX(sCO, vUnassignedCompany ) = 0);
  DimensionElementInsert(sCO, '', vUnassignedCompany, 'C');  
  EndIf;
  DimensionElementComponentAdd(sCO, vUnassignedCompany,vCompany, 1);
ENDIF;


###########Update SubAccount
#SKIP if client is no sub
vDim = 'SubAccounts';
IF(pSubAccount=0);
ITEMSKIP;
ENDIF;

IF(DIMIX(sSA, vSubAccount ) = 0);
    DIMENSIONELEMENTINSERT(sSA,'',vSubAccount,'n');
  IF(DIMIX(sSA, vUnassignedSub ) = 0);
      DimensionElementInsert(sSA, '', vUnassignedSub , 'C');  
  EndIf;
  DimensionElementComponentAdd(sSA, vUnassignedSub,vSubAccount, 1);
ENDIF;












574,150

#****Begin: Generated Statements***
#****End: Generated Statements****

 
##############Trim Dimension Elements
vBusUnits = TRIM(vBusUnits);
vAccountNumber = TRIM(vAccountNumber);
vCompany = TRIM(vCompany);
vSub = TRIM(vSub);



################################Define Variables##########################################################
vSubAccount=IF(vSub@='','NA',vSub);
vGLASub=IF(vSubAccount@='NA',vAccountNumber,vAccountNumber|'-'|vSubAccount);

######SKIP GL Accounts that begin with '3' or less (we only bring in revenue
IF(pGL4x=0);
vSeries=4;
ELSE;
vSeries=3;
ENDIF;

######SKIP GL Accounts
IF ( NUMBR(SUBST(vAccountNumber,1,1)) <= vSeries ) ;
   ITEMSKIP; 
ENDIF;

######SKIP when BU = Company
IF (vBusUnits@=vCompany) ;
   ITEMSKIP; 
ENDIF;

###########################Create Error Reports for new elements##################################################
vCurency= 'Local' ;
vFY = pFYear;

vDim = 'Company';
vElement = vCompany;
IF(DIMIX(vDim, vElement)=0);
    bKickouts = 1;
    ASCIIOUTPUT('..\DataSources\Exports\LoadKickout.txt', NUMBERTOSTRING(vRecNo), vDim, vElement);
ENDIF;

vDim = 'Currency';
vElement = vCurrency;
IF(DIMIX(vDim, vElement)=0);
    bKickouts = 1;
    ASCIIOUTPUT('..\DataSources\Exports\LoadKickout.txt', NUMBERTOSTRING(vRecNo), vDim, vElement);
ENDIF;

vDim = 'Fiscal Years';
vElement = vFY;
IF(DIMIX(vDim, vElement)=0);
    bKickouts = 1;
    ASCIIOUTPUT('..\DataSources\Exports\LoadKickout.txt', NUMBERTOSTRING(vRecNo), vDim, vElement);
ENDIF;

vDim = 'Sub Accounts';
vElement = vSubAccount;
IF(pSubAccount=1 & DIMIX(vDim, vElement)=0);
    bKickouts = 1;
    ASCIIOUTPUT('..\DataSources\Exports\LoadKickout.txt', NUMBERTOSTRING(vRecNo), vCompany, vDim, vElement);
ENDIF;

vDim = 'GL_Accounts';
IF(pSubAccount=0);
vElement = vGLASub;
ELSE;
vElement= vAccountNumber;
ENDIF;

IF(DIMIX(vDim, vElement)=0);
    bKickouts = 1;
    ASCIIOUTPUT('..\DataSources\Exports\LoadKickout.txt', NUMBERTOSTRING(vRecNo), vDim, vElement);
ENDIF;

vDim = 'BusUnits';
vElement = vBusUnits;
IF(DIMIX(vDim, vElement)=0);
    bKickouts =1;
    ASCIIOUTPUT('..\DataSources\Exports\LoadKickout.txt', NUMBERTOSTRING(vRecNo), vDim, vElement);
ENDIF;


#####################################Load Data################################################

#If the client is a no sub client, then concatenate GL Account & Sub Account as vGLA and set vSubAccount to load to 'NA'

IF(pSubAccount=0);
vSubAccount='NA';
vAccountNumber=vGLASub;
ENDIF;

vDim='Company';
IF(Attrs(vDim,vCompany,'Scale') @= 'No' );
CellIncrementN(vM01,vCubeName,pVersion,vCompany,'Local','M01',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM02,vCubeName,pVersion,vCompany,'Local','M02',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM03,vCubeName,pVersion,vCompany,'Local','M03',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM04,vCubeName,pVersion,vCompany,'Local','M04',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM05,vCubeName,pVersion,vCompany,'Local','M05',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM06,vCubeName,pVersion,vCompany,'Local','M06',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM07,vCubeName,pVersion,vCompany,'Local','M07',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM08,vCubeName,pVersion,vCompany,'Local','M08',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM09,vCubeName,pVersion,vCompany,'Local','M09',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM10,vCubeName,pVersion,vCompany,'Local','M10',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM11,vCubeName,pVersion,vCompany,'Local','M11',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM12,vCubeName,pVersion,vCompany,'Local','M12',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);

ELSEIF(Attrs(vDim,vCompany,'Scale') @= 'Th' );
CellIncrementN(vM01/1000,vCubeName,pVersion,vCompany,'Local','M01',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM02/1000,vCubeName,pVersion,vCompany,'Local','M02',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM03/1000,vCubeName,pVersion,vCompany,'Local','M03',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM04/1000,vCubeName,pVersion,vCompany,'Local','M04',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM05/1000,vCubeName,pVersion,vCompany,'Local','M05',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM06/1000,vCubeName,pVersion,vCompany,'Local','M06',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM07/1000,vCubeName,pVersion,vCompany,'Local','M07',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM08/1000,vCubeName,pVersion,vCompany,'Local','M08',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM09/1000,vCubeName,pVersion,vCompany,'Local','M09',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM10/1000,vCubeName,pVersion,vCompany,'Local','M10',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM11/1000,vCubeName,pVersion,vCompany,'Local','M11',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM12/1000,vCubeName,pVersion,vCompany,'Local','M12',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);

ELSE;
CellIncrementN(vM01/100,vCubeName,pVersion,vCompany,'Local','M01',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM02/100,vCubeName,pVersion,vCompany,'Local','M02',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM03/100,vCubeName,pVersion,vCompany,'Local','M03',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM04/100,vCubeName,pVersion,vCompany,'Local','M04',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM05/100,vCubeName,pVersion,vCompany,'Local','M05',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM06/100,vCubeName,pVersion,vCompany,'Local','M06',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM07/100,vCubeName,pVersion,vCompany,'Local','M07',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM08/100,vCubeName,pVersion,vCompany,'Local','M08',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM09/100,vCubeName,pVersion,vCompany,'Local','M09',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM10/100,vCubeName,pVersion,vCompany,'Local','M10',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM11/100,vCubeName,pVersion,vCompany,'Local','M11',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
CellIncrementN(vM12/100,vCubeName,pVersion,vCompany,'Local','M12',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);

ENDIF;




##############################Export DW Records###############################################################
IF(bDebug=1);
ASCIIOUTPUT('..\logs\System\DebugLoad.txt', pVersion, vCompany, vCurrency , vFY, vSubAccount, vAccountNumber, vBusUnits, NUMBERTOSTRING(vM01), NUMBERTOSTRING(vM02), NUMBERTOSTRING(vM03), NUMBERTOSTRING(vM04), NUMBERTOSTRING(vM05), 
NUMBERTOSTRING(vM06), NUMBERTOSTRING(vM07), NUMBERTOSTRING(vM08), NUMBERTOSTRING(vM09), NUMBERTOSTRING(vM10), NUMBERTOSTRING(vM11), NUMBERTOSTRING(vM12)); 
ENDIF;

vRecNo = vRecNo +1;
575,48

#****Begin: Generated Statements***
#****End: Generated Statements****


#####################################Cleanup Views & Subsets####################################################
ViewDestroy (vCubeName, ViewTransfer);
SubsetDestroy ('Versions_PM', ViewTransfer);
SubsetDestroy ('Fiscal Years', ViewTransfer);
SubsetDestroy ('Plan Measures', ViewTransfer);
SubsetDestroy ('Company', ViewTransfer);

#####################################Messages displayed in Emails##################################################
#Set Email Address
#Execute Email Process

IF (vMetadataUpdate @<>'');
   IF (vMetadataUpdate @='BU');
       vSubject = ' BusUnits Hierarchy - New element added under Unassigned BusUnit parent ';
   ENDIF;
   IF (vMetadataUpdate @='GL');
       vSubject = ' GLAccount Hierarchy - New element added under Unassigned GL parent ';
   ENDIF;
   IF (vMetadataUpdate @='SUBGL');
       vSubject = ' SubAccount Hierarchy - New element added under Unassigned Sub parent ';
   ENDIF;

   vBody = 'During the data load a new element was added. Please review the hierarchy, reposition the element and assign attributes.';
   sProcessName = 'ProcessEmail BUPM Update';
ASCIIOUTPUT('..\logs\System\DebugLoad.txt', sProcessName, 'pSendTo', pEmail, 'pSubject', vSubject, 'pBody', vBody, 'pLocation', '', 'pFileName', '');
   EXECUTEPROCESS(sProcessName, 'pSendTo', pEmail, 'pSubject', vSubject, 'pBody', vBody, 'pLocation', '..\DataSources\Exports\', 'pFileName', 'NewElements.csv');
ENDIF;

IF (bKickouts = 1);
   vSubject = 'TM1 data load issue';
   vBody = 'There is an issue with unmatched dimension elements during the data load. Please review the file attached and proceed with updating the dimension elements.';
   sProcessName = 'ProcessEmail BUPM Update';
   EXECUTEPROCESS(sProcessName, 'pSendTo', pEmail, 'pSubject', vSubject, 'pBody', vBody, 'pLocation', '..\DataSources\Exports\', 'pFileName', 'LoadKickout.txt');
ENDIF;


#####################################Populate Opex Analysis cube#################################################
sProcessName='CopyVersion - OpexPlan to OpexAnalysis Value';
EXECUTEPROCESS(sProcessName,'pSourceVersion',pVersion,'pCompany','All Companies','pSourceYear',pFYear,'pTargetYear',pFYear,'pTargetVersion',pVersion);

#####################################Trigger ProcessAnalysisFX_Wrapper#################################################
sProcessName='ProcessAnalysisFX - Wrapper';
EXECUTEPROCESS(sProcessName,'pVersion','Actuals', 'pYear',pFYear, 'pCompany','All Companies','pCurrency','Yes','pRestatement','No','pVariation','No');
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
