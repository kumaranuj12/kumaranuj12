601,100
602,"IFS.Dim.Build. Digital Department"
562,"CHARACTERDELIMITED"
586,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\ProgramBudget07062021.txt"
585,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\ProgramBudget07062021.txt"
564,
565,"cwpasHh[_Kpu_9rQvmvhO8Cim<Oh=7]hXuaCAFigWKRZ<En>W^ewv_:mE]KmE>RMH9`>aIl?YJs]bqjY[lMCq2pPQl2:P]caBwPgz9z_9=tqyr:Hdj<0m2CnqACMP3O=wZNYZ9pkC;Uv^c1[H4^As@@<QTz]ZIIOSO^=UV2jjwB_RDFDPZZLt^>TM@Z;I?WY5YDwDF<\"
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
567,"	"
588,"."
589,","
568,""""
570,
571,
569,1
592,0
599,1000
560,0
561,0
590,0
637,0
577,2
DepartmentName
DepartmentNumber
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
582,15
VarType=32ColType=827
VarType=32ColType=827
IgnoredInputVarName=SpendingTypeVarType=32ColType=1165
IgnoredInputVarName=GoalTypeVarType=32ColType=1165
IgnoredInputVarName=GoalNameVarType=32ColType=1165
IgnoredInputVarName=GoalNumberVarType=32ColType=1165
IgnoredInputVarName=ProgramTypeVarType=32ColType=1165
IgnoredInputVarName=ProgramNameVarType=32ColType=1165
IgnoredInputVarName=ProgramNumberVarType=33ColType=1165
IgnoredInputVarName=DigitalVarType=32ColType=1165
IgnoredInputVarName=V11VarType=32ColType=1165
IgnoredInputVarName=EmirateGoalVarType=32ColType=1165
IgnoredInputVarName=AxisGoalVarType=32ColType=1165
IgnoredInputVarName=V14VarType=33ColType=1165
IgnoredInputVarName=V15VarType=33ColType=1165
603,0
572,75

#****Begin: Generated Statements***
#****End: Generated Statements****

#=========================================
# Initialize process and source file location

DimName = 'Digital Department';

# Set source file name
sFileName = 'ProgramPlan.txt';

# Check RunMode if Development 1 or Production 2 to retrive server name

sRunMode = CellGetS ( 'cGeneral Settings' , 'Server Type' , 'Value' );
  
   If ( sRunMode @= 'Dev' );
       sServer = CellGetS( 'cGeneral Settings', 'Development Server', 'Value');
   ElseIf ( sRunMode @= 'Prod' );
       sServer = CellGetS( 'cGeneral Settings', 'Production Server', 'Value');
   Else;
       ProcessQuit;
   EndIf;

# Get source file path from control cube

   sFilePath = CellGetS( 'cGeneral Settings', 'Sourcefiles', 'Value');

# Construct full file path name
sFullFilePath = sServer | '\' | sFilePath | '\' | sFileName;

# Set DatasourceNameForServer and DatasourceNameForClient

DatasourceNameForServer = sFullFilePath ;
DatasourceNameForClient = sFullFilePath ;

#=====================================================
# Remove Parent child relation between existing elements
#======================================================

returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Hierarchy.Unwind.All', 
                                                           'pDimension', DimName ,
                                                           'pDebug' , 0);

##=============================
## Adding Alias attribute 'Name'

#Result = ExecuteProcess( 'Bedrock.Dim.Attr.Insert', 
#                            'pDimension', DimName, 'pPrevAttr' , '' ,
#                            'pAttribute' , 'Name' , 
#                            'pAttributeType' , 'A',
#                            'pDebug' , 1);
#-------------------------------------------------------------

#===============================
# Adding Degital attribute

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
#                                                           'pDimension', DimName ,
#                                                           'pPrevAttr', '',
#                                                           'pAttribute', 'Digital',
#                                                           'pAttributeType', 'S',
#                                                           'pDebug', 0);
#-------------------------------------------------------------

#==============================
#  Add Level attribute

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
#                                                           'pDimension', DimName ,
#                                                           'pPrevAttr', '',
#                                                           'pAttribute', 'Level',
#                                                           'pAttributeType', 'S',
#                                                           'pDebug', 0);

573,103

#****Begin: Generated Statements***
#****End: Generated Statements****

##===========================
## Adding 'All Departments' Level

sChild = 'All Departments';

If ( Dimix ( DimName, sChild) = 0);
    DimensionElementInsert(DimName, '', sChild, 'N');
EndIf;

##===========================
## Adding 'Executive Council' Level

sParent = 'All Departments';
sChild = 'Executive Council';

If ( Dimix ( DimName, sChild) = 0 & sChild @<> '' );
    DimensionElementInsert(DimName, '', sChild, 'N');
EndIf;

If ( sChild @<> '' & sParent @<> '' );
    DimensionElementComponentAdd(DimName, sParent , sChild , 1);
EndIf;

##===========================
## Adding 'Digital Department Review' Level

sParent = 'Executive Council';
sChild = 'Digital Approve';

If ( Dimix ( DimName, sChild) = 0 & sChild @<> '' );
    DimensionElementInsert(DimName, '', sChild, 'N');
EndIf;

If ( sChild @<> '' & sParent @<> '' );
    DimensionElementComponentAdd(DimName, sParent , sChild , 1);
EndIf;

##===========================
## Adding 'Department - Review Digital' Level
## Skip department 0101

sParent = 'Digital Approve';
sChild = DepartmentNumber | ' - Review Digital';

If ( Dimix ( DimName, sChild) = 0 & sChild @<> '' & DepartmentNumber @<> '0101' );
    DimensionElementInsert(DimName, '', sChild, 'N');
EndIf;

If ( sChild @<> '' & sParent @<> '' & DepartmentNumber @<> '0101' );
    DimensionElementComponentAdd(DimName, sParent , sChild , 1);
EndIf;

##===========================
## Adding 'Department' Level

sParent = 'Executive Council';
sChild = DepartmentNumber;

If ( Dimix ( DimName, sChild) = 0 & sChild @<> '' );
    DimensionElementInsert(DimName, '', sChild, 'N');
EndIf;

If ( sChild @<> '' & sParent @<> '' & sChild @<> '0101' );
    DimensionElementComponentAdd(DimName, sParent , sChild , 1);
ElseIf ( sChild @= '0101' );
    DimensionElementComponentAdd(DimName,  'All Departments' , sChild , 1);

EndIf;

##===========================
## Adding 'Digital' Level

## Add 'Digital' Element to all Depatments
sParent = DepartmentNumber | ' - Review Digital';
sChild = DepartmentNumber | ' - Digital' ;

If ( Dimix ( DimName, sChild) = 0 & DepartmentNumber @<> '' );
    DimensionElementInsert(DimName, '', sChild, 'N');
EndIf;

If ( sChild @<> '' & sParent @<> '' & DepartmentNumber @<> '0101' );
    DimensionElementComponentAdd(DimName, sParent , sChild , 1);
ElseIf ( DepartmentNumber @= '0101' );
    DimensionElementComponentAdd(DimName, DepartmentNumber , sChild , 1);
EndIf;

## Add 'Non Digital' Element to all Depatments
sParent = DepartmentNumber;
sChild = DepartmentNumber | ' - Non Digital' ;

If ( Dimix ( DimName, sChild) = 0 & DepartmentNumber @<> '' );
    DimensionElementInsert(DimName, '', sChild, 'N');
EndIf;

If ( sChild @<> '' & sParent @<> '' );
    DimensionElementComponentAdd(DimName, sParent , sChild , 1);
EndIf;


574,142

#****Begin: Generated Statements***
#****End: Generated Statements****

## Assign value to Alias attribute 'Name'

## 'All Departments' Alias

sElement =  'All Departments';
sAttr = 'جميع الدوائر';

AttrPutS( sAttr , DimName, sElement , 'Name');

## Executive Council level Alias

sElement =  'Executive Council';
sAttr = 'المجلس التنفيذي';

If ( sElement @<> '' &  sAttr @<> '');
    AttrPutS( sAttr , DimName, sElement , 'Name');
EndIf;

## Digital Approve level Alias

sElement =  'Digital Approve';
sAttr = 'الحكومية الرقمية - مراجعة';

If ( sElement @<> '' &  sAttr @<> '');
    AttrPutS( sAttr , DimName, sElement , 'Name');
EndIf;

## Executive Council level Alias

sElement =  DepartmentNumber | ' - Review Digital';
sAttr = DepartmentName | ' - مراجعة';

If ( DIMIX( DimName , sElement ) <> 0 &  sAttr @<> '');
    AttrPutS( sAttr , DimName, sElement , 'Name');
EndIf;


## Department level Alias

sElement =  DepartmentNumber;
sAttr = DepartmentName;

If ( DIMIX( DimName , sElement ) <> 0 &  sAttr @<> '');
    AttrPutS( sAttr , DimName, sElement , 'Name');
EndIf;

## Digital level Alias

sElement =  DepartmentNumber | ' - Digital' ;
sAttr = DepartmentName | ' - مبادرات رقمية';

If ( DIMIX( DimName , sElement ) <> 0 &  DepartmentName @<> '');
    AttrPutS( sAttr , DimName, sElement , 'Name');
EndIf;

sElement =  DepartmentNumber | ' - Non Digital' ;
sAttr = DepartmentName | ' - مبادرات غير رقمية';

If ( DIMIX( DimName , sElement ) <> 0 &  DepartmentName @<> '');
    AttrPutS( sAttr , DimName, sElement , 'Name');
EndIf;

#------------------------------------------------
#  Digital attribute

sElement =  DepartmentNumber | ' - Digital' ;
sAttr = 'Digital';

If ( DIMIX( DimName , sElement ) <> 0 &  DepartmentName @<> '');
    AttrPutS( sAttr , DimName, sElement , 'Digital');
EndIf;

sElement =  DepartmentNumber | ' - Non Digital' ;
sAttr = 'Non Digital';

If ( DIMIX( DimName , sElement ) <> 0 &  DepartmentName @<> '');
    AttrPutS( sAttr , DimName, sElement , 'Digital');
EndIf;


#========================
#  Level attribute

sElement =  'All Departments' ;
sAttr = 'All';

If ( DIMIX( DimName , sElement ) <> 0 &  DepartmentName @<> '');
    AttrPutS( sAttr , DimName, sElement , 'Level');
EndIf;

sElement =  'Executive Council' ;
sAttr = 'EC';

If ( DIMIX( DimName , sElement ) <> 0 &  DepartmentName @<> '');
    AttrPutS( sAttr , DimName, sElement , 'Level');
EndIf;

sElement =  'Digital Approve' ;
sAttr = 'DG';

If ( DIMIX( DimName , sElement ) <> 0 &  DepartmentName @<> '');
    AttrPutS( sAttr , DimName, sElement , 'Level');
EndIf;

sElement =  'Digital Approve' ;
sAttr = 'DG';

If ( DIMIX( DimName , sElement ) <> 0 &  DepartmentName @<> '');
    AttrPutS( sAttr , DimName, sElement , 'Level');
EndIf;

sElement = DepartmentNumber | ' - Review Digital' ;
sAttr = 'Department Digital';

If ( DIMIX( DimName , sElement ) <> 0 &  DepartmentName @<> '');
    AttrPutS( sAttr , DimName, sElement , 'Level');
EndIf;

sElement = DepartmentNumber ;
sAttr = 'Department';

If ( DIMIX( DimName , sElement ) <> 0 &  DepartmentName @<> '');
    AttrPutS( sAttr , DimName, sElement , 'Level');
EndIf;

sElement = DepartmentNumber | ' - Digital' ;
sAttr = 'Digital Initiative';

If ( DIMIX( DimName , sElement ) <> 0 &  DepartmentName @<> '');
    AttrPutS( sAttr , DimName, sElement , 'Level');
EndIf;

sElement = DepartmentNumber | ' - Non Digital' ;
sAttr = 'Non - Digital Initiative';

If ( DIMIX( DimName , sElement ) <> 0 &  DepartmentName @<> '');
    AttrPutS( sAttr , DimName, sElement , 'Level');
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
