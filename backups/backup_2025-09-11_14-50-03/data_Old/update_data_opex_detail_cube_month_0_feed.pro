601,100
602,"update_data_opex_detail_cube_month_0_feed"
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
570,update_data_opex_detail_cube_month_0_feed (source) 1513186470615
571,
569,0
592,0
599,1000
560,7
P5
P4
P7
P6
P1
P3
P2
561,7
2
2
2
2
2
2
2
590,7
P5,""
P4,""
P7,""
P6,""
P1,""
P3,""
P2,""
637,7
P5,"Subledger"
P4,"GL_Accounts"
P7,"Vendor"
P6,"BusUnits"
P1,"Fiscal Years"
P3,"SubAccounts"
P2,"Company"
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
572,267


#@@IDENTIFIER=update_data_opex_detail_cube_month_0_feed
#@@DEPENDENCY[View]=[Opex Detail Cube]->[update_data_opex_detail_cube_month_0_feed (source) 1513186470615]
#@@DEPENDENCY[Subset]=[Versions_PM]->[update_data_opex_detail_cube_month_0_feed 1513186470647]
#@@DEPENDENCY[Subset]=[Currency_PM]->[update_data_opex_detail_cube_month_0_feed 1513186470662]
#@@DEPENDENCY[Subset]=[Fiscal Years]->[update_data_opex_detail_cube_month_0_feed 1513186470678]
#@@DEPENDENCY[Subset]=[Fiscal Months]->[update_data_opex_detail_cube_month_0_feed 1513186470693]
#@@DEPENDENCY[Subset]=[Company]->[update_data_opex_detail_cube_month_0_feed 1513186470709]
#@@DEPENDENCY[Subset]=[SubAccounts]->[update_data_opex_detail_cube_month_0_feed 1513186470725]
#@@DEPENDENCY[Subset]=[GL_Accounts]->[update_data_opex_detail_cube_month_0_feed 1513186470740]
#@@DEPENDENCY[Subset]=[Subledger]->[update_data_opex_detail_cube_month_0_feed 1513186470756]
#@@DEPENDENCY[Subset]=[BusUnits]->[update_data_opex_detail_cube_month_0_feed 1513186470881]
#@@DEPENDENCY[Subset]=[Vendor]->[update_data_opex_detail_cube_month_0_feed 1513186470928]
#@@DEPENDENCY[Subset]=[Detail Measures]->[update_data_opex_detail_cube_month_0_feed 1513186470943]
#@@DEPENDENCY[Dimension]=[}update_data_opex_detail_cube_month_0_feed (source map Detail Measures) 1513186470990]
#@@DEPENDENCY[Dimension]=[}update_data_opex_detail_cube_month_0_feed (source map Fiscal Months) 1513186471006]
#@@DEPENDENCY[Dimension]=[}update_data_opex_detail_cube_month_0_feed (source map Versions_PM) 1513186471053]
#@@DEPENDENCY[Dimension]=[}update_data_opex_detail_cube_month_0_feed (source map Currency_PM) 1513186471084]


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
ViewRowDimensionSet('Opex Detail Cube', varRunSrcViewName, 'Fiscal Years', 1 );
IF ( (P1 @= '') );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Fiscal Years', 'update_data_opex_detail_cube_month_0_feed 1513186470678' );
ELSEIF ( (SUBST( P1, 1, 7) @= 'subset:') );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Fiscal Years', SUBST( P1, 8, LONG(P1)) );
ELSEIF ( 1 = 1 );
  var1SourceViewSubset = varRunSrcViewName;
  SubsetCreate('Fiscal Years', var1SourceViewSubset );
  SubsetElementInsert('Fiscal Years', var1SourceViewSubset, P1, 1 );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Fiscal Years', var1SourceViewSubset );
ENDIF;
ViewRowDimensionSet('Opex Detail Cube', varRunSrcViewName, 'Company', 2 );
IF ( (P2 @= '') );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Company', 'update_data_opex_detail_cube_month_0_feed 1513186470709' );
ELSEIF ( (SUBST( P2, 1, 7) @= 'subset:') );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Company', SUBST( P2, 8, LONG(P2)) );
ELSEIF ( 1 = 1 );
  var2SourceViewSubset = varRunSrcViewName;
  SubsetCreate('Company', var2SourceViewSubset );
  SubsetElementInsert('Company', var2SourceViewSubset, P2, 1 );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Company', var2SourceViewSubset );
