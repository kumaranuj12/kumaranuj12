601,100
602,"ND.Dim.Update.Operation.Program"
562,"CHARACTERDELIMITED"
586,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\PendingInitiative07042023.txt"
585,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\PendingInitiative07042023.txt"
564,
565,"ym2:DyxTCcnd`V5YGMT?pz[\?aHZuVlCUu]RN6jt7^;>cUQdcy`NqldpYg^YClaL[o>oU@iGaUN8GxpzXIrxaoY;aircttV7s65]2>ZyppuMN29vrUd5kD]55rj<uL?92?R9Os9Pn;nYWoRBpulHFmxXGGlIhKIt]FG?\=n8meOoYE]2?z[UsIfcVdECSUv\_<3RQCm^"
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
582,14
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
IgnoredInputVarName=Emirate GoalVarType=32ColType=1165
IgnoredInputVarName=AxisVarType=32ColType=1165
VarType=32ColType=827
603,0
572,124

#****Begin: Generated Statements***
#****End: Generated Statements****

#####################################
##### Created on - 20-06-2023 ############
##### By - Anuj Kumar  ###################
##### Purpose -  This Process Update the ND Operation Program Dimension Elements and Attribute
######################

# This Process will build the Program Plan dimension hierarchies

dimRef = 'ND Operation Program';
sPdebug=0;



IF(DIMIX('}Dimensions',dimRef)=0);
	EXECUTEPROCESS('Bedrock.Dim.Create','pDimension',dimRef,'pDebug',sPdebug);
ENDIF;
# Set source file name

sFileName = 'PendingInitiative07042023.txt';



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

############ Adding two Alias attribute as Name and Caption
returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
                                                           'pDimension', dimRef,
                                                           'pPrevAttr', '',
                                                           'pAttribute', 'Name',
                                                           'pAttributeType', 'A',
                                                           'pDebug', sPdebug);

returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
                                                           'pDimension', dimRef,
                                                           'pPrevAttr', '',
                                                           'pAttribute', 'Caption',
                                                           'pAttributeType', 'A',
                                                           'pDebug', sPdebug);

#==========
# Adding 'Goal Type' attribute as Text that hold Strategic Goal Type


returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
                                                           'pDimension', dimRef,
                                                           'pPrevAttr', '',
                                                           'pAttribute', 'Goal Type',
                                                           'pAttributeType', 'S',
                                                           'pDebug', sPdebug);
#==========
# Adding  'Spending Type' attribute as Text that hold Spending Type

returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
                                                           'pDimension', dimRef,
                                                           'pPrevAttr', '',
                                                           'pAttribute', 'Spending Type',
                                                           'pAttributeType', 'S',
                                                           'pDebug', sPdebug);
#==========
# Adding  'Program Type' attribute as Text that hold Spending Type

returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
                                                           'pDimension', dimRef,
                                                           'pPrevAttr', '',
                                                           'pAttribute', 'Program Type',
                                                           'pAttributeType', 'S',
                                                           'pDebug', sPdebug);
#==========
# Adding  'Digital' attribute as Text that hold if the program is digital or not

returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
                                                           'pDimension', dimRef,
                                                           'pPrevAttr', '',
                                                           'pAttribute', 'Digital',
                                                           'pAttributeType', 'S',
                                                           'pDebug',sPdebug);

returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
                                                           'pDimension', dimRef,
                                                           'pPrevAttr', '',
                                                           'pAttribute', 'Department',
                                                           'pAttributeType', 'S',
                                                           'pDebug',sPdebug);

returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
                                                           'pDimension', dimRef,
                                                           'pPrevAttr', '',
                                                           'pAttribute', 'Level',
                                                           'pAttributeType', 'S',
                                                           'pDebug',sPdebug);
######## Program Year
returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
                                                           'pDimension', dimRef,
                                                           'pPrevAttr', 'Name',
                                                           'pAttribute', 'Program Year',
                                                           'pAttributeType', 'S',
                                                           'pDebug',sPdebug);


573,144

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
sChild =  'Dep - '|TRIM(DepartmentNumber);

If ( DIMIX ( dimRef , sChild ) = 0 & sChild  @<> 'Dep -' );
	DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );
ElseIf ( DIMIX ( dimRef , sChild ) <> 0 & sChild @<> '' );
	DimensionElementComponentDelete ( dimRef , ELPAR ( dimRef , sChild , 1 ) , sChild );
EndIf;

If ( sChild @<> 'Dep - ' &  sParent @<> '' );
	DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;

######## Add Dep - Digital Deparment Hiearcy

sChild ='';
sParent = 'Dep - ' | TRIM(DepartmentNumber) ;
If ( TRIM(Digital) @= 'رقمية' & TRIM( ProgramType ) @= 'عملية تشغيلية' );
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

######## Add Digital-dep - Digital Goal

sChild ='';
sParent = 'Digital - ' | TRIM(DepartmentNumber) ;
If ( TRIM(Digital) @= 'رقمية' & TRIM( ProgramType ) @= 'عملية تشغيلية' );
    sChild = 'Digital - ' | TRIM(GoalNumber)   ;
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


######## Add Digital - Program Hiearcy

sChild ='';
sParent = 'Digital - ' | TRIM(GoalNumber);

If ( TRIM(Digital) @= 'رقمية' & TRIM( ProgramType ) @= 'عملية تشغيلية' );
    sChild = vProgramYear|' - '|TRIM(DepartmentNumber)|' - '|TRIM(ProgramNumber);
Else;
    sChild = '';
