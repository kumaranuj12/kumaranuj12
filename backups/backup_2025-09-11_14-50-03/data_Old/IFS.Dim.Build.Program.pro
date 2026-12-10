601,100
602,"IFS.Dim.Build.Program"
562,"CHARACTERDELIMITED"
586,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\ProgramBudget04052022.txt"
585,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\ProgramBudget04052022.txt"
564,
565,"wFM\9w[lA\ewMdBJQSlVGBfaOJM\jPon8lt4crEVDrL61<L]]lTviBuH]uyeU\hbB9U[Rq2OPYKL7H73oY`w7tt2lKjdm47]sbwlIL2Tj=gXzfv9WI=td43Iya0mL`SQ8a<6nTIyM1fp\FODJ?z14g?Vtg:[QS3yVT5sLUZqU1hT@k:7kv_Lvl:;_Xdu@mHkjT6UAU84"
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
577,10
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
IgnoredInputVarName=SectoralGoalVarType=32ColType=1165
IgnoredInputVarName=EmirateGoalVarType=32ColType=1165
IgnoredInputVarName=AxisGoalVarType=32ColType=1165
IgnoredInputVarName=V14VarType=32ColType=1165
IgnoredInputVarName=V15VarType=32ColType=1165
603,0
572,126

#****Begin: Generated Statements***
#****End: Generated Statements****


# This Process will build the Program Plan dimension hierarchies

dimRef = 'Program';

# Set source file name
sFileName = 'ProgramBudget04052022.txt';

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
#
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
#                                                          'pDebug', 1);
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

#==========
# Adding  'Program Type' attribute as Text that hold the Department number of all elemments

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
#                                                           'pDimension', dimRef,
#                                                           'pPrevAttr', '',
#                                                           'pAttribute', 'Program Type',
#                                                           'pAttributeType', 'S',
#                                                           'pDebug', 1);
573,125

#****Begin: Generated Statements***
#****End: Generated Statements****


#================================================================
# This process update the elment inside the Program Plan dimension
#================================================================


# Adding All Departments consolidation element if not exist

sElement = 'All Departments';

If ( DIMIX ( dimRef , sElement ) = 0 );
    DIMENSIONELEMENTINSERT ( dimRef , ' ' , sElement , 'N' );
EndIf;


##### Adding department level elements

sParent = 'All Departments';
sChild =  'Dep - ' | TRIM(DepartmentNumber);

If ( DIMIX ( dimRef , sChild ) = 0 & sChild  @<> 'Dep -' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );
ElseIf ( DIMIX ( dimRef , sChild ) <> 0 & sChild @<> '' );
   DimensionElementComponentDelete ( dimRef , ELPAR ( dimRef , sChild , 1 ) , sChild );
EndIf;

If ( sChild @<> 'Dep -' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;

##### Adding Department Digital program element

sChild ='';

sParent = 'Dep - ' | TRIM(DepartmentNumber) ;

If ( TRIM(Digital) @= 'رقمية' );
    sChild = 'Digital - ' | TRIM(DepartmentNumber)   ;
Else;
    sChild = '';
EndIf; 

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'C' );
ElseIf ( DIMIX ( dimRef , sChild ) <> 0 & sChild @<> '' );
   DimensionElementComponentDelete ( dimRef , ELPAR ( dimRef , sChild , 1 ) , sChild );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;


##### Adding Goal Level elements

sChild ='';

sParent = 'Dep - ' | TRIM(DepartmentNumber);

If ( TRIM(Digital) @= 'غير رقمية'  );
    sChild = TRIM(GoalNumber) ;
EndIf; 

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'C' );
ElseIf ( DIMIX ( dimRef , sChild ) <> 0 & sChild @<> '' );
   DimensionElementComponentDelete ( dimRef , ELPAR ( dimRef , sChild , 1 ) , sChild );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;

##### Adding Digital Level for digital Programs only
sChild ='';
sParent ='';

If (TRIM(GoalType) @= 'الإيرادات');
    sParent = 'Income - ' | TRIM( DepartmentNumber ) ;
Else;
    sParent = 'Digital - ' | TRIM( DepartmentNumber );
EndIf; 

If ( TRIM(Digital) @= 'رقمية' );
    sChild = 'Digital - ' | TRIM(GoalNumber);
EndIf;

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'C' );
ElseIf ( DIMIX ( dimRef , sChild ) <> 0 & sChild @<> '' );
   DimensionElementComponentDelete ( dimRef , ELPAR ( dimRef , sChild , 1 ) , sChild );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;

######## Adding Programs for appropriate parent
sChild = '';
sParent = '';

If ( TRIM(Digital) @= 'رقمية'  );
       sParent =  'Digital - ' | TRIM(GoalNumber);
ElseIf (TRIM(Digital) @= 'غير رقمية' );
       sParent= TRIM(GoalNumber);
EndIf;

If ( DepartmentNumber @<> '' & ProgramNumber @<> '' );
     sChild = TRIM(DepartmentNumber) | ' - ' | TRIM(ProgramNumber);
EndIf;

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );
ElseIf ( DIMIX ( dimRef , sChild ) <> 0 & sChild @<> '' );
   DimensionElementComponentDelete ( dimRef , ELPAR ( dimRef , sChild , 1 ) , sChild );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;

574,212

#****Begin: Generated Statements***
#****End: Generated Statements****

#==========================
# Adding Attributes to dimension elements
#==========================

# Adding Alias attribute with arabic names

