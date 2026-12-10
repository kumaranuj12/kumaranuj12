601,100
602,"ProcessUpdateSubsetFiscalMonthYear"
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
572,130

#****Begin: Generated Statements***
#****End: Generated Statements****


sDim = 'Fiscal Month Year';
LeaseNumberofYears=CellGetN('Global Control', 'Lease Number of Years Projection', 'Value'); 
## Budget ##
LeaseBaseYear=StringtoNumber(CellGetS('Global Control', 'Lease Budget Year', 'String')); 

sSub1='FiscalMonthsDetail';
sSub2='FiscalMonthsExpanded';
sSub3='FiscalMonthswithTotal';
sSub4='FiscalYears';

IF(SubsetExists(sDim, sSub1)=0);
	SubsetCreate(sDim, sSub1);
ELSE;
	SubsetDeleteAllElements(sDim, sSub1);
ENDIF;

IF(SubsetExists(sDim, sSub2)=0);
	SubsetCreate(sDim, sSub2);
ELSE;
	SubsetDeleteAllElements(sDim, sSub2);
ENDIF;

IF(SubsetExists(sDim, sSub3)=0);
	SubsetCreate(sDim, sSub3);
ELSE;
	SubsetDeleteAllElements(sDim, sSub3);
ENDIF;

IF(SubsetExists(sDim, sSub4)=0);
	SubsetCreate(sDim, sSub4);
ELSE;
	SubsetDeleteAllElements(sDim, sSub4);
ENDIF;

#count nbr year * 12 + nbr years + 1 to set subset enduser and level0
#put name as alias in attr cube


nFirstYear = DIMIX( sDim,  NumberToString(LeaseBaseYear) );
nMax = nFirstYear + LeaseNumberofYears * 13 ;


SubsetElementInsert(sDim, sSub2, 'Attribute', 0);
SubsetElementInsert(sDim, sSub3, 'Attribute', 0);
SubsetElementInsert(sDim, sSub3, 'All Month Years', 0);
nCtr = nFirstYear;

WHILE(nCtr < nMax);
	sEl = DIMNM(sDim, nCtr);
  	sLev=ELLEV(sDim, sEl);
	IF(sLev=0 & sEL@<>'Attribute');
		SubsetElementInsert(sDim, sSub1, sEl, 0);
	ENDIF;
	IF(sLev=0 % sLev=1);		
		SubsetElementInsert(sDim, sSub2, sEl, 0);
	ENDIF;
	SubsetElementInsert(sDim, sSub3, sEl, 0);
	IF(sLev=1);
		SubsetElementInsert(sDim, sSub4, sEl, 0);
	ENDIF;
	nCtr = nCtr + 1;
END;


#Forecast

sSub1='FiscalMonthsDetailF';
sSub2='FiscalMonthsExpandedF';
sSub3='FiscalMonthswithTotalF';
sSub4='FiscalYearsF';
LeaseBaseYear=StringtoNumber(CellGetS('Global Control', 'Lease Forecast Year', 'String')); 

IF(SubsetExists(sDim, sSub1)=0);
	SubsetCreate(sDim, sSub1);
ELSE;
	SubsetDeleteAllElements(sDim, sSub1);
ENDIF;

IF(SubsetExists(sDim, sSub2)=0);
	SubsetCreate(sDim, sSub2);
ELSE;
	SubsetDeleteAllElements(sDim, sSub2);
ENDIF;

IF(SubsetExists(sDim, sSub3)=0);
	SubsetCreate(sDim, sSub3);
ELSE;
	SubsetDeleteAllElements(sDim, sSub3);
ENDIF;

IF(SubsetExists(sDim, sSub4)=0);
	SubsetCreate(sDim, sSub4);
ELSE;
	SubsetDeleteAllElements(sDim, sSub4);
ENDIF;

#count nbr year * 12 + nbr years + 1 to set subset enduser and level0
#put name as alias in attr cube


nFirstYear = DIMIX( sDim,  NumberToString(LeaseBaseYear) );
nMax = nFirstYear + LeaseNumberofYears * 13 ;

SubsetElementInsert(sDim, sSub2, 'Attribute', 0);
SubsetElementInsert(sDim, sSub3, 'Attribute', 0);
SubsetElementInsert(sDim, sSub3, 'All Month Years', 0);
nCtr = nFirstYear;

WHILE(nCtr < nMax);
	sEl = DIMNM(sDim, nCtr);
  	sLev=ELLEV(sDim, sEl);
	IF(sLev=0 & sEL@<>'Attribute');
		SubsetElementInsert(sDim, sSub1, sEl, 0);
	ENDIF;

	IF(sLev=0 % sLev=1);		
		SubsetElementInsert(sDim, sSub2, sEl, 0);
	ENDIF;
	SubsetElementInsert(sDim, sSub3, sEl, 0);
	IF(sLev=1);
		SubsetElementInsert(sDim, sSub4, sEl, 0);
	ENDIF;
	nCtr = nCtr + 1;
END;

573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,6

#****Begin: Generated Statements***
#****End: Generated Statements****

ExecuteProcess('ProcessUpdateSubsetExpiryYears');
ExecuteProcess('ProcessUpdateSubsetFiscalYear');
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
