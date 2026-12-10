601,100
602,"Lauren.Dim.Build.Employee Budget Analysis Vacancy"
562,"ODBC"
586,"PROD"
585,"PROD"
564,"xxag_bdg"
565,"gTdmeUriOmpYO_lBnm6kYq?gV^Q_mdsntNvf0VwB]Nt5zxx5dZGX2QN<AGQxg5`4yMOf1:[M8it1GWqiwxCjB?H?aDdg^poa`BHp4Axwd5Al1Lcwuzip6\>BDSEiwezGqon<Rn_@XS0X>7K=gHuZxfsjv4;F1dPED[z_hxi=N6>nn2l::5K6VK`HVJgUWZOvxHEyHeBT"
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
566,19
(SELECT CASE WHEN department_number IN ('1301', '0301') 
           THEN '1601'
          ELSE department_number 
END as vdepartment_number, program_number as vprogram_number2,
org_code as vorg_code,employee_number as vemployee_number, employee_name as vemployee_name, grade as vgrade,
POSITION_ID as vposition, '' as VNationality, BASIC_SALAY, COMPLEMENTARY, CHILD_ALLOWANCE, WORK_ALLOWANCE, SCIENTIFIC_DEGREE,
SPECIAL_ALLOWANCE, PHONE_ALLOWANCE, PD_SPECIAL_LOCAL, OTHER_ALLOWANCE, SOCIAL, ORGANIZATION_NAME as vORGANIZATION_NAME 
FROM XXAG_IBM_PAYROLL_NEW_VACANCY
WHERE program_number NOT IN ( '0000' , '00' ))
UNION
(SELECT CASE WHEN department_number IN ('1301', '0301') 
           THEN '1601'
          ELSE department_number 
END as vdepartment_number, program_number as vprogram_number2,
org_code as vorg_code, employee_number as vemployee_number, employee_name as vemployee_name, grade as vgrade,
POSITION_ID as vposition, '' as VNationality, BASIC_SALAY, COMPLEMENTARY, CHILD_ALLOWANCE, WORK_ALLOWANCE, SCIENTIFIC_DEGREE,
SPECIAL_ALLOWANCE, PHONE_ALLOWANCE, PD_SPECIAL_LOCAL, OTHER_ALLOWANCE, SOCIAL, ORGANIZATION_NAME as vORGANIZATION_NAME 
FROM XXAG_IBM_PAYROLL_OLD_VACANCY
WHERE program_number NOT IN ( '0000' , '00' ))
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
577,19
VDEPARTMENT_NUMBER
VPROGRAM_NUMBER2
VORG_CODE
VEMPLOYEE_NUMBER
VEMPLOYEE_NAME
VGRADE
VPOSITION
VNATIONALITY
BASIC_SALAY
COMPLEMENTARY
CHILD_ALLOWANCE
WORK_ALLOWANCE
SCIENTIFIC_DEGREE
SPECIAL_ALLOWANCE
PHONE_ALLOWANCE
PD_SPECIAL_LOCAL
OTHER_ALLOWANCE
SOCIAL
VORGANIZATION_NAME
578,19
2
2
2
2
2
2
2
2
1
1
1
1
1
1
1
1
1
1
2
579,19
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
15
16
17
18
19
580,19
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
0
0
0
0
0
581,19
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
0
0
0
0
0
582,19
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=33ColType=827
VarType=33ColType=827
VarType=33ColType=827
VarType=33ColType=827
VarType=33ColType=827
VarType=33ColType=827
VarType=33ColType=827
VarType=33ColType=827
VarType=33ColType=827
VarType=33ColType=827
VarType=32ColType=827
603,0
572,6

#****Begin: Generated Statements***
#****End: Generated Statements****


DimName = 'Employee Budget Analysis';
573,42

#****Begin: Generated Statements***
#****End: Generated Statements****



Vacancies = VORG_CODE | ' - Vacancies';
IF( DimensionElementExists( DimName, VEMPLOYEE_NUMBER ) = 1);

DimensionElementDelete( DimName, VEMPLOYEE_NUMBER );

