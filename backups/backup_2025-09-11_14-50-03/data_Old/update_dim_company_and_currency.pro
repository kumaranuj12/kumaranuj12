601,100
602,"update_dim_company_and_currency"
562,"CHARACTERDELIMITED"
586,"E:\TM1Models\PlanOpex47700\DataSources\Imports\Company_Load.csv"
585,"E:\TM1Models\PlanOpex47700\DataSources\Imports\Company_Load.csv"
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
560,2
pDebug
pDeleteAllElements
561,2
1
1
590,2
pDebug,0
pDeleteAllElements,1
637,2
pDebug,"1 to export to log file"
pDeleteAllElements,"1 to delete all elements in dimension"
577,4
vElements
vName
vCurrency
vLedger
578,4
2
2
2
2
579,4
1
2
3
4
580,4
0
0
0
0
581,4
0
0
0
0
582,4
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,136


#****Begin: Generated Statements***
#****End: Generated Statements****

###This Process will create the company dimension from file and load standard attributes CM111916

######################################################Constants
cDimension = 'Company';
cDimension1 = 'Currency';
cDimension2 = 'Currency From';
cDimension3 = 'Currency To';
cDimension4 = 'Currency_Codes';
cDimension5 =  '}ElementAttributes_'|cDimension;
cElmLength = '5';
cCurrencyLength = '3';
cDimensionParent = 'All Companies';
cDimension1Parent = 'All Currency';
cDimension2Parent = 'All Currency';
cDimension3Parent = 'All Currency';
cDimParent = 'All Business Units';
cAttr1=  'Name';
cAttr2=  'Currency';
cAttr3 = 'Name';
cAttr4 ='Ledger';
cAttr1Type ='S';
cAttr2Type ='S';
cAttr3Type = 'A';
cAttr4Type ='S';
cBaseCurrency = 'USD';
cClient = CELLGETS('Global Control', 'Client Name', 'String');
cClientServerName = CELLGETS('Global Control', 'Client Server Name', 'String');
cImportPath = CELLGETS('Global Control','Import Folder', 'String');  
cFileName = 'Company_Load.csv';
sFullPath = cImportPath|cFileName;
cProcessName = GetProcessName();
cTimeStamp = TimST(Now,'\Y\m\d\h\i\s');
sRandomInt = NumbertoString( INT( RAND() * 1000));
cDebugFile  = GetProcessErrorFileDirectory|cProcessName|'.'|cTimeStamp;

 

nMetaCount = 0;
nDataCount  = 0;

IF( pDebug >=1);
   sFulPath = cImportPath|cFileName;
   #Set Debug file name
   sDebugFile = cDebugFile|'Prolog.debug';
   
   #Log start time
   AsciiOutput( sDebugFile,'Process Started: '|Timst( Now, '\d-\m-\Y\h:\i:\s') );

###########################ASCII OUT SECTION
   #Log Variables, Constants and Strings
   AsciiOutput( sDebugFile, 'Constants: cClientServerName      : '|cImportPath|cFileName);
   AsciiOutput( sDebugFile, '            cFileName             : '| cFileName);
   AsciiOutput( sDebugFile, '            sFullPath               : '| sFullPath);
   AsciiOutput( sDebugFile, '            cDimension           : '| cDimension);
   AsciiOutput( sDebugFile, '            cAttr1                    : '| cAttr1);
   AsciiOutput( sDebugFile, '            cAttr2                    : '| cAttr2); 
   AsciiOutput( sDebugFile, '            cAttr1Type            : '| cAttr1Type);
   AsciiOutput( sDebugFile, '            cAttr2Type            : '| cAttr2Type);
EndIf;


##############Validate Constants
nErrors = 0;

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


##############################################################Check if Dimension Constant Exists
   IF( Trim( cDimension ) @=' ');
     nErrors = 1;
     sMessage = 'No dimension named in Constant Section of Process';
     If( pDebug >= 1);
      AsciiOutput ( sDebugFile, sMessage );
     EndIf;    
     DatSourceType = 'NULL';   
     ItemReject (sMessage);
   EndIf;


