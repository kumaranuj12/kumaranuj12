601,100
602,"update_data_detail_m01_fm_suppress"
562,"VIEW"
586,"Opex Detail Cube"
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
570,update_data_detail_m01_fm_suppress (source) 1512424305674
571,
569,0
592,0
599,1000
560,6
P5
P4
P6
P1
P3
P2
561,6
2
2
2
2
2
2
590,6
P5,""
P4,""
P6,""
P1,""
P3,""
P2,""
637,6
P5,"GL_Accounts"
P4,"SubAccounts"
P6,"Versions_PM"
P1,"Currency_PM"
P3,"Company"
P2,"Fiscal Years"
577,15
VSOURCE_0
VSOURCE_1
VSOURCE_2
VSOURCE_3
VSOURCE_4
VSOURCE_5
VSOURCE_6
VSOURCE_7
VSOURCE_8
VSOURCE_9
VSOURCE_10
Value
NVALUE
SVALUE
VALUE_IS_STRING
578,15
2
2
2
2
2
2
2
2
2
2
2
2
1
2
1
579,15
1
2
3
4
5
6
7
8
9
10
11
12
0
0
0
580,15
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
581,15
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
582,12
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,247


#@@IDENTIFIER=update_data_detail_m01_fm_suppress
#@@DEPENDENCY[View]=[Opex Detail Cube]->[update_data_detail_m01_fm_suppress (source) 1512424305674]
#@@DEPENDENCY[Subset]=[Versions_PM]->[update_data_detail_m01_fm_suppress 1512424305690]
#@@DEPENDENCY[Subset]=[Currency_PM]->[update_data_detail_m01_fm_suppress 1512424305705]
#@@DEPENDENCY[Subset]=[Fiscal Years]->[update_data_detail_m01_fm_suppress 1512424305721]
#@@DEPENDENCY[Subset]=[Fiscal Months]->[update_data_detail_m01_fm_suppress 1512424305736]
#@@DEPENDENCY[Subset]=[Company]->[update_data_detail_m01_fm_suppress 1512424305752]
#@@DEPENDENCY[Subset]=[SubAccounts]->[update_data_detail_m01_fm_suppress 1512424305768]
#@@DEPENDENCY[Subset]=[GL_Accounts]->[update_data_detail_m01_fm_suppress 1512424305783]
#@@DEPENDENCY[Subset]=[Subledger]->[update_data_detail_m01_fm_suppress 1512424305815]
#@@DEPENDENCY[Subset]=[BusUnits]->[update_data_detail_m01_fm_suppress 1512424305830]
#@@DEPENDENCY[Subset]=[Vendor]->[update_data_detail_m01_fm_suppress 1512424305846]
#@@DEPENDENCY[Subset]=[Detail Measures]->[update_data_detail_m01_fm_suppress 1512424305861]
#@@DEPENDENCY[Dimension]=[}update_data_detail_m01_fm_suppress (source map Fiscal Months) 1512424305893]
#@@DEPENDENCY[Dimension]=[}update_data_detail_m01_fm_suppress (source map Detail Measures) 1512424305908]
#@@DEPENDENCY[Dimension]=[}update_data_detail_m01_fm_suppress (source map Vendor) 1512424305924]


OnMinorErrorDoItemSkip=0;
NumericGlobalVariable('DataMinorErrorCount');
MinorErrorLogMax=100;

#For use in generating per-run unique object names
uniqueRunSuffix = TM1User() | '.' | NumberToString( NOW );
#Check for illegal characters that may cause naming problems
stripChrs = '"'':/\=, *';
stripChr = SUBST(stripChrs, 1, 1);
stripChrs = DELET(stripChrs, 1, 1);
WHILE ( LONG(stripChr) > 0 );
  stripChrIdx = SCAN(stripChr, uniqueRunSuffix);
  WHILE ( stripChrIdx > 0 );
    uniqueRunSuffix = DELET(uniqueRunSuffix, stripChrIdx, 1);
    stripChrIdx = SCAN(stripChr, uniqueRunSuffix);
  END;
  stripChr = SUBST(stripChrs, 1, 1);
  stripChrs = DELET(stripChrs, 1, 1);
