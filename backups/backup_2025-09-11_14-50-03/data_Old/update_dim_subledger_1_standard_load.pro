601,100
602,"update_dim_subledger_1_standard_load"
562,"CHARACTERDELIMITED"
586,"E:\TM1Models\PlanOpexVanilla\DataSources\Imports\Subledger_Load.csv"
585,"E:\TM1Models\PlanOpexVanilla\DataSources\Imports\Subledger_Load.csv"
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
560,3
pDebug
pDeleteAllElements
pCreateAllHierarchies
561,3
1
1
1
590,3
pDebug,0
pDeleteAllElements,1
pCreateAllHierarchies,1
637,3
pDebug,"1 to output process to log files."
pDeleteAllElements,"1 to delete all elements and attributes."
pCreateAllHierarchies,"1 to create all hierarchies"
577,12
SubLedger
Name
SH1Parent1
SH1Parent2
SH1Parent3
SH1Parent4
AH1Parent1
AH1Parent2
AH1Parent3
AH1Parent4
InputTemplate
CT_Subledger_Only
578,12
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
579,12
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
580,12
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
581,12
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
IgnoredInputVarName=JLL TESTVarType=32ColType=1165
603,0
572,152

#****Begin: Generated Statements***
#****End: Generated Statements****



#############################################################Constants
cClient = CELLGETS('Global Control', 'Client Name', 'String');
cClientServerName = CELLGETS('Global Control', 'Client Server Name', 'String');
cImportPath = CELLGETS('Global Control','Import Folder', 'String');  
cFileName = 'Subledger_Load.csv';
sFullPath = cImportPath|cFileName;
cProcessName = GetProcessName();
cTimeStamp = TimST(Now,'\Y\m\d\h\i\s');
sRandomInt = NumbertoString( INT( RAND() * 1000));
cDebugFile  = GetProcessErrorFileDirectory|cProcessName|'.'|cTimeStamp;
cDimName = 'Subledger';
cDimName2 =  '}ElementAttributes_'|cDimName;


###########################################################Create Dimension if it doesn't exist
IF(DimensionExists(cDimName) = 0);
    DImensionCreate(cDimName);
EndIf;

#############################################################Debug
nMetaCount = 0;
nDataCount  = 0;

IF( pDebug >=1);
   sFulPath = cImportPath|cFileName;
   #Set Debug file name
   sDebugFile = cDebugFile|'Prolog.debug';
   
   #Log start time
   AsciiOutput( sDebugFile,'Process Started: '|Timst( Now, '\d-\m-\Y\h:\i:\s') );
######################################################################Standard Attributes
   AsciiOutput( sDebugFile, 'Constants: cClientServerName      : '|cImportPath|cFileName);
   AsciiOutput( sDebugFile, '            Subledger                      : '| Subledger);
   AsciiOutput( sDebugFile, '            Name                     : '| Name);
   AsciiOutput( sDebugFile, '            SH1Parent1            : '| SH1Parent1);
   AsciiOutput( sDebugFile, '            SH1Parent2            : '| SH1Parent2);
   AsciiOutput( sDebugFile, '            SH1Parent3            : '| SH1Parent3);
   AsciiOutput( sDebugFile, '            SH1Parent4            : '| SH1Parent4);
   AsciiOutput( sDebugFile, '            AH1Parent1            : '| AH1Parent1);
   AsciiOutput( sDebugFile, '            AH1Parent2            : '| AH1Parent2);
   AsciiOutput( sDebugFile, '            AH1Parent3            : '| AH1Parent3);
   AsciiOutput( sDebugFile, '            AH1Parent4            : '| AH1Parent4);
   AsciiOutput( sDebugFile, '            InputTemplate            : '| InputTemplate);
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
   IF( Trim( cDimName ) @=' ');
     nErrors = 1;
     sMessage = 'No dimension named in Constant Section of Process';
     If( pDebug >= 1);
      AsciiOutput ( sDebugFile, sMessage );
     EndIf;    
     DatSourceType = 'NULL';   
     ItemReject (sMessage);
   EndIf;


####################Build Dimension if it doesn't exist.

IF( DIMENSIONEXISTS(cDimName) = 0);
     DIMENSIONCREATE(cDimName);
EndIF;


####################Delete All Elements

IF( pDeleteAllElements = 1);
DIMENSIONDELETEALLELEMENTS(cDimName);
Endif;


#############################Delete All Attributes If Deleting All Elements
IF(1=0);

IF( pDeleteAllElements = 1);
######################################################################Standard Attributes
   #ATTRDELETE(cDimName,'Name');
   ATTRDELETE(cDimName,'SH1Parent1');
   ATTRDELETE(cDimName,'SH1Parent2');
   ATTRDELETE(cDimName,'SH1Parent3');
   ATTRDELETE(cDimName,'SH1Parent4');
   ATTRDELETE(cDimName,'AH1Parent1');
   ATTRDELETE(cDimName,'AH1Parent2');
   ATTRDELETE(cDimName,'AH1Parent3');
   ATTRDELETE(cDimName,'AH1Parent4');
   ATTRDELETE(cDimName,'InputTemplate');
   ATTRDELETE(cDimName,'CT_Subledger_Only');

