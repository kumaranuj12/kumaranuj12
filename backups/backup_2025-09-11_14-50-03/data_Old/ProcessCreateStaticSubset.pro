601,100
602,"ProcessCreateStaticSubset"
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
589,
568,""""
570,
571,
569,0
592,0
599,1000
560,3
pDimName
pMDX
pAlias
561,3
2
2
2
590,3
pDimName,"BusUnits"
pMDX,"{TM1DRILLDOWNMEMBER( {TM1FILTERBYPATTERN( {TM1SUBSETALL( [BusUnits )}, ""AH1"")}, ALL, RECURSIVE )}"
pAlias,"DisplayNameCustom"
637,3
pDimName,"Dimension"
pMDX,"code to use"
pAlias,"alias to display"
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,31

#****Begin: Generated Statements***
#****End: Generated Statements****

#Chris Malone 111716 New Code
#Define Constants
cClient = CELLGETS('Global Control', 'Client Name', 'String');
cSubset = 'Approval '|cClient;

#Old Code
#IF (SubsetExists ( pDimName, pSubset ) = 1 );
#    SubsetDestroy ( pDimName, pSubset );
#ELSE;
#SubsetCreate ( pDimName, pSubSet ) ;
#ENDIF;

#vPathFile = '..\DataSources\Exports\debug.csv';

#ASCIIOutput (vPathfile, pDimName, pSubset, pMDX );

#New Code
IF (SubsetExists ( pDimName, cSubset ) = 1 );
    SubsetDestroy ( pDimName, cSubset );
ELSE;
SubsetCreate ( pDimName, cSubSet ) ;
ENDIF;

vPathFile = '..\DataSources\Exports\debug.csv';

ASCIIOutput (vPathfile, pDimName, cSubset, pMDX );

573,4

#****Begin: Generated Statements***
#****End: Generated Statements****

574,4

#****Begin: Generated Statements***
#****End: Generated Statements****

575,11

#****Begin: Generated Statements***
#****End: Generated Statements****
#OldCode
#SubSetCreateByMDX ( pSubSet, pMDX);
#SubsetAliasSet( pDimName, pSubset, pAlias );


#NewCode
SubSetCreateByMDX ( cSubSet, pMDX);
SubsetAliasSet( pDimName, cSubset, pAlias );
576,ReplaceEmptyValues=1_ParseParams={&quotskipRows&quot:&quot0&quot&#044&quotlocale&quot:{&quotlanguange&quot:&quoten&quot&#044&quotvariant&quot:&quot&quot&#044&quotcountry&quot:&quotUS&quot}&#044&quotdimensions&quot:[]&#044&quotmeasures&quot:[]&#044&quotnumColumns&quot:&quot0&quot&#044&quothasHeader&quot:&quotfalse&quot}_DeployParams={&quotdimensionConflictResolutions&quot:{}&#044&quotclass&quot:&quotDeployParams&quot&#044&quotdataAction&quot:&quotACCUMULATE&quot}_importSourceDefinition={"scriptOnlySource":{},"sourceType":"NONE","originalColumns":null,"locale":{"localeIsDefault":false,"localeCurrencySymbol":"$","languageCode":"en","languageDisplay":"English","thousandsSeparator":",","localeCode":"en_US","localeCurrencyCode":"$","localeDisplay":"English (United States)","countryDisplay":"United States","countryCode":"US","decimalSeparator":"."},"excludedColumns":[],"columns":[],"sourceTypeHasBeenChanged":false}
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
920,0
921,""
922,""
923,0
924,""
925,""
926,""
927,""
