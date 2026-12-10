601,100
602,"ProcessDimensionAHITHierarchy"
562,"NULL"
586,"}ElementAttributes_GL_Accounts"
585,"}ElementAttributes_GL_Accounts"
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
570,All
571,
569,0
592,0
599,1000
560,4
pDebug
pElement
pInputTemplate
pDimension
561,4
1
2
2
2
590,4
pDebug,0
pElement,""
pInputTemplate,""
pDimension,""
637,4
pDebug,"Enter 1 to Debug"
pElement,""
pInputTemplate,""
pDimension,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,106

#****Begin: Generated Statements***
#****End: Generated Statements****


#############################################Prolog relaced Dynamic Subsets with Static to allow delete to be added. 1/4/17
###########################Constants 1/4/17

cClientName = CELLGETS( 'Global Control', 'Client Name' , 'String' );
cDimName = pDimension;
cTnode = UPPER('AHIT');
cElementName = DimensionElementPrincipalName(cDimName,pElement);
cControlCube = '}ElementAttributes_';
cCubeName = '}ElementAttributes_'|pDimension;
cDimName2 = '}ElementAttributes_'|pDimension;
cProcessName = GetProcessName( );
cViewNameTransfer =  'VE-'  | cProcessName | '-Get' ;
cExportPath = CELLGETS( 'Global Control', 'Export Folder' , 'String' );
cImportPath = CELLGETS( 'Global Control', 'Import Folder' , 'String' );
cFileName = pDimension|'.csv';
cMetadataFileName = pDimension|'.csv';
cDataFileName = pDimension|' Names.csv';
cMetadataPath = cExportPath | cMetadataFileName;
cDataPath = cExportPath | cDataFileName;
cViewNameTransfer  =   'VE-'  | cProcessName | '-Get' ;
cProcessName = GetProcessName();
cTimeStamp = TimST(Now,'\Y\m\d\h\i\s');
sRandomInt = NumbertoString( INT( RAND() * 1000));
cDebugFile  = GetProcessErrorFileDirectory|cProcessName|'.'|cTimeStamp;
vHeaderInsert1 ='yes';
vHeaderInsert2 ='yes';

#############################################################Debug
nMetaCount = 0;
nDataCount  = 0;

IF( pDebug >=1);
   sFulPath = cImportPath|cFileName;
   #Set Debug file name
   sDebugFile = cDebugFile|'Prolog.debug';

   #Log start time
   AsciiOutput( sDebugFile,'Process Started: '|Timst( Now, '\d-\m-\Y\h:\i:\s') );

   AsciiOutput( sDebugFile, 'Constants: cClientServerName      : '|cImportPath|cFileName);
   AsciiOutput( sDebugFile, '            GLCode : '| pElement);
   AsciiOutput( sDebugFile, '            Input Template                  : '| pInputTemplate);
EndIf;

##############Validate Constants
nErrors = 0;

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

##############################################################Check if Element Exists
   IF( Trim( pElement ) @=' ');
     nErrors = 1;
     sMessage = 'No Element Defined';
     If( pDebug >= 1);
      AsciiOutput ( sDebugFile, sMessage );
     EndIf;    
     DatSourceType = 'NULL';   
     ItemReject (sMessage);
   EndIf;


##############################################################Check if Input is set Exists
   IF( Trim( pInputTemplate ) @=' ');
     nErrors = 1;
     sMessage = 'No Value for Input Template Defined';
     If( pDebug >= 1);
      AsciiOutput ( sDebugFile, sMessage );
     EndIf;    
     DatSourceType = 'NULL';   
     ItemReject (sMessage);
   EndIf;


########################Metadata Constants Existing Code 1/4/17

############Delete Element from AHIT
cParent = 'AHIT';
IF(DIMIX(cDimName,'AHIT')<>0);
       IF(Lower(ATTRS(cDimName,pElement,'InputTemplate')) @<> 'yes');
        DIMENSIONELEMENTCOMPONENTDELETE(cDimName,cParent,cElementName);
ENDIF;
ENDIF;


############Add element to AHIT
cParent = 'AHIT';
IF(DIMIX(cDimName,'AHIT')<>0);
       IF(Lower(ATTRS(cDimName,pElement,'InputTemplate')) @= 'yes');
        DIMENSIONELEMENTCOMPONENTADD(cDimName,cParent,cElementName,1.000000);
ENDIF;
ENDIF;

573,11

#****Begin: Generated Statements***
#****End: Generated Statements****





 


574,9

#****Begin: Generated Statements***
#****End: Generated Statements****






575,13

#****Begin: Generated Statements***
#****End: Generated Statements****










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
