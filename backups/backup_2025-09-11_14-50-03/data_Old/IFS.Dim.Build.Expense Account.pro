601,100
602,"IFS.Dim.Build.Expense Account"
562,"ODBC"
586,"DOF"
585,"DOF"
564,"xxag_bdg"
565,"v6d_nzBEGihfH\pSvLFHt@iqSKay<nC=F>oQ>DmcIS;w8qxFSRm?fRObJIdlKUadgNBjAl?4yeoSL7xk92Hhmn1IkGjgx^tvz;vrhGI2UWo0AdgWnhiJzGXBJvmcL@2Y;3j?k>`_VphIefj?3UM1r:BNUxms<7=7PU`?W:o4Ia<Vm2\fmWlIl[LSB:FWOS_tX@W;121P"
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
566,16
SELECT 		
L1_VALUE	As	vL1_VALUE,
L1_DESC	As	vL1_DESC,
L2_PARENT	As	vL2_PARENT,
L2_VALUE	As	vL2_VALUE,
L2_DESC	As	vL2_DESC,
L3_PARENT	As	vL3_PARENT,
L3_VALUE	As	vL3_VALUE,
L3_DESC	As	vL3_DESC,
L4_PARENT	As	vL4_PARENT,
L4_VALUE	As	vL4_VALUE,
L4_DESC	As	vL4_DESC
FROM XXAG_BUD_ALL_LVL_ACCT_HIER_V
WHERE ACCOUNT_TYPE IS NULL AND 
L4_VALUE IN (SELECT L4_VALUE FROM XXAG_BUD_ALL_LVL_ACCT_HIER_V WHERE account_type = 'Expenses Summary')
AND L4_VALUE NOT IN (051130,051135,512220,051140,512540,512560,512930,512935,051313,051314,051320,517620,051415)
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
DimName,"Expense Account"
637,1
DimName,""
577,11
VL1_VALUE
VL1_DESC
VL2_PARENT
VL2_VALUE
VL2_DESC
VL3_PARENT
VL3_VALUE
VL3_DESC
VL4_PARENT
VL4_VALUE
VL4_DESC
578,11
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
579,11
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
580,11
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
581,11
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
582,11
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
572,59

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

dimRef =DimName;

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




573,64

#****Begin: Generated Statements***
#****End: Generated Statements****

# Adding  Account consolidation element if not exist

##### Adding Assets level1

sChild = TRIM(VL1_VALUE);

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );
EndIf;


# Adding Sub level2

sParent = TRIM(VL1_VALUE);
sChild = TRIM(VL2_VALUE);

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );
ElseIf ( DIMIX ( dimRef , sChild ) <> 0 & sChild @<> '' );
   DimensionElementComponentDelete ( dimRef , ELPAR ( dimRef , sChild , 1 ) , sChild );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;


# Adding Sub level3

sParent = TRIM(VL2_VALUE);
sChild =  TRIM(VL3_VALUE);

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );
ElseIf ( DIMIX ( dimRef , sChild ) <> 0 & sChild @<> '' );
   DimensionElementComponentDelete ( dimRef , ELPAR ( dimRef , sChild , 1 ) , sChild );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;



# Adding Sub level4

sParent =  TRIM(VL3_VALUE);
sChild = TRIM(VL4_VALUE);

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );
ElseIf ( DIMIX ( dimRef , sChild ) <> 0 & sChild @<> '' );
   DimensionElementComponentDelete ( dimRef , ELPAR ( dimRef , sChild , 1 ) , sChild );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;


574,31

#****Begin: Generated Statements***
#****End: Generated Statements****


# Adding Alias attribute with arabic names

sElem =  TRIM(VL1_VALUE);
sName =TRIM(VL1_VALUE) | ' _ ' | 'إجمالي المصروفات';
IF (sElem @<> '');
     ATTRPUTS ( sName , dimRef, sElem , 'Name' );
ENDIF;

sElem =  TRIM(VL2_VALUE);
sName = TRIM(VL2_VALUE) | ' - ' | TRIM(VL2_DESC);
IF (sElem @<> '');
     ATTRPUTS (sName, dimRef, sElem, 'Name');
ENDIF;

sElem =   TRIM(VL3_VALUE);
sName = TRIM(VL3_VALUE) | ' - ' | TRIM(VL3_DESC);
IF (sElem @<> '');
     ATTRPUTS (sName, dimRef, sElem, 'Name');
ENDIF;

sElem =   TRIM(VL4_VALUE);
sName = TRIM(VL4_VALUE) |' - ' | TRIM(VL4_DESC);
IF (sElem @<> '');
     ATTRPUTS (sName, dimRef, sElem, 'Name');
ENDIF;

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
