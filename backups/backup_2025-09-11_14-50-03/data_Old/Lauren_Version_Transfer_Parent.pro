601,100
602,"Lauren_Version_Transfer_Parent"
562,"VIEW"
586,"Cube And Dimension Map"
585,"Cube And Dimension Map"
564,
565,"eDEfGa41ymR`dJfV9tLpvjx:url\XMI8S;[bwWDcT6yKZYd<?Wx01=[>3IP>iX_Vc?G[4>aAW2>Ny?SiSXHJWPfE`Klbt6lrkHSHFUBZvU<ejiI>WZc2^t0QAVILT3H4SWid\sA9EspranRD@<NiqN0nptEFPFChTSV1H>10INn>cxw?2SC4_`jRuOjmMxOPCGMj2_06"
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
570,Cube And Dimension Map
571,
569,0
592,0
599,1000
560,4
pSrcVersion
pTrgVersion
pSrcYear
pTrgYear
561,4
2
2
2
2
590,4
pSrcVersion,""
pTrgVersion,""
pSrcYear,""
pTrgYear,""
637,4
pSrcVersion,""
pTrgVersion,""
pSrcYear,""
pTrgYear,""
577,6
V1
V2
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
572,98

#****Begin: Generated Statements***
#****End: Generated Statements****

vCubeName='Cube And Dimension Map';


cProcess = GetProcessName();
cTimeStamp = TimSt( Now, '\Y\m\d\h\i\s' );
sRandomInt = NumberToString( INT( RAND( ) * 1000 ));
cDebugFile = GetProcessErrorFileDirectory | cProcess | '.' | cTimeStamp | '.' | sRandomInt ;

#===================
#  Initialise Debug

  # Set debug file name
  sDebugFile = cDebugFile | 'Prolog.debug';

  # Log start time
  AsciiOutput( sDebugFile, 'Process Started: ' | TimSt( Now, '\d-\m-\Y \h:\i:\s' ) );

  # Log parameters
  AsciiOutput( sDebugFile, 'Parameters: pSrcVersion   : ' | pSrcVersion );
  AsciiOutput( sDebugFile, '           pTrgVersion   : ' | pTrgVersion );

#===================
#  Variables and validations

sDimName = 'Version' ;

sSourceVersion = DimensionElementPrincipalName( sDimName , pSrcVersion );
sElementname = sSourceVersion | ' - ' | pTrgVersion ;
sElementType = ATTRS ( sDimName , sSourceVersion , 'Type' );

If ( DIMIX ( sDimName,  sSourceVersion ) = 0 % pSrcVersion @= '' );
   sMessage = 'Invalid source version element: ' | pSrcVersion ;
   AsciiOutput( sDebugFile, sMessage );
   ProcessQuit;
ElseIf ( pTrgVersion @= '' % DIMIX ( sDimName, sElementname ) <> 0 );
   sMessage = 'Invalid suffix, Version element already exist with same suffix: ' | pTrgVersion ;
   AsciiOutput( sDebugFile, sMessage );
   ProcessQuit;
ElseIf ( sElementType @<>'Budget' );
   sMessage = 'Selected element is not a budget version element,' ;
   AsciiOutput( sDebugFile, sMessage );
   ProcessQuit;
EndIf;


#===================
# Adding the new element 

      DimensionElementInsertDirect ( sDimName, sSourceVersion , sElementname , 'N' );

#===================
# Add new element aliases


     sAr =  ATTRS( sDimName , sSourceVersion , 'Ar' );
     sCaption = ATTRS( sDimName , sSourceVersion , 'Caption' );

     sNewAr = sAr | ' - ' | pTrgVersion ;
     sNewCaption = sCaption | ' - ' | pTrgVersion ;
     If ( sAr @<> '' );
          AttrPutS( sNewAr , sDimName , sElementname , 'Ar' );
      EndIf;
      If ( sCaption @<> '' );
          AttrPutS( sNewCaption , sDimName , sElementname , 'Caption' ); 
       EndIf;

   sMessage = 'Alias attributes copied successfully' ;
   AsciiOutput( sDebugFile, sMessage );

#====================
# Copy attributes

     sAttrCube = '}ElementAttributes_' | sDimName ;
     sAttrDim = '}ElementAttributes_' | sDimName;

     nSize = DIMSIZ ( sAttrDim );
     nAttrIndex = 1;

     While ( nAttrIndex <= nSize );
           sAttribute = DIMNM ( sAttrDim , nAttrIndex );
           If ( sAttribute @<> 'Ar' & sAttribute @<> 'Caption' );
               AttrValue = CellGets (  sAttrCube , sSourceVersion , sAttribute );
               CellPuts ( AttrValue , sAttrCube , sElementname , sAttribute );
               sMessage = 'Attribute ' | sAttribute | ' value ' |  AttrValue | ' copied successfully' ;
               AsciiOutput( sDebugFile, sMessage );
           EndIf;
           nAttrIndex = nAttrIndex +1 ;
      End;






573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,9

#****Begin: Generated Statements***
#****End: Generated Statements****

vFlag=CellGetS(vCubeName,V1,'Flag');

IF(vFlag @= 'Y');
 ExecuteProcess('Lauren_Version_Transfer_Child','pCubeName',v1,'pSrcVersion',pSrcVersion,'pTrgVersion',pTrgVersion, 'pSrcYear', pSrcYear, 'pTrgYear', pTrgYear);
EndIf;
575,3

#****Begin: Generated Statements***
#****End: Generated Statements****
576,CubeAction=1511DataAction=1503CubeLogChanges=0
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