####################Build Dimension if it doesn't exist

IF( DIMENSIONEXISTS(cDimension) = 0);
     DIMENSIONCREATE(cDimension);
EndIF;

####################Delete All Elements

IF( pDeleteAllElements = 1);
DIMENSIONDELETEALLELEMENTS(cDimension);
DIMENSIONDELETEALLELEMENTS(cDimension1);
DIMENSIONDELETEALLELEMENTS(cDimension2);
DIMENSIONDELETEALLELEMENTS(cDimension3);

#ATTRDELETE(cDimension,cAttr1);
#ATTRDELETE(cDimension,cAttr2);
Endif;

##Set Sort for Elements
DIMENSIONSORTORDER(cDimension,'BYNAME','ASCENDING','BYHIERARCHY', 'ASCENDING');
DIMENSIONSORTORDER(cDimension1,'BYNAME','ASCENDING','BYHIERARCHY', 'ASCENDING');
DIMENSIONSORTORDER(cDimension2,'BYNAME','ASCENDING','BYHIERARCHY', 'ASCENDING');
DIMENSIONSORTORDER(cDimension3,'BYNAME','ASCENDING','BYHIERARCHY', 'ASCENDING');

###Insert Attributes
IF( DIMIX(cDimension5,cAttr1)=0);
ATTRINSERT(cDimension,'',cAttr1,cAttr1Type);
EndIf;
 
ATTRINSERT(cDimension,'',cAttr2,cAttr2Type);
ATTRINSERT(cDimension,'',cAttr4,cAttr4Type);

ATTRINSERT(cDimension1,'',cAttr3,cAttr3Type);
ATTRINSERT(cDimension2,'',cAttr3,cAttr3Type);
ATTRINSERT(cDimension3,'',cAttr3,cAttr3Type);


#### Assign DataSource 
DataSourceType = 'CHARACTERDELIMITED';
DataSourceNameForServer = sFullPath;
DataSourceNameForClient = sFullPath;
DataSourceASCIIHeaderRows = 1;

573,74

#****Begin: Generated Statements***
#****End: Generated Statements****

######Continue Debug
If( pDebug >=1 );

   #Set Debug File
   sDebugFile = cDebugFile | 'Metadata.debug';
EndIf;

#####Continue Check from Prolog

If( nErrors > 0 );
   ProcessBreak;
EndIf;


#####MetdataCount
nMetaCount  = nMetaCount +1;

###Buid Dimension
IF( pDebug <=1 );
   DIMENSIONELEMENTINSERT(cDimension,'',vElements,'n');
   DIMENSIONELEMENTINSERT(cDimension1,'',vCurrency,'n');
   DIMENSIONELEMENTINSERT(cDimension2,'',vCurrency,'n');
   DIMENSIONELEMENTINSERT(cDimension3,'',vCurrency,'n');
###Add USD as a base.
   DIMENSIONELEMENTINSERT(cDimension1,'',cBaseCurrency,'n');
   DIMENSIONELEMENTINSERT(cDimension2,'',cBaseCurrency,'n');
   DIMENSIONELEMENTINSERT(cDimension3,'',cBaseCurrency,'n');

##Add Parent Elements for Dimensions
   DIMENSIONELEMENTINSERT(cDimension,'',cDimensionParent,'c');
   DIMENSIONELEMENTINSERT(cDimension1,'',cDimension1Parent,'c');
   DIMENSIONELEMENTINSERT(cDimension2,'',cDimension2Parent,'c');
   DIMENSIONELEMENTINSERT(cDimension3,'',cDimension3Parent,'c');

##Create Child Parent
   DIMENSIONELEMENTCOMPONENTADD(cDimension, cDimensionParent, vElements,1);
   DIMENSIONELEMENTCOMPONENTADD(cDimension1, cDimension1Parent, vCurrency,1);
   DIMENSIONELEMENTCOMPONENTADD(cDimension2, cDimension2Parent, vCurrency,1);
   DIMENSIONELEMENTCOMPONENTADD(cDimension3, cDimension3Parent, vCurrency,1);
