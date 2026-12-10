601,100
602,"DWPush - Wrapper"
562,"NULL"
586,
585,
564,
565,"jrSZD6;XYpaod]cgPQ5g7h=SKgm?\y=R5P@T607:8J28huZqKk=oUJjGIww6zl7X58TsCN2a:xh=6;ghC=uhmqDo7mILZvzUbg\T=Nr?5^89Y2Pl]_MqNvcko?LmMn`NdErDzd@`?>>H4=bEumB>ina;Vo9S\27DQX]D\N^8Dzzp_\ZFWh1c13b=jJL1s4fh9K9nS8Fw"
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
560,1
pDebug
561,1
1
590,1
pDebug,0
637,1
pDebug,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,18

#****Begin: Generated Statements***
#****End: Generated Statements****


vClientType  = CellGetS('Global Control','Client Model Type','String');

ExecuteProcess('DWPush - Delete Version','pTableName','[ssdi].[DetailAnalysisCube]','pDebug',pDebug);

#Uncomment below 2 lines for Lease Clients
ExecuteProcess('DWPush - Delete Version','pTableName','[ssdi].[LeaseAnalysisCube]','pDebug',pDebug);
ExecuteProcess('DWPush - Lease Analysis Cube','pDebug',pDebug);

if (vClientType@='Detail');
	ExecuteProcess('DWPush - Detail Analysis Cube','pDebug',pDebug);
else;
	ExecuteProcess('DWPush - Analysis Cube','pDebug',pDebug);
endif;
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,18

#****Begin: Generated Statements***
#****End: Generated Statements****

pDim = 'Versions';
pSub = 'All Members';
subsetSize =  SubsetGetSize(pDim,pSub);
enumerator=1;
while (enumerator <= subsetSize);
	elementVersion = SubsetGetElementName(pDim,pSub,enumerator);
	#Change value of Flag
	if (ATTRS( 'Versions' , ElementVersion, 'DW Flag')@='Yes' & ATTRS( 'Versions' , ElementVersion, 'CurrentFiscalYr') @<> CellGetS('Global Control','DW Current Year','String'));
		AttrPutS('No', 'Versions', ElementVersion, 'DW Flag');
	endif;		

	enumerator=enumerator+1;
end;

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
