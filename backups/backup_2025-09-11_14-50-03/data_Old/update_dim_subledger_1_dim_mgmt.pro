601,100
602,"update_dim_subledger_1_dim_mgmt"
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
572,31

#****Begin: Generated Statements***
#****End: Generated Statements****


#############################################################Constants
cDimName = 'Subledger';
cDimName2 =  '}ElementAttributes_'|cDimName;
cCubeName = '}ElementAttributes_'|cDimName;
sLocalCube = 'local:'|cCubeName;
pSubLedger = CELLGETN('Global Control', 'SubLedger AH Hierarchies', 'Value');
cProcess = GETPROCESSNAME ;
cubMessages = '}ElementAttributes_}Processes';
elmSuccessMessage = 'Success' ;
elmFailureMessage = 'Failure' ;

######################Add NA and All Subledger and Other
IF(DIMIX(cDimName,'NA')=0);
 DIMENSIONELEMENTINSERT(cDimName,'','NA','N');
EndIf;
IF(DIMIX(cDimName,'All Subledger and Other')=0);
 DIMENSIONELEMENTINSERT(cDimName,'','All Subledger and Other','n');  
EndIF;








573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,63

#****Begin: Generated Statements***
#****End: Generated Statements****

##########No SubLedger Type
sSubledgerType = CELLGETS( 'Global Control', 'Client Subledger Type' , 'String' );


##############################################################Check Validation if value is 1 then error
eCnt = DIMSIZ( cDimName );
x = eCnt;

WHILE( x >=1);
   ElName = DIMNM( cDimName , x );
   IF( ATTRS(cDimName,ElName,'Validation')@='1');
      vMessage = 'ERROR: '| cDimName | ' Validation Error.  There are dupicate parents within a single hierarchy';
      CELLPUTS ( vMessage, cubMessages, cProcess, elmFailureMessage);
      PROCESSERROR;
   ENDIF;
    x=x-1;
END;


###############################################Create Standard Hierarchy




IF( pSubLedger >= 0 & pSubLedger < 4 );
ExecuteProcess('update_dim_subledger_2_hierarchy_build',
       'pHierarchy','SH1',
        'pDebug',0
);



IF( pSubLedger > 0 & pSubLedger < 4 );
ExecuteProcess('update_dim_subledger_2_hierarchy_build',
       'pHierarchy','AH1',
        'pDebug',0
);

EndIf;

IF( pSubLedger > 1 & pSubLedger < 4 );
ExecuteProcess('update_dim_subledger_2_hierarchy_build',
       'pHierarchy','AH2',
        'pDebug',0
);

EndIf;

IF( pSubLedger = 3 );
ExecuteProcess('update_dim_subledger_2_hierarchy_build',
       'pHierarchy','AH3',
        'pDebug',0
);

EndIf;

EndIf;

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
920,50000
921,""
922,""
923,0
924,""
925,""
926,""
927,""
