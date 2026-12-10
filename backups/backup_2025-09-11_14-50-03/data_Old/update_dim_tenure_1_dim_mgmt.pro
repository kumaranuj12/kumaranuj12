601,100
602,"update_dim_tenure_1_dim_mgmt"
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
572,28
#****Begin: Generated Statements***
#****End: Generated Statements****


#############################################################Constants
cDimName = 'Tenure ID';
cDimName2 =  '}ElementAttributes_'|cDimName;
cCubeName = '}ElementAttributes_'|cDimName;
sLocalCube = 'local:'|cCubeName;
pHTenure = CELLGETN('Global Control', 'Tenure AH Hierarchies', 'Value');
cProcess = GETPROCESSNAME ;
cubMessages = '}ElementAttributes_}Processes';
elmSuccessMessage = 'Success' ;
elmFailureMessage = 'Failure' ;

######################Add NA and All Subledger and Other
IF(DIMIX(cDimName,'NA')=0);
 DIMENSIONELEMENTINSERT(cDimName,'','NA','N');
EndIf;









573,1

574,1

575,70
#****Begin: Generated Statements***
#****End: Generated Statements****

##########No Tenure Type
sTenureType = CELLGETS( 'Global Control', 'Client Tenure Type' , 'String' );

##### Update Budget Region Dimension
ExecuteProcess('update_dim_budgetregion');

##############################################################Check Validation if value is 1 then error
cDimName = 'Tenure ID';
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


IF( pHTenure < 5  );
	ExecuteProcess('Update_Dim_tenure_2_ahit_hierarchy',
	'pDebug',0);
    
    ExecuteProcess('Update_Dim_tenure_2_ahg_hierarchy',
	'pDebug',0);

	ExecuteProcess('update_dim_tenure_2_hierarchy_build',
       	'pHierarchy','SH1',
	'pEmailFIle','No',
	'pSendTo','');
endif;

IF( pHTenure > 0 & pHTenure < 5 );
	ExecuteProcess('update_dim_tenure_2_hierarchy_build',
       	'pHierarchy','AH1',
        	'pEmailFIle','No',
	'pSendTo','');
EndIf;

IF( pHTenure > 1 & pHTenure < 5 );
	ExecuteProcess('update_dim_tenure_2_hierarchy_build',
       	'pHierarchy','AH2',
        	'pEmailFIle','No',
	'pSendTo','');
EndIf;

IF( pHTenure > 2 & pHTenure < 5  );
	ExecuteProcess('update_dim_tenure_2_hierarchy_build',
       	'pHierarchy','AH3',
        	'pEmailFIle','No',
	'pSendTo','');
EndIf;

IF( pHTenure = 4 );
	ExecuteProcess('update_dim_tenure_2_hierarchy_build',
       	'pHierarchy','AH4',
        	'pEmailFIle','No',
	'pSendTo','');
EndIf;


576,_ParameterConstraints=e30=
930,0
638,0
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
