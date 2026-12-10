601,100
602,"IFS.Version.PlanYear.Clone"
562,"NULL"
586,
585,
564,
565,"kTv`MqGzkxWaHodwoznJ1aMVKT<ZWWlyopJM7oZMLDN0FqFR2PRmZ<XEuvj=DLz9:8p3ez9m7KumwnFS:;Qv=fDSjNOdELY1a517^?]0RqT0]Se^qL4mWE9ZBc_GCdViRSD71ChLgwpX74Jhl;t8x797MIh4IZzybfA]pvPJd=:I=MlmIoua4^7ZVeGTZJOGOP5ofGPA"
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
560,2
pSourcePlan
pSuffix
561,2
2
2
590,2
pSourcePlan,""
pSuffix,""
637,2
pSourcePlan,"Which Plan element to copy from"
pSuffix,"What text to add to element"
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,246

#****Begin: Generated Statements***
#****End: Generated Statements****



#================================================================
#  Process Description:
#                    Create elements in plan year dimention like 'SourceElement -  pSuffix'
#                    Alias attributes ( Caption, Ar ) will have value 'Oldalias - pSuffix'
#                    Copy all other attributes from the source element to the new element
#                    Copy data from old element to the new element in all cubes where
#                    this dimension exists                                      
#
#                    Process will create 4 elements represent full Plan year hierarchy 
#                    Example:
#                   (Plan 2019, 2019, 2020, 2021) -> (Plan 2019 - pSuffix, 2019  - pSuffix, 2020 - pSuffix, 2021 - pSuffix)
#------------------------------------------------------------------
#
# Auther: Muhammad Eissa
#
# Date: 04 August 2018
#
#================================================================

#===================
# Constants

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
  AsciiOutput( sDebugFile, 'Parameters: pSourcePlan   : ' | pSourcePlan );
  AsciiOutput( sDebugFile, '                              pSuffix   : ' | pSuffix );

#===================
#  Variables and validations

sDimName = 'Plan Year' ;
sSourceElement = DimensionElementPrincipalName( sDimName , pSourcePlan );


If ( DIMIX ( sDimName,  sSourceElement ) = 0 % sSourceElement @= '' );
   sMessage = 'Invalid source Plan element: ' | pSourcePlan ;
   AsciiOutput( sDebugFile, sMessage );
   ProcessQuit;
ElseIf ( pSuffix @= '' );
   sMessage = 'Invalid suffix: ' | pSuffix ;
   AsciiOutput( sDebugFile, sMessage );
   ProcessQuit;
EndIf;

# Find all elements related to given element
If ( ELLEV ( sDimName , sSourceElement ) = 1 );
   sParentElement = sSourceElement ;
ElseIf ( ELLEV ( sDimName , sSourceElement ) = 0);
   sParentElement = ELPAR( sDimName , sSourceElement , 1);
Else;
   sMessage = 'Invalid plan element ' ;
   AsciiOutput( sDebugFile, sMessage );
   ProcessQuit;
EndIf;

sPlanYear1 = ELCOMP( sDimName , sParentElement , 1);
sPlanYear2 = ELCOMP( sDimName , sParentElement , 2); 
sPlanYear3 = ELCOMP( sDimName , sParentElement , 3);

sNewParentElement = sParentElement | ' - ' | pSuffix ;
sNewPlanYear1 = sPlanYear1 | ' - ' | pSuffix ;
sNewPlanYear2 = sPlanYear2 | ' - ' | pSuffix ;
sNewPlanYear3 = sPlanYear3 | ' - ' | pSuffix ;

   AsciiOutput( sDebugFile, 'sPlanYear1: ' | sPlanYear1 |  ' sNewPlanYear1 : ' |  sNewPlanYear1 );
   AsciiOutput( sDebugFile, 'sPlanYear2: ' | sPlanYear2 |  ' sNewPlanYear2 : ' |  sNewPlanYear2 );
   AsciiOutput( sDebugFile, 'sPlanYear3: ' | sPlanYear3 |  ' sNewPlanYear3 : ' |  sNewPlanYear3 );
   AsciiOutput( sDebugFile, '--------------------------------------------------------------------------------------------------------' );


