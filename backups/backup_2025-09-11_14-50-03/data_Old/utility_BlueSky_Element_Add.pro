601,100
602,"utility_BlueSky_Element_Add"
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
572,84

#****Begin: Generated Statements***
#****End: Generated Statements****


##########Define Dimension
sDimDetail='Detail Measures';
sDimPlan='Plan Measures';
sDimAnalysis='Analysis Measures';

######## Elements
sElement='BlueSkyValue';
sCommentaryBlueSky='Assumptions BlueSky'; 
###
sConsolidate='Total Amount';
sMeasuretpye='Value';
sEleWieght='N';
sWieght='S';
## Detail Measure Attribute
sScaleCalc='Yes';
sCurrencyAdj='Yes';
#####
sControlDetails='}ElementAttributes_'| sDimDetail;
sControlPlan='}ElementAttributes_'| sDimPlan;
sControlAnalysis='}ElementAttributes_'| sDimAnalysis;
sFormat='b:#,##0;(#,##0)CO|0|Y';

cProcessName = GetProcessName();
pSubsetZero = cProcessName|' Zero';

if ( DIMIX (sDimDetail, sElement)=0);
	DimensionElementInsert(sDimDetail, '', sElement,sEleWieght);
	DimensionElementComponentAdd(sDimDetail,sConsolidate,sElement,1);
endif;


if ( DIMIX (sDimAnalysis, sElement)=0);
	DimensionElementInsert(sDimAnalysis, '', sElement,sEleWieght);
	DimensionElementComponentAdd(sDimAnalysis, sConsolidate,sElement,1);
	
endif;

if ( DIMIX (sDimPlan, sElement)=0);
	DimensionElementInsert(sDimPlan, '', sElement,sEleWieght);
	DimensionElementComponentAdd(sDimPlan, sConsolidate,sElement,1);
	
endif;
##################### BlueSKy Commentary Measure
if ( DIMIX (sDimDetail, sCommentaryBlueSky)=0);
	DimensionElementInsert(sDimDetail, '', sCommentaryBlueSky,sWieght);

endif;


if ( DIMIX (sDimAnalysis, sCommentaryBlueSky)=0);
	DimensionElementInsert(sDimAnalysis, '', sCommentaryBlueSky,sWieght);

endif;

if ( DIMIX (sDimPlan, sCommentaryBlueSky)=0);
	DimensionElementInsert(sDimPlan, '', sCommentaryBlueSky,sWieght);

	
endif;
## Dimension Opex SOurce Data Create and element Insert


If (DIMIX('}Dimensions','Opex_Source_Data')=0);
	DimensionCreate('Opex_Source_Data');
	DimensionElementInsert('Opex_Source_Data', '', 'Facility Management Load File',sEleWieght);
	DimensionElementInsert('Opex_Source_Data', '', 'BlueSky',sEleWieght);
ENDIF;

if ( DIMIX ('Leases Measures', 'A1 Value')=0);
	DimensionElementInsert('Leases Measures', '', 'A1 Value',sEleWieght);

endif;

#IF(DIMIX(sDimDetail,sCommentaryBlueSky)>0);
#DimensionElementDelete(sDimDetail,sCommentaryBlueSky);
#DimensionElementDelete(sDimAnalysis,sCommentaryBlueSky);
#DimensionElementDelete(sDimPlan,sCommentaryBlueSky);
#ENDIF;

573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,77

#****Begin: Generated Statements***
#****End: Generated Statements****

sSubname='Detail Template';

# Add format  for added new bluesky element.
################# Plan Measure
if ( DIMIX (sDimPlan, sElement)<>0);
	
	AttrPutS( sFormat, sDimPlan, sElement, 'Format' );
	AttrPutS(sElement, sDimPlan, sElement, 'DisplayName' );
	AttrPutS( sMeasuretpye, sDimPlan, sElement, 'MeasureType' );
