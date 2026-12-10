601,100
602,"update_dim_business_units_1_dim_mgmt"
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
589,","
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
572,21

#****Begin: Generated Statements***
#****End: Generated Statements****


#############################################################Constants
cDimName = 'BusUnits';
cDimName2 =  '}ElementAttributes_'|cDimName;
cCubeName = '}ElementAttributes_'|cDimName;
sLocalCube = 'local:'|cCubeName;
sBusAH = CELLGETN('Global Control', 'BusUnits AH Hierarchies', 'Value');
sBusAL = CELLGETN('Global Control', 'BusUnits AL Hierarchies', 'Value');
sBusAO = CELLGETN('Global Control', 'BusUnits AO Hierarchies', 'Value');
sEmail = CELLGETS('Global Control', 'Core Team Email', 'String');
cProcess = GETPROCESSNAME ;
cubMessages = '}ElementAttributes_}Processes';
elmSuccessMessage = 'Success' ;
elmFailureMessage = 'Failure' ;



573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,180

#****Begin: Generated Statements***
#****End: Generated Statements****



##############################################################Check Validation if value is 1 then error
eCnt = DIMSIZ( cDimName );
x = eCnt;

WHILE( x >=1);
   ElName = DIMNM( cDimName , x );
   IF( ATTRS(cDimName,ElName,'Validation')@='1');
      vMessage = 'ERROR: '| cDimName | ' Validation Error.  There are dupicate parents within a single hierarchy.  Please correct records where Validation value = 1';
      CELLPUTS ( vMessage, cubMessages, cProcess, elmFailureMessage);
      PROCESSERROR;
   ENDIF;
    x=x-1;
END;



#######################################Create Standard Hierarchy

 

IF( sBusAH < 11 );
ExecuteProcess('update_dim_business_units_2_hierarchy_build',
       'pHierarchy','SH1',
       'pEmailFile',' ',
        'pSendTo',' ',
        'pSecurityRefresh','0'
);
EndIf;

IF( sBusAH >0 );
ExecuteProcess('update_dim_business_units_2_hierarchy_build',
       'pHierarchy','AH1',
       'pEmailFile','Yes',
       'pSendTo',sEmail,
        'pSecurityRefresh','0'
);
EndIf;    

IF( sBusAH >1 );
ExecuteProcess('update_dim_business_units_2_hierarchy_build',
       'pHierarchy','AH2',
       'pEmailFile',' ',
        'pSendTo',' ',
        'pSecurityRefresh','0'
);

EndIf;

IF( sBusAH >2 );
ExecuteProcess('update_dim_business_units_2_hierarchy_build',
       'pHierarchy','AH3',
       'pEmailFile',' ',
        'pSendTo',' ',
        'pSecurityRefresh','0'
);

EndIf;

IF( sBusAH >3 );
ExecuteProcess('update_dim_business_units_2_hierarchy_build',
       'pHierarchy','AH4',
       'pEmailFile',' ',
        'pSendTo',' ',
        'pSecurityRefresh','0'
);
EndIf;

IF( sBusAH >4 );
ExecuteProcess('update_dim_business_units_2_hierarchy_build',
       'pHierarchy','AH5',
       'pEmailFile',' ',
        'pSendTo',' ',
        'pSecurityRefresh','0'
);
EndIf;

IF( sBusAH >5 );
ExecuteProcess('update_dim_business_units_2_hierarchy_build',
       'pHierarchy','AH6',
       'pEmailFile',' ',
        'pSendTo',' ',
        'pSecurityRefresh','0'
);
EndIf;

IF( sBusAH >6 );
ExecuteProcess('update_dim_business_units_2_hierarchy_build',
       'pHierarchy','AH7',
       'pEmailFile',' ',
        'pSendTo',' ',
        'pSecurityRefresh','0'
);
EndIf;

IF( sBusAH >7 );
ExecuteProcess('update_dim_business_units_2_hierarchy_build',
       'pHierarchy','AH8',
       'pEmailFile',' ',
        'pSendTo',' ',
        'pSecurityRefresh','0'
);
EndIf;

IF( sBusAH >8 );
ExecuteProcess('update_dim_business_units_2_hierarchy_build',
       'pHierarchy','AH9',
       'pEmailFile',' ',
        'pSendTo',' ',
        'pSecurityRefresh','0'
);
EndIf;
IF( sBusAH >9 );
ExecuteProcess('update_dim_business_units_2_hierarchy_build',
       'pHierarchy','AH10',
       'pEmailFile',' ',
        'pSendTo',' ',
        'pSecurityRefresh','0'
);
EndIf;

 
########Leases Hierarchies###########
IF( sBusAL >0 );
ExecuteProcess('update_dim_business_units_2_hierarchy_build',
       'pHierarchy','AL1',
       'pEmailFile','',
        'pSendTo',' ',
        'pSecurityRefresh','0'
);

#### Update Property Manager, Asset Manager and Asset Director Dimension
ExecuteProcess('update_dim_propertymanager');

EndIf;    

 IF( sBusAO >0 );
ExecuteProcess('update_dim_business_units_2_hierarchy_build',
       'pHierarchy','AO2',
       'pEmailFile',' ',
        'pSendTo',' ',
        'pSecurityRefresh','0'
);
EndIf;    

 IF( sBusAO >1 );
ExecuteProcess('update_dim_business_units_2_hierarchy_build',
       'pHierarchy','AO3',
       'pEmailFile',' ',
        'pSendTo',' ',
        'pSecurityRefresh','0'
);
EndIf;    

#Create / Update AC1 Hierarchy
cEnablePlanningLevel=DIMIX('Global Control Items','Select Level of Planning');
IF(cEnablePlanningLevel<>0);
	cConsolidatePlanning = CellGetS('Global Control','Consolidated level planning','String');
	cPlanningLevel=CellGetS('Global Control','Select Level of Planning','String');
ENDIF;
IF(cPlanningLevel@<>'' & cConsolidatePlanning@='Yes');
	ExecuteProcess('update_dim_business_units_2_hierarchy_build_2_AC1',
	'pHierarchy', 'AC1',
	'pEmailFile', 'no',
	'pSendTo', 'tm1admin@am.jll.com',
	'pDeleteAllElements', 1
	);
endif;

#############Refresh Security ############################
pDim='BusUnits';
sSecurityUpdate = 'sProcessElementSecurity';
ExecuteProcess( sSecurityUpdate, 'pDim', pDim);

SecurityRefresh;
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
