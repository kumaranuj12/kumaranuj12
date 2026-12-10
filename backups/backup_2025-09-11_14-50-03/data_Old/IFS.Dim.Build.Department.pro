601,100
602,"IFS.Dim.Build.Department"
562,"CHARACTERDELIMITED"
586,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\ProgramBudget27072022.txt"
585,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\ProgramBudget27072022.txt"
564,
565,"aa0dxJmcL8<1gfoYTR0XABepwR9ZTM0;8J:<e`\@BR6\twe0qg@RH@50rLg3<dc8RS0hURhq_^e8=pV3fBVrLa5Tuj4:j_RFrGtmitI@9`8nPP>@3?qZsSCzUyq_^>ovI_<ZrJZrxCwGb=d<mHLHJnp0b`=hp]U=A5eAS1gnoKpbA6v]7SJ1l4]rt3ejRELDg;5<@JxC"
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
572,23

#****Begin: Generated Statements***
#****End: Generated Statements****


DimName = 'Department';

#=====================================================
# Remove Parent child relation between existing elements
#======================================================

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Hierarchy.Unwind.All', 
#                                                           'pDimension', DimName,
#                                                           'pDebug' , 0);

##=============================
## Adding Alias attribute 'Name'

#Result = ExecuteProcess( 'Bedrock.Dim.Attr.Insert', 
#                            'pDimension', DimName, 'pPrevAttr' , '' ,
#                            'pAttribute' , 'Name' , 
#                            'pAttributeType' , 'A',
#                            'pDebug' , 1);
573,31

#****Begin: Generated Statements***
#****End: Generated Statements****

##===========================
## Adding 'All Departments' Level

sChild = 'All Departments';

If ( Dimix ( DimName, sChild) = 0);
    DimensionElementInsert(DimName, '', sChild, 'N');
EndIf;

##===========================
## Adding 'Department' Level

sParent = 'All Departments';
sChild = DepartmentNumber;

If ( Dimix ( DimName, sChild) = 0 & sChild @<> '' );
    DimensionElementInsert(DimName, '', sChild, 'N');
ElseIf ( DIMIX ( DimName , sChild ) <> 0 & sChild @<> '' );
   DimensionElementComponentDelete ( DimName, ELPAR ( DimName , sChild , 1 ) , sChild );
EndIf;

If ( sChild @<> '' & sParent @<> '' );
    DimensionElementComponentAdd(DimName, sParent , sChild , 1);
EndIf;



574,38

#****Begin: Generated Statements***
#****End: Generated Statements****

## Assign value to Alias attribute 'Name'

## 'All Departments' Alias

sElement =  'All Departments';
sAttr = 'جميع الدوائر';

AttrPutS( sAttr , DimName, sElement , 'Name');

## Department level Alias

sElement =  DepartmentNumber;
sAttr = DepartmentName;

If ( sElement @<> '' &  sAttr @<> '');
    AttrPutS( sAttr , DimName, sElement , 'Name');
EndIf;

## Digital level Alias

sElement =  DepartmentNumber ;
sAttr = DepartmentName;

If ( sElement @<> '' &  DepartmentName @<> '');
    AttrPutS( sAttr , DimName, sElement , 'Name');
EndIf;

sElement =  DepartmentNumber;
sAttr = DepartmentName;

If ( sElement @<> '' &  DepartmentName @<> '');
    AttrPutS( sAttr , DimName, sElement , 'Name');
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
