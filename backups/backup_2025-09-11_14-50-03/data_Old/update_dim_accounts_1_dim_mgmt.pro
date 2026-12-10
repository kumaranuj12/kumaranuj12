601,100
602,"update_dim_accounts_1_dim_mgmt"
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
572,23
#****Begin: Generated Statements***
#****End: Generated Statements****



############################################################# Constants
cDimName = 'GL_Accounts';
cDimName2 =  '}ElementAttributes_'|cDimName;
cCubeName = '}ElementAttributes_'|cDimName;
sLocalCube = 'local:'|cCubeName;
pGLAH = CELLGETN('Global Control', 'GA Accounts AH Hierarchies', 'Value');
pGLAL = CELLGETN('Global Control', 'GA Accounts AL Hierarchies', 'Value');
pGLAO = CELLGETN('Global Control', 'GA Accounts AO Hierarchies', 'Value');
cProcess = GETPROCESSNAME ;
cubMessages = '}ElementAttributes_}Processes';
elmSuccessMessage = 'Success' ;
elmFailureMessage = 'Failure' ;






573,1

574,1

575,96
#****Begin: Generated Statements***
#****End: Generated Statements****

############################################################## Check Validation if value is 1 then error
eCnt = DIMSIZ( cDimName );
x = eCnt;

WHILE( x >=1);
	ElName = DIMNM( cDimName , x );
   	IF( ATTRS(cDimName,ElName,'Validation')@='1');
      		vMessage = 'ERROR: '| cDimName | ' Validation Error.  There are duplicate parents within a single hierarchy.  Please correct records where Validation value = 1';
      		CELLPUTS ( vMessage, cubMessages, cProcess, elmFailureMessage);
      		PROCESSERROR;
   	ENDIF;
    	x=x-1;
END;

############################################################## Create Hierarchies

IF( pGLAH >= 0 & pGLAH < 5);

	########################### Create Standard Hierarchy

	ExecuteProcess('update_dim_accounts_2_hierarchy_build', 'pHierarchy','SH1','pDebug',0);

	########################### Create Alt Hierarchies (AH1-AH4)

	IF( pGLAH > 0 & pGLAH < 5 );
		ExecuteProcess('update_dim_accounts_2_hierarchy_build', 'pHierarchy','AH1', 'pDebug',0,'pSecurityRefresh','0');
	EndIf;

	IF( pGLAH > 1 & pGLAH < 5 );
		ExecuteProcess('update_dim_accounts_2_hierarchy_build', 'pHierarchy','AH2', 'pDebug',0,'pSecurityRefresh','0');
	EndIf;

	IF( pGLAH > 2 & pGLAH < 5 );
		ExecuteProcess('update_dim_accounts_2_hierarchy_build', 'pHierarchy','AH3', 'pDebug',0,'pSecurityRefresh','0');
	EndIf;

	IF( pGLAH > 3 &  pGLAH < 5 );
		ExecuteProcess('update_dim_accounts_2_hierarchy_build', 'pHierarchy','AH4', 'pDebug',0,'pSecurityRefresh','0');
	EndIf;

EndIf;

########################### Create Alt Hierarchies (AL1-AL4)

IF( pGLAL >= 0 & pGLAL < 5 );

	IF( pGLAL > 0 & pGLAL < 5 );
		ExecuteProcess('update_dim_accounts_2_hierarchy_build', 'pHierarchy','AL1', 'pDebug',0,'pSecurityRefresh','0');
	EndIf;

	IF( pGLAL > 1 & pGLAL < 5 );
		ExecuteProcess('update_dim_accounts_2_hierarchy_build', 'pHierarchy','AL2', 'pDebug',0,'pSecurityRefresh','0');
	EndIf;

	IF( pGLAL > 2 & pGLAL < 5 );
		ExecuteProcess('update_dim_accounts_2_hierarchy_build', 'pHierarchy','AL3', 'pDebug',0,'pSecurityRefresh','0');
	EndIf;

	IF( pGLAL > 3 & pGLAL < 5 );
		ExecuteProcess('update_dim_accounts_2_hierarchy_build', 'pHierarchy','AL4', 'pDebug',0,'pSecurityRefresh','0');
	EndIf;

EndIf;

########################### Create Alt Hierarchies (AO1)

IF( pGLAO >= 0 & pGLAO < 5 );
	IF( pGLAO > 0 & pGLAO <5 );
		ExecuteProcess('update_dim_accounts_2_hierarchy_build', 'pHierarchy','AO1', 'pDebug',0,'pSecurityRefresh','0');
	EndIf;
EndIf;

if (ProcessExists( 'update_dim_accounts_1_picklists' )=1);
	ExecuteProcess('update_dim_accounts_1_picklists');
endif;



#Structure validation

if (ProcessExists( 'Dimension_HierarchyValidation' )=1);
	vMail = CellGetS('Global Control', 'Core Team Email', 'String');
	vValidation  = ExecuteProcess ('Dimension_HierarchyValidation','pDim', 'GL_Accounts','pSendTo', vMail, 'pSendMail', 'Yes','pMessageProcess', cProcess);
endif;


####### Refresh Security#####################

#Update Security
pDim='GL_Accounts';
sSecurityUpdate = 'sProcessElementSecurity';
ExecuteProcess( sSecurityUpdate, 'pDim', pDim);
SecurityRefresh;
576,_ParameterConstraints=e30=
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
