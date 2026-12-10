601,100
602,"IFS.Dim.Build.Strategy"
562,"CHARACTERDELIMITED"
586,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\ProgramBudget01022022.txt"
585,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\ProgramBudget01022022.txt"
564,
565,"xOvTw:qn;[n<XZ<D\_[;h:5^arVvcTKHt>U16]perf?HSIT\4An=A5d?_d:<T3AMk^\0z:>N2n?[Z[PIAmOnZt8Yu^bQumDofFiD?3CpOyHvv05dgG5lAiNiT9i[Lbi1\eVt^aj2UQb:^S`vK5JYYndoQx\Pm>7^qm85w<pgw8PUbnYW^>Kpb>Boyjb7<n3qHd45bRj:"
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
IgnoredInputVarName=V14VarType=32ColType=1165
IgnoredInputVarName=V15VarType=33ColType=1165
603,0
572,117

#****Begin: Generated Statements***
#****End: Generated Statements****


# This Process will build the Program Plan dimension hierarchies

dimRef = 'Strategy';

# Set source file name
sFileName = 'ProgramBudget01022022.txt';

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
# Remove Parent chiled relation between existing elements
#======================================================

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Hierarchy.Unwind.All', 
#                                                           'pDimension', dimRef,
#                                                           'pDebug' , 0);

#======================================================
# Adding Attributes to the Program Plan dimension if not exist
#======================================================

# Adding 'Name' attribute as Alias that hold Unique Name that concate name to code


#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
#                                                           'pDimension', dimRef,
#                                                           'pPrevAttr', '',
#                                                           'pAttribute', 'Name',
#                                                           'pAttributeType', 'A',
#                                                           'pDebug', 1);

#==========
# Adding 'Goal Type' attribute as Text that hold Strategic Goal Type


#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
#                                                           'pDimension', dimRef,
#                                                           'pPrevAttr', '',
#                                                           'pAttribute', 'Goal Type',
#                                                           'pAttributeType', 'S',
#                                                           'pDebug', 1);

#==========
# Adding  'Spending Type' attribute as Text that hold Spending Type

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
#                                                           'pDimension', dimRef,
#                                                           'pPrevAttr', '',
#                                                           'pAttribute', 'Spending Type',
#                                                           'pAttributeType', 'S',
#                                                           'pDebug', 1);

#==========
# Adding  'Program Type' attribute as Text that hold Spending Type

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
#                                                           'pDimension', dimRef,
#                                                           'pPrevAttr', '',
#                                                           'pAttribute', 'Program Type',
#                                                           'pAttributeType', 'S',
#                                                           'pDebug', 1);
#
#==========
# Adding  'Digital' attribute as Text that hold if the program is digital or not

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
#                                                           'pDimension', dimRef,
#                                                           'pPrevAttr', '',
#                                                           'pAttribute', 'Digital',
#                                                           'pAttributeType', 'S',
#                                                           'pDebug', 1);
#
#==========
# Adding  'Department' attribute as Text that hold the Department number of all elemments

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
#                                                           'pDimension', dimRef,
#                                                           'pPrevAttr', '',
#                                                           'pAttribute', 'Department',
#                                                           'pAttributeType', 'S',
#                                                           'pDebug', 1);

#==========
# Adding  'Level' attribute as Text that hold the Department number of all elemments

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
#                                                           'pDimension', dimRef,
#                                                           'pPrevAttr', '',
#                                                           'pAttribute', 'Level',
#                                                           'pAttributeType', 'S',
#                                                           'pDebug', 1);
#
573,91

#****Begin: Generated Statements***
#****End: Generated Statements****


#================================================================
# This process build strategy dimension
#================================================================


# Adding Ajman Strategy consolidation element if not exist

sElement = 'Ajman Strategy';

If ( DIMIX ( dimRef , sElement ) = 0 );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sElement , 'N' );
EndIf;


##### Adding Axis level elements

sParent = 'Ajman Strategy';
sChild =   TRIM( AxisGoal );

If ( DIMIX ( dimRef , sChild ) = 0 & sChild  @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;

##### Adding Emirates goal level element

sParent = TRIM( AxisGoal );
sChild =   TRIM( EmirateGoal );

If ( DIMIX ( dimRef , sChild ) = 0 & sChild  @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );
ElseIf ( DIMIX ( dimRef , sChild ) <> 0 & sChild @<> '' );
   DimensionElementComponentDelete ( dimRef , ELPAR ( dimRef , sChild , 1 ) , sChild );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;

##### Adding Sectoral goal Level elements

sParent = TRIM( EmirateGoal );
sChild =   TRIM( SectoralGoal);

If ( DIMIX ( dimRef , sChild ) = 0 & sChild  @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );
ElseIf ( DIMIX ( dimRef , sChild ) <> 0 & sChild @<> '' );
   DimensionElementComponentDelete ( dimRef , ELPAR ( dimRef , sChild , 1 ) , sChild );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;

##### Adding Strategy goal level elements

sParent = TRIM( SectoralGoal );
sChild =   TRIM( GoalName );

If ( DIMIX ( dimRef , sChild ) = 0 & sChild  @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );
ElseIf ( DIMIX ( dimRef , sChild ) <> 0 & sChild @<> '' );
   DimensionElementComponentDelete ( dimRef , ELPAR ( dimRef , sChild , 1 ) , sChild );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;

######## Adding Programs level

sParent = TRIM( GoalName );
sChild =   TRIM(DepartmentNumber) | ' - ' | TRIM(ProgramNumber)  ;

If ( DIMIX ( dimRef , sChild ) = 0 & sChild  @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );
ElseIf ( DIMIX ( dimRef , sChild ) <> 0 & sChild @<> '' );
   DimensionElementComponentDelete ( dimRef , ELPAR ( dimRef , sChild , 1 ) , sChild );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;
574,200

#****Begin: Generated Statements***
#****End: Generated Statements****

#==========================
# Adding Attributes to dimension elements
#==========================

# Adding Alias attribute with arabic names

sElem = 'Ajman Strategy';
sName = 'إستراتيجية عجمان';

If (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sName, dimRef, sElem, 'Name');
     ATTRPUTS (sName, dimRef, sElem, 'Caption');
EndIf;

#==============
# Axis level

sElem = TRIM( AxisGoal );
sName = TRIM( AxisGoal );

IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sName, dimRef, sElem, 'Name');
     ATTRPUTS (sName, dimRef, sElem, 'Caption');
