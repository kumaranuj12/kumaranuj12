601,100
602,"ProcessUpdateSubsetExpiryYears"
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
572,43

#****Begin: Generated Statements***
#****End: Generated Statements****


LeaseNumberOfYears=CellGetN('Global Control', 'Lease Number of Years Projection', 'Value'); 
LeaseBaseYear=StringtoNumber(CellGetS('Global Control', 'Lease Base Year', 'String')); 

sDim = 'Expiry Years';
sSub1='ExpiryYearsNumber';
sSub2='ExpiryYearsDetail';

# Create subset
IF(SubsetExists(sDim, sSub1)=0);
	SubsetCreate(sDim, sSub1);
ELSE;
	SubsetDeleteAllElements(sDim, sSub1);
ENDIF;

# Create subset
IF(SubsetExists(sDim, sSub2)=0);
	SubsetCreate(sDim, sSub2);
ELSE;
	SubsetDeleteAllElements(sDim, sSub2);
ENDIF;

nMax = LeaseNumberOfYears;
nCtr = 1;
WHILE(nCtr <= nMax);
	sEl = DIMNM(sDim, nCtr);
  	sLev=ELLEV(sDim, sEl);

	SubsetElementInsert(sDim, sSub1, sEl, 0);
	SubsetElementInsert(sDim, sSub2, sEl, 0);

	nCtr = nCtr + 1;
END;

# Assign Subset Alias	
sAlias='AltName';
SubsetAliasSet( sDim, sSub1, sAlias );
SubsetAliasSet( sDim, sSub2, sAlias );

573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,3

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
