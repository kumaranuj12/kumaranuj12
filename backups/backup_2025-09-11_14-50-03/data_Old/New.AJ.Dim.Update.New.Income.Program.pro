601,100
602,"New.AJ.Dim.Update.New.Income.Program"
562,"CHARACTERDELIMITED"
586,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\ProgramBudget22072022.txt"
585,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\ProgramBudget22072022.txt"
564,
565,"ioqn>K>2baf@bgop4J8Ql17^JpAyiqQQf1fr6Mwrf_1f`\2_s`<NU2IXGMUxh4M`pHhOr><n0Fe1@cJrgcG5Fb5?y04]61OY>9B`Ju:bsDr6Xr0_jJ4FuHtpADwQNgKoc>ot;OvMGsR9YlaaFrP^doHKDOpuiWXQlue;wpKGhF4Q;4DYUGFJ6u`HAwiW<;5Kt[[`uOKd"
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
577,11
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
vProgramYear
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
14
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
IgnoredInputVarName=V11VarType=32ColType=1165
IgnoredInputVarName=EmirateGoalVarType=32ColType=1165
IgnoredInputVarName=AxisGoalVarType=32ColType=1165
VarType=32ColType=827
IgnoredInputVarName=V15VarType=33ColType=1165
603,0
572,94

#****Begin: Generated Statements***
#****End: Generated Statements****


# This Process will build the Program Plan dimension hierarchies

dimRef = 'New Income Program';

# Set source file name
sFileName = 'ProgramBudget22072022.txt';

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


returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
                                                           'pDimension', dimRef,
                                                           'pPrevAttr', '',
                                                           'pAttribute', 'Name',
                                                           'pAttributeType', 'A',
                                                           'pDebug', 1);
#==========
# Adding 'Goal Type' attribute as Text that hold Strategic Goal Type


returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
                                                           'pDimension', dimRef,
                                                           'pPrevAttr', '',
                                                           'pAttribute', 'Goal Type',
                                                           'pAttributeType', 'S',
                                                           'pDebug', 1);
#==========
# Adding  'Spending Type' attribute as Text that hold Spending Type

returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
                                                           'pDimension', dimRef,
                                                           'pPrevAttr', '',
                                                           'pAttribute', 'Spending Type',
                                                           'pAttributeType', 'S',
                                                           'pDebug', 1);
#==========
# Adding  'Program Type' attribute as Text that hold Spending Type

returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
                                                           'pDimension', dimRef,
                                                           'pPrevAttr', '',
                                                           'pAttribute', 'Program Type',
                                                           'pAttributeType', 'S',
                                                           'pDebug', 1);
#==========
# Adding  'Digital' attribute as Text that hold if the program is digital or not

returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
                                                           'pDimension', dimRef,
                                                           'pPrevAttr', '',
                                                           'pAttribute', 'Digital',
                                                           'pAttributeType', 'S',
                                                           'pDebug', 1);


573,49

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
EndIf;

If ( sChild @<> 'Dep -' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;


######## Adding Programs Only appropriate parent
sChild = '';
sParent = '';

If (TRIM(GoalType) @= 'الإيرادات' );
    sParent=  'Dep - ' | TRIM(DepartmentNumber);
EndIf;


sChild = vProgramYear| ' - ' | TRIM(DepartmentNumber) | ' - ' | TRIM(ProgramNumber);


If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;

574,68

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
EndIf;

#==============
# Department level
sElem =  'Dep - ' | TRIM(DepartmentNumber);
sName = TRIM(DepartmentName);
IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sName, dimRef, sElem, 'Name');
ENDIF;

#=============
# Program level
sElem = vProgramYear| ' - ' |TRIM(DepartmentNumber) | ' - ' | TRIM(ProgramNumber)  ;

If(TRIM(GoalType) @<> 'هدف استراتيجي رئيسي - د');
      sName = vProgramYear| ' - ' |TRIM(DepartmentNumber) | ' - ' |  TRIM(ProgramName) ;
Else;
      sName = TRIM(ProgramName) ;
EndIf;

If (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sName, dimRef, sElem, 'Name');
EndIf;

#=====================
# Adding Goal Type attribute to Program Level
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