##ADD USD to Currency Related Dimension Parent
   DIMENSIONELEMENTCOMPONENTADD(cDimension1, cDimension1Parent, cBaseCurrency,1);
   DIMENSIONELEMENTCOMPONENTADD(cDimension2, cDimension2Parent, cBaseCurrency,1);
   DIMENSIONELEMENTCOMPONENTADD(cDimension3, cDimension3Parent, cBaseCurrency,1);

EndIf;


IF( pDebug >=1 );
      ASCIIOUTPUT(  sDebugFile , 'Element Added' , vElements,' For Dimension ',cDimension);
      ASCIIOUTPUT(  sDebugFile , 'Element Added' , vCurrency,' For Dimension ',cDimension1);
      ASCIIOUTPUT(  sDebugFile , 'Element Added' , vCurrency,' For Dimension ',cDimension2);
      ASCIIOUTPUT(  sDebugFile , 'Element Added' , vCurrency,' For Dimension ',cDimension3);
      ASCIIOUTPUT(  sDebugFile , 'Element Added' , cBaseCurrency,' For Dimension ',cDimension1);
      ASCIIOUTPUT(  sDebugFile , 'Element Added' , cBaseCurrency,' For Dimension ',cDimension2);
      ASCIIOUTPUT(  sDebugFile , 'Element Added' , cBaseCurrency,' For Dimension ',cDimension3);
      ASCIIOUTPUT(  sDebugFile , 'Element Added' , vCurrency,'To Parent',cDimension1Parent,' For Dimension ',cDimension1);
      ASCIIOUTPUT(  sDebugFile , 'Element Added' , vCurrency,'To Parent',cDimension2Parent,' For Dimension ',cDimension2);
      ASCIIOUTPUT(  sDebugFile , 'Element Added' , vCurrency,'To Parent',cDimension3Parent,' For Dimension ',cDimension3);
      ASCIIOUTPUT(  sDebugFile , 'Element Added' , cBaseCurrency,'To Parent',cDimension1Parent,' For Dimension ',cDimension1);
      ASCIIOUTPUT(  sDebugFile , 'Element Added' , cBaseCurrency,'To Parent',cDimension2Parent,' For Dimension ',cDimension2);
      ASCIIOUTPUT(  sDebugFile , 'Element Added' , cBaseCurrency,'To Parent',cDimension3Parent,' For Dimension ',cDimension3);
Endif;







 
574,45


#****Begin: Generated Statements***
#****End: Generated Statements****

############Currency Name
sCurrencyAlias = ATTRS(cDimension4,vCurrency,'Name');

######Continue Debug
If( pDebug >=1 );
   #Set Debug File
   sDebugFile = cDebugFile | 'Data.debug';
EndIf;


#Data Count
nDataCount = nDataCount + 1;


IF( pDebug <= 1 );
   IF( DIMIX(cDimension,vElements) <> 0 );
    ATTRPUTS(vName,cDimension,vElements,cAttr1);
    ATTRPUTS(vCurrency,cDimension,vElements,cAttr2);
    ATTRPUTS(vLedger,cDimension,vElements,cAttr4);

    ATTRPUTS(sCurrencyAlias ,cDimension1,vCurrency,cAttr3);
    ATTRPUTS(sCurrencyAlias ,cDimension2,vCurrency,cAttr3);
    ATTRPUTS(sCurrencyAlias ,cDimension3,vCurrency,cAttr3);


   EndIf;
 Endif;


  If( pDebug >= 1 );
     ASCIIOUTPUT (sDebugFile, 'Create Attribute.',cAttr1,vName);
     ASCIIOUTPUT (sDebugFile, 'Create Attribute.',cAttr2,vCurrency);
     ASCIIOUTPUT (sDebugFile, 'Create Attribute.',cAttr4,vLedger);
     ASCIIOUTPUT (sDebugFile, 'Create Attribute.',cAttr1,sCurrencyAlias);
     ASCIIOUTPUT (sDebugFile, 'Create Attribute.',cAttr2,sCurrencyAlias);
     ASCIIOUTPUT (sDebugFile, 'Create Attribute.',cAttr3,sCurrencyAlias);
  Endif;

 

