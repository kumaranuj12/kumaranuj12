601,100
602,"Nationality Update"
562,"ODBC"
586,"BDG_101"
585,"BDG_101"
564,"bdg_101"
565,"l5gw@i]W\Y88hSxf3fhjUaA>xcYovDj:Qr64hJCi>AgIki4v2QOBfyJw3uqxAx6QDrN`G\Lz:K?;K1FCzIKzSv;qQ;9LY@j2dFsz[5mp7kG3Gu[Oj?>hKf8R49>nAr8\Mvo:^;@UOiR93bvVupNEDQE[sW4::qo[_oB8yl8140`R=PngnAker58_;acaH8ajrH_YE8SF"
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
from XXAG_IBM_HR_EMP_V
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
vdepartment_number
vdepartment_name
vprogram_number2
vorg_code
vemployee_number
vgrade
vposition
vORG_DESCRIPTION
vEMPLOYEE_NAME
VNationality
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
572,36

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
573,71

#****Begin: Generated Statements***
#****End: Generated Statements****

#****Begin: Generated Statements***
#****End: Generated Statements****

# Adding  All Employees consolidation element if not exist

sElement = 'All Employees';

If ( DIMIX ( dimRef , sElement ) = 0 );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sElement , 'N' );
EndIf;


######## Adding Org level
sParent =  'All Employees';
sChild = TRIM(VORG_CODE);

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;


######### Adding Current or Vacancies level
sParent = TRIM(VORG_CODE);
sChild = TRIM(VORG_CODE) | ' - ' | 'Current';

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;


######### Adding Emp 
sParent = TRIM(VORG_CODE) | ' - ' | 'Current' ;
sChild = TRIM(VEMPLOYEE_NUMBER);

sProgram =  VDEPARTMENT_NUMBER | ' - ' | VPROGRAM_NUMBER2;
sYear = CELLGETS ( 'cGeneral Settings' , 'Current Year' , 'Value' );


#==MKamal0410290181356
# Assign 1 for sparisty to the new employee before setting default values
    CELLPUTN ( 1 , 'Payroll Budget Version Security' ,  sProgram , sChild , sYear , 'Actual' ,'Value' );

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
    CELLPUTS ( sNationality , 'Payroll Actual For Analysis' , sProgram ,  sChild , sYear , sMonth ,'Nationality' );


#=========


574,7

#****Begin: Generated Statements***
#****End: Generated Statements****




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
