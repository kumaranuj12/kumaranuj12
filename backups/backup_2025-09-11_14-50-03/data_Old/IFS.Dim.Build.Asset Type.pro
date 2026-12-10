601,100
602,"IFS.Dim.Build.Asset Type"
562,"ODBC"
586,"BDG_101"
585,"BDG_101"
564,"bdg_101"
565,"u;bp2V3d3DZ:u950Sv`pHhRvI0>5y9LqI`3`gB3:Dc97Latu<JCc_M``lwQmKa?Qf2SgGtmtPYVapj=nThLmsDccKjYW0P9EY4C7FVfgO<mHoj]O]ManjQCn0XAZCas=CI2kNN@<YATM??y]xrzmTPnOLquch;jmc3zC:Hojc\YX=PiW;s[x`vf>20zSf21mbtXi8Cyi"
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
566,3
SELECT DISTINCT main_category_code as vmain_category_code, main_category as vmain_category,
sub_category_code as vsub_category_code, sub_category as vsub_category
 FROM XXAG_BUD_INTG_ASSETS_BOOKS_V;
567,","
588,"."
589,","
568,""""
570,
571,
569,0
592,0
599,1000
560,1
DimName
561,1
2
590,1
DimName,"Asset Type"
637,1
DimName,""
577,4
VMAIN_CATEGORY_CODE
VMAIN_CATEGORY
VSUB_CATEGORY_CODE
VSUB_CATEGORY
578,4
2
2
2
2
579,4
1
2
3
4
580,4
0
0
0
0
581,4
0
0
0
0
582,4
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,62

#****Begin: Generated Statements***
#****End: Generated Statements****


#================================ Open ODBC Connection =========================#

# Get server type configuration

  sServerType =    CellGetS( 'cGeneral Settings', 'Server type', 'Value' );

# Check RunMode if Development 1 or Production 2 to retrive server name
   
   If ( sServerType @= 'Dev' );
       sODBCname = CellGetS( 'cDB Configuration', 'Development', 'Import', 'ODBC Name' );
       sUser = CellGetS( 'cDB Configuration', 'Development', 'Import', 'User' );
       sPassword = CellGetS( 'cDB Configuration', 'Development', 'Import', 'Password' );

   ElseIf ( sServerType @= 'Prod' );
       sODBCname = CellGetS( 'cDB Configuration', 'Production', 'Import', 'ODBC Name' );
       sUser = CellGetS( 'cDB Configuration', 'Production', 'Import', 'User' );
       sPassword = CellGetS( 'cDB Configuration', 'Production', 'Import', 'Password' );
   Else;
       ProcessQuit;
   EndIf;

DataSourceType= 'ODBC' ; 
DataSourceNameForServer = sODBCname ;
DatasourceUserName = sUser  ; 
DatasourcePassword = sPassword ;

#========================================================================================#


# This Process will build the Asset Type dimension hierarchies

dimRef = DimName;

#DIMENSIONSORTORDER(dimRef  ,'BYINPUT','ASCENDING','BYHIERARCHY','ASCENDING');

# Remove Parent child relation between existing elements
#======================================================

returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Hierarchy.Unwind.Consolidation', 
                                                            'pDimension', dimRef, 
                                                            'pConsol' , 'All Asset Types',
                                                            'pRecursive' , 1 ,
                                                            'pDebug' , 0);

# Adding 'Name' attribute as Alias that hold Unique Name that concate name to code


#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
#                                                           'pDimension', dimRef,
#                                                           'pPrevAttr', '',
#                                                           'pAttribute', 'Name',
#                                                           'pAttributeType', 'A',
#                                                           'pDebug', 1);




573,38

#****Begin: Generated Statements***
#****End: Generated Statements****

# Adding  All Asset Types consolidation element if not exist

sElement = 'All Asset Types';

If ( DIMIX ( dimRef , sElement ) = 0 );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sElement , 'N' );
EndIf;


##### Adding Assets level elements

sParent = 'All Asset Types';
sChild =  'Asset Cat - ' | TRIM(VMAIN_CATEGORY_CODE);

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;

# Adding Sub Cat level
sParent = 'Asset Cat - ' | TRIM(VMAIN_CATEGORY_CODE);
sChild = 'Asset Sub Cat - ' | TRIM(VSUB_CATEGORY_CODE);

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;

574,26

#****Begin: Generated Statements***
#****End: Generated Statements****

# Adding Alias attribute with arabic names

sElem = 'All Asset Types';
sName = 'الأصول';
If (sElem @<> '');
     ATTRPUTS (sName, dimRef, sElem, 'Name');
     ATTRPUTS (sName, dimRef, sElem, 'Caption');
EndIf;

sElem =  'Asset Cat - ' | TRIM(VMAIN_CATEGORY_CODE);
sName = TRIM(VMAIN_CATEGORY_CODE)|' - ' |TRIM(VMAIN_CATEGORY);
IF (sElem @<> '');
     ATTRPUTS (sName, dimRef, sElem, 'Name');
     ATTRPUTS (sName, dimRef, sElem, 'Caption');
ENDIF;

sElem = 'Asset Sub Cat - ' | TRIM(VSUB_CATEGORY_CODE);
sName =  TRIM(VSUB_CATEGORY_CODE)|' - '|TRIM(VSUB_CATEGORY) ;
IF (sElem @<>'');
     ATTRPUTS (sName, dimRef, sElem, 'Name');
     ATTRPUTS (sName, dimRef, sElem, 'Caption');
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
