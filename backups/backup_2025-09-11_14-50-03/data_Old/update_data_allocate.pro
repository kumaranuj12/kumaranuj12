601,100
602,"update_data_allocate"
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
560,3
pNode
pVersion
pYear
561,3
2
2
2
590,3
pNode,""
pVersion,""
pYear,""
637,3
pNode,""
pVersion,""
pYear,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,35

#****Begin: Generated Statements***
#****End: Generated Statements****

vClientType = CellGetS('Global Control', 'Client Model Type', 'String');
####################################################Setup if Consolidation
cPlanningLevel='No';
if (DIMIX('Global Control Items','Consolidated Level Planning')>0);
  cPlanningLevel=CellGetS('Global Control','Consolidated Level Planning','String');
endif;


AttrPutS('', '}Processes', GetProcessName(), 'Failure');

if (cPlanningLevel@<>'Yes');
  vMSG = 'Allocation data is not available.';
  AttrPutS(vMSG, '}Processes', GetProcessName(), 'Failure');
  CubeSaveData('ElementAttributes_}Processes');
 
else;
  if (vClientType@='Balances');
  	ExecuteProcess('update_data_allocate_balance',
  		 'pVersion', pVersion,
  		 'pYear',  pYear,
  		 'pNode', pNode
  		);
  else;
  	ExecuteProcess('update_data_allocate_detail',
  	 'pVersion', pVersion,
  	 'pYear',  pYear,
  	 'pNode', pNode
  	);
  	
  endif;
endif;
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,7

#****Begin: Generated Statements***
#****End: Generated Statements****

if (cPlanningLevel@<>'Yes');
	ProcessQuit();
endif;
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
