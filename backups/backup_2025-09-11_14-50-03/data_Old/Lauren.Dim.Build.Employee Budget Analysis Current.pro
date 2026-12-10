601,100
602,"Lauren.Dim.Build.Employee Budget Analysis Current"
562,"ODBC"
586,"PROD"
585,"PROD"
564,"xxag_bdg"
565,"g^7LTU`i<UDar@:xzd_fTHpbD9bP<F^5QGkOaVCitNQ6\rXUAbjK8@T:z@r7AGc42oFgASi2HAeKAACk;l[HWvH7fL`gS_NMMxeS]ruFmZh`N\cGN\6J\mt]iyymb`cveir`f:uLh:?dp=9``0@GnQ?eKI=y`FltMGMvaWt[HKG^db]gGrXopvT;xfhOvV_{h0slt2ME"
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
566,18
Select 
CASE WHEN department_number IN ('1301', '0301') 
           THEN '1601'
          ELSE department_number 
END as vdepartment_number ,department_name as vdepartment_name ,
program_number as vprogram_number2,
org_code as vorg_code,
employee_number as vemployee_number,
grade as vgrade,
position as vposition,
SUBSTR(ORG_DESCRIPTION, 4 , LENGTH(ORG_DESCRIPTION)) as vORG_DESCRIPTION,
EMPLOYEE_NAME as vEMPLOYEE_NAME,
CASE WHEN NATIONALITY = 'الإمارات العربية المتحدة'
          THEN 'مواطن' 
     ELSE 'وافد'
END as VNationality
from XXAG_IBM_HR_CURR_EMP
WHERE program_number NOT IN ( '0000' , '00' )
567,","
588,"."
589,","
568,""""
570,
571,
569,0
592,0
599,1000
560,0
561,0
590,0
637,0
577,10
VDEPARTMENT_NUMBER
VDEPARTMENT_NAME
VPROGRAM_NUMBER2
VORG_CODE
VEMPLOYEE_NUMBER
VGRADE
VPOSITION
VORG_DESCRIPTION
VEMPLOYEE_NAME
VNATIONALITY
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
582,10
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
603,0
572,6

#****Begin: Generated Statements***
#****End: Generated Statements****


DimName = 'Employee Budget Analysis';
573,40

#****Begin: Generated Statements***
#****End: Generated Statements****

Current = VORG_CODE | ' - Current';
IF( DimensionElementExists( DimName, VEMPLOYEE_NUMBER ) = 1);

DimensionElementDelete( DimName, VEMPLOYEE_NUMBER );

endIF;
DimensionElementInsert(DimName, '',  'All Employees' , 'N');
DimensionElementInsert(DimName, '',  VORG_CODE , 'N');
DimensionElementInsert(DimName, '',  Current , 'N');
DimensionElementInsert(DimName, '',  VEMPLOYEE_NUMBER , 'N');
DimensionElementComponentAddDirect(DimName,'All Employees',VORG_CODE,1);
DimensionElementComponentAddDirect(DimName,VORG_CODE,Current,1);
DimensionElementComponentAddDirect(DimName,Current,VEMPLOYEE_NUMBER,1);









#


#Subst = Subst(VORG_CODE,1,4);

#ASCIIOUTPUT('E:\TM1 servers\AJDOF_Budget\Outputfiles\VacancyDimension.csv',VORG_CODE,Vacancies,Subst);
# DimensionElementInsert(DimName, '',  NewElement , 'N');

#  DimensionElementComponentAddDirect(DimName,ParentElement ,NewElement,1);


#All Employees

DimensionSortOrder (DimName, 'ByName', 'Descending','ByHierarchy', 'Ascending'); 
574,113

#****Begin: Generated Statements***
#****End: Generated Statements****




# Adding Alias attribute with arabic names

sElem = 'All Employees';
sName = 'جميع الموظفين';
If (sElem @<> '');
     ATTRPUTS (sName,  DimName,sElem, 'Name');
EndIf;
#Name Employee
sName=''; 
sElem='';
sElem = TRIM(VEMPLOYEE_NUMBER);
sName =TRIM(VEMPLOYEE_NUMBER)|' - '|TRIM(VEMPLOYEE_Name);
IF (sElem @<> '');
     ATTRPUTS (sName,  DimName,sElem, 'Name');
ENDIF;

#Name Org
sName=''; 
sElem='';
sElem =TRIM(VORG_CODE) ;
sName = TRIM(VORG_CODE) | ' - ' | VORG_DESCRIPTION;
IF (sElem @<> '');
     ATTRPUTS (sName, DimName,sElem, 'Name');
ENDIF;

#Caption Current
sName=''; 
sElem='';
sElem = TRIM(VORG_CODE) | ' - ' | 'Current' ;
sName =  TRIM(VORG_CODE) | ' - ' | 'الموظفيين الحاليين';
IF (sElem @<> '');
     ATTRPUTS (sName,  DimName,sElem, 'Name');
ENDIF;

# Adding Alias attribute with arabic Caption

sElem = 'All Employees';
sName = 'جميع الموظفين';
If (sElem @<> '');
     ATTRPUTS (sName,  DimName,sElem, 'Caption');
EndIf;
#Name Employee
sName=''; 
sElem='';
sElem = TRIM(VEMPLOYEE_NUMBER);
sName =TRIM(VEMPLOYEE_NUMBER)|' - '|TRIM(VEMPLOYEE_Name);
IF (sElem @<> '');
     ATTRPUTS (sName,  DimName,sElem, 'Caption');
ENDIF;

#Caption Org
sName=''; 
sElem='';
sElem =TRIM(VORG_CODE) ;
sName = TRIM(VORG_CODE) | ' - ' | VORG_DESCRIPTION;
IF (sElem @<> '');
     ATTRPUTS (sName, DimName,sElem, 'Caption');
ENDIF;

#Name Current
sName=''; 
sElem='';
sElem = TRIM(VORG_CODE) | ' - ' | 'Current' ;
sName =  TRIM(VORG_CODE) | ' - ' | 'الموظفيين الحاليين';
IF (sElem @<> '');
     ATTRPUTS (sName,  DimName,sElem, 'Caption');
ENDIF;



#Employee Position 
sName=''; 
sElem='';
sElem = TRIM(VEMPLOYEE_NUMBER);
sAttr =VPOSITION;
IF (sElem @<> '');
     ATTRPUTS ( sAttr ,  DimName,sElem, 'Position');
ENDIF;

#Employee Degree 
sName=''; 
sElem='';
sElem = TRIM(VEMPLOYEE_NUMBER);
sAttr =VGRADE;
IF (sElem @<> '');
     ATTRPUTS ( sAttr ,  DimName,sElem, 'Degree');
ENDIF;

#Employee Program
sName=''; 
sElem='';
sElem = TRIM(VEMPLOYEE_NUMBER);
sAttr = VDEPARTMENT_NUMBER | ' - ' | VPROGRAM_NUMBER2;
IF (sElem @<> '');
     ATTRPUTS ( sAttr ,  DimName,sElem, 'Program');
ENDIF;


#Employee Nationality
sName=''; 
sElem='';
sElem = TRIM(VEMPLOYEE_NUMBER);
sAttr = VNATIONALITY;
IF (sElem @<> '');
     ATTRPUTS ( sAttr ,  DimName,sElem, 'Nationality');
ENDIF;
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
