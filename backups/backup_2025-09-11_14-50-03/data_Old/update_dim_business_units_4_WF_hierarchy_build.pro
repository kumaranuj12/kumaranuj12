601,100
602,"update_dim_business_units_4_WF_hierarchy_build"
562,"NULL"
586,"BusUnits"
585,"BusUnits"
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
571,All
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
572,40

#****Begin: Generated Statements***
#****End: Generated Statements****

###########################Constants###########################

cClientName = CELLGETS( 'Global Control', 'Client Name' , 'String' );
cDimName = 'BusUnits';
cControlCube = '}ElementAttributes_';
cCubeName = '}ElementAttributes_BusUnits';
cProcessName = GetProcessName( );
cViewNameTransfer =  'VE-'  | cProcessName | '-Get' ;
cExport = CELLGETS( 'Global Control', 'Export Folder' , 'String' );
cImport = CELLGETS( 'Global Control', 'Import Folder' , 'String' );
cMetadataFileName = 'BusUnitSH1.csv';
cDataFileName = 'BusUnitsdNames.csv';
cMetadataPath = cExport | cMetadataFileName;
cDataPath = cExport | cDataFileName;
cViewNameTransfer  =   'VE-'  | cProcessName | '-Get' ;


######################Create Workflow Subsets for Business Unit Dimension

######Delete Vanilla WF - This is for creating a new client.
sAppSubv = 'Approval Vanilla WF';
IF(SubsetExists(cDimName, sAppSubv)= 1);
     SubsetDestroy (cDimName, sAppSubv);
ENDIF;

sAppSub = 'Approval ' | cClientName | ' LEASES WF';

IF(SubsetExists(cDimName, sAppSub)= 1);
     SubsetDestroy (cDimName, sAppSub);
ENDIF;

  sMDX = '{TM1DRILLDOWNMEMBER( {[BusUnits].[AL1]}, ALL, RECURSIVE )}';
  SubsetCreatebyMDX(sAppSub, sMDX);
 SubsetMDXSet(cDimName, sAppSub, ''); 
 SubsetAliasSet(cDimName, sAppSub, 'DisplayName' );

573,14

#****Begin: Generated Statements***
#****End: Generated Statements****











574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,3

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
