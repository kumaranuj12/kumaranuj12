601,100
602,"update_subacount_sql"
562,"ODBC"
586,"tm1RODW"
585,"tm1RODW"
564,"TM1_Readonly"
565,"sxNiFhJbsZb1RMIQIL]lIwQ;ngnvfRi4E=JNCduA`?`uIhmq9jqdnWx>oel>mgid^pl0QVA3uUgYr=ti>es\vRk3SidOynq?K8ID63fE^J2iCNvrIQYuLj_nzZqQiw5H_ZR`^Rs\[9WzZJMY;6=7Dm>xmDnQY2vfWXc\Sh1TJ\MKfA3M5=Peji_Ol>SuRiEvdf7o@zl9"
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
566,11
SELECT 
       DISTINCT [acct_cd_1] As 'BaseGL'
      ,[acct_cd_2] As 'SubAcct'
      ,[companyid] AS 'Company'
      ,[account_typ] As 'AcctType'
      ,[account_dtl_5] As'Name'  
   ,CASE WHEN [acct_cd_2] = ' ' THEN [acct_cd_1]
              ELSE ([acct_cd_1] +'-'+[acct_cd_2]) END AS 'GLCode'
  FROM [Stage_E1].[dbo].[tblrawe1COAclientstd]
  WHERE
        ltrim(rtrim([companyid])) in (' | sCompanyString | ')
