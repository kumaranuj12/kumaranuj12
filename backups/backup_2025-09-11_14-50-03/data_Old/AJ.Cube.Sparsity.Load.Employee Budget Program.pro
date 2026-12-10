601,100
602,"AJ.Cube.Sparsity.Load.Employee Budget Program"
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
566,8
Select CASE WHEN department_number IN ('1301', '0301') 
           THEN '1601'
          ELSE department_number 
END as vdepartment_number ,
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
560,2
pYear
pVersion
561,2
2
2
590,2
pYear,"2023"
pVersion,"Budget"
637,2
pYear,""
pVersion,""
577,3
vdepartment_number
vprogram_number2
vemployee_number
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
572,59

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

CubeName = 'Payroll Budget Version Security' ;

#OriginalLog= CubeGetLogChanges(CubeName);
CubeSetLogChanges(CubeName, 0);


#====================================================

# Zeroout Old data

#Retrunresult = ExecuteProcess ( 'Bedrock.Cube.Data.Clear' , 
#                                                    'pCube' , CubeName ,
#                                                    'pView' , 'zeroOut' ,
#                                                    'pFilter' , 'Year: ' | pYear | ' & Version: ' | pVersion);
#






#ViewZeroOut('Payroll Budget Version Security', 'View Zero Out Current');
573,6

#****Begin: Generated Statements***
#****End: Generated Statements****



574,13

#****Begin: Generated Statements***
#****End: Generated Statements****

sProgram = VDEPARTMENT_NUMBER | ' - ' | VPROGRAM_NUMBER2 ;

CELLPUTN(1 , CubeName, sProgram , VEMPLOYEE_NUMBER  , pYear  , pVersion , 'Value' );






575,8

#****Begin: Generated Statements***
#****End: Generated Statements****

#===================
# Turn cube logging on

CubeSetLogChanges ( CubeName , 1 ) ;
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