575,32

#****Begin: Generated Statements***
#****End: Generated Statements****



IF(pDebug >= 1 );  

   #Set the Debug File for Epilog
   sDebugFile = cDebugFile | 'Epilog.debug';

   #Check for Errors
   IF( nErrors <> 0 );
      ASCIIOUTPUT ( sDebugFile, 'Errors Occurred' );
   EndIf;

  #Log Finish Time
  ASCIIOUTPUT( sDebugFile, 'Process Finished: '  | TimSt( Now, '\d-\m-\Y \h:\i:\s' ) );
EndIf;

####### If Errors occurred terminate process with error status
  IF( nErrors <> 0 );
       ProcessQuit;
Endif;



#############Refresh Security CM 11317 - Per Jenn's request on 11.2.17
sProcessName = 'sProcessSecurityUpdate';
EXECUTEPROCESS(sProcessName);


576,CubeAction=1511DataAction=1503CubeLogChanges=0_DeployParams={&quotdimensionConflictResolutions&quot:{}&#044&quotclass&quot:&quotDeployParams&quot&#044&quotdataAction&quot:&quotACCUMULATE&quot}_ParseParams={&quotskipRows&quot:&quot0&quot&#044&quotlocale&quot:{&quotlanguange&quot:&quoten&quot&#044&quotvariant&quot:&quot&quot&#044&quotcountry&quot:&quotUS&quot}&#044&quotdimensions&quot:[]&#044&quotmeasures&quot:[]&#044&quotnumColumns&quot:&quot3&quot&#044&quothasHeader&quot:&quottrue&quot}_importSourceDefinition={"sourceType":"FILE","originalColumns":null,"locale":{"localeIsDefault":false,"localeCurrencySymbol":"$","languageCode":"en","languageDisplay":"English","thousandsSeparator":",","localeCode":"en_US","localeCurrencyCode":"$","localeDisplay":"English (United States)","countryDisplay":"United States","countryCode":"US","decimalSeparator":"."},"excludedColumns":[],"processName":"update_dim_company_load_standard","columns":[{"expression":null,"numberOfLongItems":0,"columnType":"INT","columnKind":"Dimension","totalItemsNum":1,"totalValuesLength":5,"varName":"CoID","maxLength":5,"minLength":5,"columnName":"CoID","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":0},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":1,"totalValuesLength":7,"varName":"Name","maxLength":7,"minLength":7,"columnName":"Name","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":1},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":1,"totalValuesLength":3,"varName":"Currency","maxLength":3,"minLength":3,"columnName":"Currency","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":2}],"sourceTypeHasBeenChanged":false,"fileSource":{"fileType":"TEXT_DELIMITED","originalColumns":[],"filePath":"E:\\TM1Models\\PlanOpexVanilla\\DataSources\\Imports\\Company_Load.csv","excludedColumns":[],"columns":[{"expression":null,"numberOfLongItems":0,"columnType":"INT","columnKind":"Dimension","totalItemsNum":1,"totalValuesLength":5,"varName":"CoID","maxLength":5,"minLength":5,"columnName":"CoID","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":0},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":1,"totalValuesLength":7,"varName":"Name","maxLength":7,"minLength":7,"columnName":"Name","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":1},{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":1,"totalValuesLength":3,"varName":"Currency","maxLength":3,"minLength":3,"columnName":"Currency","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":2}],"dataShape":"LIST","parseParams":{"delimiter":",","thousandsSeparator":",","quote":"\"","startRow":0,"startColumn":0,"decimalSeparator":"."},"remotePath":"","shapeParams":{"checkForCrosstab":false,"hasLabels":true}}}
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
