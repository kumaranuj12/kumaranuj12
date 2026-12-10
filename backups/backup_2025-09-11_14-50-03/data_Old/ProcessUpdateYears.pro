601,100
602,"ProcessUpdateYears"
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
560,4
pYearE1
pYearActual
pYearDWPushCurrent
pNumberYears
561,4
2
2
2
2
590,4
pYearE1,""
pYearActual,""
pYearDWPushCurrent,""
pNumberYears,""
637,4
pYearE1,""
pYearActual,""
pYearDWPushCurrent,""
pNumberYears,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,53

#****Begin: Generated Statements***
#****End: Generated Statements****


CellPutS(pYearE1, 'Global Control', 'E1 Calendar', 'String');
CellPutS(pYearActual, 'Global Control', 'Budget Year', 'String');
CellPutS(pYearActual, 'Global Control', 'Forecast Year', 'String');
CellPutS(pYearDWPushCurrent, 'Global Control', 'DW Current Year', 'String');
CellPutS(pNumberYears,'Global Control', 'FM Years', 'String');


vNumberYears = StringToNumber(pNumberYears);
	

if (SubsetExists( 'Fiscal Years', 'FMReport' )=0);
	SubsetCreate( 'Fiscal Years', 'FMReport');
else;
	SubsetDeleteAllElements( 'Fiscal Years', 'FMReport' );
endif;

if (SubsetExists( 'Fiscal Years', 'FMBudget' )=0);
	SubsetCreate( 'Fiscal Years', 'FMBudget');
else;
	SubsetDeleteAllElements( 'Fiscal Years', 'FMBudget' );
endif;

if (SubsetExists( 'Fiscal Years', 'FMForecast' )=0);
	SubsetCreate( 'Fiscal Years', 'FMForecast');
else;
	SubsetDeleteAllElements( 'Fiscal Years', 'FMForecast' );
endif;


vBudget = CellGetS('Global Control', 'Budget Year', 'String');
vForecast  = CellGetS('Global Control', 'Forecast Year', 'String');
vReport = CellGetS('Global Control', 'Reporting Year', 'String');
nIndex = 1;
WHILE( nIndex <= vNumberYears );
	SubsetElementInsert( 'Fiscal Years', 'FMBudget', vBudget, 0 );
	SubsetElementInsert( 'Fiscal Years', 'FMForecast', vForecast, 0 );
	SubsetElementInsert( 'Fiscal Years', 'FMReport', vReport, 0 );
	vBudget = DNEXT( 'Fiscal Years', vBudget );
	vForecast = DNEXT( 'Fiscal Years', vForecast );
	vReport = DNEXT( 'Fiscal Years', vReport );
	nIndex = nIndex + 1;
END;


SubsetAliasSet( 'Fiscal Years', 'FMBudget', 'AltName' );
SubsetAliasSet( 'Fiscal Years', 'FMForecast', 'AltName' );
SubsetAliasSet( 'Fiscal Years', 'FMReport', 'AltName' );

573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,3

#****Begin: Generated Statements***
#****End: Generated Statements****
576,CubeAction=1511DataAction=1503CubeLogChanges=0_ParameterConstraints=e30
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
