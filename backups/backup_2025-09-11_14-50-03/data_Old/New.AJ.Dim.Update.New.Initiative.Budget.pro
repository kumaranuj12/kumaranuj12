601,100
602,"New.AJ.Dim.Update.New.Initiative.Budget"
562,"CHARACTERDELIMITED"
586,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\ProgramBudget22072022.txt"
585,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\ProgramBudget22072022.txt"
564,
565,"i_aKjfIg6aZP\vrz>o>SflZ<5\>;;pHS<8@PVS=U5[d^Tk:k4w4wTPZ5so4>ir28oPKhqDF7skbNxBbXlw>FN<2PX[ATDxE7_]\r;8OFLs\nW5LEKB4F4fqLYjr1UvNij6dQ3cndvEjnAbcS5;<IezWHgf2CL8sBNt[iZ2Wb>]zrhNirndeVUB3:\1S2cPAc>;KGjgZX"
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
560,2
pRunMode
pYear
561,2
1
2
590,2
pRunMode,1
pYear,"2023"
637,2
pRunMode,"Enter 1 for Development or 2 for Production"
pYear,"Enter the year which needs to be updated"
577,14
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
vProgramYear
578,14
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
2
579,14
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
14
580,14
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
0
581,14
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
VarType=32ColType=827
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

dimRef = 'New Initiative Budget';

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
573,140

#****Begin: Generated Statements***
#****End: Generated Statements****


#================================================================
# This process update the elment inside the Initiative - Budget dimension
#================================================================


# Adding All Departments consolidation element if not exist

sElement = 'All Years';

If ( DIMIX ( dimRef , sElement ) = 0 );
    DIMENSIONELEMENTINSERT ( dimRef , ' ' , sElement , 'N' );
EndIf;

# Adding Year consolidation element if not exist

sYear = pYear;

If ( DIMIX ( dimRef , sYear ) = 0 );
    DIMENSIONELEMENTINSERT ( dimRef , ' ' , sYear , 'N' );
    DimensionElementComponentAdd(dimRef, sElement,sYear, 1);
EndIf;


##### Adding department level elements

sParent = pYear;
sChild =  vProgramYear| ' - ' |'Dep - ' | TRIM(DepartmentNumber);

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

sParent = vProgramYear| ' - ' |'Dep - ' | TRIM(DepartmentNumber) ;

If ( TRIM(Digital) @= 'رقمية' & TRIM( ProgramType ) @= 'مبادرة' );
    sChild = vProgramYear| ' - ' |'Digital - ' | TRIM(DepartmentNumber)   ;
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

sParent = vProgramYear| ' - ' |'Dep - ' | TRIM(DepartmentNumber);


If (TRIM(ProgramType) @= 'مبادرة' &  TRIM(Digital) @= 'غير رقمية' );
    sChild = vProgramYear| ' - ' |TRIM(GoalNumber) ;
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


    sParent = vProgramYear| ' - ' |'Digital - ' | TRIM( DepartmentNumber );


If (TRIM(Digital) @= 'رقمية' & TRIM(ProgramType) @= 'مبادرة' );
    sChild = vProgramYear| ' - ' |'Digital - ' | TRIM(GoalNumber);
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
       sParent =  vProgramYear| ' - ' |'Digital - ' | TRIM(GoalNumber);
ElseIf (TRIM(Digital) @= 'غير رقمية' );
       sParent= vProgramYear| ' - ' |TRIM(GoalNumber);
EndIf;

If ( TRIM(ProgramType) @= 'مبادرة' );
      sChild = vProgramYear| ' - ' | TRIM(DepartmentNumber) | ' - ' | TRIM(ProgramNumber);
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

sElem = 'All Years';
sName = 'جميع السنوات';
If (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sName, dimRef, sElem, 'Name');
EndIf;

#==============
# Department level
sElem =  vProgramYear| ' - ' |'Dep - ' | TRIM(DepartmentNumber);
sName = vProgramYear| ' - ' |TRIM(DepartmentName);
IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sName, dimRef, sElem, 'Name');
ENDIF;

#==============
# Digital Department program level
sElem =  vProgramYear| ' - ' |'Digital - ' | TRIM(DepartmentNumber);
sName = 'البرامج الرقمية - ' |vProgramYear| ' - ' |TRIM(DepartmentName);
IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sName, dimRef, sElem, 'Name');
ENDIF;


#==============
# Goal level

sElem = TRIM(GoalNumber) ;
sName = '';

If (TRIM(GoalType) @= 'هدف استراتيجي رئيسي - د' ) ;
    sName = vProgramYear| ' - ' |TRIM(GoalName);
Else;
    sName = vProgramYear| ' - ' |TRIM(GoalNumber) | ' - ' | TRIM(GoalName);
EndIf; 

IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sName, dimRef, sElem, 'Name');
ENDIF;

#==============
# Digital level

If (TRIM(Digital) @= 'رقمية' & TRIM(GoalType) @= 'هدف استراتيجي رئيسي - د' );
    sElem = vProgramYear| ' - ' |'Digital - ' | TRIM(GoalNumber);
    sName = vProgramYear| ' - ' |TRIM(Digital) | ' - ' | TRIM(GoalName);
Elseif (TRIM(Digital) @= 'رقمية' & TRIM(GoalType) @= 'هدف مساند - د' );
    sElem =vProgramYear| ' - ' |'Digital - ' | TRIM(GoalNumber);
    sName = vProgramYear| ' - ' |TRIM(GoalNumber) | ' - ' | TRIM(Digital) | ' - ' | TRIM(GoalName);
EndIf;

IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sName, dimRef, sElem, 'Name');
ENDIF;

#=============
# Program level
sElem = vProgramYear| ' - ' | TRIM(DepartmentNumber) | ' - ' | TRIM(ProgramNumber);

If(TRIM(GoalType) @<> 'هدف استراتيجي رئيسي - د');
      sName = vProgramYear| ' - ' | TRIM(DepartmentNumber) | ' - ' |  TRIM(ProgramName) ;
Else;
      sName = vProgramYear| ' - ' | TRIM(ProgramName) ;
EndIf;

If (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sName, dimRef, sElem, 'Name');
EndIf;


#####################
# Attributes Filling

sElem =  vProgramYear| ' - ' |TRIM ( DepartmentNumber ) | ' - ' | TRIM(ProgramNumber) ;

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

sElem =   'All Years';
sAttr = 'All' ;
IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS ( 'Department' , dimRef, sElem, 'Level');
ENDIF;

#==============
# Department level

sElem =  vProgramYear| ' - ' |'Dep - ' | TRIM(DepartmentNumber);

IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS ( 'Department' , dimRef, sElem, 'Level');
ENDIF;

#==============
# Digital Department level

sElem =  vProgramYear| ' - ' |'Digital - ' | TRIM(DepartmentNumber);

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
    sElem = vProgramYear| ' - ' |'Digital - ' | TRIM(GoalNumber);
Elseif (TRIM(Digital) @= 'رقمية' & TRIM(GoalType) @= 'هدف مساند - د' );
    sElem =vProgramYear| ' - ' |'Digital - ' | TRIM(GoalNumber);
EndIf;

IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS ( 'Digital Strategy Goal' , dimRef, sElem, 'Level');
ENDIF;

#=============
# Program level

sElem = vProgramYear| ' - ' |TRIM(DepartmentNumber) | ' - ' | TRIM(ProgramNumber)  ;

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
