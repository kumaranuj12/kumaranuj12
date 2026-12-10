601,100
602,"Utility_APAC_Enhac_2021"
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
572,200

#****Begin: Generated Statements***
#****End: Generated Statements****



############################ MICA #########################################

### Leases Measures
sDimLeases='Leases Measures';
sElement='BlueSkyValue';
sConsolidate='Total Leases';
sAdjustment='Adjustment';
sTotalB='Total Incremental';

IF(DIMIX(sDimLeases,sConsolidate)=0);
	DimensionElementInsert(sDimLeases, '', sConsolidate,'C');
ENDIF;

IF(DIMIX(sDimLeases,sTotalB)=0);
	DimensionElementInsert(sDimLeases, '', sTotalB,'C');
ENDIF;

IF(DIMIX(sDimLeases,sElement)=0);
	DimensionElementInsert(sDimLeases, '', sElement,'N');
ENDIF;

IF(DIMIX(sDimLeases,sAdjustment)=0);
	DimensionElementInsert(sDimLeases, '', sAdjustment,'N');
ENDIF;

DimensionElementComponentAdd(sDimLeases,sConsolidate,'Lease Value',1);
DimensionElementComponentAdd(sDimLeases,sConsolidate,sTotalB,1);
DimensionElementComponentAdd(sDimLeases,sTotalB,sElement,1);
DimensionElementComponentAdd(sDimLeases,sTotalB,sAdjustment,1);


sElement='SubmittedBy';
DimensionElementInsert(sDimLeases, '', sElement,'S');

sElement='SubmissionDate';
DimensionElementInsert(sDimLeases, '', sElement,'S');

sElement='Flag';
DimensionElementInsert(sDimLeases, '', sElement,'S');

sElement='Category';
DimensionElementInsert(sDimLeases, '', sElement,'S');

sElement='CostAmountA1';
DimensionElementInsert(sDimLeases, '', sElement,'N');

sElement='CheckCostAmount';
DimensionElementInsert(sDimLeases, '', sElement,'N');


sElement='BudgetEndDateB';
DimensionElementInsert(sDimLeases, '', sElement,'S');

sElement='ExtensionOptionB';
DimensionElementInsert(sDimLeases, '', sElement,'S');

sElement='Event DatesB';
DimensionElementInsert(sDimLeases, '', sElement,'S');

sElement='CategoryB';
DimensionElementInsert(sDimLeases, '', sElement,'S');

sElement='CommentaryB';
DimensionElementInsert(sDimLeases, '', sElement,'S');


### Tenure Dim
sDim='Global Control Items';
sElement='Client BlueSky';

IF(DIMIX(sDim,sElement)=0);
	DimensionElementInsert(sDim, '', sElement,'N');
ENDIF;

sElement='Leases GLA Escalation Date (MM-DD)';

IF(DIMIX(sDim,sElement)=0);
	DimensionElementInsert(sDim, '', sElement,'N');
ENDIF;


### Tenure Dim
sDim='Tenure ID';
sAttr='Source';

IF(DIMIX('}ElementAttributes_Tenure ID',sAttr)=0);
	AttrInsert(sDim,'',sAttr,'S');
ENDIF;

#### Indicator_Leases
sDim='Indicator_Leases';
IF(DIMIX(sDim,'Portfolio Leases Load File')=0);
	DimensionElementInsert(sDim,'','Portfolio Leases Load File','N');
ENDIF;
IF(DIMIX(sDim,'BlueSky')=0);
	DimensionElementInsert(sDim,'','BlueSky','N');
ENDIF;

#### Bu Dim
sDim='BusUnits';

sAttr='TenantName';
IF(DIMIX('}ElementAttributes_BusUnits',sAttr)=0);
	AttrInsert(sDim,'',sAttr,'S');
ENDIF;

sAttr='SuperCluster';
IF(DIMIX('}ElementAttributes_BusUnits',sAttr)=0);
	AttrInsert(sDim,'',sAttr,'S');
ENDIF;

sAttr='AssetDirector';
IF(DIMIX('}ElementAttributes_BusUnits',sAttr)=0);
	AttrInsert(sDim,'',sAttr,'S');
ENDIF;

sAttr='AssetManager';
IF(DIMIX('}ElementAttributes_BusUnits',sAttr)=0);
	AttrInsert(sDim,'',sAttr,'S');
ENDIF;

sAttr='PropertyManager';
IF(DIMIX('}ElementAttributes_BusUnits',sAttr)=0);
	AttrInsert(sDim,'',sAttr,'S');
ENDIF;