#===================
# Adding the new element 

      DimensionElementInsertDirect ( sDimName, '' , sNewParentElement , 'N' );
      DimensionElementInsertDirect ( sDimName, '' , sNewPlanYear1 , 'N' );
      DimensionElementInsertDirect ( sDimName, '', sNewPlanYear2 , 'N' );
      DimensionElementInsertDirect ( sDimName, '', sNewPlanYear3 , 'N' );

      DimensionElementComponentAddDirect( sDimName, sNewParentElement , sNewPlanYear1 , 1);
      DimensionElementComponentAddDirect( sDimName, sNewParentElement , sNewPlanYear2 , 1);
      DimensionElementComponentAddDirect( sDimName, sNewParentElement , sNewPlanYear3 , 1);

#===================
# Add new element aliases

     sArParent =  ATTRS( sDimName , sParentElement , 'Ar' );
     sCaptionParent = ATTRS( sDimName , sParentElement , 'Caption' );
     sArYear1 =  ATTRS( sDimName , sPlanYear1 , 'Ar' );
     sCaptionYear1 = ATTRS( sDimName , sPlanYear1 , 'Caption' );
     sArYear2=  ATTRS( sDimName , sPlanYear2 , 'Ar' );
     sCaptionYear2 = ATTRS( sDimName , sPlanYear2 , 'Caption' );
     sArYear3 =  ATTRS( sDimName , sPlanYear3 , 'Ar' );
     sCaptionYear3 = ATTRS( sDimName , sPlanYear3 , 'Caption' );
     
     sNewArParent = sArParent | ' - ' | pSuffix ;
     sNewCaptionParent = sCaptionParent | ' - ' | pSuffix ;
     sNewArYear1 = sArYear1 | ' - ' | pSuffix ;
     sNewCaptionYear1 = sCaptionYear1 | ' - ' | pSuffix ;
     sNewArYear2 = sArYear2 | ' - ' | pSuffix ;
     sNewCaptionYear2 = sCaptionYear2 | ' - ' | pSuffix ;
     sNewArYear3 = sArYear3 | ' - ' | pSuffix ;
     sNewCaptionYear3 = sCaptionYear3 | ' - ' | pSuffix ;

     If (sArParent @<> '' );
             AttrPutS( sNewArParent , sDimName , sNewParentElement , 'Ar' );
     EndIf;
     If ( sCaptionParent @<> '' );
            AttrPutS( sNewCaptionParent , sDimName , sNewParentElement , 'Caption' ); 
     EndIf;
     If ( sArYear1 @<> '' );
            AttrPutS( sNewArYear1 , sDimName , sNewPlanYear1 , 'Ar' );
     EndIf;
     If ( sCaptionYear1 @<> '' );
           AttrPutS( sNewCaptionYear1 , sDimName , sNewPlanYear1 , 'Caption' );
     EndIf;
     If ( sArYear2 @<> '' ) ; 
           AttrPutS( sNewArYear2 , sDimName , sNewPlanYear2 , 'Ar' );
     EndIf;
     If ( sCaptionYear2 @<> '' );
           AttrPutS( sNewCaptionYear2 , sDimName , sNewPlanYear2 , 'Caption' ); 
     EndIf;
     If ( sArYear3 @<> '' );
           AttrPutS( sNewArYear3 , sDimName , sNewPlanYear3 , 'Ar' );
     EndIf;
     If ( sCaptionYear3 @<> '' );
          AttrPutS( sNewCaptionYear3 , sDimName , sNewPlanYear3 , 'Caption' ); 
     EndIf;

#====================
# Copy attributes

     sAttrCube = '}ElementAttributes_' | sDimName ;
     sAttrDim = '}ElementAttributes_' | sDimName;

     nSize = DIMSIZ ( sAttrDim );
     nAttrIndex = 1;

     While ( nAttrIndex <= nSize );
           sAttribute = DIMNM ( sAttrDim , nAttrIndex );
           If ( sAttribute @<> 'Ar' & sAttribute @<> 'Caption' );
               AttrValueP = CellGets (  sAttrCube , sParentElement , sAttribute );
               CellPuts ( AttrValueP , sAttrCube , sNewParentElement , sAttribute );

               AttrValueP = CellGets (  sAttrCube , sPlanYear1 , sAttribute );
               CellPuts ( AttrValueP , sAttrCube , sNewPlanYear1 , sAttribute );

               AttrValueP = CellGets (  sAttrCube , sPlanYear2 , sAttribute );
               CellPuts ( AttrValueP , sAttrCube , sNewPlanYear2 , sAttribute );

               AttrValueP = CellGets (  sAttrCube , sPlanYear3 , sAttribute );
               CellPuts ( AttrValueP , sAttrCube , sNewPlanYear3 , sAttribute );

               sMessage = 'Attribute ' | sAttribute | ' copied successfully' ;
               AsciiOutput( sDebugFile, sMessage );
           EndIf;
           nAttrIndex = nAttrIndex +1 ;
      End;