######################################################################Derived Standard Attributes not in file
   #ATTRDELETE(cDimName,'CodeName');
   #ATTRDELETE(cDimName,'DisplayName');
   #ATTRDELETE(cDimName,'DisplayNameCustom');
   #ATTRDELETE(cDimName,'NameCode');



EndIf;
EndIf;

############################################################################Insert Base Element Attributes

IF( DIMIX(cDimName2,'Name')=0);
   ATTRINSERT(cDimName,'','Name','S');
EndIf;
   ATTRINSERT(cDimName,'','SH1Parent1','S');
   ATTRINSERT(cDimName,'','SH1Parent2','S');
   ATTRINSERT(cDimName,'','SH1Parent3','S');
   ATTRINSERT(cDimName,'','SH1Parent4','S');
   ATTRINSERT(cDimName,'','AH1Parent1','S');
   ATTRINSERT(cDimName,'','AH1Parent2','S');
   ATTRINSERT(cDimName,'','AH1Parent3','S');
   ATTRINSERT(cDimName,'','AH1Parent4','S');
   ATTRINSERT(cDimName,'','InputTemplate','S');
   ATTRINSERT(cDimName,'','CT_Subledger_Only','S');

   #ATTRINSERT(cDimName,'','DisplayNameCustom','A');
   #ATTRINSERT(cDimName,'','DisplayName','A');
   #ATTRINSERT(cDimName,'','NameCode','A');
  # ATTRINSERT(cDimName,'','CodeName','A');



#####Set Element Sort Order
DIMENSIONSORTORDER(cDimName,'ByName','ASCENDING','ByHierarchy','ASCENDING');


#### Assign DataSource 
DataSourceType = 'CHARACTERDELIMITED';
DataSourceNameForServer = sFullPath;
DataSourceNameForClient = sFullPath;

573,44

#****Begin: Generated Statements***
#****End: Generated Statements****





##################################################################Continue Debug
If( pDebug >=1 );

   #Set Debug File
   sDebugFile = cDebugFile | 'Metadata.debug';
EndIf;

##################################################################Continue Check from Prolog

If( nErrors > 0 );
   ProcessBreak;
EndIf;


####################################################################MetdataCount
nMetaCount  = nMetaCount +1;

#####################################################################Add child level dimension elements
IF( pDebug <=1 );
   DIMENSIONELEMENTINSERT(cDimName,'',Subledger,'n');
EndIf;

IF( pDebug >=1 );
      ASCIIOUTPUT(  sDebugFile , 'Element Added' , Subledger,' For Dimension ',cDimName);
Endif;



IF(DIMIX(cDimName,'NA')=0);
   DIMENSIONELEMENTINSERT(cDimName,'','NA','n');
EndIf;

IF(DIMIX(cDimName,'All Subledger and Other')=0);
   DIMENSIONELEMENTINSERT(cDimName,'','All Subledger and Other','n');
EndIf;

574,38

#****Begin: Generated Statements***
#****End: Generated Statements****







#############################################################Load Standard Attributes

   ATTRPUTS(Name,cDimName,Subledger,'Name');
   ATTRPUTS(SH1Parent1,cDimName,Subledger,'SH1Parent1');
   ATTRPUTS(SH1Parent2,cDimName,Subledger,'SH1Parent2');
   ATTRPUTS(SH1Parent3,cDimName,Subledger,'SH1Parent3');
   ATTRPUTS(SH1Parent4,cDimName,Subledger,'SH1Parent4');
   ATTRPUTS(AH1Parent1,cDimName,Subledger,'AH1Parent1');
   ATTRPUTS(AH1Parent2,cDimName,Subledger,'AH1Parent2');
   ATTRPUTS(AH1Parent3,cDimName,Subledger,'AH1Parent3');
   ATTRPUTS(AH1Parent4,cDimName,Subledger,'AH1Parent4');
   ATTRPUTS(InputTemplate,cDimName,Subledger,'InputTemplate');
   ATTRPUTS(CT_Subledger_Only,cDimName,Subledger,'CT_Subledger_Only');


##################################################################Insert Conditional Attributes
#####################################These Atttributes will only be loaded if a value exists in the load file
 








 

575,55

#****Begin: Generated Statements***
#****End: Generated Statements****


#####Set Element Sort Order
DIMENSIONSORTORDER(cDimName2,'ByName','ASCENDING','ByHierarchy','ASCENDING');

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

####################################### If Errors occurred terminate process with error status
  IF( nErrors <> 0 );
       ProcessQuit;
Endif;

############Create Standard Hierarchies

IF(pCreateAllHierarchies = 1);

ExecuteProcess('update_dim_subledger_2_hierarchy_build',
       'pHierarchy','SH1',
        'pDebug', 0
);


ExecuteProcess('update_dim_subledger_2_hierarchy_build',
       'pHierarchy','AH1',
        'pDebug', 0
);


ExecuteProcess('update_dim_subledger_2_hierarchy_build',
       'pHierarchy','AHIT',
        'pDebug', 0
);

EndIf;

#############Refresh Security####################3
#Update Security
pDim='Subledger';
sSecurityUpdate = 'sProcessElementSecurity';
ExecuteProcess( sSecurityUpdate, 'pDim', pDim);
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
920,0
921,""
922,""
923,0
924,""
925,""
926,""
927,""
