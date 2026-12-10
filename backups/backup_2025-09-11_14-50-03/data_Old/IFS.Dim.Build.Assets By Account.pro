601,100
602,"IFS.Dim.Build.Assets By Account"
562,"ODBC"
586,"BDG_101"
585,"BDG_101"
564,"bdg_101"
565,"eFN99hHE`J801S3YXWA1;JOuLAdgSj6a3QZO9Ay5c`<5^e4<u7Fomi^1>E?C:v7a5`^d7aA^aP:gO<?5?@?g1s^B`zfv]7ad[gCg1hyR=`elHU\?^>wl8w:^OFN>`w>n=GTNNW58u>5`JfnJfcJEaXR:=58tjw4KM6eMuwpBilA>>0CCZztww:_QY]kU`11gROloR_qQ"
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
566,2
SELECT DISTINCT sub_category_code as vsub_category , ASSET_CLEARING_ACCT as vAccount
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
577,2
vsub_category
vAccount
578,2
2
2
579,2
1
2
580,2
0
0
581,2
0
0
582,2
VarType=32ColType=827
VarType=32ColType=827
603,0
572,52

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
                                                           'pConsol' , 'Assets by Account',
                                                           'pRecursive' , 1 ,
                                                           'pDebug' , 0);




573,38

#****Begin: Generated Statements***
#****End: Generated Statements****

# Adding  Assets by Account consolidation element if not exist

sElement = 'Assets by Account';

If ( DIMIX ( dimRef , sElement ) = 0 );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sElement , 'N' );
EndIf;


##### Adding Assets level elements

sParent = 'Assets by Account';
sChild = vAccount;

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;


sParent = vAccount;
sChild = 'Asset Sub Cat - ' | TRIM(vsub_category);

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;

574,4

#****Begin: Generated Statements***
#****End: Generated Statements****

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
