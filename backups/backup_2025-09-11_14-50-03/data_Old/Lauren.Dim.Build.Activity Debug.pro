601,100
602,"Lauren.Dim.Build.Activity Debug"
562,"ODBC"
586,"PROD"
585,"PROD"
564,"xxag_bdg"
565,"ki?i8ZW3Vc3iYW][Y7U7vhL0a`tFj_5P_35t;absMdoVxq8twfD<@0u6Ak8=1JbtP=edAcDC3lW[8i1sLF18`ZvJvX`w;uSXRLQfqthYRYv;gWdgl]@3Uzt\W_25j?y\m2h95jKUfYTTKI[_j395o]f:;nKwrkxlRUf[rKOTJ_HLhRn>b^FhwDMq6lMXKYoz8eT`wXlc"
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
566,13
SELECT DISTINCT
L1_Value    AS vL1_Value ,
L1_Desc     AS vL1_Desc ,
L2_Value    AS vL2_Value ,
L2_Desc     AS vL2_Desc ,
L3_VALUE    As vL3_Value,
l3_desc     As vL3_Desc,
L4_VALUE    As vL4_VALUE,
L4_DESC	    As vL4_DESC,
activity_name            As     vActivity_name,
activity_description    As     vActivity_description
FROM XXAG_BUD_INTG_ACCT_ACT_HIER_V
WHERE ACCOUNT_TYPE IS NULL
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
DimName,""
637,1
DimName,""
577,10
VL1_VALUE
VL1_DESC
VL2_VALUE
VL2_DESC
VL3_VALUE
VL3_DESC
VL4_VALUE
VL4_DESC
VACTIVITY_NAME
VACTIVITY_DESCRIPTION
578,10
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
579,10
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
580,10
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
581,10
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
582,10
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
572,60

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

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Hierarchy.Unwind.All', 
#                                                           'pDimension', dimRef,
#                                                          'pDebug' , 0);

# Adding 'Name' attribute as Alias that hold Unique Name that concate name to code


#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
#                                                           'pDimension', dimRef,
#                                                           'pPrevAttr', '',
#                                                           'pAttribute', 'Name',
#                                                           'pAttributeType', 'A',
#                                                           'pDebug', 1);
#



573,69

#****Begin: Generated Statements***
#****End: Generated Statements****

##### Adding Activity level1

sChild = TRIM( VL1_VALUE );

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'C' );
EndIf;

##### Adding Activity level2

sParent = TRIM ( VL1_VALUE );
sChild = TRIM( VL2_VALUE );

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'C' );
EndIf;


If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;


# Adding activity level3

sParent = TRIM(VL2_VALUE);
sChild = TRIM(VL3_VALUE);

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'C' );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;

# Adding activity level4

sParent = TRIM( VL3_VALUE );
sChild = TRIM( VL4_VALUE );

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'C' );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;

#================
# Adding activity name

sParent = TRIM( VL4_VALUE );
sChild = TRIM( VACTIVITY_NAME );

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );
ElseIf ( DIMIX ( dimRef , sChild ) <> 0 & sChild @<> '' );
   DimensionElementComponentDelete ( dimRef , ELPAR ( dimRef , sChild , 1 ) , sChild );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;

574,45

#****Begin: Generated Statements***
#****End: Generated Statements****

# Adding Alias attribute with arabic names

sElem =  TRIM( VL1_VALUE );
sName =  'إجمالى الإيرادات';

IF (sElem @<> '');
     ATTRPUTS (sName, dimRef, sElem, 'Name');
ENDIF;

sElem =  TRIM( VL2_VALUE );
sName =  TRIM( VL2_DESC );
IF (sElem @<> '');
     ATTRPUTS (sName, dimRef, sElem, 'Name');
ENDIF;

sElem =  TRIM( VL3_VALUE );
sName =  TRIM( VL3_DESC );
IF (sElem @<> '');
     ATTRPUTS (sName, dimRef, sElem, 'Name');
ENDIF;

sElem =  TRIM( VL4_VALUE );
sName =  TRIM( VL4_VALUE ) | ' - ' | TRIM( VL4_DESC );
IF (sElem @<> '');
     ATTRPUTS (sName, dimRef, sElem, 'Name');
ENDIF;

sElem =  TRIM(vActivity_name);
sName = TRIM(vActivity_description);
IF (sElem @<> '');
#   If ( DIMIX ( dimRef , sName )  = 0 );  
       ATTRPUTS ( sName , dimRef, sElem , 'Name');
#   ElseIf ( sElem @<> sName );
#       OriginalElement = DIMNM ( dimRef , DIMIX ( dimRef , sName ) );
#      ASCIIOUTPUT ( 'E:\TM1 servers\AJDOF_Budget\Outputfiles\ActivityDimAlias.txt' , 'Activity Desciption' , sName , 'Description repeated for element' , OriginalElement  );
#   EndIf;
ENDIF;




575,10

#****Begin: Generated Statements***
#****End: Generated Statements****


#EXECUTEPROCESS ( 'IFS.Cube.Sparsity.Load. Income Program Activity' );

#EXECUTEPROCESS ( 'IFS.Security.Elements.Activity' );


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
