601,100
602,"ProcessUpdateLeaseReportSubsets"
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
pReportingBusUnits
pReportingSubAcct
pReportingTenureID
561,3
2
2
2
590,3
pReportingBusUnits,""
pReportingSubAcct,""
pReportingTenureID,""
637,3
pReportingBusUnits,""
pReportingSubAcct,""
pReportingTenureID,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,68
#****Begin: Generated Statements***
#****End: Generated Statements****

vClientSubAcctType = CellGetN('Global Control','Client SubAcct Type','Value');

aDim = 'BusUnits';
bDim = 'SubAccounts';
cDim = 'Tenure ID';

sSubName = 'Lease Report Subset';
if(SubsetExists( aDim, sSubName )=0);
	SubsetCreate( aDim, sSubName );
endif;
if(SubsetExists( bDim, sSubName )=0);
	SubsetCreate( bDim, sSubName );
endif;
if(SubsetExists( cDim, sSubName )=0);
	SubsetCreate( cDim, sSubName );
endif;


#### BusUnits

IF(pReportingBusUnits@='InputTemplate');
	sMDX = '{TM1DRILLDOWNMEMBER( {[' | aDim | '].[AHIT]}, ALL, RECURSIVE )}';
ELSEIF(SUBST(pReportingBusUnits,1,3)@='SH1');
	sMDX = '{TM1DRILLDOWNMEMBER( {[' | aDim | '].[SH1]}, ALL, RECURSIVE )}';
ELSE;
	sBase = SUBST(pReportingBusUnits,1,3);
	sMDX = '{TM1DRILLDOWNMEMBER( {[' | aDim | '].[' | sBase | ']}, ALL, RECURSIVE )}';
ENDIF;

SubsetMDXSet(aDim, sSubName, sMDX);



### SubAccounts

IF(vClientSubAcctType=1);
	IF(pReportingSubAcct@='InputTemplate');
		sMDX = '{TM1DRILLDOWNMEMBER( {[' | bDim | '].[AHIT]}, ALL, RECURSIVE )}';
	ELSEIF(SUBST(pReportingSubAcct,1,3)@='SH1');
		sMDX = '{TM1DRILLDOWNMEMBER( {[' | bDim | '].[SH1]}, ALL, RECURSIVE )}';
	ELSE;
		sBase = SUBST(pReportingSubAcct,1,3);
		sMDX = '{TM1DRILLDOWNMEMBER( {[' | bDim | '].[' | sBase | ']}, ALL, RECURSIVE )}';
	ENDIF;
ELSE;
	sMDX = '{[' | bDim | '].[NA]}';
ENDIF;

SubsetMDXSet(bDim, sSubName, sMDX);



#### Tenure ID

IF(pReportingTenureID@='InputTemplate');
	sMDX = '{TM1DRILLDOWNMEMBER( {[' | cDim | '].[AHIT]}, ALL, RECURSIVE )}';
ELSEIF(SUBST(pReportingTenureID,1,3)@='SH1');
	sMDX = '{TM1DRILLDOWNMEMBER( {[' | cDim | '].[SH1]}, ALL, RECURSIVE )}';
ELSE;
	sBase = SUBST(pReportingTenureID,1,3);
	sMDX = '{TM1DRILLDOWNMEMBER( {[' | cDim | '].[' | sBase | ']}, ALL, RECURSIVE )}';
ENDIF;

SubsetMDXSet(cDim, sSubName, sMDX);

573,1

574,1

575,2
#****Begin: Generated Statements***
#****End: Generated Statements****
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
920,50000
921,""
922,""
923,0
924,""
925,""
926,""
927,""
