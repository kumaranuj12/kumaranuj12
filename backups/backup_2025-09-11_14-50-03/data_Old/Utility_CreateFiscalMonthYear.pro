601,100
602,"Utility_CreateFiscalMonthYear"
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
572,64
#****Begin: Generated Statements***
#****End: Generated Statements****

CubeClearData('}ElementAttributes_Fiscal Month Year');
vDim = 'Fiscal Month Year';
vFirstYearMonthN = ATTRN('Calendar Months',ATTRS('Fiscal Months', 'M01', 'Name'),'Number');


AttrInsert( vDim, '', 'DisplayNameStrategic', 'A' );
AttrInsert( vDim, '', 'DisplayNameForecast', 'A' );
AttrInsert( vDim, '', 'PrevMonth', 'S' );
AttrInsert( vDim, '', 'NextMonth', 'S' );
AttrInsert( vDim, '', 'YearCalendarF', 'S' );
AttrInsert( vDim, '', 'MonthCalendarF', 'S' );
AttrInsert( vDim, '', 'MonthCalendar', 'S' );
AttrInsert( vDim, '', 'YearCalendar', 'S' );
AttrInsert( vDim, '', 'YearMap', 'S' );
AttrInsert( vDim, '', 'Year', 'S' );
AttrInsert( vDim, '', 'Month', 'S' );
AttrInsert( vDim, '', 'NameCode', 'A' );
AttrInsert( vDim, '', 'CodeName', 'A' );
AttrInsert( vDim, '', 'DisplayName', 'A' );
AttrInsert( vDim, '', 'YearParent', 'S' );

DimensionDeleteAllElements( vDim );
DimensionElementInsert( vDim, '', 'Attribute', 'N' );
DimensionElementInsert( vDim, '', 'All Month Years', 'C' );
sDimName = 'Fiscal Years';
sSubsetName = 'zLoop';
nSubsetCount = SubsetGetSize( sDimName, sSubsetName );
nSubsetIndex = 1;
WHILE( nSubsetIndex <= nSubsetCount );
	sSubsetElement = SubsetGetElementName( sDimName, sSubsetName, nSubsetIndex );
	DimensionElementInsert( vDim, '', sSubsetElement, 'C' );
	DimensionElementComponentAdd( vDim, 'All Month Years', sSubsetElement, 1 );

	sDimNameMonth = 'Fiscal Months';
	sSubsetNameMonth = 'Level 0';
	nSubsetCountMonth =  SubsetGetSize( sDimNameMonth, sSubsetNameMonth );
	nSubsetIndexMonth = 1;
	WHILE( nSubsetIndexMonth <= nSubsetCountMonth );
		sSubsetElementMonth = SubsetGetElementName( sDimNameMonth, sSubsetNameMonth, nSubsetIndexMonth );
		if (nSubsetIndexMonth<vFirstYearMonthN);
			vElemYear = NumberToString(StringToNumber(sSubsetElement) - 1) ;  
		else;
			vElemYear = sSubsetElement;
		endif;
		vElem = sSubsetElementMonth|' '|vElemYear;
		DimensionElementInsert( vDim, '', vElem, 'N' );
		DimensionElementComponentAdd( vDim, sSubsetElement, vElem, 1 );
		nSubsetIndexMonth = nSubsetIndexMonth + 1;
	END;
	nSubsetIndex = nSubsetIndex + 1;
END;



i = 1;
WHILE( i <= 30 );
	DimensionElementInsert( 'Expiry Years', '', 'Year '|NumberToString(i), 'N' );
	i = i+1;
end;


573,1

574,1

575,172
#****Begin: Generated Statements***
#****End: Generated Statements****


