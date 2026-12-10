601,100
602,"}pulse_ZmsEJ0kUwMBuDyZD8ks0w"
562,"NULL"
586,
585,
564,
565,"z_aqbXIo6wzc1CmM7uN_H49rsJahMq2Aa:mu\NUn@Xg4dl@VveQmhYM0q^1t;m3toA^xVFb5Bwzc4L4hyWOR7nL:A3[I9pK0iYwv^ZiPJfg5^iOlLLbDWTWZN5Pu\n@GEn_1p:5QHNRqMo5Frf8]tv?hS>>13B5@OZd_cFxe==hNSCni;r6CMzA\r_kAU<7ptcIy<CUQ"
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
560,2
pCubeNames
pClear
561,2
2
1
590,2
pCubeNames,""
pClear,0
637,2
pCubeNames,"Cube names"
pClear,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,32
sMetadataCube = '}pulse_cube';
sControlDim = '}pulse_cube';
sPropertyDim = '}pulse_cube_property';
sMeasureDim = '}pulse_measure';
sMeasureElement = 'String';

If ( CubeExists (sMetadataCube) = 0 );
  
  If( DimensionExists(sControlDim) = 0 );
    DimensionCreate(sControlDim);
  EndIf;
  
  If( DimensionExists(sPropertyDim) = 0 );
    DimensionCreate(sPropertyDim);
  EndIf;
  
  If( DimensionExists(sMeasureDim) = 0 );
    DimensionCreate(sMeasureDim);
    DimensionElementInsertDirect(sMeasureDim, '', sMeasureElement, 'S');
  EndIf;
  
  CubeCreate(sMetadataCube, sControlDim, sPropertyDim, sMeasureDim);
  
EndIf;

CubeSetLogChanges(sMetadataCube, 0);

If(pClear = 1);
  DimensionDeleteAllElements(sControlDim);
  DimensionDeleteAllElements(sPropertyDim);
EndIf;

573,1

574,1

575,80
nChar = 0;
sName = '';
nLen = Long(pCubeNames);
While(nChar <= nLen);
  nChar = nChar + 1;
  sName = sName | Subst(pCubeNames, nChar, 1);
  If(nChar + 1 > nLen % Subst(pCubeNames , nChar + 1, 2) @= '::');
    sCubeName = sName;
    sName = '';
    nChar = nChar + 2;
    
    If( CubeExists (sCubeName) = 1 );
      
      If( DimIx(sControlDim, sCubeName) = 0 );
        DimensionElementInsertDirect(sControlDim, '', sCubeName, 'S');
      EndIf;
    
      sControlName = '}CubeProperties';
      If( DimensionExists(sControlName) = 1 & CubeExists(sControlName) = 1);
        sSectionName = 'CubeProperties';
        nPropCount = DIMSIZ( sControlName );
        p = 1;
        WHILE (p <= nPropCount);
            sProp = DIMNM( sControlName , p);
            If(DTYPE(sControlName, sProp) @= 'S');
              sValue = CellGetS(sControlName, sCubeName, sProp);
            Else;
              sValue = NumberToStringEx(CellGetN(sControlName, sCubeName, sProp), '0', '.', ',');
            EndIf;
            If( DimIx(sPropertyDim, sSectionName | '>>>' | sProp) = 0 );
              DimensionElementInsertDirect(sPropertyDim, '', sSectionName | '>>>' | sProp, 'S');
            EndIf;
            CellPutS(sValue, sMetadataCube, sCubeName, sSectionName | '>>>' | sProp, sMeasureElement);
            p = p + 1;
        END;
      EndIf;
    
      sControlName = '}CubeAttributes';
      If( DimensionExists(sControlName) = 1 & CubeExists(sControlName) = 1);
        sSectionName = 'CubeAttributes';
        nPropCount = DIMSIZ( sControlName );
        p = 1;
        WHILE (p <= nPropCount);
            sProp = DIMNM( sControlName , p);
            If(DTYPE(sControlName, sProp) @= 'S');
              sValue = CellGetS(sControlName, sCubeName, sProp);
            Else;
              sValue = NumberToStringEx(CellGetN(sControlName, sCubeName, sProp), '0', '.', ',');
            EndIf;
            If( DimIx(sPropertyDim, sSectionName | '>>>' | sProp) = 0 );
              DimensionElementInsertDirect(sPropertyDim, '', sSectionName | '>>>' | sProp, 'S');
            EndIf;
            CellPutS(sValue, sMetadataCube, sCubeName, sSectionName | '>>>' | sProp, sMeasureElement);
            p = p + 1;
        END;
      EndIf;
    
      sControlName = '}CubeCaptions';
      If( DimensionExists(sControlName) = 1 & CubeExists(sControlName) = 1);
        sSectionName = 'CubeCaptions';
        nPropCount = DIMSIZ( sControlName );
        p = 1;
        WHILE (p <= nPropCount);
            sProp = DIMNM( sControlName , p);
            If(DTYPE(sControlName, sProp) @= 'S');
              sValue = CellGetS(sControlName, sCubeName, sProp);
            Else;
              sValue = NumberToStringEx(CellGetN(sControlName, sCubeName, sProp), '0', '.', ',');
            EndIf;
            If( DimIx(sPropertyDim, sSectionName | '>>>' | sProp) = 0 );
              DimensionElementInsertDirect(sPropertyDim, '', sSectionName | '>>>' | sProp, 'S');
            EndIf;
            CellPutS(sValue, sMetadataCube, sCubeName, sSectionName | '>>>' | sProp, sMeasureElement);
            p = p + 1;
        END;
      EndIf;

    EndIf;
  EndIf;
End;
576,
930,0
638,1
804,0
1217,0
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
