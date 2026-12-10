601,100
602,"Lauren_Data_Load_Payroll_Actual_For_Analysis_Current"
562,"ODBC"
586,"BDG_101"
585,"BDG_101"
564,"bdg_101"
565,"fV>OrXh2nh8YE7fxT4^xC^5mRd<\UvA_[pzIa>ulGkAqpg42jyvZKgP2M0K2aY?QKq]oGA>oFQ4gAWPpIxw]2w_pXkt0hQMeB9OASGjW1rbjx_Q?5d5hTRqIxZyQaS@2dyKpXdYx5vF[[WI8yxi3K4?W7NQuscZh]6@WFRC=24oC6pqEQz2Qmy[<wze1P71gBO9n0_H<"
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
566,14
SELECT employee_number,
       BASIC_SALAY, 
       COMPLEMENTARY, 
       CHILD_ALLOWANCE, 
       WORK_ALLOWANCE,
       SCIENTIFIC_DEGREE, 
       PHONE_ALLOWANCE, 
       OTHER_ALLOWANCE + SPECIAL_ALLOWANCE + PD_SPECIAL_LOCAL AS OTHER_ALLOANCE_Total , 
       SOCIAL, 
      POSITION, 
       grade,
       HIRING_DATE,
       NATIONALITY
FROM XXAG_IBM_HR_EMP_V where program_number NOT IN ( '0000' , '00' );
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
VarName=vOPERATIONPROGRAMVarType=33ColType=827VarFormula=vOPERATIONPROGRAM=vDEPARTMENT_NUMBER| ' - ' |vPROGRAM_NUMBER;:VarFormulaDestination=BOTH
603,0
572,47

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
#CubeSetLogChanges('Payroll Actual Analysis New', 0);
CubeSetLogChanges('Payroll Actual For Analysis', 0);

#===========================

# Unlimit the maximum number of errors.

MinorErrorLogMax = -1;


#vCubeName  = 'Payroll Actual Analysis New';
vCubeName  = 'Payroll Actual For Analysis';
573,5

#****Begin: Generated Statements***
vOPERATIONPROGRAM=vDEPARTMENT_NUMBER| ' - ' |vPROGRAM_NUMBER;
#****End: Generated Statements****

574,37

#****Begin: Generated Statements***
vOPERATIONPROGRAM=vDEPARTMENT_NUMBER| ' - ' |vPROGRAM_NUMBER;
#****End: Generated Statements****


# Get Current Year and Month....
sCurrentYear = CellGetS('cGeneral Settings', 'Current Year', 'Value');
sCurrentMonth = CellGetS('cGeneral Settings', 'Last Actual Month', 'Value');


CELLPUTN( vBASIC_SALAY,  vCubeName,vOPERATIONPROGRAM, vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Basic Salary' );

CELLPUTN( vCOMPLEMENTARY,  vCubeName,vOPERATIONPROGRAM, vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth,  'Supplementary Allowance' );

CELLPUTN( vCHILD_ALLOWANCE,  vCubeName,vOPERATIONPROGRAM, vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth,  'Citizens Children Allowance');

CELLPUTN( vWORK_ALLOWANCE,  vCubeName,vOPERATIONPROGRAM, vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Nature of work Allowance' );

CELLPUTN( vSCIENTIFIC_DEGREE,  vCubeName,vOPERATIONPROGRAM, vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Education level Allowance' );

CELLPUTN( vPHONE_ALLOWANCE,  vCubeName,vOPERATIONPROGRAM, vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Mobile Allowance' );

CELLPUTN( vOTHER_ALLOANCE_TOTAL,  vCubeName,vOPERATIONPROGRAM, vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Other allowances' );

CELLPUTN( vSOCIAL,  vCubeName,vOPERATIONPROGRAM, vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Government contribution to pensions' );

CELLPUTS( vPOSITION,  vCubeName,vOPERATIONPROGRAM, vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Position' );

CELLPUTS( vGRADE,  vCubeName,vOPERATIONPROGRAM, vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Degree' );

#22102020
#CELLPUTS( vHIRING_DATE,  vCubeName,vOPERATIONPROGRAM, vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Date of Hiring' );
#CELLPUTS( vNATIONALITY,  vCubeName,vOPERATIONPROGRAM, vEMPLOYEE_NUMBER, sCurrentYear, sCurrentMonth, 'Nationality' );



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
