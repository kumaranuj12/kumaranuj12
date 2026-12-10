601,100
602,"Utility_ChangeLeasesViews"
562,"NULL"
586,
585,
564,
565,"sxNiFhJbsZb1RMIQIL]aIwQ;ngnvfRi4E=JNCduA`?`uIheq9jqdnWx>oel>mgic^pl0YVA3uUgYr=ti>es\vRk3SitHynq?K8ID63fE^J2iCNVGNQYuLj_nzZqQiw5H_ZRPPRs\[9WzZJMY;6=7Dm>xmDnQY2vfWXSTSh1TJ\MKVN3M5=Peji_Ol>SuR9AFif7o@zl9"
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
572,43

#****Begin: Generated Statements***
#****End: Generated Statements****

CubeName = 'Leases Cube';
sViewLeaseByAttribute='Leases Attributes';
sViewLeaseByMonth='Leases by Month';
sViewLeaseByTotal='Leases Yearly Totals';
sDimName='SubAccounts';
sSubAccLevel0='level0';
#sSubAccDetail='SubAccountsDetail';

sClientSub=CellGetN('Global Control','Client SubAcct Type','Value');

IF(sClientSub=1);
	ViewSubsetAssign(CubeName, sViewLeaseByAttribute, sDimName, sSubAccLevel0);
	ViewRowDimensionSet(CubeName, sViewLeaseByAttribute, sDimName,4);
ELSE;

	ViewTitleDimensionSet(CubeName, sViewLeaseByAttribute, sDimName);
	ViewTitleElementSet(CubeName, sViewLeaseByAttribute, sDimName,2);

ENDIF; 

IF(sClientSub=1);
	ViewSubsetAssign(CubeName, sViewLeaseByMonth, sDimName, sSubAccLevel0);
	ViewRowDimensionSet(CubeName, sViewLeaseByMonth, sDimName,2);
ELSE;
	
	ViewTitleDimensionSet(CubeName, sViewLeaseByMonth, sDimName);
	ViewTitleElementSet(CubeName, sViewLeaseByMonth, sDimName,2);

ENDIF; 

IF(sClientSub=1);
	ViewSubsetAssign(CubeName, sViewLeaseByTotal, sDimName, sSubAccLevel0);
	ViewRowDimensionSet(CubeName, sViewLeaseByTotal, sDimName,4);
ELSE;

	ViewTitleDimensionSet(CubeName, sViewLeaseByTotal, sDimName);
	ViewTitleElementSet(CubeName,sViewLeaseByTotal, sDimName,2);

ENDIF; 
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,5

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