ENDIF;
ViewRowDimensionSet('Opex Detail Cube', varRunSrcViewName, 'SubAccounts', 3 );
IF ( (P3 @= '') );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'SubAccounts', 'update_data_opex_detail_cube_month_0_feed 1513186470725' );
ELSEIF ( (SUBST( P3, 1, 7) @= 'subset:') );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'SubAccounts', SUBST( P3, 8, LONG(P3)) );
ELSEIF ( 1 = 1 );
  var3SourceViewSubset = varRunSrcViewName;
  SubsetCreate('SubAccounts', var3SourceViewSubset );
  SubsetElementInsert('SubAccounts', var3SourceViewSubset, P3, 1 );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'SubAccounts', var3SourceViewSubset );
ENDIF;
ViewRowDimensionSet('Opex Detail Cube', varRunSrcViewName, 'GL_Accounts', 4 );
IF ( (P4 @= '') );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'GL_Accounts', 'update_data_opex_detail_cube_month_0_feed 1513186470740' );
ELSEIF ( (SUBST( P4, 1, 7) @= 'subset:') );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'GL_Accounts', SUBST( P4, 8, LONG(P4)) );
ELSEIF ( 1 = 1 );
  var4SourceViewSubset = varRunSrcViewName;
  SubsetCreate('GL_Accounts', var4SourceViewSubset );
  SubsetElementInsert('GL_Accounts', var4SourceViewSubset, P4, 1 );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'GL_Accounts', var4SourceViewSubset );
ENDIF;
ViewRowDimensionSet('Opex Detail Cube', varRunSrcViewName, 'Subledger', 5 );
IF ( (P5 @= '') );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Subledger', 'update_data_opex_detail_cube_month_0_feed 1513186470756' );
ELSEIF ( (SUBST( P5, 1, 7) @= 'subset:') );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Subledger', SUBST( P5, 8, LONG(P5)) );
ELSEIF ( 1 = 1 );
  var5SourceViewSubset = varRunSrcViewName;
  SubsetCreate('Subledger', var5SourceViewSubset );
  SubsetElementInsert('Subledger', var5SourceViewSubset, P5, 1 );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Subledger', var5SourceViewSubset );
ENDIF;
ViewRowDimensionSet('Opex Detail Cube', varRunSrcViewName, 'BusUnits', 6 );
IF ( (P6 @= '') );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'BusUnits', 'update_data_opex_detail_cube_month_0_feed 1513186470881' );
ELSEIF ( (SUBST( P6, 1, 7) @= 'subset:') );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'BusUnits', SUBST( P6, 8, LONG(P6)) );
ELSEIF ( 1 = 1 );
  var6SourceViewSubset = varRunSrcViewName;
  SubsetCreate('BusUnits', var6SourceViewSubset );
  SubsetElementInsert('BusUnits', var6SourceViewSubset, P6, 1 );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'BusUnits', var6SourceViewSubset );
ENDIF;
ViewRowDimensionSet('Opex Detail Cube', varRunSrcViewName, 'Vendor', 7 );
IF ( (P7 @= '') );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Vendor', 'update_data_opex_detail_cube_month_0_feed 1513186470928' );
ELSEIF ( (SUBST( P7, 1, 7) @= 'subset:') );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Vendor', SUBST( P7, 8, LONG(P7)) );
ELSEIF ( 1 = 1 );
  var7SourceViewSubset = varRunSrcViewName;
  SubsetCreate('Vendor', var7SourceViewSubset );
  SubsetElementInsert('Vendor', var7SourceViewSubset, P7, 1 );
  ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Vendor', var7SourceViewSubset );