END;


#Create per-run Source View for this link process
varRunSrcViewName = '}TITmp.source.' | uniqueRunSuffix;
ViewCreate('Opex Detail Cube', varRunSrcViewName );
ViewRowDimensionSet('Opex Detail Cube', varRunSrcViewName, 'Currency_PM', 1 );
IF ( (P1 @= '') );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Currency_PM', 'update_data_detail_m01_fm_suppress 1512424305705' );
ELSEIF ( (SUBST( P1, 1, 7) @= 'subset:') );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Currency_PM', SUBST( P1, 8, LONG(P1)) );
ELSEIF ( 1 = 1 );
  var1SourceViewSubset = varRunSrcViewName;
  SubsetCreate('Currency_PM', var1SourceViewSubset );
  SubsetElementInsert('Currency_PM', var1SourceViewSubset, P1, 1 );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Currency_PM', var1SourceViewSubset );
ENDIF;
ViewRowDimensionSet('Opex Detail Cube', varRunSrcViewName, 'Fiscal Years', 2 );
IF ( (P2 @= '') );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Fiscal Years', 'update_data_detail_m01_fm_suppress 1512424305721' );
ELSEIF ( (SUBST( P2, 1, 7) @= 'subset:') );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Fiscal Years', SUBST( P2, 8, LONG(P2)) );
ELSEIF ( 1 = 1 );
  var2SourceViewSubset = varRunSrcViewName;
  SubsetCreate('Fiscal Years', var2SourceViewSubset );
  SubsetElementInsert('Fiscal Years', var2SourceViewSubset, P2, 1 );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Fiscal Years', var2SourceViewSubset );
ENDIF;
ViewRowDimensionSet('Opex Detail Cube', varRunSrcViewName, 'Company', 3 );
IF ( (P3 @= '') );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Company', 'update_data_detail_m01_fm_suppress 1512424305752' );
ELSEIF ( (SUBST( P3, 1, 7) @= 'subset:') );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Company', SUBST( P3, 8, LONG(P3)) );
ELSEIF ( 1 = 1 );
  var3SourceViewSubset = varRunSrcViewName;
  SubsetCreate('Company', var3SourceViewSubset );
  SubsetElementInsert('Company', var3SourceViewSubset, P3, 1 );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Company', var3SourceViewSubset );
ENDIF;
ViewRowDimensionSet('Opex Detail Cube', varRunSrcViewName, 'SubAccounts', 4 );
IF ( (P4 @= '') );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'SubAccounts', 'update_data_detail_m01_fm_suppress 1512424305768' );
ELSEIF ( (SUBST( P4, 1, 7) @= 'subset:') );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'SubAccounts', SUBST( P4, 8, LONG(P4)) );
ELSEIF ( 1 = 1 );
  var4SourceViewSubset = varRunSrcViewName;
  SubsetCreate('SubAccounts', var4SourceViewSubset );
  SubsetElementInsert('SubAccounts', var4SourceViewSubset, P4, 1 );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'SubAccounts', var4SourceViewSubset );
ENDIF;
ViewRowDimensionSet('Opex Detail Cube', varRunSrcViewName, 'GL_Accounts', 5 );
IF ( (P5 @= '') );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'GL_Accounts', 'update_data_detail_m01_fm_suppress 1512424305783' );
ELSEIF ( (SUBST( P5, 1, 7) @= 'subset:') );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'GL_Accounts', SUBST( P5, 8, LONG(P5)) );
ELSEIF ( 1 = 1 );
  var5SourceViewSubset = varRunSrcViewName;
  SubsetCreate('GL_Accounts', var5SourceViewSubset );
  SubsetElementInsert('GL_Accounts', var5SourceViewSubset, P5, 1 );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'GL_Accounts', var5SourceViewSubset );
