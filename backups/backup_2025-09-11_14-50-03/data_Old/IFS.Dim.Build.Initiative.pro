601,100
602,"IFS.Dim.Build.Initiative"
562,"CHARACTERDELIMITED"
586,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\ProgramBudget19082021.txt"
585,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\ProgramBudget19082021.txt"
564,
565,"y30ujx[=0=qOt<aPfmawb:r[Ja_jAqSJt[@SR5U[r:vsk8fwsSxzkB@6S:m^HlGvkeip?]W9PAclZtTO2lgu:^b3Yz5m3;PpNKyR^rz;xSEGy8Y[@VUnGv\ED_jUXpT:zr@70PJd5WwECyO>P7Av8Wxt86iJ@HvSO37qz4nOQwi`A4cqZft=JkHty;mBvJrXJFagS^rr"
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
560,1
pRunMode
561,1
1
590,1
pRunMode,1
637,1
pRunMode,"Enter 1 for Development or 2 for Production"
577,13
DepartmentName
DepartmentNumber
SpendingType
GoalType
GoalName
GoalNumber
ProgramType
ProgramName
ProgramNumber
Digital
SectoralGoal
EmirateGoal
AxisGoal
578,13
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
2
2
579,13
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
12
13
580,13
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
0
0
581,13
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
0
0
582,15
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
VarType=32ColType=827
VarType=32ColType=827
IgnoredInputVarName=V14VarType=33ColType=1165
IgnoredInputVarName=V15VarType=33ColType=1165
603,0
572,130

#****Begin: Generated Statements***
#****End: Generated Statements****


# This Process will build the Initiative dimension hierarchy

dimRef = 'Initiative';

# Set source file name
sFileName = 'ProgramBudget19082021.txt';

# Check RunMode if Development 1 or Production 2 to retrive server name
 
   If (pRunMode = 1 );
       sServer = CellGetS( 'cGeneral Settings', 'Development Server', 'Value');
   ElseIf (pRunMode = 2);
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

#======================================================
# Remove Parent child relation between existing elements
#======================================================

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Hierarchy.Unwind.All', 
#                                                           'pDimension', dimRef,
#                                                           'pDebug' , 0);

#======================================================
# Adding Attributes to the Initiative dimension if not exist
#======================================================

# Adding 'Name' attribute as Alias that hold Unique Name that concate name to code

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
#                                                           'pDimension', dimRef,
#                                                           'pPrevAttr', '',
#                                                           'pAttribute', 'Name',
#                                                           'pAttributeType', 'A',
#                                                           'pDebug', 0);


# Adding 'Department' attribute as Text that hold Department number for the initiative and goal

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
#                                                           'pDimension', dimRef,
#                                                           'pPrevAttr', '',
#                                                           'pAttribute', 'Department' ,
#                                                           'pAttributeType', 'S',
#                                                           'pDebug', 0);

# Adding 'IsGoal' attribute as Text that hold 1 number for the goal elements 

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
#                                                           'pDimension', dimRef,
#                                                           'pPrevAttr', '',
#                                                           'pAttribute', 'IsGoal' ,
#                                                           'pAttributeType', 'N',
#                                                           'pDebug', 0);

# Adding 'IsDigital' attribute as Text that hold 1 number for the Digital elements 

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
#                                                           'pDimension', dimRef,
#                                                           'pPrevAttr', '',
#                                                           'pAttribute', 'IsDigital' ,
#                                                           'pAttributeType', 'N',
#                                                           'pDebug', 0);

# Adding 'IsNew' attribute as Text that hold 1 number for the New Initiatives 

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
#                                                           'pDimension', dimRef,
#                                                           'pPrevAttr', '',
#                                                           'pAttribute', 'IsNew' ,
#                                                           'pAttributeType', 'N',
#                                                           'pDebug', 0);

# Adding 'IsActive' attribute as Text that hold 1 number for the Active Initiatives 

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
#                                                           'pDimension', dimRef,
#                                                           'pPrevAttr', '',
#                                                           'pAttribute', 'IsActive' ,
#                                                           'pAttributeType', 'N',
#                                                           'pDebug', 0);

# Adding 'SectoralGoal' attribute as Text that hold Sector Goal for the Initiatives 

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
#                                                           'pDimension', dimRef,
#                                                           'pPrevAttr', '',
#                                                           'pAttribute', 'Sectoral Goal' ,
#                                                           'pAttributeType', 'S',
#                                                           'pDebug', 0);

# Adding 'Emirate Goal' attribute as Text that hold 'Emirate Goal for the Initiatives 

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
#                                                           'pDimension', dimRef,
#                                                           'pPrevAttr', '',
#                                                           'pAttribute', 'Emirate Goal' ,
#                                                           'pAttributeType', 'S',
#                                                           'pDebug', 0);