ENDIF;

#==============
# Emirate goal level

sElem = TRIM( EmirateGoal );
sName = TRIM( EmirateGoal );

IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sName, dimRef, sElem, 'Name');
     ATTRPUTS (sName, dimRef, sElem, 'Caption');
ENDIF;

#==============
# Sectoral goal Level 

sElem =  TRIM( SectoralGoal );
sName = TRIM( SectoralGoal );

IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sName, dimRef, sElem, 'Name');
     ATTRPUTS (sName, dimRef, sElem, 'Caption');
ENDIF;

#==============
# Strategy goal level

sElem =  TRIM( GoalName );
sName = TRIM( GoalName );

IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sName, dimRef, sElem, 'Name');
     ATTRPUTS (sName, dimRef, sElem, 'Caption');
ENDIF;

#=============
# Program level

sElem = TRIM(DepartmentNumber) | ' - ' | TRIM(ProgramNumber)  ;

 sName = TRIM(ProgramName) ;

If (DIMIX ( dimRef , sElem ) <> 0);
      If (  GoalType @= 'هدف مساند - د' );
            ATTRPUTS ( TRIM(DepartmentNumber) | ' - ' | sName, dimRef, sElem, 'Name');
      ElseIf (  GoalType @= 'الإيرادات' );
            ATTRPUTS ( TRIM(DepartmentNumber) | ' - ' | sName, dimRef, sElem, 'Name');           
      Else;
           ATTRPUTS (sName, dimRef, sElem, 'Name');
      EndIf;
EndIf;

#=====================
# Adding Goal Type attribute to Goal Level

sElem =  TRIM(GoalName)   ;
sAttr = TRIM(GoalType) ;

If (DIMIX ( dimRef , sElem ) <> 0 & sElem @<>'');
     ATTRPUTS (sAttr, dimRef, sElem, 'Goal Type');
EndIf;


#============
# Program Level

sElem = TRIM(DepartmentNumber) | ' - ' | TRIM(ProgramNumber)  ;
sAttr = TRIM(GoalType) ;

If (DIMIX ( dimRef , sElem ) <> 0 & sElem @<>'');
     ATTRPUTS (sAttr, dimRef, sElem, 'Goal Type');
EndIf;

#===========================
# Adding Spending Type Attribute

sElem = TRIM(DepartmentNumber) | ' - ' | TRIM(ProgramNumber) ;
sAttr =  TRIM(SpendingType) ;

If (DIMIX ( dimRef , sElem ) <> 0 & sElem @<>'');
     ATTRPUTS (sAttr, dimRef, sElem, 'Spending Type');
EndIf;


#===========================
# Adding Program Type Attribute

sElem = TRIM(DepartmentNumber) | ' - ' | TRIM(ProgramNumber) ;
sAttr =  TRIM(ProgramType) ;

If (DIMIX ( dimRef , sElem ) <> 0 & sElem @<>'');
     ATTRPUTS (sAttr, dimRef, sElem, 'Program Type');
EndIf;


#===========================
# Adding Digital Attribute

sElem = TRIM(DepartmentNumber) | ' - ' | TRIM(ProgramNumber) ;
sAttr =  TRIM(Digital) ;

If (DIMIX ( dimRef , sElem ) <> 0 & sElem @<>'');
     ATTRPUTS (sAttr, dimRef, sElem, 'Digital');
EndIf;


#===================================================================
#    Adding department number and level name to all elements as text attribute

#==============
# All level

sElem =   'Ajman Strategy';
sAttr = 'All' ;

IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS ( sAttr  , dimRef, sElem, 'Level');
ENDIF;

#==============
# Axis level

sElem =  TRIM( AxisGoal );
sAttr = 'Axis goal' ;

IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS ( sAttr , dimRef, sElem, 'Level');
ENDIF;

#==============
# Emirate goal level

sElem = TRIM( EmirateGoal );
sAttr = 'Emirate goal' ;

IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sAttr , dimRef, sElem, 'Level');
ENDIF;

#==============
# Sectoral goal Level 

sElem =  TRIM( SectoralGoal );
sAttr = 'Sector goal' ;

IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sAttr , dimRef, sElem, 'Level');
ENDIF;

#==============
# Strategy goal level

sElem =  TRIM( GoalName );
sAttr = 'Strategy goal' ;

IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sAttr , dimRef, sElem, 'Level');
ENDIF;

#=============
# Program level

sElem = TRIM(DepartmentNumber) | ' - ' | TRIM(ProgramNumber)  ;
sAttr = TRIM(DepartmentNumber) ;
sDepName = TRIM(DepartmentName);

If (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS ( sAttr , dimRef, sElem, 'Department' );
     ATTRPUTS ( sDepName , dimRef, sElem,  'Department Name' );     
     ATTRPUTS ( 'Program' , dimRef, sElem, 'Level');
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