ENDIF;
ViewRowDimensionSet('Opex Detail Cube', varRunSrcViewName, 'Fiscal Months', 6 );
ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Fiscal Months', 'update_data_detail_m01_fm_suppress 1512424305736' );
ViewRowDimensionSet('Opex Detail Cube', varRunSrcViewName, 'Detail Measures', 7 );
ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Detail Measures', 'update_data_detail_m01_fm_suppress 1512424305861' );
ViewRowDimensionSet('Opex Detail Cube', varRunSrcViewName, 'Vendor', 8 );
ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Vendor', 'update_data_detail_m01_fm_suppress 1512424305846' );
ViewRowDimensionSet('Opex Detail Cube', varRunSrcViewName, 'Versions_PM', 9 );
IF ( (P6 @= '') );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Versions_PM', 'update_data_detail_m01_fm_suppress 1512424305690' );
ELSEIF ( (SUBST( P6, 1, 7) @= 'subset:') );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Versions_PM', SUBST( P6, 8, LONG(P6)) );
ELSEIF ( 1 = 1 );
  var9SourceViewSubset = varRunSrcViewName;
  SubsetCreate('Versions_PM', var9SourceViewSubset );
  SubsetElementInsert('Versions_PM', var9SourceViewSubset, P6, 1 );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Versions_PM', var9SourceViewSubset );
ENDIF;
ViewRowDimensionSet('Opex Detail Cube', varRunSrcViewName, 'BusUnits', 10 );
ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'BusUnits', 'update_data_detail_m01_fm_suppress 1512424305830' );
ViewRowDimensionSet('Opex Detail Cube', varRunSrcViewName, 'Subledger', 11 );
ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Subledger', 'update_data_detail_m01_fm_suppress 1512424305815' );
DatasourceCubeview = varRunSrcViewName;

ViewExtractSkipCalcsSet( 'Opex Detail Cube', varRunSrcViewName, 0 );
ViewExtractSkipRuleValuesSet( 'Opex Detail Cube', varRunSrcViewName, 0 );
ViewExtractSkipZeroesSet( 'Opex Detail Cube', varRunSrcViewName, 1 );
OldCubeLogChanges = CUBEGETLOGCHANGES('Opex Detail Cube');
CUBESETLOGCHANGES('Opex Detail Cube', 0);

#Process zero out view
varRunTgtViewName = '}TITmp.target.' | uniqueRunSuffix;
ViewCreate( 'Opex Detail Cube', varRunTgtViewName );
ViewRowDimensionSet( 'Opex Detail Cube', varRunTgtViewName, 'Versions_PM', 1 );
ViewRowDimensionSet( 'Opex Detail Cube', varRunTgtViewName, 'Currency_PM', 2 );
ViewRowDimensionSet( 'Opex Detail Cube', varRunTgtViewName, 'Fiscal Years', 3 );
ViewRowDimensionSet( 'Opex Detail Cube', varRunTgtViewName, 'Fiscal Months', 4 );
ViewRowDimensionSet( 'Opex Detail Cube', varRunTgtViewName, 'Company', 5 );
ViewRowDimensionSet( 'Opex Detail Cube', varRunTgtViewName, 'SubAccounts', 6 );
ViewRowDimensionSet( 'Opex Detail Cube', varRunTgtViewName, 'GL_Accounts', 7 );
ViewRowDimensionSet( 'Opex Detail Cube', varRunTgtViewName, 'Subledger', 8 );
ViewRowDimensionSet( 'Opex Detail Cube', varRunTgtViewName, 'BusUnits', 9 );
ViewRowDimensionSet( 'Opex Detail Cube', varRunTgtViewName, 'Vendor', 10 );
ViewRowDimensionSet( 'Opex Detail Cube', varRunTgtViewName, 'Detail Measures', 11 );
var1TargetViewSubset = varRunTgtViewName;
IF ( (P6 @= '') );
  SubsetCreateByMDX( var1TargetViewSubset, 'FILTER( [Versions_PM].MEMBERS, ISLEAF( [Versions_PM].CURRENTMEMBER ) )' );
ELSEIF ( (SUBST( P6, 1, 7) @= 'subset:') );
  var1TargetViewSubset = SUBST( P6, 8, LONG(P6));
ELSEIF ( 1 = 1 );
  SubsetCreate('Versions_PM', var1TargetViewSubset );
  SubsetElementInsert('Versions_PM', var1TargetViewSubset, P6, 1 );