sElem = 'All Departments';
sName = 'جميع الدوائر';
If (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sName, dimRef, sElem, 'Name');
     ATTRPUTS (sName, dimRef, sElem, 'Caption');
EndIf;

#==============
# Department level
sElem =  'Dep - ' | TRIM(DepartmentNumber);
sName = TRIM(DepartmentName);
IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sName, dimRef, sElem, 'Name');
     ATTRPUTS (sName, dimRef, sElem, 'Caption');
ENDIF;

#==============
# Digital Department program level
sElem =  'Digital - ' | TRIM(DepartmentNumber);
sName = 'البرامج الرقمية - ' | TRIM(DepartmentName);
IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sName, dimRef, sElem, 'Name');
     ATTRPUTS (sName, dimRef, sElem, 'Caption');
ENDIF;

#==============
# Goal level

sElem = TRIM(GoalNumber) ;
sName = '';

If (TRIM(GoalType) @= 'هدف استراتيجي رئيسي - د' ) ;
    sName = TRIM(GoalName);
Else;
    sName = TRIM(GoalNumber) | ' - ' | TRIM(GoalName);
EndIf; 

IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sName, dimRef, sElem, 'Name');
     ATTRPUTS (sName, dimRef, sElem, 'Caption');
ENDIF;

#==============
# Digital level

sElem = '';

If (TRIM(Digital) @= 'رقمية' & TRIM(GoalType) @= 'هدف استراتيجي رئيسي - د' );
    sElem = 'Digital - ' | TRIM(GoalNumber);
    sName = TRIM(Digital) | ' - ' | TRIM(GoalName);
Elseif (TRIM(Digital) @= 'رقمية' & TRIM(GoalType) @= 'هدف مساند - د' );
    sElem ='Digital - ' | TRIM(GoalNumber);
    sName = TRIM(GoalNumber) | ' - ' | TRIM(Digital) | ' - ' | TRIM(GoalName);
EndIf;

IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sName, dimRef, sElem, 'Name');
     ATTRPUTS (sName, dimRef, sElem, 'Caption');
ENDIF;

#=============
# Program level

sElem = TRIM(DepartmentNumber) | ' - ' | TRIM(ProgramNumber)  ;

If(TRIM(GoalType) @<> 'هدف استراتيجي رئيسي - د');
      sName = TRIM(DepartmentNumber) | ' - ' |  TRIM(ProgramName) ;
Else;
      sName = TRIM(ProgramName) ;
EndIf;

If (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sName, dimRef, sElem, 'Name');
     ATTRPUTS (sName, dimRef, sElem, 'Caption');
EndIf;

#=====================
# Adding Goal Type attribute to Goal Level and Program Level

sElem = TRIM(DepartmentNumber) | ' - ' | TRIM(ProgramType) | ' - ' | TRIM(GoalNumber)   ;
sAttr = TRIM(GoalType) ;
If (DIMIX ( dimRef , sElem ) <> 0 & sElem @<>'');
     ATTRPUTS (sAttr, dimRef, sElem, 'Goal Type');
EndIf;

sElem = TRIM(ProgramType) | ' - ' | TRIM(GoalNumber) ;
sAttr = TRIM(GoalType) ;
IF (DIMIX ( dimRef , sElem ) <> 0 & sElem @<>'');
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

sElem =   'All Departments';
sAttr = 'All' ;
IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS ( 'Department' , dimRef, sElem, 'Level');
ENDIF;

#==============
# Department level

sElem =  'Dep - ' | TRIM(DepartmentNumber);
sAttr = TRIM(DepartmentNumber);
IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS ( sAttr , dimRef, sElem, 'Department');
     ATTRPUTS ( 'Department' , dimRef, sElem, 'Level');
ENDIF;

#==============
# Digital Department level

sElem =  'Digital - ' | TRIM(DepartmentNumber);
sAttr = TRIM(DepartmentNumber);
IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS ( sAttr , dimRef, sElem, 'Department');
     ATTRPUTS ( 'Digital Programs' , dimRef, sElem, 'Level');
ENDIF;

#==============
# Goal level

sElem = TRIM(GoalNumber) ;
sAttr = TRIM(DepartmentNumber);

IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS ( sAttr , dimRef, sElem, 'Department');
     ATTRPUTS ( 'Strategy Goal' , dimRef, sElem, 'Level');
ENDIF;

#==============
# Digital level

sElem = '';

If (TRIM(Digital) @= 'رقمية' & TRIM(GoalType) @= 'هدف استراتيجي رئيسي - د' );
    sElem = 'Digital - ' | TRIM(GoalNumber);
Elseif (TRIM(Digital) @= 'رقمية' & TRIM(GoalType) @= 'هدف مساند - د' );
    sElem ='Digital - ' | TRIM(GoalNumber);
EndIf;
sAttr = TRIM(DepartmentNumber);

IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS ( sAttr , dimRef, sElem, 'Department' );
     ATTRPUTS ( 'Digital Strategy Goal' , dimRef, sElem, 'Level');
ENDIF;

#=============
# Program level

sElem = TRIM(DepartmentNumber) | ' - ' | TRIM(ProgramNumber)  ;
aAttr = TRIM(DepartmentNumber);

If (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS ( sAttr , dimRef, sElem, 'Department' );
     ATTRPUTS ( 'Program' , dimRef, sElem, 'Level');
     ATTRPUTS ( ProgramType , dimRef, sElem, 'Program Type' );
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
