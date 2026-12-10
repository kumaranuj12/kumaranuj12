601,100
602,"IFS.Cube.Data.Load.Actual.Payroll Actual.Current"
562,"ODBC"
586,"DOF"
585,"DOF"
564,"xxag_bdg"
565,"pLx\wsxiY;S>zOQ<if_rnu41hArnJ=@06Ij50o6\0oQd`|88AeNi^ylvX`h`=pnT\SBkQ?^zLfw30I1lNm3B7FVnW6`7_AFerc0woyIwDd[IHkag=:4S0pvvN6LGZ9<6ucZQsFU:;3KtYv@wVceek@Xl0I=Ni]]a=BseE]:_8oq`jRB^MHjtIuPGYDc\uP|hB6bA;J3"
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
       BASIC_SALAY, 
       COMPLEMENTARY, 
       CHILD_ALLOWANCE, 
       WORK_ALLOWANCE,
       SCIENTIFIC_DEGREE, 
       PHONE_ALLOWANCE, 
       OTHER_ALLOWANCE + SPECIAL_ALLOWANCE + PD_SPECIAL_LOCAL AS OTHER_ALLOANCE_Total , 
       SOCIAL, 
       position, 
       grade,
       HIRING_DATE,
       NATIONALITY
FROM XXAG_IBM_PAYROLL_CURR_EMP pr 
LEFT OUTER JOIN XXAG_IBM_HR_CURR_EMP bd ON pr.employee_number = bd.employee_number
WHERE pr.program_number NOT IN ( '0000' , '00' )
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
577,13
vEMPLOYEE_NUMBER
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
vHIRING_DATE
vNATIONALITY
578,13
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
582,13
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
VarType=32ColType=827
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


#OriginalLog= CubeGetLogChanges('Payroll Actual');
CubeSetLogChanges('Payroll Actual', 0);


#===========================

# Unlimit the maximum number of errors.

MinorErrorLogMax = -1;
573,6

#****Begin: Generated Statements***
#****End: Generated Statements****



574,46

#****Begin: Generated Statements***
#****End: Generated Statements****

# Get Current Year and Month....
sCurrentYear = CellGetS('cGeneral Settings', 'Current Year', 'Value');
sCurrentMonth = CellGetS('cGeneral Settings', 'Last Actual Month', 'Value');

CellPutN(vBASIC_SALAY, 'Payroll Actual', vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Basic Salary');
CellPutN(vCOMPLEMENTARY, 'Payroll Actual', vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Supplementary Allowance');
CellPutN(vCHILD_ALLOWANCE, 'Payroll Actual', vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Citizens Children Allowance');
CellPutN(vWORK_ALLOWANCE, 'Payroll Actual', vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Nature of work Allowance');
CellPutN(vSCIENTIFIC_DEGREE, 'Payroll Actual', vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Education level Allowance');
CellPutN(vPHONE_ALLOWANCE, 'Payroll Actual', vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Mobile Allowance');
CellPutN(vOTHER_ALLOANCE_TOTAL, 'Payroll Actual', vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Other allowances');
CellPutN(vSOCIAL, 'Payroll Actual', vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Government contribution to pensions');

CellPutS(vPOSITION, 'Payroll Actual', vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Position');
CellPutS(vGRADE, 'Payroll Actual', vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Degree');

CellPutS(vHIRING_DATE, 'Payroll Actual', vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Date of Hiring');
#Nationality Update from Parent Process
#CellPutS(vNATIONALITY, 'Payroll Actual', vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Nationality');

#=====================================
# Add data to 'Payroll Actual Analysis' Cube

vProgram = Attrs ( 'Employee - Budget' , vEMPLOYEE_NUMBER , 'Program' );

CellPutN(vBASIC_SALAY, 'Payroll Actual Analysis', vProgram, vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Basic Salary');
CellPutN(vCOMPLEMENTARY, 'Payroll Actual Analysis', vProgram, vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Supplementary Allowance');
CellPutN(vCHILD_ALLOWANCE, 'Payroll Actual Analysis', vProgram, vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Citizens Children Allowance');
CellPutN(vWORK_ALLOWANCE, 'Payroll Actual Analysis', vProgram, vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Nature of work Allowance');
CellPutN(vSCIENTIFIC_DEGREE, 'Payroll Actual Analysis', vProgram, vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Education level Allowance');
CellPutN(vPHONE_ALLOWANCE, 'Payroll Actual Analysis', vProgram, vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Mobile Allowance');
CellPutN(vOTHER_ALLOANCE_TOTAL, 'Payroll Actual Analysis', vProgram, vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Other allowances');
CellPutN(vSOCIAL, 'Payroll Actual Analysis', vProgram, vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Government contribution to pensions');

CellPutS(vPOSITION, 'Payroll Actual Analysis', vProgram, vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Position');
CellPutS(vGRADE, 'Payroll Actual Analysis', vProgram, vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Degree');
CellPutS(vHIRING_DATE, 'Payroll Actual Analysis', vProgram, vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Date of Hiring');
#Nationality Update from Parent Process
#CellPutS(vNATIONALITY, 'Payroll Actual Analysis', vProgram, vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Nationality');



575,7

#****Begin: Generated Statements***
#****End: Generated Statements****



CubeSetLogChanges('Payroll Actual', 1 );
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
