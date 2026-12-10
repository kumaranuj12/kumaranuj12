601,100
602,"IFS.Dim.Build.Initiative - Budget"
562,"CHARACTERDELIMITED"
586,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\ProgramBudget04052022.txt"
585,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\ProgramBudget04052022.txt"
564,
565,"c`\aS3spcNzHF;7Hak1<Vo\K:tRVM]y1ReP7c3<se0Klzg_v3FA57tVt<w6:[^t`Qo=_ln9NuOCSMbufBc108z_dSsWZl6nHdpkog@ZVAAIPGkmPM:Et7AG];@=@]MhHhaJZoq>dGwGv[`=u;1>>VU46[PufyyWfJGn\=fyZv6Mj>5`PN4b7a?Y3u3rm11s5^n78PINp"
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
IgnoredInputVarName=تغير الهدفVarType=32ColType=1165
IgnoredInputVarName=V15VarType=32ColType=1165
603,0
572,150

#****Begin: Generated Statements***
#****End: Generated Statements****

#===================
# Constants

cProcess = GetProcessName();
cTimeStamp = TimSt( Now, '\Y\m\d\h\i\s' );
sRandomInt = NumberToString( INT( RAND( ) * 1000 ));
cDebugFile = GetProcessErrorFileDirectory | cProcess | '.' | cTimeStamp | '.' | sRandomInt ;

  # Set debug file name
  sDebugFile = cDebugFile | '.debug';

  # Log start time
  AsciiOutput( sDebugFile, 'Process Started: ' | TimSt( Now, '\d-\m-\Y \h:\i:\s' ) );
#====================

# This Process will build the Program Plan dimension hierarchies

dimRef = 'Initiative - Budget';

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
#                                                           'pDebug', 0);
#

#==========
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
#
# Adding 'IsDigital' attribute as Text that hold 1 number for the Digital elements 

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
#                                                           'pDimension', dimRef,
#                                                           'pPrevAttr', '',
#                                                           'pAttribute', 'IsDigital' ,
#                                                           'pAttributeType', 'N',
#                                                           'pDebug', 0);


# Adding 'IsActive' attribute as Text that hold 1 number for the Active Initiatives 

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
#                                                           'pDimension', dimRef,
#                                                           'pPrevAttr', '',
#                                                           'pAttribute', 'IsActive' ,
#                                                           'pAttributeType', 'N',
#                                                           'pDebug', 0);

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
#                                                           'pDimension', dimRef,
#                                                           'pPrevAttr', '',
#                                                           'pAttribute', 'IsInitiative' ,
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
#==========
# Adding  'Level' attribute as Text that hold the Department number of all elemments

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
#                                                           'pDimension', dimRef,
#                                                           'pPrevAttr', '',
#                                                           'pAttribute', 'Level',
#                                                           'pAttributeType', 'S',
#                                                           'pDebug', 1);
#
573,131

#****Begin: Generated Statements***
#****End: Generated Statements****


#================================================================
# This process update the elment inside the Initiative - Budget dimension
#================================================================


# Adding All Departments consolidation element if not exist

sElement = 'All Departments';

If ( DIMIX ( dimRef , sElement ) = 0 );
    DIMENSIONELEMENTINSERT ( dimRef , ' ' , sElement , 'N' );
EndIf;


##### Adding department level elements

sParent = 'All Departments';
sChild =  'Dep - ' | TRIM(DepartmentNumber);

If ( TRIM( ProgramType ) @= 'مبادرة' );
   If ( DIMIX ( dimRef , sChild ) = 0 & sChild  @<> 'Dep -' );
       DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );
   EndIf;

   If ( sChild @<> 'Dep -' &  sParent @<> '' );
       DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
   EndIf;
EndIf;

##### Adding Department Digital program element

sChild ='';

sParent = 'Dep - ' | TRIM(DepartmentNumber) ;

If ( TRIM(Digital) @= 'رقمية' & TRIM( ProgramType ) @= 'مبادرة' );
    sChild = 'Digital - ' | TRIM(DepartmentNumber)   ;
Else;
    sChild = '';
EndIf; 

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'C' );
    AsciiOutput( sDebugFile, 'Element ' | sChild | ' added'  );
