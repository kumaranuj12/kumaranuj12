601,100
602,"AJ.Dim.Build.Actual.Employee - Budget.Vacancies"
562,"ODBC"
586,"PROD"
585,"PROD"
564,"xxag_bdg"
565,"y2`^CWOq6LEt8f0S7;c7:a3X\iNvP?_<e^Mn3kzH3KYSOzH@bxLSAqLlK`JGbJnTl^HjaPkVobv20k]Hv_mm>Okv@De7wmL2x5bNzfI^x8zwWvcGlSA:3Q9t_iYJvvEgLiM;21<vLiggOhT:vB0i@?cH<im[ANrV\08DiUNzD1R5`bcYdyzSfO\QltzsNY_r8BKX<?Pu"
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
vBASIC_SALAY
vCOMPLEMENTARY
vCHILD_ALLOWANCE
vWORK_ALLOWANCE
vSCIENTIFIC_DEGREE
vSPECIAL_ALLOWANCE
vPHONE_ALLOWANCE
vPD_SPECIAL_LOCAL
vOTHER_ALLOWANCE
vSOCIAL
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
572,42

#****Begin: Generated Statements***
#****End: Generated Statements****


#================================ Open ODBC Connection =========================#

# Get server type configuration

  sServerType =    CellGetS( 'cGeneral Settings', 'Server type', 'Value' );

# Check RunMode if Development 1 or Production 2 to retrive server name
   
   If ( sServerType @= 'Dev' );
       sODBCname = CellGetS( 'cDB Configuration', 'Development', 'Import', 'ODBC Name' );
       sUser = CellGetS( 'cDB Configuration', 'Development', 'Import', 'User' );
       sPassword = CellGetS( 'cDB Configuration', 'Development', 'Import', 'Password' );

   ElseIf ( sServerType @= 'Prod' );
       sODBCname = CellGetS( 'cDB Configuration', 'Production', 'Import', 'ODBC Name' );
       sUser = CellGetS( 'cDB Configuration', 'Production', 'Import', 'User' );
       sPassword = CellGetS( 'cDB Configuration', 'Production', 'Import', 'Password' );
   Else;
       ProcessQuit;
   EndIf;

DataSourceType= 'ODBC' ; 
DataSourceNameForServer = sODBCname ;
DatasourceUserName = sUser  ; 
DatasourcePassword = sPassword ;

#========================================================================================#

# This Process will build the Asset Type dimension hierarchies

dimRef = 'Employee - Budget';


#Sparsity Cube
CubeName = 'Payroll Budget Security' ;


573,81

#****Begin: Generated Statements***
#****End: Generated Statements****

#****Begin: Generated Statements***
#****End: Generated Statements****


#### Adding Org level if not exist
sParent = 'All Employees';
sChild = TRIM(VORG_CODE);

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;

#### Adding Vacancies level
sParent = TRIM(VORG_CODE);
sChild = TRIM(VORG_CODE) | ' - ' | 'Vacancies';

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;



#### Adding Emp 
sParent = TRIM(VORG_CODE) | ' - ' | 'Vacancies' ;
sChild = TRIM(VEMPLOYEE_NUMBER);

sProgram =  VDEPARTMENT_NUMBER | ' - ' | VPROGRAM_NUMBER2;
sYear = CELLGETS ( 'cGeneral Settings' , 'Current Year' , 'Value' );

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
#    Returnresult = ExecuteProcess ( 'Bedrock.Dim.Element.Create' ,
#                                                        'pDimension', dimRef,
#                                                        'pElement' , sChild ,
#                                                        'pElementType' , 'N' );

#EDITED BY RAQUEEN HENDRIQUES ON 21102019

 DimensionElementInsert(dimRef, '', sChild,'N');


#==MKamal0410290181414
# Assign 1 for sparisty to the new employee before setting default values
    CELLPUTN ( 1 , 'Payroll Budget Version Security' , sProgram , sChild, sYear, 'Actual' ,'Value' );

#=========
# Eissa
# 20190128
# Ticket 131
#  Nationality may be changed over time
#  Add nationality as measure

    sMonth = CELLGETS ( 'cGeneral Settings' , 'Last Actual Month' , 'Value' );
    sNationality = TRIM (VNationality);
    CELLPUTS ( sNationality , 'Payroll Actual' ,  sChild , sYear , sMonth ,'Nationality' );
    CELLPUTS ( sNationality , 'Payroll Actual Analysis' , sProgram ,  sChild , sYear , sMonth ,'Nationality' );

#=========

# If Element exists, Delete the parent child relation
Else ;
     sOldParent = ElPAR( dimRef , sChild , 1 );
     DimensionElementComponentDelete ( dimRef , sOldParent , sChild );
EndIf;


If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;

574,79

#****Begin: Generated Statements***
#****End: Generated Statements****


# Adding Alias attribute with arabic names

#Name Org
sName=''; 
sElem='';
sElem = TRIM(VORG_CODE);
sName =TRIM(VORGANIZATION_NAME);
IF (sElem @<> '');
     ATTRPUTS (sName, dimRef, sElem, 'Name');
ENDIF;


#Name Employee
sName=''; 
sElem='';
sElem = TRIM(VEMPLOYEE_NUMBER);
sName =TRIM(VEMPLOYEE_NUMBER)|' - '|TRIM(VEMPLOYEE_Name);
IF (sElem @<> '');
     ATTRPUTS (sName, dimRef, sElem, 'Name');
ENDIF;

#Name Current
sName=''; 
sElem='';
sElem = TRIM(VORG_CODE) | ' - ' | 'Vacancies' ;
sName =  TRIM(VORG_CODE) | ' - ' | 'الشواغر';
IF (sElem @<> '');
     ATTRPUTS (sName, dimRef, sElem, 'Name');
ENDIF;


#Employee Position 
sName=''; 
sElem='';
sElem = TRIM(VEMPLOYEE_NUMBER);
sAttr =VPOSITION;
IF (sElem @<> '');
     ATTRPUTS ( sAttr , dimRef, sElem, 'Position');
ENDIF;

#Employee Degree 
sName=''; 
sElem='';
sElem = TRIM(VEMPLOYEE_NUMBER);
sAttr =VGRADE;
IF (sElem @<> '');
     ATTRPUTS ( sAttr , dimRef, sElem, 'Degree');
ENDIF;

#Employee Program
sName=''; 
sElem='';
sElem = TRIM(VEMPLOYEE_NUMBER);
sAttr = VDEPARTMENT_NUMBER | ' - ' | VPROGRAM_NUMBER2;
IF (sElem @<> '');
     ATTRPUTS ( sAttr , dimRef, sElem, 'Program');
ENDIF;

#================
# Eissa
# 20190128
# Ticket 131
#  Nationality may be changed over time
#  Add nationality as measure
#Employee Nationality
#sName=''; 
#sElem='';
#sElem = TRIM(VEMPLOYEE_NUMBER);
#sAttr =  VNationality ;
#IF (sElem @<> '');
#     ATTRPUTS ( sAttr , dimRef, sElem, 'Nationality' );
#ENDIF;
#================

575,6

#****Begin: Generated Statements***
#****End: Generated Statements****


#ExecuteProcess('Nationality Update');
576,CubeAction=1511DataAction=1503CubeLogChanges=0
930,0
638,1
804,0
1217,1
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
