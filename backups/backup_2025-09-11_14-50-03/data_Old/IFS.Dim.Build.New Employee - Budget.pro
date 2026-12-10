601,100
602,"IFS.Dim.Build.New Employee - Budget"
562,"ODBC"
586,"BDG"
585,"BDG"
564,"apps"
565,"wiWzOR?:o155qa\<ViSxS]tgh8W60k0<Q]FmCTtl=YN84c>D@RD96:5X\lj=q=`Up;;wdAEMLvS?=K9\PUDtJ8wKMWCAQTALeR>[QQPqqrDOUO?H7[<UhbpkkxOOe^4]seE4M<ZpOV=UPVgd@\?aGlcS>@GS:[VWPD=e5BnV0Co3<twI:YLU1>GL3:uL`?Te9Rn`dII]"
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
566,8
SELECT distinct 
CASE WHEN department_number IN ('1301', '0301') 
           THEN '1601'
          ELSE department_number 
END AS vDept_No,
  ORG_CODE  AS vORG_CODE, 
  ORG_DESCRIPTION AS vORG_NAME
FROM XXAG_IBM_POSITION
567,"	"
588,"."
589,","
568,""""
570,
571,Organization
569,1
592,0
599,1000
560,0
561,0
590,0
637,0
577,3
vDept_No
vORG_CODE
vORG_NAME
578,3
2
2
2
579,3
1
2
3
580,3
0
0
0
581,3
0
0
0
582,3
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,54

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


DimName = 'New Employee - Budget';


##=============================
## Adding Alias attribute 'Name'

Result = ExecuteProcess( 'Bedrock.Dim.Attr.Insert', 
                            'pDimension', DimName, 'pPrevAttr' , '' ,
                            'pAttribute' , 'Name' , 
                            'pAttributeType' , 'A',
                            'pDebug' , 1);

##==============================================
## Adding attribute 'Department' to map employee to the Department

Result = ExecuteProcess( 'Bedrock.Dim.Attr.Insert', 
                            'pDimension', DimName, 'pPrevAttr' , '' ,
                            'pAttribute' , 'Department' , 
                            'pAttributeType' , 'S',
                            'pDebug' , 1);

573,62

#****Begin: Generated Statements***
#****End: Generated Statements****

##===========================
## Adding 'All Employees' Level

sChild = 'All Employees';

If ( Dimix ( DimName, sChild) = 0);
    DimensionElementInsert(DimName, '', sChild, 'C');
EndIf;

##====================================================
## Adding Default elements (Promotions1, Promotions2, Promotions3

sParent = 'All Employees';
sChild = 'Promotions1';

If ( Dimix ( DimName, sChild ) = 0);
    DimensionElementInsert(DimName, '', sChild , 'N');
EndIf;

If ( sChild @<> '' & sParent @<> '' );
    DimensionElementComponentAdd(DimName, sParent , sChild , 1);
EndIf;


sChild = 'Promotions2';

If ( Dimix ( DimName, sChild ) = 0);
    DimensionElementInsert(DimName, '', sChild , 'N');
EndIf;

If ( sChild @<> '' & sParent @<> '' );
    DimensionElementComponentAdd(DimName, sParent , sChild , 1);
EndIf;

sChild = 'Promotions3';

If ( Dimix ( DimName, sChild ) = 0);
    DimensionElementInsert(DimName, '', sChild , 'N');
EndIf;

If ( sChild @<> '' & sParent @<> '' );
    DimensionElementComponentAdd(DimName, sParent , sChild , 1);
EndIf;

##===========================
## Adding 'Organization' Level

sParent = 'All Employees';
sChild = VORG_CODE;

If ( Dimix ( DimName, sChild) = 0 & sChild @<> '' );
    DimensionElementInsert(DimName, '', sChild, 'C');
EndIf;

If ( sChild @<> '' & sParent @<> '' );
    DimensionElementComponentAdd(DimName, sParent , sChild , 1);
EndIf;

574,61

#****Begin: Generated Statements***
#****End: Generated Statements****

#=========================================
## Assign value to Alias attribute 'Name'

## 'All Departments' Alias

sElement =  'All Employees';
sAttr = 'جميع الموظفين';

AttrPutS( sAttr , DimName, sElement , 'Name');

#=================================
## Promotion default elements Alias

sElement =  'Promotions1';
sAttr = 'مخصص ترقيات 1';

If ( sElement @<> '' &  sAttr @<> '');
    AttrPutS( sAttr , DimName, sElement , 'Name');
EndIf;

sElement =  'Promotions2';
sAttr = 'مخصص ترقيات 2';

If ( sElement @<> '' &  sAttr @<> '');
    AttrPutS( sAttr , DimName, sElement , 'Name');
EndIf;

sElement =  'Promotions3';
sAttr = 'مخصص ترقيات 3';

If ( sElement @<> '' &  sAttr @<> '');
    AttrPutS( sAttr , DimName, sElement , 'Name');
EndIf;



## Org level Alias

sElement =  VORG_CODE ;
sAttr = VORG_NAME;

If ( sElement @<> '' &  sAttr @<> '');
    AttrPutS( sAttr , DimName, sElement , 'Name');
EndIf;


## Org Department attribute

sElement =  VORG_CODE ;
sAttr = vDept_No;

If ( sElement @<> '' &  sAttr @<> '');
    AttrPutS( sAttr , DimName, sElement , 'Department');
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
