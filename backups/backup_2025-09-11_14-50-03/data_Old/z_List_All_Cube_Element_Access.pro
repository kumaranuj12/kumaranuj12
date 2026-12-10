601,100
602,"z_List_All_Cube_Element_Access"
562,"SUBSET"
586,"}Cubes"
585,"}Cubes"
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
589,
568,""""
570,
571,All
569,0
592,0
599,1000
560,4
param_destroy
param_createIfNotExist
pOutputPath
pFileName
561,4
1
1
2
2
590,4
param_destroy,0
param_createIfNotExist,1
pOutputPath,"..\DataSources\Exports"
pFileName,"ListByObject.csv"
637,4
param_destroy,"Destroy cube and dimensions"
param_createIfNotExist,"Create cube and dimensions if they do not exist"
pOutputPath,"Path for the output files"
pFileName,"Output file name"
577,1
vCube
578,1
2
579,1
1
580,1
0
581,1
0
582,2
_DimCaption=}Cubes_DimType=GENERICVarType=32ColType=825VarDimension=}CubesVarDimOrder=1VarDimAction=UpdateVarElemType=NumericVarDimElemSortType=ByInputVarDimElemSortSense=ASCENDING_LevelCaption=vCube_UserVisible=vCube_UILabel=vCube_DataType=STRING_SourceIndex=0
VarType=32ColType=858ConsolidationDim=}CubesConsolidationChildVar=vCubeConsolidationChildWeight=1.0ComponentSortType=ByInputComponentSortSense=ASCENDING_LevelCaption=Total_TotalMember=Total of }CubesVarName=Total_of__CubesVarFormula=Total_of__Cubes='Total of }Cubes';VarFormulaDestination=METADATA
603,0
572,19

#****Begin: Generated Statements***
#****End: Generated Statements****



####Chris Malone New Code 111617 for client informatoin
cServer = CELLGETS('Global Control', 'Client Server Name', 'String');
cClientName = CELLGETS('Global Control', 'Client Name', 'String');





# this process will list access for each Group for each Cube, its Dimensions & Elements 

vOutputFile  = pOutputPath | '\'  | pFileName;


573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,66

#****Begin: Generated Statements***
#****End: Generated Statements****

IF ( SUBST ( vCube , 1, 1 ) @<> '}'  );

sProcessNM = getProcessName();
ViewTransfer = 'VE-' | sProcessNM;
vGroupDim = '}Groups'  ;
vNumGroups = DIMSIZ ( vGroupDim ) ;

k = 1 ;

WHILE ( k <= vNumGroups ) ;
   vGroup = DIMNM ( vGroupDim, k )  ;
   vUserGroup = ATTRS ( vGroupDim, vGroup , '}TM1_DefaultDisplayValue' ) ;
   IF ( vUserGroup @='' ) ;
              vUserGroup = vGroup ;
   ENDIF;
vExit_now = 'F' ;
i = 1 ;
ASCIIOUTPUT( vOutputFile,   'OBJECT', 'CUBE', 'DIMENSION', ' ELEMENT', 'LEVEL', 'GROUP', 'ACCESS' ) ;
vAccess = CELLGETS ( '}CubeSecurity' , vCube, vUserGroup ) ;
ASCIIOUTPUT( vOutputFile, 'Cube' ,vCube,  'NA', 'NA', 'NA', vUserGroup, vAccess ) ;
WHILE ( vExit_now @= 'F' ) ;
      vDimName = TABDIM ( vCube, i ) ;
      IF ( vDimName @<> '' ) ;
           vAccess = CELLGETS ( '}DimensionSecurity' , vDimName, vUserGroup ) ;
          ASCIIOUTPUT( vOutputFile, 'Dimension',  vCube, vDimName, 'NA', 'NA', vUserGroup, vAccess ) ;          
          vCurCube = '}ElementSecurity_'  | vDimName ;
          sMDX = '{ TM1SUBSETALL( [' | vDimName | '] ) }';
          IF ( SUBSETEXISTS ( vDimName,  ViewTransfer ) = 1 ) ;
              SUBSETDESTROY ( vDimName,  ViewTransfer ) ;
          ENDIF ;
          SubsetCreatebyMDX( ViewTransfer, sMDX);
           vSubSize = SUBSETGETSIZE ( vDimName,  ViewTransfer ) ;
           j = 1 ;
           WHILE ( j <= vSubSize ) ;
                 vCurElem = DIMNM ( vDimName, j ) ;
                 IF ( DIMIX ( '}ElementAttributes_' | vDimName , 'CodeName' ) <> 0 ) ;
                            vAttrValue = ATTRS( vDimName, vCurElem , 'NameCode' ) ;               
                 ELSE ;
                            vAttrValue =  '' ;   
                 ENDIF;
                 IF ( vAttrValue @<>'' ) ;
                      vCurElem = vAttrValue ;
                 ENDIF;
                vAccess = CELLGETS ( vCurCube, vCurElem, vUserGroup ) ;
                 IF ( vAccess @= '' ) ;
                     vAccess = 'NONE' ;
                 ENDIF;
                 ASCIIOUTPUT ( vOutputFile , 'Element' , vCube, vDimName, vCurElem, NUMBERTOSTRING(ELLEV( vDimName, vCurElem ) ) , vUserGroup, vAccess ) ;
                 j = j + 1 ;
           END ;
          IF ( SUBSETEXISTS ( vDimName,  ViewTransfer ) = 1 ) ;
              SUBSETDESTROY ( vDimName,  ViewTransfer ) ;
          ENDIF ;
      ELSE ;
           vExit_now = 'T' ;
      ENDIF;
      i = i + 1 ;
END;
     k = k + 1 ;
END;

ENDIF;
575,3

#****Begin: Generated Statements***
#****End: Generated Statements****
576,DataAction=1504CubeAction=1500CubeName=AllZeroOut=0CubeLogChanges=0_storeZeros=0_MinVarsForMeasureDim=1MeasuresDim=}CubesMeasuresDimOrder=1MeasuresDimAction=UpdateMeasuresDimElemSortType=ByInputMeasuresDimElemSortSense=Ascending_MeasDimCaption=All Measures_CubeCaption=AllReplaceEmptyValues=1_ParseParams={&quotskipRows&quot:&quot0&quot&#044&quotlocale&quot:{&quotlanguange&quot:&quoten&quot&#044&quotvariant&quot:&quot&quot&#044&quotcountry&quot:&quotUS&quot}&#044&quotdimensions&quot:[{&quotcreateNamedLevels&quot:true&#044&quotcreateSimpleCaptions&quot:true&#044&quotinvariantName&quot:&quot}Cubes&quot&#044&quotdimensionType&quot:&quotGENERIC&quot&#044&quotparentChild&quot:false&#044&quotleafSortType&quot:&quotNONE&quot&#044&quotconsolidatedSortDirection&quot:&quotASCENDING&quot&#044&quotunbalancedSourceData&quot:false&#044&quotstrategy&quot:&quotMERGE&quot&#044&quotraggedKeepStructure&quot:true&#044&quotlabel&quot:&quot}Cubes&quot&#044&quotraggedSourceData&quot:false&#044&quottype&quot:&quotdimension&quot&#044&quotqualifyHierarchy&quot:true&#044&quotqualifySeparator&quot:&quot > &quot&#044&quotisMemberUpdateStrategyChanged&quot:false&#044&quotcreateTotalRoot&quot:true&#044&quotunbalancedToRagged&quot:false&#044&quotraggedSkipLevel&quot:&quotEMPTY&quot&#044&quotlevels&quot:[{&quotexpression&quot:null&#044&quotnumberOfLongItems&quot:0&#044&quotcolumnType&quot:&quotSTRING&quot&#044&quotlabel&quot:&quotvCube&quot&#044&quottype&quot:&quotlevel&quot&#044&quottotalValuesLength&quot:0&#044&quottotalItemsNum&quot:0&#044&quotcolumnKind&quot:&quotDimension&quot&#044&quotvarName&quot:&quotvCube&quot&#044&quotmaxLength&quot:0&#044&quotminLength&quot:10&#044&quotexists&quot:false&#044&quotisMeasure&quot:false&#044&quotcolumnName&quot:&quotvCube&quot&#044&quotnumberOfEmptyItems&quot:0&#044&quotsourceColumn&quot:0&#044&quotelementWeight&quot:&quot1&quot}]&#044&quotexists&quot:false&#044&quotisMeasureDimension&quot:false&#044&quotleafSortDirection&quot:&quotASCENDING&quot&#044&quotconsolidatedSortType&quot:&quotNONE&quot}]&#044&quotmeasures&quot:[]&#044&quotnumColumns&quot:&quot1&quot&#044&quothasHeader&quot:&quotfalse&quot}_DeployParams={&quotcubeConflictResolution&quot:{&quotstrategy&quot:&quotMERGE&quot&#044&quotclass&quot:&quotConflictResolution&quot&#044&quotconflict&quot:{&quotname&quot:&quotAll&quot&#044&quotclass&quot:&quotConflict&quot&#044&quottype&quot:&quotCUBE&quot}}&#044&quotdimensionConflictResolutions&quot:{&quot}Cubes&quot:{&quotstrategy&quot:&quotMERGE&quot&#044&quotclass&quot:&quotConflictResolution&quot&#044&quotconflict&quot:{&quotname&quot:&quot}Cubes&quot&#044&quotclass&quot:&quotConflict&quot&#044&quottype&quot:&quotDIMENSION&quot}}}&#044&quotclass&quot:&quotDeployParams&quot&#044&quotdataAction&quot:&quotACCUMULATE&quot}_importSourceDefinition={"sourceType":"TM1DIMENSIONSUBSET","originalColumns":null,"tm1DimensionSubsetSource":{"dimensionCaption":"}Cubes","originalColumns":[],"dimensionSubsetName":"All","excludedColumns":[],"columns":[{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vCube","maxLength":0,"minLength":10,"columnName":"vCube","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":0}],"dimensionName":"}Cubes"},"locale":{"localeIsDefault":false,"localeCurrencySymbol":"$","languageCode":"en","languageDisplay":"English","thousandsSeparator":",","localeCode":"en_US","localeCurrencyCode":"$","localeDisplay":"English (United States)","countryDisplay":"United States","countryCode":"US","decimalSeparator":"."},"excludedColumns":[],"processName":"z_List_All_Cube_Element_Access","columns":[{"expression":null,"numberOfLongItems":0,"columnType":"STRING","columnKind":"Dimension","totalItemsNum":0,"totalValuesLength":0,"varName":"vCube","maxLength":0,"minLength":10,"columnName":"vCube","isMeasure":false,"numberOfEmptyItems":0,"sourceColumn":0}],"sourceTypeHasBeenChanged":false}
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
