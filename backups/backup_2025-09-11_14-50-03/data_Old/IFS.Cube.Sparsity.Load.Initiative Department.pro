601,100
602,"IFS.Cube.Sparsity.Load.Initiative Department"
562,"CHARACTERDELIMITED"
586,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\ProgramBudget06102021.txt"
585,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\ProgramBudget06102021.txt"
564,
565,"cz_aiLT[ETyjzZNNxfv27VY`Xl>V03?:Ov>7IPrjti:5vKu^EE6bd`N[vL0fDdC83\K<In6]ylYZ<<]boIJharugDS7wY:ZaBkC?;6AoVHt_QWRiCc><MRK_MS37;2dz1lE_VG7QdJ=\`UljYyEdViG6iZB<o\af13^I[:eG0?iE2<^7flN`ajj2OoK;L8eQIlK=yERK"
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
IgnoredInputVarName=V11VarType=32ColType=1165
IgnoredInputVarName=Emirate GoalVarType=32ColType=1165
IgnoredInputVarName=AxisVarType=32ColType=1165
IgnoredInputVarName=V14VarType=33ColType=1165
IgnoredInputVarName=V15VarType=33ColType=1165
603,0
572,44

#****Begin: Generated Statements***
#****End: Generated Statements****

# Set source file name
sFileName = 'ProgramBudget06102021.txt';

# Check RunMode if Development 1 or Production 2 to retrive server name

sRunMode = CellGets( 'cGeneral Settings' , 'Server Type' , 'Value' ); 
 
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


#===============

# Turn off Log Changes

CubeName = 'Initiative Department Security' ;

OriginalLog= CubeGetLogChanges(CubeName);

CubeSetLogChanges(CubeName, 0);


#====================================================
573,5

#****Begin: Generated Statements***
#****End: Generated Statements****


574,22

#****Begin: Generated Statements***
#****End: Generated Statements****


#==============================================================================

# Add initiative spricity
sPlan = CellGetS( 'cGeneral Settings', 'Current Plan' , 'Value' );

sDep_Digital = '';

IF (Digital@='رقمية');
   sDep_Digital = DepartmentNumber | ' - Digital';
ELSEIF  (Digital@='غير رقمية');
    sDep_Digital = DepartmentNumber | ' - Non Digital';
ENDIF;
 If ( ProgramType @= 'مبادرة' );
   sInitiative = DepartmentNumber | ' - ' | ProgramNumber;
   CellPutN(1, CubeName ,  sPlan, sDep_Digital, sInitiative , 'Value');
 EndIf;
 
575,9

#****Begin: Generated Statements***
#****End: Generated Statements****


#===================
# Return the Log Change Value to the one Before the Process

CubeSetLogChanges(CubeName, OriginalLog);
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