ENDIF;
ViewSubsetAssign( 'Opex Detail Cube', varRunTgtViewName, 'Versions_PM', var1TargetViewSubset );
var2TargetViewSubset = varRunTgtViewName;
IF ( (P1 @= '') );
  SubsetCreateByMDX( var2TargetViewSubset, 'FILTER( [Currency_PM].MEMBERS, ISLEAF( [Currency_PM].CURRENTMEMBER ) )' );
ELSEIF ( (SUBST( P1, 1, 7) @= 'subset:') );
  var2TargetViewSubset = SUBST( P1, 8, LONG(P1));
ELSEIF ( 1 = 1 );
  SubsetCreate('Currency_PM', var2TargetViewSubset );
  SubsetElementInsert('Currency_PM', var2TargetViewSubset, P1, 1 );
ENDIF;
ViewSubsetAssign( 'Opex Detail Cube', varRunTgtViewName, 'Currency_PM', var2TargetViewSubset );
var3TargetViewSubset = varRunTgtViewName;
IF ( (P2 @= '') );
  SubsetCreateByMDX( var3TargetViewSubset, 'FILTER( [Fiscal Years].MEMBERS, ISLEAF( [Fiscal Years].CURRENTMEMBER ) )' );
ELSEIF ( (SUBST( P2, 1, 7) @= 'subset:') );
  var3TargetViewSubset = SUBST( P2, 8, LONG(P2));
ELSEIF ( 1 = 1 );
  SubsetCreate('Fiscal Years', var3TargetViewSubset );
  SubsetElementInsert('Fiscal Years', var3TargetViewSubset, P2, 1 );
ENDIF;
ViewSubsetAssign( 'Opex Detail Cube', varRunTgtViewName, 'Fiscal Years', var3TargetViewSubset );
var4TargetViewSubset = varRunTgtViewName;
SubsetCreate( 'Fiscal Months', var4TargetViewSubset );
SubsetElementInsert( 'Fiscal Months', var4TargetViewSubset, 'M00', 1 );
ViewSubsetAssign( 'Opex Detail Cube', varRunTgtViewName, 'Fiscal Months', var4TargetViewSubset );
var5TargetViewSubset = varRunTgtViewName;
IF ( (P3 @= '') );
  SubsetCreateByMDX( var5TargetViewSubset, 'FILTER( [Company].MEMBERS, ISLEAF( [Company].CURRENTMEMBER ) )' );
ELSEIF ( (SUBST( P3, 1, 7) @= 'subset:') );
  var5TargetViewSubset = SUBST( P3, 8, LONG(P3));
ELSEIF ( 1 = 1 );
  SubsetCreate('Company', var5TargetViewSubset );
  SubsetElementInsert('Company', var5TargetViewSubset, P3, 1 );
ENDIF;
ViewSubsetAssign( 'Opex Detail Cube', varRunTgtViewName, 'Company', var5TargetViewSubset );
var6TargetViewSubset = varRunTgtViewName;
IF ( (P4 @= '') );
  SubsetCreateByMDX( var6TargetViewSubset, 'FILTER( [SubAccounts].MEMBERS, ISLEAF( [SubAccounts].CURRENTMEMBER ) )' );
ELSEIF ( (SUBST( P4, 1, 7) @= 'subset:') );
  var6TargetViewSubset = SUBST( P4, 8, LONG(P4));
ELSEIF ( 1 = 1 );
  SubsetCreate('SubAccounts', var6TargetViewSubset );
  SubsetElementInsert('SubAccounts', var6TargetViewSubset, P4, 1 );
ENDIF;
ViewSubsetAssign( 'Opex Detail Cube', varRunTgtViewName, 'SubAccounts', var6TargetViewSubset );
var7TargetViewSubset = varRunTgtViewName;
IF ( (P5 @= '') );
  SubsetCreateByMDX( var7TargetViewSubset, 'FILTER( [GL_Accounts].MEMBERS, ISLEAF( [GL_Accounts].CURRENTMEMBER ) )' );