ENDIF;
################# Detail Measure
if ( DIMIX (sDimDetail, sElement)<>0);
	AttrPutS(sScaleCalc, sDimDetail, sElement, 'ScaleCalc' );
	AttrPutS( sCurrencyAdj, sDimDetail, sElement, 'CurrencyAdj' );
	AttrPutS( sFormat, sDimDetail, sElement, 'Format' );
	AttrPutS(sElement, sDimDetail, sElement, 'DisplayName' );
	AttrPutS( sMeasuretpye, sDimDetail, sElement, 'MeasureType' );
ENDIF;

################# Analysis Measure
if ( DIMIX (sDimAnalysis, sElement)<>0);
	AttrPutS(sScaleCalc, sDimAnalysis, sElement, 'ScaleCalc' );
	AttrPutS( sCurrencyAdj, sDimAnalysis, sElement, 'CurrencyAdj' );
	AttrPutS( sFormat, sDimAnalysis, sElement, 'Format' );
	AttrPutS(sElement, sDimAnalysis, sElement, 'DisplayName' );
	AttrPutS( sMeasuretpye, sDimAnalysis, sElement, 'MeasureType');

ENDIF;
######### Blue Sky Comentary Attribute

sMeasuretpye='Text';
sScaleCalc='No';
sCurrencyAdj='No';

if ( DIMIX (sDimPlan, sCommentaryBlueSky)<>0);
	AttrPutS(sCommentaryBlueSky, sDimPlan, sCommentaryBlueSky, 'DisplayName' );
	AttrPutS( sMeasuretpye, sDimPlan, sCommentaryBlueSky, 'MeasureType' );
ENDIF;
################# Detail Measure
if ( DIMIX (sDimDetail, sCommentaryBlueSky)<>0);
	AttrPutS(sScaleCalc, sDimDetail, sCommentaryBlueSky, 'ScaleCalc' );
	AttrPutS( sCurrencyAdj, sDimDetail, sCommentaryBlueSky, 'CurrencyAdj' );	
	AttrPutS(sCommentaryBlueSky, sDimDetail, sCommentaryBlueSky, 'DisplayName' );
	AttrPutS( sMeasuretpye, sDimDetail, sCommentaryBlueSky, 'MeasureType' );
ENDIF;

################# Analysis Measure
if ( DIMIX (sDimAnalysis, sCommentaryBlueSky)<>0);
	AttrPutS(sScaleCalc, sDimAnalysis, sCommentaryBlueSky, 'ScaleCalc' );
	AttrPutS( sCurrencyAdj, sDimAnalysis, sCommentaryBlueSky, 'CurrencyAdj' );	
	AttrPutS(sCommentaryBlueSky, sDimAnalysis, sCommentaryBlueSky, 'DisplayName' );
	AttrPutS( sMeasuretpye, sDimAnalysis, sCommentaryBlueSky, 'MeasureType');

ENDIF;

#Create Subsets in Opex_Source_Data Dimension
	ExecuteProcess('utility_update_create_subset','pDim','Opex_Source_Data','pSubset',pSubsetZero,'pSelection','');


# Create Subset for Detail Measure

  IF(SubsetExists(sDimDetail, sSubname)=1);
          SubsetDestroy(sDimDetail, sSubname);
     ENDIF;

sMDX= '{ ['|sDimDetail|'].[Total Amount],['|sDimDetail|'].[BlueSkyValue], ['|sDimDetail|'].[Value]}';
SubsetCreatebyMDX(sSubname, sMDX);

#sMDXLease='{ EXCEPT( {TM1SUBSETALL( [Leases Measures] )}, { [Leases Measures].[Lease Value], [Leases Measures].[BlueSkyValue], [Leases Measures].[Total Leases], [Leases Measures].[SubmittedBy], [Leases Measures].[SubmitionDate], [Leases Measures].[SubmissionDate], [Leases Measures].[Adjustment] }) }';
#SubsetCreatebyMDX(sSubname, sMDXLease);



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