ENDIF;
ViewRowDimensionSet('Opex Detail Cube', varRunSrcViewName, 'Detail Measures', 8 );
ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Detail Measures', 'update_data_opex_detail_cube_month_0_feed 1513186470943' );
ViewRowDimensionSet('Opex Detail Cube', varRunSrcViewName, 'Fiscal Months', 9 );
ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Fiscal Months', 'update_data_opex_detail_cube_month_0_feed 1513186470693' );
ViewRowDimensionSet('Opex Detail Cube', varRunSrcViewName, 'Versions_PM', 10 );
ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Versions_PM', 'update_data_opex_detail_cube_month_0_feed 1513186470647' );
ViewRowDimensionSet('Opex Detail Cube', varRunSrcViewName, 'Currency_PM', 11 );
ViewSubsetAssign('Opex Detail Cube', varRunSrcViewName, 'Currency_PM', 'update_data_opex_detail_cube_month_0_feed 1513186470662' );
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
SubsetCreate( 'Versions_PM', var1TargetViewSubset );
SubsetElementInsert( 'Versions_PM', var1TargetViewSubset, 'Budget', 1 );
ViewSubsetAssign( 'Opex Detail Cube', varRunTgtViewName, 'Versions_PM', var1TargetViewSubset );
var2TargetViewSubset = varRunTgtViewName;
SubsetCreate( 'Currency_PM', var2TargetViewSubset );
SubsetElementInsert( 'Currency_PM', var2TargetViewSubset, 'Local', 1 );
ViewSubsetAssign( 'Opex Detail Cube', varRunTgtViewName, 'Currency_PM', var2TargetViewSubset );
var3TargetViewSubset = varRunTgtViewName;
IF ( (P1 @= '') );
  SubsetCreateByMDX( var3TargetViewSubset, 'FILTER( [Fiscal Years].MEMBERS, ISLEAF( [Fiscal Years].CURRENTMEMBER ) )' );
ELSEIF ( (SUBST( P1, 1, 7) @= 'subset:') );
  var3TargetViewSubset = SUBST( P1, 8, LONG(P1));
ELSEIF ( 1 = 1 );
  SubsetCreate('Fiscal Years', var3TargetViewSubset );
  SubsetElementInsert('Fiscal Years', var3TargetViewSubset, P1, 1 );
ENDIF;
ViewSubsetAssign( 'Opex Detail Cube', varRunTgtViewName, 'Fiscal Years', var3TargetViewSubset );
var4TargetViewSubset = varRunTgtViewName;
SubsetCreate( 'Fiscal Months', var4TargetViewSubset );
SubsetElementInsert( 'Fiscal Months', var4TargetViewSubset, 'M00', 1 );
ViewSubsetAssign( 'Opex Detail Cube', varRunTgtViewName, 'Fiscal Months', var4TargetViewSubset );
var5TargetViewSubset = varRunTgtViewName;
IF ( (P2 @= '') );
  SubsetCreateByMDX( var5TargetViewSubset, 'FILTER( [Company].MEMBERS, ISLEAF( [Company].CURRENTMEMBER ) )' );
ELSEIF ( (SUBST( P2, 1, 7) @= 'subset:') );
  var5TargetViewSubset = SUBST( P2, 8, LONG(P2));
ELSEIF ( 1 = 1 );
  SubsetCreate('Company', var5TargetViewSubset );
  SubsetElementInsert('Company', var5TargetViewSubset, P2, 1 );
ENDIF;
ViewSubsetAssign( 'Opex Detail Cube', varRunTgtViewName, 'Company', var5TargetViewSubset );
var6TargetViewSubset = varRunTgtViewName;
IF ( (P3 @= '') );
  SubsetCreateByMDX( var6TargetViewSubset, 'FILTER( [SubAccounts].MEMBERS, ISLEAF( [SubAccounts].CURRENTMEMBER ) )' );
ELSEIF ( (SUBST( P3, 1, 7) @= 'subset:') );
  var6TargetViewSubset = SUBST( P3, 8, LONG(P3));
ELSEIF ( 1 = 1 );
  SubsetCreate('SubAccounts', var6TargetViewSubset );
  SubsetElementInsert('SubAccounts', var6TargetViewSubset, P3, 1 );
ENDIF;
ViewSubsetAssign( 'Opex Detail Cube', varRunTgtViewName, 'SubAccounts', var6TargetViewSubset );
var7TargetViewSubset = varRunTgtViewName;
IF ( (P4 @= '') );
  SubsetCreateByMDX( var7TargetViewSubset, 'FILTER( [GL_Accounts].MEMBERS, ISLEAF( [GL_Accounts].CURRENTMEMBER ) )' );
ELSEIF ( (SUBST( P4, 1, 7) @= 'subset:') );
  var7TargetViewSubset = SUBST( P4, 8, LONG(P4));
ELSEIF ( 1 = 1 );
  SubsetCreate('GL_Accounts', var7TargetViewSubset );
  SubsetElementInsert('GL_Accounts', var7TargetViewSubset, P4, 1 );