#====================
# Copy data

     sCubeDim = '}Cubes' ;
 
     nSize = DIMSIZ ( sCubeDim );
     nIndex = nSize;

     While ( nIndex >= 1 );

          sCurrentCube = DIMNM ( sCubeDim , nIndex );
          nCubeDimCount = CubeDimensionCountGet( sCurrentCube );
          nDimIndex = 1;

          While ( nDimIndex <= nCubeDimCount );

                sCurrentDim = TABDIM ( sCurrentCube , nDimIndex );

                If ( sCurrentDim @= sDimName & SUBST( sCurrentCube , 1 , 1 ) @<> '}' );
                         ExecuteProcess ( 'Bedrock.Cube.Data.Copy' ,
                                                      'pCube' , sCurrentCube ,
                                                      'pViewSource' , 'tempSourceView' ,
                                                      'pViewTarget' , 'tempTargetView' ,
                                                      'pDimension' , sDimName ,
                                                      'pSourceElement' , sPlanYear1 ,
                                                      'pTargetElement' , sNewPlanYear1 ,
                                                      'pSkipRules' , 1 ,
                                                      'pZeroTarget' , 0 ,
                                                      'pZeroSource' , 0 ,
                                                      'pDestroyTempObj' , 1 ,
                                                      'pDebug' , 1 );

                         ExecuteProcess ( 'Bedrock.Cube.Data.Copy' ,
                                                      'pCube' , sCurrentCube  ,
                                                      'pViewSource' , 'tempSourceView' ,
                                                      'pViewTarget' , 'tempTargetView' ,
                                                      'pDimension' , sDimName  ,
                                                      'pSourceElement' , sPlanYear2 ,
                                                      'pTargetElement' , sNewPlanYear2 ,
                                                      'pSkipRules' , 1 ,
                                                      'pZeroTarget' , 0 ,
                                                      'pZeroSource' , 0 ,
                                                      'pDestroyTempObj' , 1 ,
                                                      'pDebug' , 1 );

                         ExecuteProcess ( 'Bedrock.Cube.Data.Copy' ,
                                                      'pCube' , sCurrentCube ,
                                                      'pViewSource' , 'tempSourceView' ,
                                                      'pViewTarget' , 'tempTargetView' ,
                                                      'pDimension' , sDimName ,
                                                      'pSourceElement' , sPlanYear3 ,
                                                      'pTargetElement' , sNewPlanYear3 ,
                                                      'pSkipRules' , 1 ,
                                                      'pZeroTarget' , 0 ,
                                                      'pZeroSource' , 0 ,
                                                      'pDestroyTempObj' , 1 ,
                                                      'pDebug' , 1 );

               sMessage = 'Cube ' | sCurrentCube | ' values copied successfully' ;
               AsciiOutput( sDebugFile, sMessage );
                EndIf;
                
                nDimIndex = nDimIndex + 1;
           End;

           nIndex = nIndex - 1;
      End;

573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,3

#****Begin: Generated Statements***
#****End: Generated Statements****
576,CubeAction=1511DataAction=1503CubeLogChanges=0_DeployParams={&quotdimensionConflictResolutions&quot:{}&#044&quotclass&quot:&quotDeployParams&quot&#044&quotdataAction&quot:&quotACCUMULATE&quot}_ParseParams={&quotskipRows&quot:&quot0&quot&#044&quotlocale&quot:{&quotlanguange&quot:&quoten&quot&#044&quotvariant&quot:&quot&quot&#044&quotcountry&quot:&quotUS&quot}&#044&quotdimensions&quot:[]&#044&quotmeasures&quot:[]&#044&quotnumColumns&quot:&quot0&quot&#044&quothasHeader&quot:&quotfalse&quot}_importSourceDefinition={"scriptOnlySource":{},"sourceType":"NONE","originalColumns":null,"locale":{"localeIsDefault":false,"localeCurrencySymbol":"$","languageCode":"en","languageDisplay":"English","thousandsSeparator":",","localeCode":"en_US","localeCurrencyCode":"$","localeDisplay":"English (United States)","countryDisplay":"United States","countryCode":"US","decimalSeparator":"."},"excludedColumns":[],"columns":[],"sourceTypeHasBeenChanged":false}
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