ELSEIF ( (SUBST( P5, 1, 7) @= 'subset:') );
  var7TargetViewSubset = SUBST( P5, 8, LONG(P5));
ELSEIF ( 1 = 1 );
  SubsetCreate('GL_Accounts', var7TargetViewSubset );
  SubsetElementInsert('GL_Accounts', var7TargetViewSubset, P5, 1 );
ENDIF;
ViewSubsetAssign( 'Opex Detail Cube', varRunTgtViewName, 'GL_Accounts', var7TargetViewSubset );
var8TargetViewSubset = varRunTgtViewName;
SubsetCreateByMDX( var8TargetViewSubset, 'FILTER( [Subledger].MEMBERS, ISLEAF( [Subledger].CURRENTMEMBER ) )' );
ViewSubsetAssign( 'Opex Detail Cube', varRunTgtViewName, 'Subledger', var8TargetViewSubset );
var9TargetViewSubset = varRunTgtViewName;
SubsetCreateByMDX( var9TargetViewSubset, 'FILTER( [BusUnits].MEMBERS, ISLEAF( [BusUnits].CURRENTMEMBER ) )' );
ViewSubsetAssign( 'Opex Detail Cube', varRunTgtViewName, 'BusUnits', var9TargetViewSubset );
var10TargetViewSubset = varRunTgtViewName;
SubsetCreate( 'Vendor', var10TargetViewSubset );
SubsetElementInsert( 'Vendor', var10TargetViewSubset, 'NA', 1 );
ViewSubsetAssign( 'Opex Detail Cube', varRunTgtViewName, 'Vendor', var10TargetViewSubset );
var11TargetViewSubset = varRunTgtViewName;
SubsetCreate( 'Detail Measures', var11TargetViewSubset );
SubsetElementInsert( 'Detail Measures', var11TargetViewSubset, 'Value', 1 );
ViewSubsetAssign( 'Opex Detail Cube', varRunTgtViewName, 'Detail Measures', var11TargetViewSubset );
ViewZeroOut( 'Opex Detail Cube', varRunTgtViewName );
ViewDestroy( 'Opex Detail Cube', varRunTgtViewName );
IF ( (P6 @= '')%(SUBST( P6, 1, 7) @<> 'subset:') );
  SubsetDestroy( 'Versions_PM', var1TargetViewSubset );
ENDIF;
IF ( (P1 @= '')%(SUBST( P1, 1, 7) @<> 'subset:') );
  SubsetDestroy( 'Currency_PM', var2TargetViewSubset );
ENDIF;
IF ( (P2 @= '')%(SUBST( P2, 1, 7) @<> 'subset:') );
  SubsetDestroy( 'Fiscal Years', var3TargetViewSubset );
ENDIF;
SubsetDestroy( 'Fiscal Months', var4TargetViewSubset );
IF ( (P3 @= '')%(SUBST( P3, 1, 7) @<> 'subset:') );
  SubsetDestroy( 'Company', var5TargetViewSubset );
ENDIF;
IF ( (P4 @= '')%(SUBST( P4, 1, 7) @<> 'subset:') );
  SubsetDestroy( 'SubAccounts', var6TargetViewSubset );
ENDIF;
IF ( (P5 @= '')%(SUBST( P5, 1, 7) @<> 'subset:') );
  SubsetDestroy( 'GL_Accounts', var7TargetViewSubset );
ENDIF;
SubsetDestroy( 'Subledger', var8TargetViewSubset );
SubsetDestroy( 'BusUnits', var9TargetViewSubset );
SubsetDestroy( 'Vendor', var10TargetViewSubset );
SubsetDestroy( 'Detail Measures', var11TargetViewSubset );


573,0
574,42


SkipUpdates=0;

IF ( (SkipUpdates<>1)&((DIMIX( '}update_data_detail_m01_fm_suppress (source map Fiscal Months) 1512424305893', VSOURCE_3 ) = 0)) );
  SkipUpdates=1;
ENDIF;
IF ( (SkipUpdates<>1)&((DIMIX( '}update_data_detail_m01_fm_suppress (source map Detail Measures) 1512424305908', VSOURCE_10 ) = 0)) );
  SkipUpdates=1;
