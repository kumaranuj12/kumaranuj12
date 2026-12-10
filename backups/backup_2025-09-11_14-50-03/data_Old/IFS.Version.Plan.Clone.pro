601,100
602,"IFS.Version.Plan.Clone"
562,"NULL"
586,
585,
564,
565,"v<1NB0oQo_?ei>Dbnd:T<5aY:6M[z@kF\y`wer_8qV@a^h^XNjMKv8;_Wxk1[LmrJIgz1md;;IRZS_G2P27nm76e=6ua0X5eG`McGnS9C83P@:RGluH[]?:TZFrnRxIXK:P6RE>PVSmpi27N<=7eIW:2iK:DwWeceST4_8N9>8QoTa^ITpRBTgP9j1YVtzhQ0mO`4?7y"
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
pSourcePlan
pSuffix
561,2
2
2
590,2
pSourcePlan,"Plan 2022"
pSuffix,"نسخة من خطة 2022 – 2024 بتاريخ 07-09-2021"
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
572,175

#****Begin: Generated Statements***
#****End: Generated Statements****


#================================================================
#  Process Description:
#                    Create element in plan dimention like 'SourceElement -  pSuffix'
#                    Alias attributes ( Caption, Ar ) will have value 'Oldalias - pSuffix'
#                    Copy all other attributes from the source element to the new element
#                    Copy data from old element to the new element in all cubes where
#                    this dimension exists                                      
#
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
  AsciiOutput( sDebugFile, '           pSuffix   : ' | pSuffix );

#===================
#  Variables and validations

sDimName = 'Plan' ;

sSourcePlan = DimensionElementPrincipalName( sDimName , pSourcePlan );
sElementname = sSourcePlan | ' - ' | pSuffix ;


If ( DIMIX ( sDimName,  sSourcePlan ) = 0 % sSourcePlan @= '' );
   sMessage = 'Invalid source Plan element: ' | pSourcePlan ;
   AsciiOutput( sDebugFile, sMessage );
   ProcessQuit;
ElseIf ( pSuffix @= '' % DIMIX ( sDimName, sElementname ) <> 0 );
   sMessage = 'Invalid suffix, Plan element already exist with same suffix: ' | pSuffix ;
   AsciiOutput( sDebugFile, sMessage );
   ProcessQuit;
EndIf;


#===================
# Adding the new element 

      DimensionElementInsertDirect ( sDimName, sSourcePlan , sElementname , 'N' );

#===================
# Add new element aliases


     sAr =  ATTRS( sDimName , sSourcePlan , 'Ar' );
     sCaption = ATTRS( sDimName , sSourcePlan , 'Caption' );

     sNewAr = sAr | ' - ' | pSuffix ;
     sNewCaption = sCaption | ' - ' | pSuffix ;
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
           If ( sAttribute @= 'Year' % sAttribute @= 'Year+1' % sAttribute @= 'Year+2' );
               AttrValue = CellGets (  sAttrCube , sSourcePlan , sAttribute );
               NewAttrValue = AttrValue;
               CellPuts ( NewAttrValue , sAttrCube , sElementname , sAttribute );
               sMessage = 'Attribute ' | sAttribute | ' value ' |  AttrValue | ' copied successfully' ;
               AsciiOutput( sDebugFile, sMessage );
           ElseIf ( sAttribute @<> 'Ar' & sAttribute @<> 'Caption' );
               AttrValue = CellGets (  sAttrCube , sSourcePlan , sAttribute );
               CellPuts ( AttrValue , sAttrCube , sElementname , sAttribute );
               sMessage = 'Attribute ' | sAttribute | ' value ' |  AttrValue | ' copied successfully' ;
               AsciiOutput( sDebugFile, sMessage );
           EndIf;
           nAttrIndex = nAttrIndex +1 ;
      End;


#====================
# Copy data

#----------------------------------------
# Muhammad Eissa 2018 10 22, 01 20 PM
# Copy sparsity cubes first
# Coping 'Initiative Department Security' first to fix issue in ticket number '0000051'
                 ExecuteProcess ( 'Bedrock.Cube.Data.Copy' ,
                                                      'pCube' , 'Initiative Department Security' ,
                                                      'pViewSource' , 'tSourceView' ,
                                                      'pViewTarget' , 'tTargetView' ,
                                                      'pDimension' , sDimName ,
                                                      'pSourceElement' , sSourcePlan ,
                                                      'pTargetElement' , sElementname ,
                                                      'pSkipRules' , 1 ,
                                                      'pZeroTarget' , 0 ,
                                                      'pZeroSource' , 0 ,
                                                      'pDestroyTempObj' , 1 ,
                                                      'pDebug' , 1 );
               sMessage = 'Cube ' | 'Initiative Department Security' | ' values copied successfully' ;
               AsciiOutput( sDebugFile, sMessage );
# End of sparsity copy
#-----------------------------------------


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
                                                      'pViewSource' , 'tSourceView' ,
                                                      'pViewTarget' , 'tTargetView' ,
                                                      'pDimension' , sDimName ,
                                                      'pSourceElement' , sSourcePlan ,
                                                      'pTargetElement' , sElementname ,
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
