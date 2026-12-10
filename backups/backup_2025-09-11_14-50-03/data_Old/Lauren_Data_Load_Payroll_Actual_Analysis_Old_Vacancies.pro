601,100
602,"Lauren_Data_Load_Payroll_Actual_Analysis_Old_Vacancies"
562,"ODBC"
586,"PROD"
585,"PROD"
564,"xxag_bdg"
565,"l3^_CgyXca8Fi2M@PDLSvtdJlA4NB?9`hW5CUT0JG]@VQ{X5iq^2dqR[ip2ix]eD^V1oQr5Q5RM@0ORUEO<dt5rNqqiGuu\FPoNZ_5;B[1o3f?iwVhDaA7iXli5zAb=f[kJwiGIyDI3Hv6Tg;4L[B60bCj[8OPuQJZgexESDEW;W`2BXh^0?2EGOh]4<PXoqhGXz8tq:"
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
566,16
SELECT pr.employee_number,
              pr.department_number,
              pr.program_number,
       BASIC_SALAY, 
       COMPLEMENTARY, 
       CHILD_ALLOWANCE, 
       WORK_ALLOWANCE,
       SCIENTIFIC_DEGREE, 
       PHONE_ALLOWANCE, 
       OTHER_ALLOWANCE + SPECIAL_ALLOWANCE + PD_SPECIAL_LOCAL AS OTHER_ALLOANCE_Total , 
       SOCIAL, 
       POSITION_NAME AS position, 
       grade 
FROM XXAG_IBM_PAYROLL_OLD_VACANCY pr 
--LEFT OUTER JOIN XXAG_IBM_HR_OLD_VACANCY bd ON pr.employee_number = bd.employee_number
WHERE pr.program_number NOT IN ( '0000' , '00' )
567,","
588,"."
589,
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
577,13
vEMPLOYEE_NUMBER
vDEPARTMENT_NUMBER
vPROGRAM_NUMBER
vBASIC_SALAY
vCOMPLEMENTARY
vCHILD_ALLOWANCE
vWORK_ALLOWANCE
vSCIENTIFIC_DEGREE
vPHONE_ALLOWANCE
vOTHER_ALLOANCE_TOTAL
vSOCIAL
vPOSITION
vGRADE
578,13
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
2
2
579,13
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
580,13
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
581,13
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
582,14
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
VarType=32ColType=827
VarType=32ColType=827
VarName=vOPERATIONPROGRAMVarType=32ColType=827VarFormula=vOPERATIONPROGRAM=vDEPARTMENT_NUMBER| ' - ' |vPROGRAM_NUMBER;:VarFormulaDestination=BOTH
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


#OriginalLog= CubeGetLogChanges('Payroll Actual Analysis New');
CubeSetLogChanges('Payroll Actual Analysis New', 0);


#===========================

# Unlimit the maximum number of errors.

MinorErrorLogMax = -1;




##########################################

vCubeName  = 'Payroll Actual Analysis New';
573,4

#****Begin: Generated Statements***
vOPERATIONPROGRAM=vDEPARTMENT_NUMBER| ' - ' |vPROGRAM_NUMBER;
#****End: Generated Statements****
574,32

#****Begin: Generated Statements***
vOPERATIONPROGRAM=vDEPARTMENT_NUMBER| ' - ' |vPROGRAM_NUMBER;
#****End: Generated Statements****



# Get Current Year and Month....
sCurrentYear = CellGetS('cGeneral Settings', 'Current Year', 'Value');
sCurrentMonth = CellGetS('cGeneral Settings', 'Last Actual Month', 'Value');


CELLPUTN( vBASIC_SALAY, vCubeName, sCurrentYear, sCurrentMonth, vOPERATIONPROGRAM, vEMPLOYEE_NUMBER, 'Basic Salary' );

CELLPUTN( vCOMPLEMENTARY, vCubeName, sCurrentYear, sCurrentMonth, vOPERATIONPROGRAM, vEMPLOYEE_NUMBER,  'Supplementary Allowance' );

CELLPUTN( vCHILD_ALLOWANCE, vCubeName, sCurrentYear, sCurrentMonth, vOPERATIONPROGRAM, vEMPLOYEE_NUMBER,  'Citizens Children Allowance');

CELLPUTN( vWORK_ALLOWANCE, vCubeName, sCurrentYear, sCurrentMonth, vOPERATIONPROGRAM, vEMPLOYEE_NUMBER, 'Nature of work Allowance' );

CELLPUTN( vSCIENTIFIC_DEGREE, vCubeName, sCurrentYear, sCurrentMonth, vOPERATIONPROGRAM, vEMPLOYEE_NUMBER, 'Education level Allowance' );

CELLPUTN( vPHONE_ALLOWANCE, vCubeName, sCurrentYear, sCurrentMonth, vOPERATIONPROGRAM, vEMPLOYEE_NUMBER, 'Mobile Allowance' );

CELLPUTN( vOTHER_ALLOANCE_TOTAL, vCubeName, sCurrentYear, sCurrentMonth, vOPERATIONPROGRAM, vEMPLOYEE_NUMBER, 'Other allowances' );

CELLPUTN( vSOCIAL, vCubeName, sCurrentYear, sCurrentMonth, vOPERATIONPROGRAM, vEMPLOYEE_NUMBER, 'Government contribution to pensions' );

CELLPUTS( vPOSITION, vCubeName, sCurrentYear, sCurrentMonth, vOPERATIONPROGRAM, vEMPLOYEE_NUMBER, 'Position' );

CELLPUTS( vGRADE, vCubeName, sCurrentYear, sCurrentMonth, vOPERATIONPROGRAM, vEMPLOYEE_NUMBER, 'Degree' );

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