ENDIF;
IF ( (SkipUpdates<>1)&((DIMIX( '}update_data_detail_m01_fm_suppress (source map Vendor) 1512424305924', VSOURCE_9 ) = 0)) );
  SkipUpdates=1;
ENDIF;

IF ( (SkipUpdates<>1) );
  
  #perform updates
  VIDXLEAFCONSTRAINT_7 = 1;
  WHILE ( VIDXLEAFCONSTRAINT_7 <= DIMSIZ( 'Subledger' ) );
    VLEAFCONSTRAINT_7 = DIMNM( 'Subledger', VIDXLEAFCONSTRAINT_7 );
    VIDXLEAFCONSTRAINT_7 = VIDXLEAFCONSTRAINT_7 + 1;
    IF ( (DTYPE( 'Subledger', VLEAFCONSTRAINT_7 ) @<> 'C') );
      VIDXLEAFCONSTRAINT_8 = 1;
      WHILE ( VIDXLEAFCONSTRAINT_8 <= DIMSIZ( 'BusUnits' ) );
        VLEAFCONSTRAINT_8 = DIMNM( 'BusUnits', VIDXLEAFCONSTRAINT_8 );
        VIDXLEAFCONSTRAINT_8 = VIDXLEAFCONSTRAINT_8 + 1;
        IF ( (DTYPE( 'BusUnits', VLEAFCONSTRAINT_8 ) @<> 'C') );
          IF ( CellIsUpdateable( 'Opex Detail Cube', VSOURCE_0, VSOURCE_1, VSOURCE_2, VSOURCE_3, VSOURCE_4, VSOURCE_5, VSOURCE_6, VLEAFCONSTRAINT_7, VLEAFCONSTRAINT_8, VSOURCE_9, VSOURCE_10 ) = 1 );
            IF ( VALUE_IS_STRING = 1 );
              CellPutS( SVALUE, 'Opex Detail Cube', VSOURCE_0, VSOURCE_1, VSOURCE_2, VSOURCE_3, VSOURCE_4, VSOURCE_5, VSOURCE_6, VLEAFCONSTRAINT_7, VLEAFCONSTRAINT_8, VSOURCE_9, VSOURCE_10 );
            ELSEIF ( 1 = 1 );
              CellPutN( NVALUE, 'Opex Detail Cube', VSOURCE_0, VSOURCE_1, VSOURCE_2, VSOURCE_3, VSOURCE_4, VSOURCE_5, VSOURCE_6, VLEAFCONSTRAINT_7, VLEAFCONSTRAINT_8, VSOURCE_9, VSOURCE_10 );
            ENDIF;
          ENDIF;
        ENDIF;
      END;
    ENDIF;
  END;
  
ENDIF;


575,24


#Destroy per-run Source View / Subset for this regular link process
ViewDestroy( 'Opex Detail Cube', varRunSrcViewName );
IF ( (P1 @<> '')&(SUBST( P1, 1, 7) @<> 'subset:') );
  SubsetDestroy('Currency_PM', var1SourceViewSubset );
ENDIF;
IF ( (P2 @<> '')&(SUBST( P2, 1, 7) @<> 'subset:') );
  SubsetDestroy('Fiscal Years', var2SourceViewSubset );
ENDIF;
IF ( (P3 @<> '')&(SUBST( P3, 1, 7) @<> 'subset:') );
  SubsetDestroy('Company', var3SourceViewSubset );
ENDIF;
IF ( (P4 @<> '')&(SUBST( P4, 1, 7) @<> 'subset:') );
  SubsetDestroy('SubAccounts', var4SourceViewSubset );
ENDIF;
IF ( (P5 @<> '')&(SUBST( P5, 1, 7) @<> 'subset:') );
  SubsetDestroy('GL_Accounts', var5SourceViewSubset );
ENDIF;
IF ( (P6 @<> '')&(SUBST( P6, 1, 7) @<> 'subset:') );
  SubsetDestroy('Versions_PM', var9SourceViewSubset );
ENDIF;
CUBESETLOGCHANGES('Opex Detail Cube', OldCubeLogChanges);

576,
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
