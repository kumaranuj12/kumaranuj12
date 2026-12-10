601,100
602,"update_data_leases_glaccount_mapping"
562,"CHARACTERDELIMITED"
586,"\\10.40.80.121\e$\TM1Models\PlanOpex47700\DataSources\Imports\Leases_GLAccount_Mapping.csv"
585,"\\10.40.80.121\e$\TM1Models\PlanOpex47700\DataSources\Imports\Leases_GLAccount_Mapping.csv"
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
pFileName
561,2
1
2
590,2
pDebug,0
pFileName,"Leases_GLAccount_Mapping.csv"
637,2
pDebug,"Debug = 1"
pFileName,"File Name"
577,5
JLLKey
CostType
CostCategory
StandardAP
StandardAR
578,5
2
2
2
2
2
579,5
1
2
3
4
5
580,5
0
0
0
0
0
581,5
0
0
0
0
0
582,5
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,86

#****Begin: Generated Statements***
#****End: Generated Statements****

##############Create Constants

cDim = 'Cost Type';
cClient = CELLGETS('Global Control', 'Client Name', 'String');
cClientServerName = CELLGETS('Global Control', 'Client Server Name', 'String');
cImportPath = CELLGETS('Global Control','Import Folder', 'String');  
cExportPath = CELLGETS('Global Control','Export Folder', 'String');           
vFileName = 'Leases_GLAccount_Mapping.csv';
sFullExportPath = cExportPath|vFileName;
cFileName =pFileName;
sFullPath = cImportPath|cFileName;
cProcessName = GetProcessName();
cTimeStamp = TimST(Now,'\Y\m\d\h\i\s');
sRandomInt = NumbertoString( INT( RAND() * 1000));
cDebugFile  = GetProcessErrorFileDirectory|cProcessName|'.'|cTimeStamp;
nRecordProcessedCount = 0;
nRecordPostedCount = 0;
sViewZero = cProcessName|' Zero';
pSubsetZero = cProcessName|' Zero';

#sBU = 'BusUnits';
#sUnassignedBU = 'Unassigned BusUnits' ;
#pBusAH = CELLGETN('Global Control', 'BusUnits AH Hierarchies', 'Value');
#pGLAH = CELLGETN('Global Control', 'GA Accounts AH Hierarchies', 'Value');
#pSubAH = CELLGETN('Global Control', 'SubAccounts AH Hierarchies', 'Value');
#sGL ='GL_Accounts' ;
#sUnassignedAcct = 'Unassigned GL' ;
#sUnassignedAcctBS = 'Unassigned GL Balance Sheet' ;
#sUnassignedAcctPL = 'Unassigned GL PL Account' ;
#sUnassignedAcctST = 'Unassigned GL Statistical' ;
#sCO ='Company';
#sSA ='SubAccounts' ;
#sUnassignedSub = 'Unassigned SubAccount';  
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
   AsciiOutput( sDebugFile, '           cCube                                  : '| cDim);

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
 
############################################################ Assign DataSource 

DataSourceType = 'CHARACTERDELIMITED';
DataSourceNameForServer = sFullPath;
DataSourceNameForClient = sFullPath;
DataSourceASCIIHeaderRows = 1;

 








573,37

#****Begin: Generated Statements***
#****End: Generated Statements****

############################Continue Debug

If( pDebug >=1 );
   #Set Debug File
   sDebugFile = cDebugFile | 'MetaData.debug';
EndIf;

##########################Update Elements in Dimension Cost Type

IF(JLLKey@<>' ');
   	IF(DIMIX('Cost Type', JLLKey ) = 0);
      		DIMENSIONELEMENTINSERT('Cost Type','',JLLKey,'n');
      		DIMENSIONELEMENTCOMPONENTADD('Cost Type','All Cost Type',JLLKey,1);
	ENDIF;
EndIf;

If( pDebug >=1 );
   
   ASCIIOUTPUT (sDebugFile, 'Review Cost Type Elements.','Cost Type',JLLKey);
   
ENDIF;












574,13

#****Begin: Generated Statements***
#****End: Generated Statements****

IF(Dimix('Cost Type', JLLKey)<>0);
	AttrPutS(CostType, cDim, JLLkey, 'Name');
	AttrPutS(CostCategory, cDim, JLLKey, 'CostCategory');
	AttrPutS(StandardAP, cDim, JLLKey, 'AccountsPayable');
	AttrPutS(StandardAR, cDim, JLLKey, 'AccountsReceivable');
ENDIF;



575,17

#****Begin: Generated Statements***
#****End: Generated Statements****

If( pDebug >=1 );

################Log Finish Time
          AsciiOutput ( sDebugFile, 'Record Processed: ' | NumberToString ( nRecordProcessedCount ) );
          AsciiOutput ( sDebugFile, 'Record Load: ' |  NumberToString ( nRecordPostedCount) );
          AsciiOutPut ( sDebugFile, 'Process Finished: ' | TimSt ( Now, '\d-\m-\Y \h:\i:\s' ) );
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