ENDIF;
ViewSubsetAssign( 'Opex Detail Cube', varRunTgtViewName, 'GL_Accounts', var7TargetViewSubset );
var8TargetViewSubset = varRunTgtViewName;
IF ( (P5 @= '') );
  SubsetCreateByMDX( var8TargetViewSubset, 'FILTER( [Subledger].MEMBERS, ISLEAF( [Subledger].CURRENTMEMBER ) )' );
ELSEIF ( (SUBST( P5, 1, 7) @= 'subset:') );
  var8TargetViewSubset = SUBST( P5, 8, LONG(P5));
ELSEIF ( 1 = 1 );
  SubsetCreate('Subledger', var8TargetViewSubset );
  SubsetElementInsert('Subledger', var8TargetViewSubset, P5, 1 );
ENDIF;
ViewSubsetAssign( 'Opex Detail Cube', varRunTgtViewName, 'Subledger', var8TargetViewSubset );
var9TargetViewSubset = varRunTgtViewName;
IF ( (P6 @= '') );
  SubsetCreateByMDX( var9TargetViewSubset, 'FILTER( [BusUnits].MEMBERS, ISLEAF( [BusUnits].CURRENTMEMBER ) )' );
ELSEIF ( (SUBST( P6, 1, 7) @= 'subset:') );
  var9TargetViewSubset = SUBST( P6, 8, LONG(P6));
ELSEIF ( 1 = 1 );
  SubsetCreate('BusUnits', var9TargetViewSubset );
  SubsetElementInsert('BusUnits', var9TargetViewSubset, P6, 1 );
ENDIF;
ViewSubsetAssign( 'Opex Detail Cube', varRunTgtViewName, 'BusUnits', var9TargetViewSubset );
var10TargetViewSubset = varRunTgtViewName;
IF ( (P7 @= '') );
  SubsetCreateByMDX( var10TargetViewSubset, 'FILTER( [Vendor].MEMBERS, ISLEAF( [Vendor].CURRENTMEMBER ) )' );
ELSEIF ( (SUBST( P7, 1, 7) @= 'subset:') );
  var10TargetViewSubset = SUBST( P7, 8, LONG(P7));
ELSEIF ( 1 = 1 );
  SubsetCreate('Vendor', var10TargetViewSubset );
  SubsetElementInsert('Vendor', var10TargetViewSubset, P7, 1 );
ENDIF;
ViewSubsetAssign( 'Opex Detail Cube', varRunTgtViewName, 'Vendor', var10TargetViewSubset );
var11TargetViewSubset = varRunTgtViewName;
SubsetCreate( 'Detail Measures', var11TargetViewSubset );
SubsetElementInsert( 'Detail Measures', var11TargetViewSubset, 'Value', 1 );
ViewSubsetAssign( 'Opex Detail Cube', varRunTgtViewName, 'Detail Measures', var11TargetViewSubset );
ViewZeroOut( 'Opex Detail Cube', varRunTgtViewName );
ViewDestroy( 'Opex Detail Cube', varRunTgtViewName );
SubsetDestroy( 'Versions_PM', var1TargetViewSubset );
SubsetDestroy( 'Currency_PM', var2TargetViewSubset );
IF ( (P1 @= '')%(SUBST( P1, 1, 7) @<> 'subset:') );
  SubsetDestroy( 'Fiscal Years', var3TargetViewSubset );
ENDIF;
SubsetDestroy( 'Fiscal Months', var4TargetViewSubset );
IF ( (P2 @= '')%(SUBST( P2, 1, 7) @<> 'subset:') );
  SubsetDestroy( 'Company', var5TargetViewSubset );
ENDIF;
IF ( (P3 @= '')%(SUBST( P3, 1, 7) @<> 'subset:') );
  SubsetDestroy( 'SubAccounts', var6TargetViewSubset );
ENDIF;
IF ( (P4 @= '')%(SUBST( P4, 1, 7) @<> 'subset:') );
  SubsetDestroy( 'GL_Accounts', var7TargetViewSubset );
ENDIF;
IF ( (P5 @= '')%(SUBST( P5, 1, 7) @<> 'subset:') );
  SubsetDestroy( 'Subledger', var8TargetViewSubset );
ENDIF;
IF ( (P6 @= '')%(SUBST( P6, 1, 7) @<> 'subset:') );
  SubsetDestroy( 'BusUnits', var9TargetViewSubset );
ENDIF;
IF ( (P7 @= '')%(SUBST( P7, 1, 7) @<> 'subset:') );
  SubsetDestroy( 'Vendor', var10TargetViewSubset );
