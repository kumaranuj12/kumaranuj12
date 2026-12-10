601,100
602,"New.AJ.Sparsity.Load.Income.Program.Activity"
562,"ODBC"
586,"PROD"
585,"PROD"
564,"xxag_bdg"
565,"dPw?i:3Y93w4jn:oU06g]f5DuzKybZ6qykR3NOTCxT4oyr8l]FUr_\EDmruPCpb4ULLeA3=>dZUKBHO]1eFlhqQlcBcgi8AfbjNvza@_Z@ucn_cgYyk=BLSBgrmb8VEk3_WKZSuJ`C]c1?=DSr@uJIrq4u7];E<5vmOY:z]UwU3HkRQl`akbDoj?4p=cdY|XiK8I9Vg"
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
566,5
SELECT 		
Activity_Name	As	vActivity_Name,
department_no	As	vDepartment_No
FROM XXAG_BUD_INTG_ACCT_ACT_HIER_V
WHERE ACCOUNT_TYPE = 'Revenue Summary'  and activity_name is not null;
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
577,2
VACTIVITY_NAME
VDEPARTMENT_NO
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
582,2
VarType=32ColType=827
VarType=32ColType=827
603,0
572,49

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

CubeName = 'New Income Program Activity Security' ;

OriginalLog= CubeGetLogChanges(CubeName);
CubeSetLogChanges(CubeName, 0);


#====================================================





573,6

#****Begin: Generated Statements***
#****End: Generated Statements****



574,14

#****Begin: Generated Statements***
#****End: Generated Statements****

sCurrentBudgetYear =    CellGetS( 'cGeneral Settings', 'Current Budget', 'Value' );

sProgram=  sCurrentBudgetYear | ' - ' | VDepartment_No | ' - ' | '9999';

CELLPUTN(1 , CubeName , sProgram , VACTIVITY_NAME , 'Value' );





575,8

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
