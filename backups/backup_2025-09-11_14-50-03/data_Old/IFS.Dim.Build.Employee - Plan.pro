601,100
602,"IFS.Dim.Build.Employee - Plan"
562,"ODBC"
586,"DOF"
585,"DOF"
564,"xxag_bdg"
565,"tNnKX?0@f]Y^Vj\[HNZpi\Ry743jjIB\lZ_bF`mnVVklvpH[C1zL1MYJGNyjExgD^?Llq@VrC0o`\4lwY7DO5s?:fWjGH\:NqGl<1Q]K<<X3LsoGbZ7A5rH91mwe3;`^ytWa5RQ2otdYhYqrTQQK=>k0wmWdnrr=D[HfHNhn@[3]irqbM49uC5>5Y^DpCV?X<B[o2_3"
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
566,17
Select CASE WHEN department_number IN ('1301', '0301') 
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
572,93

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

# This Process will build the Employee - Plan dimension hierarchies

dimRef = 'Employee - Plan';


# Remove Parent child relation between existing elements
#======================================================

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Hierarchy.Unwind.All', 
#                                                           'pDimension', dimRef,
#                                                           'pDebug' , 0);

# Adding 'Name' attribute as Alias that hold Unique Name that concate name to code


returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
                                                           'pDimension', dimRef,
                                                           'pPrevAttr', '',
                                                           'pAttribute', 'Name',
                                                           'pAttributeType', 'A',
                                                           'pDebug', 0);

# Adding 'Position' attribute as Text that hold Employee Position


returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
                                                           'pDimension', dimRef,
                                                           'pPrevAttr', '',
                                                           'pAttribute', 'Position',
                                                           'pAttributeType', 'S',
                                                           'pDebug', 0);

# Adding 'Degree' attribute as Text that hold Employee Degree


returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
                                                           'pDimension', dimRef,
                                                           'pPrevAttr', '',
                                                           'pAttribute', 'Degree',
                                                           'pAttributeType', 'S',
                                                           'pDebug', 0);

# Adding 'Program' attribute as Text that hold Employee Program

returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
                                                           'pDimension', dimRef,
                                                           'pPrevAttr', '',
                                                           'pAttribute', 'Program',
                                                           'pAttributeType', 'S',
                                                           'pDebug', 0);

# Adding 'Nationality' attribute as Text that hold Employee Program

returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
                                                           'pDimension', dimRef,
                                                           'pPrevAttr', '',
                                                           'pAttribute', 'Nationality',
                                                           'pAttributeType', 'S',
                                                           'pDebug', 0);


573,106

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


######## Adding Current level
sParent = TRIM(VORG_CODE);
sChild = TRIM(VORG_CODE) | ' - ' | 'Current';

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );
EndIf;

If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;


######## Adding Emp 
sParent = TRIM(VORG_CODE) | ' - ' | 'Current' ;
sChild = TRIM(VEMPLOYEE_NUMBER);

# If Element exists, Delete the parent child relation
# Insert Element directly to the dimension with no need to compile
# then run the SetDefault process 

sProgram =  VDEPARTMENT_NUMBER | ' - ' | VPROGRAM_NUMBER2;
sPlan = CELLGETS ( 'cGeneral Settings' , 'Current Plan' , 'Value' );


If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );

#    DimensionElementInsertDirect ( dimRef , '' , sChild , 'N' );

    Returnresult = ExecuteProcess ( 'Bedrock.Dim.Element.Create' ,
                                                        'pDimension', dimRef,
                                                        'pElement' , sChild ,
                                                        'pElementType' , 'N' );

# Assign 1 for sparisty to the new employee before setting default values
    CELLPUTN ( 1 , 'Payroll Plan Security' , sPlan , sProgram , sChild  , 'Value' );
    
    Returnresult = ExecuteProcess ( 'IFS.Cube.Default.Payroll Plan' , 
                                                        'pPlan' , sPlan ,
                                                        'pProgram' , sProgram ,
                                                        'pEmployee' , sChild  );

#=========
# Eissa
# 20190128
# Ticket 131
#  Nationality may be changed over time
#  Add nationality as measure

#Aditya Karanjavkar
#20210607
#Change CELLGETS for sMonth for Plan2022
#Earlier -  sMonth = CELLGETS ( 'cGeneral Settings' , 'Current Month' , 'Value' );
#After Change -    sMonth = CELLGETS ( 'cGeneral Settings' , 'Last Actual Month' , 'Value' );

    sYear = CELLGETS ( 'cGeneral Settings' , 'Current Year' , 'Value' );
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

# Add the child to its current parent ( Employee to the Org.) 
If ( sChild @<> '' &  sParent @<> '' );
    DIMENSIONELEMENTCOMPONENTADD ( dimRef , sParent , sChild , 1 );
EndIf;

574,86

#****Begin: Generated Statements***
#****End: Generated Statements****


# Adding Alias attribute with arabic names

sElem = 'All Employees';
sName = 'جميع الموظفين';
If (sElem @<> '');
     ATTRPUTS (sName, dimRef, sElem, 'Name');
EndIf;
#Name Employee
sName=''; 
sElem='';
sElem = TRIM(VEMPLOYEE_NUMBER);
sName =TRIM(VEMPLOYEE_NUMBER)|' - '|TRIM(VEMPLOYEE_Name);
IF (sElem @<> '');
     ATTRPUTS (sName, dimRef, sElem, 'Name');
ENDIF;

#Name Org
sName=''; 
sElem='';
sElem =TRIM(VORG_CODE) ;
sName = TRIM(VORG_CODE) | ' - ' | VORG_DESCRIPTION;
IF (sElem @<> '');
     ATTRPUTS (sName, dimRef, sElem, 'Name');
ENDIF;

#Name Current
sName=''; 
sElem='';
sElem = TRIM(VORG_CODE) | ' - ' | 'Current' ;
sName =  TRIM(VORG_CODE) | ' - ' | 'الموظفيين الحاليين';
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
 # Add nationality as measure
#Employee Nationality
sName=''; 
sElem='';
sElem = TRIM(VEMPLOYEE_NUMBER);
sAttr =  VNationality ;
IF (sElem @<> '');
     ATTRPUTS ( sAttr , dimRef, sElem, 'Nationality' );
ENDIF;
#================




575,11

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