ENDIF;
SubsetDestroy( 'Detail Measures', var11TargetViewSubset );


573,0
574,34


SkipUpdates=0;

IF ( (SkipUpdates<>1)&((DIMIX( '}update_data_opex_detail_cube_month_0_feed (source map Detail Measures) 1513186470990', VSOURCE_10 ) = 0)) );
  SkipUpdates=1;
ENDIF;
IF ( (SkipUpdates<>1)&((DIMIX( '}update_data_opex_detail_cube_month_0_feed (source map Fiscal Months) 1513186471006', VSOURCE_3 ) = 0)) );
  SkipUpdates=1;
ENDIF;
IF ( (SkipUpdates<>1)&((DIMIX( '}update_data_opex_detail_cube_month_0_feed (source map Versions_PM) 1513186471053', VSOURCE_0 ) = 0)) );
  SkipUpdates=1;
ENDIF;
IF ( (SkipUpdates<>1)&((DIMIX( '}update_data_opex_detail_cube_month_0_feed (source map Currency_PM) 1513186471084', VSOURCE_1 ) = 0)) );
  SkipUpdates=1;
ENDIF;

IF ( (SkipUpdates<>1) );
  
  #process simple mappings
  VSOURCE_3_DERIVED=ATTRS( '}update_data_opex_detail_cube_month_0_feed (source map Fiscal Months) 1513186471006', VSOURCE_3, 'mappingTargetNValue' );
  
  #perform updates
  IF ( CellIsUpdateable( 'Opex Detail Cube', VSOURCE_0, VSOURCE_1, VSOURCE_2, VSOURCE_3_DERIVED, VSOURCE_4, VSOURCE_5, VSOURCE_6, VSOURCE_7, VSOURCE_8, VSOURCE_9, VSOURCE_10 ) = 1 );
    IF ( VALUE_IS_STRING = 1 );
      CellPutS( SVALUE, 'Opex Detail Cube', VSOURCE_0, VSOURCE_1, VSOURCE_2, VSOURCE_3_DERIVED, VSOURCE_4, VSOURCE_5, VSOURCE_6, VSOURCE_7, VSOURCE_8, VSOURCE_9, VSOURCE_10 );
    ELSEIF ( 1 = 1 );
      CellPutN( NVALUE + CellGetN( 'Opex Detail Cube', VSOURCE_0, VSOURCE_1, VSOURCE_2, VSOURCE_3_DERIVED, VSOURCE_4, VSOURCE_5, VSOURCE_6, VSOURCE_7, VSOURCE_8, VSOURCE_9, VSOURCE_10 ), 'Opex Detail Cube', VSOURCE_0, VSOURCE_1, VSOURCE_2, VSOURCE_3_DERIVED, VSOURCE_4, VSOURCE_5, VSOURCE_6, VSOURCE_7, VSOURCE_8, VSOURCE_9, VSOURCE_10 );
    ENDIF;
  ENDIF;
  
ENDIF;


575,27


#Destroy per-run Source View / Subset for this regular link process
ViewDestroy( 'Opex Detail Cube', varRunSrcViewName );
IF ( (P1 @<> '')&(SUBST( P1, 1, 7) @<> 'subset:') );
  SubsetDestroy('Fiscal Years', var1SourceViewSubset );
ENDIF;
IF ( (P2 @<> '')&(SUBST( P2, 1, 7) @<> 'subset:') );
  SubsetDestroy('Company', var2SourceViewSubset );
ENDIF;
IF ( (P3 @<> '')&(SUBST( P3, 1, 7) @<> 'subset:') );
  SubsetDestroy('SubAccounts', var3SourceViewSubset );
ENDIF;
IF ( (P4 @<> '')&(SUBST( P4, 1, 7) @<> 'subset:') );
  SubsetDestroy('GL_Accounts', var4SourceViewSubset );
ENDIF;
IF ( (P5 @<> '')&(SUBST( P5, 1, 7) @<> 'subset:') );
  SubsetDestroy('Subledger', var5SourceViewSubset );
ENDIF;
IF ( (P6 @<> '')&(SUBST( P6, 1, 7) @<> 'subset:') );
  SubsetDestroy('BusUnits', var6SourceViewSubset );
ENDIF;
IF ( (P7 @<> '')&(SUBST( P7, 1, 7) @<> 'subset:') );
  SubsetDestroy('Vendor', var7SourceViewSubset );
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