sAttr='Source';
IF(DIMIX('}ElementAttributes_BusUnits',sAttr)=0);
	AttrInsert(sDim,'',sAttr,'S');
ENDIF;

##### Leases FIxed Rates Measures
sDim='Fixed Rates Measures';

sElement='JLLEventCategory';
IF(DIMIX(sDim,sElement)=0);
	DimensionElementInsert(sDim,'Rates' , sElement,'S');
ENDIF;

sElement='Collar';
IF(DIMIX(sDim,sElement)=0);
	DimensionElementInsert(sDim,'Check Rate' , sElement,'N');
ENDIF;

sElement='Cap';
IF(DIMIX(sDim,sElement)=0);
	DimensionElementInsert(sDim,'Check Rate' , sElement,'N');
ENDIF;

sElement='Check Extension';
IF(DIMIX(sDim,sElement)=0);
	DimensionElementInsert(sDim,'Check Rate' , sElement,'N');
ENDIF;

###### Global control Items
sDim='Global Control Items';
IF(DIMIX(sDim,'Client BlueSky')=0);
	DimensionElementInsert(sDim,'','Client BlueSky','N');
ENDIF;

###### Attr Event Type 
sDim='Event Type';
sAttr='Class';
AttrInsert( sDim, 'Name', sAttr, 'S' );

sAttr='Portfolio Assumptions Rate';
AttrInsert( sDim, 'Name', sAttr, 'S' );

sDim='Indicator_Leases';
sSub='Indicator_DataSource';
sDimLMeasure='Leases Measures';
sSubLeaseTemplate='Leases Templates';
IF(DIMIX(sDim,sElement)=0);
	DimensionElementInsert(sDim,'' , 'Adjustment','N');
ENDIF;
IF(SubsetExists( sDim, sSub )=1);
	SubsetDestroy(sDim, sSub);
ENDIF;
IF(SubsetExists( sDimLMeasure, sSubLeaseTemplate )=1);
	SubsetDestroy(sDimLMeasure, sSubLeaseTemplate);
ENDIF;






#Epic 10 Wave 4
AttrInsert( 'GL_Accounts', '', 'Calculated', 'S' );
AttrInsert( 'GL_Accounts', '', 'Rate %', 'N' );
AttrInsert( 'GL_Accounts', '', 'Rate Validation', 'S' );
AttrInsert( 'GL_Accounts', '', 'Participating Accounts', 'S' );


573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,46

#****Begin: Generated Statements***
#****End: Generated Statements****


############### Mica ####################################
sDim='Indicator_Leases';
sSub='Indicator_DataSource';
IF(SubsetExists( sDim, sSub )=0);
	SubsetCreate( sDim, sSub );
	SubsetElementInsert( sDim, sSub, 'Portfolio Leases Load File', 1 );
	SubsetElementInsert( sDim, sSub, 'Bluesky', 2 );
	SubsetElementInsert( sDim, sSub, 'Adjustment', 3 );
ENDIF;

sDim='Leases Measures';
sSub='Leases Templates';
IF(SubsetExists( sDim, sSub )=0);
	SubsetCreate( sDim, sSub );
	SubsetElementInsert( sDim, sSub, 'Total Leases', 1 );
	SubsetElementInsert( sDim, sSub, 'Lease Value', 2 );
	SubsetElementInsert( sDim, sSub, 'Total Incremental', 3 );
	SubsetElementInsert( sDim, sSub, 'BlueskyValue', 4 );
	SubsetElementInsert( sDim, sSub, 'Adjustment', 5 );
ENDIF;

sBlueSky='BlueSkyValue';
sConsolidate='Total Leases';
sAdjustment='Adjustment';
sTotalB='Total Incremental';

AttrPutS('b:#,##0.00;(#,##0.00)CO|2|Y',sDim,sBlueSky,'Format');
AttrPutS('b:#,##0.00;(#,##0.00)CO|2|Y',sDim,sConsolidate,'Format');
AttrPutS('b:#,##0.00;(#,##0.00)CO|2|Y',sDim,sAdjustment,'Format');
AttrPutS('b:#,##0.00;(#,##0.00)CO|2|Y',sDim,sTotalB,'Format');

sCA1='CostAmountA1';
sCCA='CheckCostAmount';

AttrPutS('b:#,##0.00;(#,##0.00)CO|2|Y',sDim,sCA1,'Format');
AttrPutS('b:#,##0.00;(#,##0.00)CO|2|Y',sDim,sCCA,'Format');

sDim='Fixed Rates Measures';
AttrPutS('b:#.00%P|2|Y',sDim,'Cap','Format');
AttrPutS('b:#.00%P|2|Y',sDim,'Collar','Format');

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