sDimName = vDim;
sSubsetName = 'All Members';
nSubsetCount = SubsetGetSize( sDimName, sSubsetName );
nSubsetIndex = 1;
WHILE( nSubsetIndex <= nSubsetCount );
	sSubsetElement = SubsetGetElementName( sDimName, sSubsetName, nSubsetIndex );
	if (ellev(vDim, sSubsetElement)=0 & sSubsetElement@<>'Attribute');
		vMonth = SUBST(sSubsetElement,1,3);
		vYear = SUBST(sSubsetElement,5,4);
		vMonthName = ATTRS( 'Fiscal Months', vMonth, 'Name' );
		AttrPutS( vMonthName|'-'|vYear, vDim, sSubsetElement, 'DisplayNameStrategic' );
		AttrPutS( vMonthName|' '|vYear, vDim, sSubsetElement, 'DisplayNameForecast' );
		AttrPutS( vYear, vDim, sSubsetElement, 'YearCalendarF' );
		AttrPutS( vMonthName, vDim, sSubsetElement, 'MonthCalendarF' );
		AttrPutS( vMonthName, vDim, sSubsetElement, 'MonthCalendar' );
		AttrPutS( vYear, vDim, sSubsetElement, 'YearCalendar' );
		AttrPutS( vYear, vDim, sSubsetElement, 'Year' );
		AttrPutS( SUBST(sSubsetElement,2,2), vDim, sSubsetElement, 'Month' );
		AttrPutS( elpar(vDim, sSubsetElement,1), vDim, sSubsetElement, 'YearParent' );
		AttrPutS( vMonthName|' '|vYear, vDim, sSubsetElement, 'DisplayName' );
	elseif (ellev(vDim, sSubsetElement)=1);
		vYear =  SubsetGetElementName( sDimName, sSubsetName, nSubsetIndex );
		vPYear = NumberToString(StringToNumber(vYear) - 1) ;  

		AttrPutS( vYear, vDim, sSubsetElement, 'YearCalendarF' );
		AttrPutS( vYear, vDim, sSubsetElement, 'YearCalendar' );
		AttrPutS( vYear, vDim, sSubsetElement, 'DisplayName' );
		vFiscalYear =  SUBST(vPYear,3,2)|'-'|SUBST(vYear,3,2);
		AttrPutS( 'Y'|vFiscalYear, vDim, sSubsetElement, 'DisplayNameStrategic' );
		AttrPutS( 'FY'|vFiscalYear, vDim, sSubsetElement, 'DisplayNameForecast' );
		AttrPutS( 'FY'|vFiscalYear, vDim, sSubsetElement, 'DisplayName' );

		
	endif;
	nSubsetIndex = nSubsetIndex + 1;
END;

i = 1;
WHILE( i <= 30 );
	AttrPutN( i, 'Expiry Years',  'Year '|NumberToString(i), 'YearNumber');
	i = i+1;
end;


sDim = 'Fiscal Month Year';
LeaseNumberofYears=CellGetN('Global Control', 'Lease Number of Years Projection', 'Value'); 
## Budget ##
LeaseBaseYear=StringtoNumber(CellGetS('Global Control', 'Lease Budget Year', 'String')); 

sSub1='FiscalMonthsDetail';
sSub2='FiscalMonthsExpanded';
sSub3='FiscalMonthswithTotal';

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
	nCtr = nCtr + 1;
END;


#Forecast

sSub1='FiscalMonthsDetailF';
sSub2='FiscalMonthsExpandedF';
sSub3='FiscalMonthswithTotalF';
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
	nCtr = nCtr + 1;
END;


sDimName = vDim;
sSubsetName = 'Level 0';
nSubsetCount = SubsetMDXSet( sDimName, sSubsetName, '' );
nSubsetIndex = 2;
WHILE( nSubsetIndex <= nSubsetCount );
	sElement = SubsetGetElementName( sDimName, sSubsetName, nSubsetIndex );
	if (nSubsetIndex>2);
		sElementPrev = SubsetGetElementName( sDimName, sSubsetName, nSubsetIndex-1);
		AttrPutS( sElementPrev, vDim, sElement, 'PrevMonth' );
	endif;
	if (nSubsetIndex<nSubsetCount);
		sElementNext = SubsetGetElementName( sDimName, sSubsetName, nSubsetIndex+1 );
		AttrPutS( sElementNext, vDim, sElement, 'NextMonth' );
	endif;
	nSubsetIndex = nSubsetIndex + 1;
END;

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