ElseIf ( DIMIX ( dimRef , sChild ) <> 0 & sChild @<> '' );
   DimensionElementComponentDelete ( dimRef , ELPAR ( dimRef , sChild , 1 ) , sChild );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;


##### Adding Goal Level elements

sChild ='';

sParent = 'Dep - ' | TRIM(DepartmentNumber);


If (TRIM(ProgramType) @= 'مبادرة' &  TRIM(Digital) @= 'غير رقمية' );
    sChild = TRIM(GoalNumber) ;
Else;
    sChild = '' ;
EndIf; 

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'C' );
    AsciiOutput( sDebugFile, 'Element ' | sChild | ' added'  );
ElseIf ( DIMIX ( dimRef , sChild ) <> 0 & sChild @<> '' );
   DimensionElementComponentDelete ( dimRef , ELPAR ( dimRef , sChild , 1 ) , sChild );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;

##### Adding Digital Level for digital Programs only
sChild ='';
sParent ='';


    sParent = 'Digital - ' | TRIM( DepartmentNumber );


If (TRIM(Digital) @= 'رقمية' & TRIM(ProgramType) @= 'مبادرة' );
    sChild = 'Digital - ' | TRIM(GoalNumber);
EndIf;

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );
    AsciiOutput( sDebugFile, 'Element ' | sChild | ' added'  );
ElseIf ( DIMIX ( dimRef , sChild ) <> 0 & sChild @<> '' );
   DimensionElementComponentDelete ( dimRef , ELPAR ( dimRef , sChild , 1 ) , sChild );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;

######## Adding Programs Only appropriate parent
sChild = '';
sParent = '';


If ( TRIM(Digital) @= 'رقمية'  );
       sParent =  'Digital - ' | TRIM(GoalNumber);
ElseIf (TRIM(Digital) @= 'غير رقمية' );
       sParent= TRIM(GoalNumber);
EndIf;

If ( TRIM(ProgramType) @= 'مبادرة' );
      sChild = TRIM(DepartmentNumber) | ' - ' | TRIM(ProgramNumber);
EndIf;

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );
    AsciiOutput( sDebugFile, 'Element ' | sChild | ' added'  );
ElseIf ( DIMIX ( dimRef , sChild ) <> 0 & sChild @<> '' );
   DimensionElementComponentDelete ( dimRef , ELPAR ( dimRef , sChild , 1 ) , sChild );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;

574,190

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

#==============
# Digital Department program level
sElem =  'Digital - ' | TRIM(DepartmentNumber);
sName = 'البرامج الرقمية - ' | TRIM(DepartmentName);
IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sName, dimRef, sElem, 'Name');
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
ENDIF;

#==============
# Digital level

If (TRIM(Digital) @= 'رقمية' & TRIM(GoalType) @= 'هدف استراتيجي رئيسي - د' );
    sElem = 'Digital - ' | TRIM(GoalNumber);
    sName = TRIM(Digital) | ' - ' | TRIM(GoalName);
Elseif (TRIM(Digital) @= 'رقمية' & TRIM(GoalType) @= 'هدف مساند - د' );
    sElem ='Digital - ' | TRIM(GoalNumber);
    sName = TRIM(GoalNumber) | ' - ' | TRIM(Digital) | ' - ' | TRIM(GoalName);
EndIf;

IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sName, dimRef, sElem, 'Name');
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
EndIf;


#####################
# Attributes Filling

sElem =  TRIM ( DepartmentNumber ) | ' - ' | TRIM(ProgramNumber) ;

# IsActive Attribute

If (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTN ( 1 , dimRef, sElem, 'IsActive');
EndIf;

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

IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS ( 'Department' , dimRef, sElem, 'Level');
ENDIF;

#==============
# Digital Department level

sElem =  'Digital - ' | TRIM(DepartmentNumber);

IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS ( 'Digital Programs' , dimRef, sElem, 'Level');
ENDIF;

#==============
# Goal level

sElem = TRIM(GoalNumber) ;

IF (DIMIX ( dimRef , sElem ) <> 0);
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

IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS ( 'Digital Strategy Goal' , dimRef, sElem, 'Level');
ENDIF;

#=============
# Program level

sElem = TRIM(DepartmentNumber) | ' - ' | TRIM(ProgramNumber)  ;

If (DIMIX ( dimRef , sElem ) <> 0);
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
