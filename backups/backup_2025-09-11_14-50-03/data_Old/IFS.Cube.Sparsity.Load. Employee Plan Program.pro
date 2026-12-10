601,100
602,"IFS.Cube.Sparsity.Load. Employee Plan Program"
562,"ODBC"
586,"DOF"
585,"DOF"
564,"xxag_bdg"
565,"nua9QLh>2H4LuYiY>xXA8VzcxfQWWYjn[yMqse[hk;07B}8mSS`;N>8ZwzZc`rk4]tYaQbccBsBHSqVlV8]]HwCyfKfWMm=;_sxn:[IjrG?n93`glnQ225zO;sK27fUAb61UEHzaAh>x3lZg:EALjggRLSIa4FdsBjZ;Scq;zyTWbb`[=GkwJN=rk2Q_CV_v8uxFsC7G"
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
566,8
Select CASE WHEN department_number IN ('1301', '0301') 
           THEN '1601'
          ELSE department_number 
END  as vdepartment_number ,
program_number as vprogram_number2,
employee_number as vemployee_number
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
560,1
pPlan
561,1
2
590,1
pPlan,"Plan 2022"
637,1
pPlan,""
577,3
VDEPARTMENT_NUMBER
VPROGRAM_NUMBER2
VEMPLOYEE_NUMBER
578,3
2
2
2
579,3
1
2
3
580,3
0
0
0
581,3
0
0
0
582,3
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,51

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

#===============

# Turn off Log Changes

CubeName = 'Payroll Plan Security' ;

OriginalLog= CubeGetLogChanges(CubeName);
CubeSetLogChanges(CubeName, 0);


#====================================================

# Zeroout Old data

Retrunresult = ExecuteProcess ( 'Bedrock.Cube.Data.Clear' , 
                                                    'pCube' , CubeName ,
                                                    'pView' , 'zeroOut' ,
                                                    'pFilter' , 'Plan: ' | pPlan );

573,6

#****Begin: Generated Statements***
#****End: Generated Statements****



574,13

#****Begin: Generated Statements***
#****End: Generated Statements****

sProgram = VDEPARTMENT_NUMBER | ' - ' | VPROGRAM_NUMBER2 ;

CELLPUTN(1 , CubeName , pPlan , sProgram , VEMPLOYEE_NUMBER , 'Value' );

#CELLPUTS('جيد' , 'Payroll Plan', pPlan , sProgram , VEMPLOYEE_NUMBER , 'Performance Assesment');




575,8

#****Begin: Generated Statements***
#****End: Generated Statements****

#===================
# Turn cube logging on

CubeSetLogChanges ( CubeName , OriginalLog ) ;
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
