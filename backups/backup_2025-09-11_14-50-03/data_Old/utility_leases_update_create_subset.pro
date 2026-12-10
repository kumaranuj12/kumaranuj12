601,100
602,"utility_leases_update_create_subset"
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
572,85

#****Begin: Generated Statements***
#****End: Generated Statements****

sLeaseDim='Leases Measures';
sFixRateDim='Fixed Rates Measures';
sSubname='Lease Copy';
sSubLeaseDifference='Lease Diference';
sDimGlobalControl='Global Control Items';
sEleWieght='N';
sEleWieghts='S';
sLeaseAttribte='}ElementAttributes_'|sLeaseDim;
	
sFormat='b:#,##0;(#,##0)CO|0|Y';
sFormat1='b:#,##0.00;(#,##0.00)CO|2|Y';
sFormatRate='b:#.0%P|1|Y';

IF ( DIMIX (sFixRateDim, 'Informational Events')=0);
	DimensionElementInsert(sFixRateDim, 'Informational Flag', 'Informational Events',sEleWieghts);
ENDIF;
IF ( DIMIX (sFixRateDim, 'Unactioned Historical Event')=0);

	DimensionElementInsert(sFixRateDim, 'Informational Flag', 'Unactioned Historical Event',sEleWieghts);
ENDIF;


IF ( DIMIX (sLeaseDim, 'Incremental Rate')=0);
	DimensionElementInsert(sLeaseDim, '', 'Incremental Rate',sEleWieght);
ENDIF;

IF ( DIMIX (sLeaseDim, 'Incremental Base')=0);
	DimensionElementInsert(sLeaseDim, '', 'Incremental Base',sEleWieght);
ENDIF;
IF ( DIMIX (sLeaseDim, 'Category')=0);
	DimensionElementInsert(sLeaseDim, '', 'Category',sEleWieght);
ENDIF;
### Global control add new elements 21072021

IF ( DIMIX (sDimGlobalControl, 'Lease Forecast First Month')=0);
	DimensionElementInsert(sDimGlobalControl, 'Lease Forecast Year', 'Lease Forecast First Month',sEleWieght);
ENDIF;
IF ( DIMIX (sDimGlobalControl, 'Lease Budget First Month')=0);
	DimensionElementInsert(sDimGlobalControl, 'Lease Budget Year', 'Lease Budget First Month',sEleWieght);
ENDIF;

######################################

IF(DIMIX(sLeaseDim,'Incremental')=0);
	DimensionElementInsert(sLeaseDim, '', 'Incremental',sEleWieght);
	DimensionElementComponentAdd(sLeaseDim,'Total Incremental','Incremental',1);
ENDIF;

  IF(SubsetExists(sLeaseDim, sSubname)=1);
          SubsetDestroy(sLeaseDim, sSubname);

ENDIF;
	#sMDXLease='{ [Leases Measures].[Total Leases],[Leases Measures].[Lease Value],[Leases Measures].[BlueSkyValue],  [Leases Measures].[Adjustment]}';
	sMDXLease='{TM1DRILLDOWNMEMBER({[Leases Measures].[Total Leases]}, ALL)}';
	SubsetCreatebyMDX(sSubname, sMDXLease);

IF(SubsetExists(sLeaseDim, sSubLeaseDifference)=1);
          SubsetDestroy(sLeaseDim, sSubLeaseDifference);

ENDIF;
	sMDXLease='{ [Leases Measures].[Lease Value],[Leases Measures].[CostAmount],  [Leases Measures].[Rate]}';
i=0;
	SubsetCreatebyMDX(sSubLeaseDifference, sMDXLease);
sP1 = 'All Leases Category';
cDim='Leases Category';
If (DIMIX('}Dimensions',cDim)=0);
	DimensionCreate(cDim);
    	DIMENSIONELEMENTINSERT(cDim,'',sP1,'c');
	AttrInsert(cDim,'', 'Name', 'S');
	AttrInsert(cDim, 'Name', 'DisplayName', 'A');
	AttrInsert(cDim, 'DisplayName', 'DisplayCustomName', 'A');
	AttrInsert(cDim, 'DisplayCustomName', 'CodeName', 'A');
	AttrInsert(cDim, 'CodeName', 'NameCode', 'A');
