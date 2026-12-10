601,100
602,"ProcessDimensionParentCleanUp"
562,"SUBSET"
586,"BusUnits"
585,"BusUnits"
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
571,All
569,0
592,0
599,1000
560,5
pDimension
pSendTo
pSubject
pBody
pTopParent
561,5
2
2
2
2
2
590,5
pDimension,"BusUnits"
pSendTo,"TM1Admin@am.jll.comTM1Admin@am.jll.com"
pSubject,"BusUnit Hierarchy Has Parent Element with no Children:"
pBody,"Please check the dimension BusUnits subset "
pTopParent,""
637,5
pDimension,"Dimension"
pSendTo,""
pSubject,""
pBody,""
pTopParent,""
577,0
578,0
579,0
580,0
581,0
582,1
IgnoredInputVarName=BusUnitsVarType=32ColType=1165
603,0
572,104

#****Begin: Generated Statements***
#****End: Generated Statements****


# This process will Create a subsets for "orphan" elements
# that is Colsols without children and Ns without parents


### Constants ###

cProcess = 'ProcessDimensionParentCleanUp';
cClient = CELLGETS('Global Control', 'Client Name', 'String');
cTimeStamp = TimSt( Now, '\Y\m\d\h\i\s' );
sRandomInt = NumberToString( INT( RAND( ) * 100000 ));
cDebugFile = GetProcessErrorFileDirectory | cProcess| '.' |cClient| '.' |pDimension | '.' | cTimeStamp | '.' | sRandomInt ;
cSubsetOrphanC = 'zOrphan C Elements';


pDebug = 0;
 
###Orphan Parent Subset
IF(SubsetExists(pDimension,cSubsetOrphanC)=0);
sMDX = '{TM1SUBSETALL( ['| pDimension|'] )}';
SubsetCreatebyMDX(cSubsetOrphanC, sMDX);
EndIF;


### Initialise Debug ###

If( pDebug >= 1 );

  # Set debug file name
  sDebugFile = cDebugFile | 'Prolog.debug';

  # Log start time
  AsciiOutput( sDebugFile, 'Process Started: ' | TimSt( Now, '\d-\m-\Y \h:\i:\s' ) );

  # Log parameters
  AsciiOutput( sDebugFile, 'Parameters: pDimension : ' | pDimension );

  # Log subset names
  AsciiOutput( sDebugFile, 'Orphan subsets for dimension        :', pDimension );
  AsciiOutput( sDebugFile,'Subset for consols without children :', cSubsetOrphanC );


EndIf;


### Validate Parameters ###

nErrors = 0;

# Validate dimension
If( Trim( pDimension ) @= '' );
  nErrors = 1;
  sMessage = 'No dimension specified';
  If( pDebug >= 1 );
    AsciiOutput( sDebugFile, sMessage );
  EndIf;
  ItemReject( sMessage );
EndIf;
If( DimensionExists( pDimension ) = 0 );
  nErrors = 1;
  sMessage = 'Invalid dimension: ' | pDimension;
  If( pDebug >= 1 );
    AsciiOutput( sDebugFile, sMessage );
  EndIf;
  ItemReject( sMessage );
EndIf;


### Create Subsets ###

If( pDebug <= 1 );
  If( SubsetExists( pDimension, cSubsetOrphanC ) = 1 );
    SubsetDeleteAllElements( pDimension, cSubsetOrphanC );
  Else;
    SubsetCreate( pDimension, cSubsetOrphanC );
  EndIf;
EndIf;







### Tidy up ###

# If no orphans then destroy empty subsets, in debug leave empty subsets
If( pDebug <= 1 );
    SubsetDestroy( pDimension, cSubsetOrphanC );
EndIf;

### End Prolog ###


#### Assign DataSource 
#DataSourceType = 'Subset';
#DataSourceDimensionSubset = cSubsetOrphanC;



573,41

#****Begin: Generated Statements***
#****End: Generated Statements****

  # Set debug file name
  sDebugFile = cDebugFile | 'Metadata.debug';

### Populate subsets ###

nElementCount = DimSiz( pDimension );
nElementIndex = 1;
nLeafCount = 0;
nConsolCount = 0;
While( nElementIndex <= nElementCount );
  sElement = DimNm( pDimension, nElementIndex );
  sParentLevel = ELLEV(pDimension,sElement);
  sAncestor = pTopParent;
  If( DType( pDimension, sElement ) @= 'C' & ElCompN( pDimension, sElement ) = 0 & ElisAnc(pDimension, sAncestor, sElement)=1);
    # C element with no children
    nConsolCount = nConsolCount + 1;
    AsciiOutput( sDebugFile, 'Dimension Name: '|pDimension, 'Element Name: '|sElement, 'From Hierarchy:'|sAncestor);
DimensionElementDelete( pDimension, sElement );
  EndIf;
  nElementIndex = nElementIndex + 1;
End;




#nElementCount = DimSiz( pDimension );
#nElementIndex = 1;
#nLeafCount = 0;
#nConsolCount = 0;
#While( nElementIndex <= nElementCount );
#  sElement = DimNm( pDimension, nElementIndex );
#  If( DType( pDimension, sElement ) @= 'C' & ElCompN( pDimension, sElement ) = 0 );
#    # C element with no children
#    DimensionElementDelete( pDimension, sElement );
#  EndIf;
#  nElementIndex = nElementIndex + 1;
#End;
574,4

#****Begin: Generated Statements***
#****End: Generated Statements****

575,33

#****Begin: Generated Statements***
#****End: Generated Statements****



### Initialise Debug ###

If( pDebug >= 1 );

  # Set debug file name
  sDebugFile = cDebugFile | 'Epilog.debug';

  # Log errors
  If( nErrors <> 0 );
    AsciiOutput( sDebugFile, 'Errors Occurred' );
  EndIf;

  # Log finish time
  AsciiOutput( sDebugFile, 'Process Finished: ' | TimSt( Now, '\d-\m-\Y \h:\i:\s' ) );

EndIf;



### If errors occurred terminate process with a major error status ###

If( nErrors <> 0 );
  ProcessQuit;
EndIf;


### End Epilog ###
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
917,1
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