endIF;
DimensionElementInsert(DimName, '',  'All Employees' , 'N');
DimensionElementInsert(DimName, '',  VORG_CODE , 'N');
DimensionElementInsert(DimName, '',  Vacancies , 'N');
DimensionElementInsert(DimName, '',  VEMPLOYEE_NUMBER , 'N');
DimensionElementComponentAddDirect(DimName,'All Employees',VORG_CODE,1);
DimensionElementComponentAddDirect(DimName,VORG_CODE,Vacancies,1);
DimensionElementComponentAddDirect(DimName,Vacancies,VEMPLOYEE_NUMBER,1);









#


#Subst = Subst(VORG_CODE,1,4);

#ASCIIOUTPUT('E:\TM1 servers\AJDOF_Budget\Outputfiles\VacancyDimension.csv',VORG_CODE,Vacancies,Subst);
# DimensionElementInsert(DimName, '',  NewElement , 'N');

#  DimensionElementComponentAddDirect(DimName,ParentElement ,NewElement,1);


#All Employees

DimensionSortOrder (DimName, 'ByName', 'Descending','ByHierarchy', 'Ascending'); 
574,103

#****Begin: Generated Statements***
#****End: Generated Statements****


# Adding Alias attribute with arabic names

#Name Org
sName=''; 
sElem='';
sElem = TRIM(VORG_CODE);
sName =TRIM(VORGANIZATION_NAME);
IF (sElem @<> '');
     ATTRPUTS (sName, DimName, sElem, 'Name');
ENDIF;


#Name Employee
sName=''; 
sElem='';
sElem = TRIM(VEMPLOYEE_NUMBER);
sName =TRIM(VEMPLOYEE_NUMBER)|' - '|TRIM(VEMPLOYEE_Name);
IF (sElem @<> '');
     ATTRPUTS (sName, DimName, sElem, 'Name');
ENDIF;


#Name Current
sName=''; 
sElem='';
sElem = TRIM(VORG_CODE) | ' - ' | 'Vacancies' ;
sName =  TRIM(VORG_CODE) | ' - ' | 'الشواغر';
IF (sElem @<> '');
     ATTRPUTS (sName, DimName, sElem, 'Name');
ENDIF;

# Adding Alias attribute with arabic names

#Caption Org
sName=''; 
sElem='';
sElem = TRIM(VORG_CODE);
sName =TRIM(VORGANIZATION_NAME);
IF (sElem @<> '');
     ATTRPUTS (sName, DimName, sElem, 'Caption');
ENDIF;


#Caption Employee
sName=''; 
sElem='';
sElem = TRIM(VEMPLOYEE_NUMBER);
sName =TRIM(VEMPLOYEE_NUMBER)|' - '|TRIM(VEMPLOYEE_Name);
IF (sElem @<> '');
     ATTRPUTS (sName, DimName, sElem, 'Caption');
ENDIF;


#Caption Current
sName=''; 
sElem='';
sElem = TRIM(VORG_CODE) | ' - ' | 'Vacancies' ;
sName =  TRIM(VORG_CODE) | ' - ' | 'الشواغر';
IF (sElem @<> '');
     ATTRPUTS (sName, DimName, sElem, 'Caption');
ENDIF;

#Employee Position 
sName=''; 
sElem='';
sElem = TRIM(VEMPLOYEE_NUMBER);
sAttr =VPOSITION;
IF (sElem @<> '');
     ATTRPUTS ( sAttr , DimName, sElem, 'Position');
ENDIF;

#Employee Degree 
sName=''; 
sElem='';
sElem = TRIM(VEMPLOYEE_NUMBER);
sAttr =VGRADE;
IF (sElem @<> '');
     ATTRPUTS ( sAttr , DimName, sElem, 'Degree');
ENDIF;


#Employee Program
sName=''; 
sElem='';
sElem = TRIM(VEMPLOYEE_NUMBER);
sAttr = VDEPARTMENT_NUMBER | ' - ' | VPROGRAM_NUMBER2;
IF (sElem @<> '');
     ATTRPUTS ( sAttr , DimName, sElem, 'Program');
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