567,","
588,"."
589,
568,""""
570,
571,
569,0
592,0
599,1000
560,3
pDebug
pEmailFile
pEmail
561,3
1
2
2
590,3
pDebug,0
pEmailFile,"Yes"
pEmail,"ChrisA.Malone@am.jll.com"
637,3
pDebug,""
pEmailFile,""
pEmail,""
577,6
BaseGL
SubAcct
Company
AcctType
Name
GLCode
578,6
2
2
2
2
2
2
579,6
1
2
3
4
5
6
580,6
0
0
0
0
0
0
581,6
0
0
0
0
0
0
582,6
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,122

#****Begin: Generated Statements***
#****End: Generated Statements****

#############################################################Constants
cClient = CELLGETS('Global Control', 'Client Name', 'String');
cClientServerName = CELLGETS('Global Control', 'Client Server Name', 'String');
cExportPath = CELLGETS('Global Control','Export Folder', 'String');  
cSubType = CELLGETS('Global Control', 'Client SubAcct Type', 'String');
cProcessName = GetProcessName();
cTimeStamp = TimST(Now,'\Y\m\d\h\i\s');
sRandomInt = NumbertoString( INT( RAND() * 1000));
cDebugFile  = GetProcessErrorFileDirectory|cProcessName|'.'|cTimeStamp| '.' | sRandomInt ;
cDimName = 'GL_Accounts';
cDimName2 =  '}ElementAttributes_'|cDimName;
cDimName3 = 'SubAccounts';
cDimName4 =  '}ElementAttributes_'|cDimName3; 
sUnassignedAcct = 'Unassigned GL' ;
sUnassignedAcctBS = 'Unassigned GL Balance Sheet' ;
sUnassignedAcctPL = 'Unassigned GL PL Account' ;
sUnassignedAcctST = 'Unassigned GL Statistical' ;
pGLAH = CELLGETN('Global Control', 'GA Accounts AH Hierarchies', 'Value');
pSubAH = CELLGETN('Global Control', 'SubAccounts AH Hierarchies', 'Value');
sUnassignedSub = 'Unassigned SubAccount';  
sTM1E1 = 'TM1E1';
sDateAttr = 'CreationDate';
sDateAdd = TimST(Now,'\M\D\Y'); 



### Initialize Debug ###

If( pDebug >= 1 );

  # Set debug file name
  sDebugFile = cDebugFile | 'Prolog.debug';

  # Log start time
  AsciiOutput( sDebugFile, 'Process Started: ' | TimSt( Now, '\d-\m-\Y \h:\i:\s' ) );

  # Log parametersi
  AsciiOutput( sDebugFile, '            BaseGL     : ' | BaseGL );
  AsciiOutput( sDebugFile, '            SubAccount       : ' | SubAcct );
  AsciiOutput( sDebugFile, '            Name                  : ' | Name );
  AsciiOutput( sDebugFile, '            AcctType            : ' | AcctType );
  AsciiOutput( sDebugFile, '            GLCode               : ' | GLCode );





##############################################################################################Debug
nErrors = 0;
# Validate source file
IF(DimensionExists(cDimName) = 0);
nErrors = 1;
  If( pDebug >= 1 );
    sMessage = 'Dimension does not exists. Please review';
    AsciiOutput( sDebugFile, sMessage );
  EndIf;
  ProcessQuit;
EndIf;
EndIf;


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
        IF(  j =SUBSETGETSIZE(dimCompany, subCompanyLevel0));
         sCompanyString = sCompanyString | '''' | vElem  | '''';
         ELSE;
         sCompanyString = sCompanyString | '''' | vElem  | ''',';
        ENDIF;
         j=j+1;
     END;

################################################SQL

sSQL =  '


SELECT 
       DISTINCT [acct_cd_1] As ''BaseGL''
      ,[acct_cd_2] As ''SubAcct''
      ,[companyid] AS ''Company''
      ,[account_typ] As ''AcctType''
      ,[account_dtl_5] As''Name''  
   ,CASE WHEN [acct_cd_2] = '' '' THEN [acct_cd_1]
              ELSE ([acct_cd_1] +''-''+[acct_cd_2]) END AS ''GLCode''
  FROM [Stage_E1].[dbo].[tblrawe1COAclientstd]
  WHERE
        ltrim(rtrim([companyid])) in (' | sCompanyString | ')
';


#####################################Local Variables

DataSourceType = 'ODBC';
DataSourceNameForServer = 'TM1RODW';
DataSourceUserName = 'TM1_Readonly';
DataSourcePassword = 'tm1readonly';
DataSourceQuery = sSQL;






 



573,312

#****Begin: Generated Statements***
#****End: Generated Statements****


ASCIIOUTPUT('ChrisReview11.3.17',BaseGL,Company, AcctType,SubAcct);

#######################################################Build GL for Sub and No Sub
########AccountCategory
#400000 – 499999 Revenue - PNL
#500000 – 899999 Expenses - PNL
#900000 – 919999 Depreciation - PNL
#920000 – 929999 Divestment - PNL
#930000 – 949999 NOC - PNL
#950000 – 954999 Statistical - Stat
#955000 – 999999 Other non-property costs - PNL




##################################################Balance Sheet
#BS 


   IF(NUMBR(SUBST(DIMNM(cDimName,DIMIX(cDimName, GLCode )),1,1)) < 4);
   IF(DIMIX(cDimName, GLCode ) = 0 & pGLAH = 3);
    DimensionElementInsert(cDimName, '',  GLCode, 'N');
    DimensionElementInsert(cDimName, '', sUnassignedAcctBS|' '|'SH1' , 'C');
    DimensionElementInsert(cDimName, '', sUnassignedAcctBS|' '|'AH1' , 'C');
    DimensionElementInsert(cDimName, '', sUnassignedAcctBS|' '|'AH2' , 'C');
    DimensionElementInsert(cDimName, '', sUnassignedAcctBS|' '|'AH3' , 'C');

    DimensionElementInsert(cDimName, '',  'BS', 'C');
    DimensionElementInsert(cDimName, '',  'BS AH1', 'C');
    DimensionElementInsert(cDimName, '',  'BS AH2', 'C');
    DimensionElementInsert(cDimName, '',  'BS AH3', 'C');
    DimensionElementComponentAdd(cDimName, 'SH1', 'BS', 1);
    DimensionElementComponentAdd(cDimName, 'AH1', 'BS AH1', 1);
    DimensionElementComponentAdd(cDimName, 'AH2', 'BS AH2', 1);
    DimensionElementComponentAdd(cDimName, 'AH3', 'BS AH3', 1);


    DimensionElementComponentAdd(cDimName, 'BS', sUnassignedAcctBS|' '|'SH1', 1);
    DimensionElementComponentAdd(cDimName, 'BS AH1', sUnassignedAcctBS|' '|'AH1', 1);
    DimensionElementComponentAdd(cDimName, 'BS AH2', sUnassignedAcctBS|' '|'AH2', 1);
    DimensionElementComponentAdd(cDimName, 'BS AH3', sUnassignedAcctBS|' '|'AH3', 1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctBS|' '|'SH1',GLCode,1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctBS|' '|'AH1',GLCode,1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctBS|' '|'AH2',GLCode,1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctBS|' '|'AH3',GLCode,1);

    ELSEIF(DIMIX(cDimName, GLCode ) = 0 & pGLAH = 2);
    DimensionElementInsert(cDimName, '',  GLCode, 'N');
    DimensionElementInsert(cDimName, '', sUnassignedAcctBS|' '|'SH1' , 'C');
    DimensionElementInsert(cDimName, '', sUnassignedAcctBS|' '|'AH1' , 'C');
    DimensionElementInsert(cDimName, '', sUnassignedAcctBS|' '|'AH2' , 'C');

    DimensionElementInsert(cDimName, '',  'BS', 'C');
    DimensionElementInsert(cDimName, '',  'BS AH1', 'C');
    DimensionElementInsert(cDimName, '',  'BS AH2', 'C');
    DimensionElementComponentAdd(cDimName, 'SH1', 'BS', 1);
    DimensionElementComponentAdd(cDimName, 'AH1', 'BS AH1', 1);
    DimensionElementComponentAdd(cDimName, 'AH2', 'BS AH2', 1);


    DimensionElementComponentAdd(cDimName, 'BS', sUnassignedAcctBS|' '|'SH1', 1);
    DimensionElementComponentAdd(cDimName, 'BS AH1', sUnassignedAcctBS|' '|'AH1', 1);
    DimensionElementComponentAdd(cDimName, 'BS AH2', sUnassignedAcctBS|' '|'AH2', 1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctBS|' '|'SH1',GLCode,1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctBS|' '|'AH1',GLCode,1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctBS|' '|'AH2',GLCode,1);

    ELSEIF(DIMIX(cDimName, GLCode ) = 0 & pGLAH = 1);
    DimensionElementInsert(cDimName, '',  GLCode, 'N');
    DimensionElementInsert(cDimName, '', sUnassignedAcctBS|' '|'SH1' , 'C');
    DimensionElementInsert(cDimName, '', sUnassignedAcctBS|' '|'AH1' , 'C');

    DimensionElementInsert(cDimName, '',  'BS', 'C');
    DimensionElementInsert(cDimName, '',  'BS AH1', 'C');
    DimensionElementComponentAdd(cDimName, 'SH1', 'BS', 1);
    DimensionElementComponentAdd(cDimName, 'AH1', 'BS AH1', 1);

    DimensionElementComponentAdd(cDimName, 'BS', sUnassignedAcctBS|' '|'SH1', 1);
    DimensionElementComponentAdd(cDimName, 'BS AH1', sUnassignedAcctBS|' '|'AH1', 1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctBS|' '|'SH1',GLCode,1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctBS|' '|'AH1',GLCode,1);


    ELSEIF(DIMIX(cDimName, GLCode ) = 0 & pGLAH = 0);
    DimensionElementInsert(cDimName, '',  GLCode, 'N');
    DimensionElementInsert(cDimName, '', sUnassignedAcctBS|' '|'SH1' , 'C');
    DimensionElementInsert(cDimName, '',  'BS', 'C');
    DimensionElementComponentAdd(cDimName, 'SH1', 'BS', 1);
 
    DimensionElementComponentAdd(cDimName, 'BS', sUnassignedAcctBS|' '|'SH1', 1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctBS|' '|'SH1',GLCode,1);
EndIf;
EndIf;
 

####################PNL
#PL
########AccountCategory
#400000 – 499999 Revenue - PNL
#500000 – 899999 Expenses - PNL
#900000 – 919999 Depreciation - PNL
#920000 – 929999 Divestment - PNL
#930000 – 949999 NOC - PNL
#950000 – 954999 Statistical - Stat
#955000 – 999999 Other non-property costs - PNL

   IF((NUMBR(SUBST(DIMNM(cDimName,DIMIX(cDimName, GLCode )),1,6)) > 399999 & NUMBR(SUBST(DIMNM(cDimName,DIMIX(cDimName, GLCode )),1,6)) < 950000) 
         %  NUMBR(SUBST(DIMNM(cDimName,DIMIX(cDimName, GLCode )),1,6)) > 954999);

   IF(DIMIX(cDimName, GLCode ) = 0 & pGLAH = 3);
    DimensionElementInsert(cDimName, '',  GLCode, 'N');
    DimensionElementInsert(cDimName, '', sUnassignedAcctPL|' '|'SH1' , 'C');
    DimensionElementInsert(cDimName, '', sUnassignedAcctPL|' '|'AH1' , 'C');
    DimensionElementInsert(cDimName, '', sUnassignedAcctPL|' '|'AH2' , 'C');
    DimensionElementInsert(cDimName, '', sUnassignedAcctPL|' '|'AH3' , 'C');

    DimensionElementInsert(cDimName, '',  'PL', 'C');
    DimensionElementInsert(cDimName, '',  'PL AH1', 'C');
    DimensionElementInsert(cDimName, '',  'PL AH2', 'C');
    DimensionElementInsert(cDimName, '',  'PL AH3', 'C');
    DimensionElementComponentAdd(cDimName, 'SH1', 'PL', 1);
    DimensionElementComponentAdd(cDimName, 'AH1', 'PL AH1', 1);
    DimensionElementComponentAdd(cDimName, 'AH2', 'PL AH2', 1);
    DimensionElementComponentAdd(cDimName, 'AH3', 'PL AH3', 1);

    DimensionElementComponentAdd(cDimName, 'PL', sUnassignedAcctPL|' '|'SH1', 1);
    DimensionElementComponentAdd(cDimName, 'PL AH1', sUnassignedAcctPL|' '|'AH1', 1);
    DimensionElementComponentAdd(cDimName, 'PL AH2', sUnassignedAcctPL|' '|'AH2', 1);
    DimensionElementComponentAdd(cDimName, 'PL AH3', sUnassignedAcctPL|' '|'AH3', 1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctPL|' '|'SH1',GLCode,1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctPL|' '|'AH1',GLCode,1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctPL|' '|'AH2',GLCode,1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctPL|' '|'AH3',GLCode,1);

    ELSEIF(DIMIX(cDimName, GLCode ) = 0 & pGLAH = 2);
    DimensionElementInsert(cDimName, '',  GLCode, 'N');
    DimensionElementInsert(cDimName, '', sUnassignedAcctPL|' '|'SH1' , 'C');
    DimensionElementInsert(cDimName, '', sUnassignedAcctPL|' '|'AH1' , 'C');
    DimensionElementInsert(cDimName, '', sUnassignedAcctPL|' '|'AH2' , 'C');

    DimensionElementInsert(cDimName, '',  'PL', 'C');
    DimensionElementInsert(cDimName, '',  'PL AH1', 'C');
    DimensionElementInsert(cDimName, '',  'PL AH2', 'C');
 
    DimensionElementComponentAdd(cDimName, 'SH1', 'PL', 1);
    DimensionElementComponentAdd(cDimName, 'AH1', 'PL AH1', 1);
    DimensionElementComponentAdd(cDimName, 'AH2', 'PL AH2', 1);
 

    DimensionElementComponentAdd(cDimName, 'PL', sUnassignedAcctPL|' '|'SH1', 1);
    DimensionElementComponentAdd(cDimName, 'PL AH1', sUnassignedAcctPL|' '|'AH1', 1);
    DimensionElementComponentAdd(cDimName, 'PL AH2', sUnassignedAcctPL|' '|'AH2', 1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctPL|' '|'SH1',GLCode,1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctPL|' '|'AH1',GLCode,1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctPL|' '|'AH2',GLCode,1);

    ELSEIF(DIMIX(cDimName, GLCode ) = 0 & pGLAH = 1);
    DimensionElementInsert(cDimName, '',  GLCode, 'N');
    DimensionElementInsert(cDimName, '', sUnassignedAcctPL|' '|'SH1' , 'C');
    DimensionElementInsert(cDimName, '', sUnassignedAcctPL|' '|'AH1' , 'C');

    DimensionElementInsert(cDimName, '',  'PL', 'C');
    DimensionElementInsert(cDimName, '',  'PL AH1', 'C');
  
    DimensionElementComponentAdd(cDimName, 'SH1', 'PL', 1);
    DimensionElementComponentAdd(cDimName, 'AH1', 'PL AH1', 1);

    DimensionElementComponentAdd(cDimName, 'PL', sUnassignedAcctPL|' '|'SH1', 1);
    DimensionElementComponentAdd(cDimName, 'PL AH1', sUnassignedAcctPL|' '|'AH1', 1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctPL|' '|'SH1',GLCode,1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctPL|' '|'AH1',GLCode,1);


    ELSEIF(DIMIX(cDimName, GLCode ) = 0 & pGLAH = 0);
    DimensionElementInsert(cDimName, '',  GLCode, 'N');
    DimensionElementInsert(cDimName, '', sUnassignedAcctPL|' '|'SH1' , 'C');
    DimensionElementInsert(cDimName, '',  'PL', 'C');
    DimensionElementComponentAdd(cDimName, 'SH1', 'PL', 1);
    DimensionElementComponentAdd(cDimName, 'PL', sUnassignedAcctPL|' '|'SH1', 1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctPL|' '|'SH1',GLCode,1);
EndIf;
EndIf;

 
####STATISTICS
#STAT
########AccountCategory
#400000 – 499999 Revenue - PNL
#500000 – 899999 Expenses - PNL
#900000 – 919999 Depreciation - PNL
#920000 – 929999 Divestment - PNL
#930000 – 949999 NOC - PNL
#950000 – 954999 Statistical - Stat
#955000 – 999999 Other non-property costs - PNL

IF(NUMBR(SUBST(DIMNM(cDimName,DIMIX(cDimName, GLCode )),1,6)) > 949999 & NUMBR(SUBST(DIMNM(cDimName,DIMIX(cDimName, GLCode )),1,6)) < 955000);

 IF(DIMIX(cDimName, GLCode ) = 0 & pGLAH = 3);
    DimensionElementInsert(cDimName, '',  GLCode, 'N');
    DimensionElementInsert(cDimName, '', sUnassignedAcctST|' '|'SH1' , 'C');
    DimensionElementInsert(cDimName, '', sUnassignedAcctST|' '|'AH1' , 'C');
    DimensionElementInsert(cDimName, '', sUnassignedAcctST|' '|'AH2' , 'C');
    DimensionElementInsert(cDimName, '', sUnassignedAcctST|' '|'AH3' , 'C');
    DimensionElementInsert(cDimName, '',  'ST', 'C');
    DimensionElementInsert(cDimName, '',  'ST AH1', 'C');
    DimensionElementInsert(cDimName, '',  'ST AH2', 'C');
    DimensionElementInsert(cDimName, '',  'ST AH3', 'C');
    DimensionElementComponentAdd(cDimName, 'SH1', 'ST', 1);
    DimensionElementComponentAdd(cDimName, 'AH1', 'ST AH1', 1);
    DimensionElementComponentAdd(cDimName, 'AH2', 'ST AH2', 1);
    DimensionElementComponentAdd(cDimName, 'AH3', 'ST AH3', 1);
    DimensionElementComponentAdd(cDimName, 'ST', sUnassignedAcctST|' '|'SH1', 1);
    DimensionElementComponentAdd(cDimName, 'ST AH1', sUnassignedAcctST|' '|'AH1', 1);
    DimensionElementComponentAdd(cDimName, 'ST AH2', sUnassignedAcctST|' '|'AH2', 1);
    DimensionElementComponentAdd(cDimName, 'ST AH3', sUnassignedAcctST|' '|'AH3', 1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctST|' '|'SH1',GLCode,1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctST|' '|'AH1',GLCode,1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctST|' '|'AH2',GLCode,1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctST|' '|'AH3',GLCode,1);

    ELSEIF(DIMIX(cDimName, GLCode ) = 0 & pGLAH = 2);
    DimensionElementInsert(cDimName, '',  GLCode, 'N');
    DimensionElementInsert(cDimName, '', sUnassignedAcctST|' '|'SH1' , 'C');
    DimensionElementInsert(cDimName, '', sUnassignedAcctST|' '|'AH1' , 'C');
    DimensionElementInsert(cDimName, '', sUnassignedAcctST|' '|'AH2' , 'C');
    DimensionElementInsert(cDimName, '',  'ST', 'C');
    DimensionElementInsert(cDimName, '',  'ST AH1', 'C');
    DimensionElementInsert(cDimName, '',  'ST AH2', 'C');
    DimensionElementComponentAdd(cDimName, 'SH1', 'ST', 1);
    DimensionElementComponentAdd(cDimName, 'AH1', 'ST AH1', 1);
    DimensionElementComponentAdd(cDimName, 'AH2', 'ST AH2', 1);
    DimensionElementComponentAdd(cDimName, 'ST', sUnassignedAcctST|' '|'SH1', 1);
    DimensionElementComponentAdd(cDimName, 'ST AH1', sUnassignedAcctST|' '|'AH1', 1);
    DimensionElementComponentAdd(cDimName, 'ST AH2', sUnassignedAcctST|' '|'AH2', 1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctST|' '|'SH1',GLCode,1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctST|' '|'AH1',GLCode,1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctST|' '|'AH2',GLCode,1);

    ELSEIF(DIMIX(cDimName, GLCode ) = 0 & pGLAH = 1);
    DimensionElementInsert(cDimName, '',  GLCode, 'N');
    DimensionElementInsert(cDimName, '', sUnassignedAcctST|' '|'SH1' , 'C');
    DimensionElementInsert(cDimName, '', sUnassignedAcctST|' '|'AH1' , 'C');
    DimensionElementInsert(cDimName, '',  'ST', 'C');
    DimensionElementInsert(cDimName, '',  'ST AH1', 'C');
    DimensionElementComponentAdd(cDimName, 'SH1', 'ST', 1);
    DimensionElementComponentAdd(cDimName, 'AH1', 'ST AH1', 1);
    DimensionElementComponentAdd(cDimName, 'ST', sUnassignedAcctST|' '|'SH1', 1);
    DimensionElementComponentAdd(cDimName, 'ST AH1', sUnassignedAcctST|' '|'AH1', 1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctST|' '|'SH1',GLCode,1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctST|' '|'AH1',GLCode,1);


    ELSEIF(DIMIX(cDimName, GLCode ) = 0 & pGLAH = 0);
    DimensionElementInsert(cDimName, '',  GLCode, 'N');
    DimensionElementInsert(cDimName, '',  'ST', 'C');
    DimensionElementComponentAdd(cDimName, 'SH1', 'ST', 1);
    DimensionElementInsert(cDimName, '', sUnassignedAcctST|' '|'SH1' , 'C');
    DimensionElementComponentAdd(cDimName, 'ST', sUnassignedAcctST|' '|'SH1', 1);
    DimensionElementComponentAdd(cDimName, sUnassignedAcctST|' '|'SH1',GLCode,1);
EndIf;
EndIf;


################Build Sub for Sub Clients Only

###########Update SubAccount
  IF(cSubType @='Sub');
   IF(DIMIX(cDimName3, SubAcct ) = 0 & pSubAH = 1);
    DimensionElementInsert(cDimName3, '',  SubAcct, 'N');
    DimensionElementInsert(cDimName3, '', sUnassignedSub|' '|'SH1' , 'C');
    DimensionElementInsert(cDimName3, '', sUnassignedSub|' '|'AH1' , 'C');
    DimensionElementComponentAdd(cDimName3, 'SH1', sUnassignedSub|' '|'SH1', 1);
    DimensionElementComponentAdd(cDimName3, 'AH1', sUnassignedSub|' '|'AH1', 1);
    DimensionElementComponentAdd(cDimName3, sUnassignedSub|' '|'SH1',SubAcct,1);
    DimensionElementComponentAdd(cDimName3, sUnassignedSub|' '|'AH1',SubAcct,1);

   ELSEIF(DIMIX(cDimName3, SubAcct ) = 0 & pSubAH = 0);
    DimensionElementInsert(cDimName3, '',  SubAcct, 'N');
    DimensionElementInsert(cDimName3, '', sUnassignedSub|' '|'SH1' , 'C');
    DimensionElementComponentAdd(cDimName3, 'SH1', sUnassignedSub|' '|'SH1', 1);
    DimensionElementComponentAdd(cDimName3, sUnassignedSub|' '|'SH1',SubAcct,1);
  ENDIF;
ENDIF;


#####################################################################################Add Attributes
IF(DIMIX(cDimName2,sDateAttr) = 0);
   AttrInsert(cDimName,'Name' ,sDateAttr,'S');
EndIf;

IF(DIMIX(cDimName2,sTM1E1) = 0);
   AttrInsert(cDimName,sDateAttr,sTM1E1,'S');
EndIf;

IF(DIMIX(cDimName2,'AcctType') = 0);
   AttrInsert(cDimName,sTM1E1,'AcctType','S');
EndIf;

############################################################################Debug

If( pDebug >= 1 );
sMessage = 'Component: ' | GLCode | ' has been added in' | cDimName | ' dimension.';
  AsciiOutput( sDebugFile, sMessage );
EndIf;



574,22

#****Begin: Generated Statements***
#****End: Generated Statements****



  sDebugFile = cDebugFile | 'Data.debug';


###############Add Name and Company Attributes
#If( pDebug <= 1 );
#  ATTRPUTS('Yes',cDimName,GLCode,sTM1E1);
#  ATTRPUTS(Name,cDimName,GLCode,'Name');
  ATTRPUTS(AcctType,cDimName,GLCode,'AcctType');
#  ATTRPUTS(sDateAdd,cDimName,GLCode,sDateAttr );
#EndIf;


If( pDebug >= 1 );
sMessage = GLCode | ' has added the following attributes: Name: '| Name | ', AcctType: ' |AcctType;
  AsciiOutput( sDebugFile, sMessage );
EndIf;
575,37

#****Begin: Generated Statements***
#****End: Generated Statements****


################### Debug

If( pDebug >= 1 );

  # Set debug file name
  sDebugFile = cDebugFile | 'Epilog.debug';

  # Log errors
  If( nErrors <> 0 );
    AsciiOutput( sDebugFile, 'Errors Occurred' );
  EndIf;

  # Log finish time
  AsciiOutput( sDebugFile, 'Process Finished: ' | TimSt( Now, '\d-\m-\Y \h:\i:\s' ) );

EndIf;


###############Email File
IF( Lower( pEmailFile) @='yes'  ) ;
    vProcess = 'ProcessEmailWFileUnassignedGLSQL' ;
    ExecuteProcess(vProcess,'pSendTo', pEmail);
ENDIF;


### If errors occurred terminate process with a major error status ###

If( nErrors <> 0 );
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
