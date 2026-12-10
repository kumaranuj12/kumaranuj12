601,100
602,"update_dim_company_sql"
562,"ODBC"
586,"tm1RODW"
585,"tm1RODW"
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
566,5
SELECT
  [CCCO] as 'Company'
 ,[CCNAME] as 'Name'
 ,[CCCRCD] as 'Currency'
  FROM [Stage_E1].[PRODDTA].[F0010]
567,","
588,"."
589,","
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
pEmail,"TM1Admin@am.jll.com"
637,3
pDebug,"1 to debug"
pEmailFile,""
pEmail,""
577,3
Company
Name
Currency
578,3
2
2
2
579,3
1
2
3
580,3
0
0
0
581,3
0
0
0
582,3
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,123

#****Begin: Generated Statements***
#****End: Generated Statements****


#############################################################Constants
cClient = CELLGETS('Global Control', 'Client Name', 'String');
cClientServerName = CELLGETS('Global Control', 'Client Server Name', 'String');
cExportPath = CELLGETS('Global Control','Export Folder', 'String');  
cProcessName = GetProcessName();
cTimeStamp = TimST(Now,'\Y\m\d\h\i\s');
sRandomInt = NumbertoString( INT( RAND() * 1000));
cDebugFile  = GetProcessErrorFileDirectory|cProcessName|'.'|cTimeStamp| '.' | sRandomInt ;
cDimName = 'Company';
cDimName2 =  '}ElementAttributes_'|cDimName;
sDateAttr = 'CreationDate';
sTM1E1 = 'TM1E1';
sCompany ='Company';
sDateAdd = TimST(Now,'\M\D\Y'); 
pSendValue = 4;



### Initialize Debug ###

If( pDebug >= 1 );

  # Set debug file name
  sDebugFile = cDebugFile | 'Prolog.debug';

  # Log start time
  AsciiOutput( sDebugFile, 'Process Started: ' | TimSt( Now, '\d-\m-\Y \h:\i:\s' ) );

  # Log parametersi
  AsciiOutput( sDebugFile, '            Company                    : ' | Company );
  AsciiOutput( sDebugFile, '            Name                          : ' | Name );
  AsciiOutput( sDebugFile, '            Currency                     : ' | Currency );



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



###########################################################Define Company - This is the basis for defining Companies  to Load


#####Define SQL for Load

   sSQL =  '
SELECT
  [CCCO] as ''Company''
 ,[CCNAME] as ''Name''
 ,[CCCRCD] as ''Currency''
  FROM [Stage_E1].[PRODDTA].[F0010]
WHERE CCCO   in (' | sCompanyString | ')
';

 ###########################################Define Local Variables

DataSourceType = 'ODBC';
DataSourceNameForServer = 'TM1RODW';
DataSourceUserName = 'TM1_Readonly';
DataSourcePassword = 'tm1readonly';
DataSourceQuery = sSQL;






 


DataSourceType = 'ODBC';
DataSourceNameForServer = 'TM1RODW';
DataSourceUserName = 'TM1_Readonly';
DataSourcePassword = 'tm1readonly';
DataSourceQuery = sSQL;








 



573,19

#****Begin: Generated Statements***
#****End: Generated Statements****

####Trim leading and trailing from company cm 22818
Company = TRIM(Company);

##################Add Attributes if they do not exist

IF(DIMIX(cDimName2,'TM1E1')=0);
  ATTRINSERT(cDimName,'Name','TM1E1','S');
EndIf;

IF(DIMIX(cDimName2,'sDateAttr')=0);
  ATTRINSERT(cDimName,'Name','sDateAttr','S');
EndIf;


 
574,27

#****Begin: Generated Statements***
#****End: Generated Statements****


  sDebugFile = cDebugFile | 'Data.debug';


###############Add Name and Company Attributes
If( pDebug <= 1 );
IF(DIMIX(cDimName,Company)<>0);
  ATTRPUTS('Yes',cDimName,Company,'TM1E1');
  ATTRPUTS(Name,cDimName,Company,'Name');
  ATTRPUTS(Currency,cDimName,Company,'Currency');
  ATTRPUTS(sDateAdd,cDimName,Company,sDateAttr );
EndIf;
EndIf;


If( pDebug >= 1 );
sMessage = Company | ' has added the following attributes: Name: '| Name | ' and  Currency: ' |Currency;
  AsciiOutput( sDebugFile, sMessage );
EndIf;




575,38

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
    vProcess = 'ProcessEmailWFileUnassignedCOSQL' ;
    ExecuteProcess(vProcess,'pSendTo', pEmail);
ENDIF;

#Close Database Connection
vDataBase= 'tm1RODW';
ODBCClose(vDataBase);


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
