601,100
602,"ProcessUpdateSubsetFiscalYear"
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
572,35

#****Begin: Generated Statements***
#****End: Generated Statements****

LeaseNumberofYears=CellGetN('Global Control', 'Lease Number of Years Projection', 'Value'); 
LeaseBaseYear=StringtoNumber(CellGetS('Global Control', 'Lease Base Year', 'String')); 

sDim = 'Fiscal Years';
sSub1='FiscalYearRange';

IF(SubsetExists(sDim, sSub1)=0);
	SubsetCreate(sDim, sSub1);
ELSE;
	SubsetDeleteAllElements(sDim, sSub1);
ENDIF;

# Colocar el name como alias en el cubo de atributos

sDim = 'Fiscal Years';
nMax = LeaseNumberOfYears + 1;
nCtr = 2;
WHILE(nCtr <= nMax);
	sEl = DIMNM(sDim,nCtr);
	sLev=ELLEV(sDim, sEl);
	IF(sLev=0);
		NameYear=Numbertostring(LeaseBaseYear + nCtr-2);
		SubsetElementInsert(sDim, sSub1, NameYear, 0);
	ENDIF;
	nCtr = nCtr + 1;
END;
	
sAlias='AltName';
SubsetAliasSet(sDim, sSub1, sAlias );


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
