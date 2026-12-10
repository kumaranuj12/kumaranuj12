601,100
602,"new link"
562,"VIEW"
586,"asdds"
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
570,new link (source) 1616525201074
571,
569,0
592,0
599,1000
560,2
P1
P2
561,2
2
2
590,2
P1,""
P2,""
637,2
P1,"Ciraccount"
P2,"Cr"
577,6
VSOURCE_0
VSOURCE_1
Value
NVALUE
SVALUE
VALUE_IS_STRING
578,6
2
2
2
1
2
1
579,6
1
2
3
0
0
0
580,6
0
0
0
0
0
0
581,6
0
0
0
0
0
0
582,3
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,97


#@@IDENTIFIER=new link
#@@DEPENDENCY[View]=[asdds]->[new link (source) 1616525201074]
#@@DEPENDENCY[Subset]=[Ciraccount]->[new link 1616525201090]
#@@DEPENDENCY[Subset]=[Cr]->[new link 1616525201106]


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
ViewCreate('asdds', varRunSrcViewName );
ViewRowDimensionSet('asdds', varRunSrcViewName, 'Ciraccount', 1 );
IF ( (P1 @= '') );
  ViewSubsetAssign('asdds', varRunSrcViewName, 'Ciraccount', 'new link 1616525201090' );
ELSEIF ( (SUBST( P1, 1, 7) @= 'subset:') );
  ViewSubsetAssign('asdds', varRunSrcViewName, 'Ciraccount', SUBST( P1, 8, LONG(P1)) );
ELSEIF ( 1 = 1 );
  var1SourceViewSubset = varRunSrcViewName;
  SubsetCreate('Ciraccount', var1SourceViewSubset );
  SubsetElementInsert('Ciraccount', var1SourceViewSubset, P1, 1 );
  ViewSubsetAssign('asdds', varRunSrcViewName, 'Ciraccount', var1SourceViewSubset );
ENDIF;
ViewRowDimensionSet('asdds', varRunSrcViewName, 'Cr', 2 );
IF ( (P2 @= '') );
  ViewSubsetAssign('asdds', varRunSrcViewName, 'Cr', 'new link 1616525201106' );
ELSEIF ( (SUBST( P2, 1, 7) @= 'subset:') );
  ViewSubsetAssign('asdds', varRunSrcViewName, 'Cr', SUBST( P2, 8, LONG(P2)) );
ELSEIF ( 1 = 1 );
  var2SourceViewSubset = varRunSrcViewName;
  SubsetCreate('Cr', var2SourceViewSubset );
  SubsetElementInsert('Cr', var2SourceViewSubset, P2, 1 );
  ViewSubsetAssign('asdds', varRunSrcViewName, 'Cr', var2SourceViewSubset );
ENDIF;
DatasourceCubeview = varRunSrcViewName;

ViewExtractSkipCalcsSet( 'asdds', varRunSrcViewName, 0 );
ViewExtractSkipRuleValuesSet( 'asdds', varRunSrcViewName, 0 );
ViewExtractSkipZeroesSet( 'asdds', varRunSrcViewName, 1 );
OldCubeLogChanges = CUBEGETLOGCHANGES('Testing');
CUBESETLOGCHANGES('Testing', 0);

#Process zero out view
varRunTgtViewName = '}TITmp.target.' | uniqueRunSuffix;
ViewCreate( 'Testing', varRunTgtViewName );
ViewRowDimensionSet( 'Testing', varRunTgtViewName, 'Ciraccount', 1 );
ViewRowDimensionSet( 'Testing', varRunTgtViewName, 'Cr', 2 );
var1TargetViewSubset = varRunTgtViewName;
IF ( (P1 @= '') );
  SubsetCreateByMDX( var1TargetViewSubset, 'FILTER( [Ciraccount].MEMBERS, ISLEAF( [Ciraccount].CURRENTMEMBER ) )' );
ELSEIF ( (SUBST( P1, 1, 7) @= 'subset:') );
  var1TargetViewSubset = SUBST( P1, 8, LONG(P1));
ELSEIF ( 1 = 1 );
  SubsetCreate('Ciraccount', var1TargetViewSubset );
  SubsetElementInsert('Ciraccount', var1TargetViewSubset, P1, 1 );
ENDIF;
ViewSubsetAssign( 'Testing', varRunTgtViewName, 'Ciraccount', var1TargetViewSubset );
var2TargetViewSubset = varRunTgtViewName;
IF ( (P2 @= '') );
  SubsetCreateByMDX( var2TargetViewSubset, 'FILTER( [Cr].MEMBERS, ISLEAF( [Cr].CURRENTMEMBER ) )' );
ELSEIF ( (SUBST( P2, 1, 7) @= 'subset:') );
  var2TargetViewSubset = SUBST( P2, 8, LONG(P2));
ELSEIF ( 1 = 1 );
  SubsetCreate('Cr', var2TargetViewSubset );
  SubsetElementInsert('Cr', var2TargetViewSubset, P2, 1 );
ENDIF;
ViewSubsetAssign( 'Testing', varRunTgtViewName, 'Cr', var2TargetViewSubset );
ViewZeroOut( 'Testing', varRunTgtViewName );
ViewDestroy( 'Testing', varRunTgtViewName );
IF ( (P1 @= '')%(SUBST( P1, 1, 7) @<> 'subset:') );
  SubsetDestroy( 'Ciraccount', var1TargetViewSubset );
ENDIF;
IF ( (P2 @= '')%(SUBST( P2, 1, 7) @<> 'subset:') );
  SubsetDestroy( 'Cr', var2TargetViewSubset );
ENDIF;


573,0
574,18


SkipUpdates=0;

IF ( (SkipUpdates<>1) );
  
  #perform updates
  IF ( CellIsUpdateable( 'Testing', VSOURCE_0, VSOURCE_1 ) = 1 );
    IF ( VALUE_IS_STRING = 1 );
      CellPutS( SVALUE, 'Testing', VSOURCE_0, VSOURCE_1 );
    ELSEIF ( 1 = 1 );
      CellPutN( NVALUE, 'Testing', VSOURCE_0, VSOURCE_1 );
    ENDIF;
  ENDIF;
  
ENDIF;


575,12


#Destroy per-run Source View / Subset for this regular link process
ViewDestroy( 'asdds', varRunSrcViewName );
IF ( (P1 @<> '')&(SUBST( P1, 1, 7) @<> 'subset:') );
  SubsetDestroy('Ciraccount', var1SourceViewSubset );
ENDIF;
IF ( (P2 @<> '')&(SUBST( P2, 1, 7) @<> 'subset:') );
  SubsetDestroy('Cr', var2SourceViewSubset );
ENDIF;
CUBESETLOGCHANGES('Testing', OldCubeLogChanges);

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