i=1;
ENDIF;






573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,64

#****Begin: Generated Statements***
#****End: Generated Statements****

IF ( DIMIX (sLeaseDim, 'Incremental Rate')<>0);
	AttrPutS( 'READ', sLeaseDim, 'Incremental Rate', 'EC Security' );
	AttrPutS( 'READ', sLeaseDim, 'Incremental Rate', 'WB Security' );
	AttrPutS( 'No', sLeaseDim, 'Incremental Rate', 'CurrencyAdj' );
	AttrPutS( 'Value', sLeaseDim, 'Incremental Rate', 'MeasureType' );
	AttrPutS( 'No', sLeaseDim, 'Incremental Rate', 'ScaleCalc' );
	AttrPutS( sFormatRate, sLeaseDim, 'Incremental Rate', 'Format' );
ENDIF;

IF ( DIMIX (sLeaseDim, 'Incremental Base')<>0);
	AttrPutS( 'READ', sLeaseDim, 'Incremental Base', 'EC Security' );
	AttrPutS( 'READ', sLeaseDim, 'Incremental Base', 'WB Security' );
	AttrPutS( 'No', sLeaseDim, 'Incremental Base', 'CurrencyAdj' );
	AttrPutS( 'Value', sLeaseDim, 'Incremental Base', 'MeasureType' );
	AttrPutS( 'No', sLeaseDim, 'Incremental Base', 'ScaleCalc' );
	AttrPutS( sFormat, sLeaseDim, 'Incremental Base', 'Format' );
ENDIF;

IF ( DIMIX (sLeaseDim, 'Category')<>0);
	AttrPutS ( 'subset:Leases Category:Leases Category', sLeaseDim, 'Category', 'Picklist');
	AttrPutS( 'READ', sLeaseDim, 'Category', 'EC Security' );
	AttrPutS( 'READ', sLeaseDim, 'Category', 'WB Security' );
	AttrPutS( 'No', sLeaseDim, 'Category', 'CurrencyAdj' );
	AttrPutS( 'Text', sLeaseDim, 'Category', 'MeasureType' );
	AttrPutS( 'No', sLeaseDim, 'Category', 'ScaleCalc' );

ENDIF;

IF ( DIMIX (sLeaseDim, 'Unactioned Historical Events')<>0);
	AttrPutS( 'READ', sLeaseDim, 'Unactioned Historical Events', 'EC Security' );
	AttrPutS( 'READ', sLeaseDim, 'Unactioned Historical Events', 'WB Security' );
	AttrPutS( 'No', sLeaseDim, 'Unactioned Historical Events', 'CurrencyAdj' );
	AttrPutS( 'Text', sLeaseDim, 'Unactioned Historical Events', 'MeasureType' );
	AttrPutS( 'No', sLeaseDim, 'Unactioned Historical Events', 'ScaleCalc' );
ENDIF;

IF ( DIMIX (sLeaseDim, 'Informational Events')<>0);
	AttrPutS( 'READ', sLeaseDim, 'Informational Events', 'EC Security' );
	AttrPutS( 'READ', sLeaseDim, ' Informational Events', 'WB Security' );
	AttrPutS( 'No', sLeaseDim, 'Informational Events', 'CurrencyAdj' );
	AttrPutS( 'Text', sLeaseDim, 'Informational Events', 'MeasureType' );
	AttrPutS( 'No', sLeaseDim, 'Informational Events', 'ScaleCalc' );
ENDIF;
IF ( DIMIX (sLeaseDim, 'Incremental')<>0);
	AttrPutS( 'READ', sLeaseDim, 'Incremental', 'EC Security' );
	AttrPutS( 'READ', sLeaseDim, 'Incremental', 'WB Security' );
	AttrPutS( 'No', sLeaseDim, 'Incremental', 'CurrencyAdj' );
	AttrPutS( 'Value', sLeaseDim, 'Incremental', 'MeasureType' );
	AttrPutS( 'No', sLeaseDim, 'Incremental', 'ScaleCalc' );
	AttrPutS( sFormat1, sLeaseDim, 'Incremental', 'Format' );
ENDIF;


sSub='Leases Category';
#IF(SubsetExists(cDim, sSub)=1);
  #        SubsetDestroy(cDim, sSub);

#ENDIF;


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