# Adding 'Axis Goal' attribute as Text that hold Axis Goal for the Initiatives 

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
#                                                           'pDimension', dimRef,
#                                                           'pPrevAttr', '',
#                                                           'pAttribute', 'Axis Goal' ,
#                                                           'pAttributeType', 'S',
#                                                           'pDebug', 0);



573,62

#****Begin: Generated Statements***
#****End: Generated Statements****




#================================================================
# This process update the elment inside the Initiative dimension
#================================================================


# Adding All Initiatives consolidation element if not exist

sElement = 'All Initiatives';

If ( DIMIX ( dimRef , sElement ) = 0 );
    DIMENSIONELEMENTINSERT ( dimRef , ' ' , sElement , 'N' );
EndIf;

##### Adding Goal Level elements

sChild ='';

sParent =  'All Initiatives';

If ( GoalType @<> 'الإيرادات' );
  sChild = TRIM(GoalNumber) ;
EndIf; 

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'C' );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;

######## Adding Initiatives Only to goals

sChild = '';
sParent = '';

If ( GoalType @<> 'الإيرادات' );
   sParent=  TRIM(GoalNumber);
EndIf;

If (ProgramType @= 'مبادرة' );
   sChild = TRIM ( DepartmentNumber ) | ' - ' | TRIM(ProgramNumber);
EndIf;

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );
ElseIf (DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
     sOldParent = ElPAR( dimRef , sChild , 1 );
     DimensionElementComponentDelete ( dimRef , sOldParent , sChild );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;

574,106

#****Begin: Generated Statements***
#****End: Generated Statements****



#==========================
# Adding Attributes to dimension elements
#==========================

# Adding Alias attribute with arabic names

sElem = 'All Initiatives';
sName = 'جميع المبادرات';
If (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sName, dimRef, sElem, 'Name');
     ATTRPUTN ( 1 , dimRef, sElem, 'IsActive');
EndIf;

#==============
# Goal level

    sName = '';

sElem = TRIM(GoalNumber);

If ( GoalType @= 'هدف مساند - د' );
   sName = TRIM(GoalNumber) | ' - ' | TRIM(GoalName);
Else;
   sName = TRIM(GoalName);
EndIf;

IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sName, dimRef, sElem, 'Name');
     ATTRPUTS ( DepartmentNumber , dimRef , sElem , 'Department' );
     ATTRPUTN ( 1 , dimRef , sElem , 'IsGoal' );
     ATTRPUTN ( 1 , dimRef, sElem, 'IsActive');
ENDIF;

#=============
# Program level

sElem =  TRIM ( DepartmentNumber ) | ' - ' | TRIM(ProgramNumber) ;

If ( GoalType @= 'هدف مساند - د' );
     sName = TRIM ( DepartmentNumber ) | ' - ' | TRIM(ProgramName) ;
Else;
     sName = TRIM(ProgramName) ;
EndIf;


If (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sName, dimRef, sElem, 'Name');
EndIf;
#==================================


#======================
# Program level
# IsNew Attribute

sElem =  TRIM ( DepartmentNumber ) | ' - ' | TRIM(ProgramNumber) ;

If (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTN ( 0 , dimRef, sElem, 'IsNew');
EndIf;

# IsActive Attribute

#If (DIMIX ( dimRef , sElem ) <> 0);
#     ATTRPUTN ( 1 , dimRef, sElem, 'IsActive');
#EndIf;

# IsInitiative Attribute

If (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTN ( 1 , dimRef, sElem, 'IsInitiative');
EndIf;

# IsDigital Attribute

If (DIMIX ( dimRef , sElem ) <> 0);
  If ( Digital @= 'رقمية' );
     ATTRPUTN ( 1 , dimRef, sElem, 'IsDigital');
  Else;
     ATTRPUTN ( 0 , dimRef, sElem, 'IsDigital');
  EndIf;
EndIf;  

# Department Attribute

If (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS ( DepartmentNumber , dimRef, sElem, 'Department');
EndIf;


If (DIMIX ( dimRef , sElem ) <> 0);
# Sector Goal Attr
 ATTRPUTS (SectoralGoal , dimRef, sElem, 'Sectoral Goal');

# Emirate Goal Attr
 ATTRPUTS (EmirateGoal , dimRef, sElem, 'Emirate Goal');

# Axis Goal Attr
 ATTRPUTS (AxisGoal , dimRef, sElem, 'Axis Goal');
EndIf;
575,8

#****Begin: Generated Statements***
#****End: Generated Statements****


# Add initiative spricity

#ExecuteProcess ('IFS.Cube.Sparsity.Load.Initiative Department');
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