EndIf; 

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );
ElseIf ( DIMIX ( dimRef , sChild ) <> 0 & sChild @<> '' );
   DimensionElementComponentDelete ( dimRef , ELPAR ( dimRef , sChild , 1 ) , sChild );
EndIf;
If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;

##### Adding Goal Level elements

sChild ='';
sParent = 'Dep - ' | TRIM(DepartmentNumber);
# Goal Type @= 'الإيرادات' don't add level element

If (TRIM(GoalType) @= 'الإيرادات'  % TRIM( ProgramType ) @<> 'عملية تشغيلية' );
    sChild = '';
ElseIf ( TRIM(Digital) @= 'غير رقمية'  );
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


######## Adding Programs for appropriate parent
sChild = '';
sParent = '';

If ( TRIM(Digital) @= 'رقمية'  );
       sParent =  'Digital - ' | TRIM(GoalNumber);
ElseIf (TRIM(Digital) @= 'غير رقمية' & TRIM(GoalType) @<>  'الإيرادات' );
       sParent= TRIM(GoalNumber);
ElseIf ( TRIM(GoalType) @= 'الإيرادات' );
       sParent = '';
EndIf;

If ( TRIM(ProgramType) @= 'عملية تشغيلية' );
      sChild = vProgramYear|' - '|TRIM(DepartmentNumber) | ' - ' | TRIM(ProgramNumber);
EndIf;

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );

ElseIf ( DIMIX ( dimRef , sChild ) <> 0 & sChild @<> '' );
   DimensionElementComponentDelete ( dimRef , ELPAR ( dimRef , sChild , 1 ) , sChild );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;


574,164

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
     ATTRPUTS (sElem, dimRef, sElem, 'Caption');
ENDIF;

#==============
# Digital Department 
sElem =  'Digital - ' | TRIM(DepartmentNumber);
sName = TRIM(Digital) | ' - ' | TRIM(DepartmentName);
#sName = 'البرامج الرقمية - ' | TRIM(DepartmentName);

IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sName, dimRef, sElem, 'Name');
     ATTRPUTS (sElem, dimRef, sElem, 'Caption');
ENDIF;
#==============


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
     ATTRPUTS (sElem, dimRef, sElem, 'Caption');
ENDIF;
########################### Digital Closed

#==============
# Goal level
sElem = TRIM(GoalNumber) ;
sName = TRIM(GoalNumber) | ' - ' | TRIM(GoalName);
IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sName, dimRef, sElem, 'Name');
     ATTRPUTS (sElem, dimRef, sElem, 'Caption');
ENDIF;

#=============
# Program level Alias Name and Caption
sElem = vProgramYear|' - '|TRIM(DepartmentNumber) | ' - ' | TRIM(ProgramNumber);
sName = vProgramYear|' - '|TRIM(DepartmentNumber) | ' - ' |  TRIM(ProgramName) ;
IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS (sName, dimRef, sElem, 'Name');
     ATTRPUTS (sName, dimRef, sElem, 'Caption');
ENDIF;


# Anuj Kumar - 06-20-2023===================================================================
# #######   Adding  all elements as text attribute (Dearpment,Level,Goal Type,Spending Type,Program Year)

#==============
# All level

sElem =   'All Departments';
sAttr = 'All' ;
IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS ( 'Department' , dimRef, sElem, 'Level');
ENDIF;

#==============
# Department level and Deparment Attribute

sElem =  'Dep - ' | TRIM(DepartmentNumber);
sAttr = TRIM(DepartmentNumber);
IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS ( sAttr , dimRef, sElem, 'Department');
     ATTRPUTS ( 'Department' , dimRef, sElem, 'Level');
ENDIF;

#==============
# Digital Department level Updating Deparment and Level Attribute

sElem =  'Digital - ' | TRIM(DepartmentNumber);
sAttr = TRIM(DepartmentNumber);
IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS ( sAttr , dimRef, sElem, 'Department');
     ATTRPUTS ( 'Digital Programs' , dimRef, sElem, 'Level');
ENDIF;

#==============
# Goal level Updating Department and Level and Attribute

sElem = TRIM(GoalNumber) ;
sAttr = TRIM(DepartmentNumber);

IF (DIMIX ( dimRef , sElem ) <> 0);
     ATTRPUTS ( sAttr , dimRef, sElem, 'Department');
     ATTRPUTS ( 'Strategy Goal' , dimRef, sElem, 'Level');
ENDIF;

#==============
# Digital -Goal level Updating Department and Level Attribute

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
# Program level at Leaf Level updateing Department and Level Attribute and Name and Caption

sElem = vProgramYear|' - '|TRIM(DepartmentNumber) | ' - ' | TRIM(ProgramNumber)  ;
sAttDig =  TRIM(Digital) ;
aAttr = TRIM(DepartmentNumber);
sAtProYr= TRIM(vProgramYear) ;
sAttProg =  TRIM(ProgramType) ;
sAttSpe =  TRIM(SpendingType) ;
sAttrGoal = TRIM(GoalType) ;


If (DIMIX ( dimRef , sElem ) <> 0);
	ATTRPUTS ( sAttr , dimRef, sElem, 'Department' );
	ATTRPUTS ( sAttDig , dimRef, sElem,  'Digital');
	ATTRPUTS ( 'Program' , dimRef, sElem, 'Level');
	ATTRPUTS (sAttProg, dimRef, sElem, 'Program Type');
	ATTRPUTS (sAtProYr, dimRef, sElem, 'Program Year');
	ATTRPUTS (sAttSpe, dimRef, sElem, 'Spending Type');
	ATTRPUTS (sAttrGoal, dimRef, sElem, 'Goal Type');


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
