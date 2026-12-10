601,100
602,"IFS.Cube.Export.Payroll Allocation"
562,"NULL"
586,
585,
564,
565,"f_bgiCa:Z:1UJhf`wAt8uu8^pLUXirFXJTg`>N=W<qGL`Sk@yNPEo_2W6TRhDUlHF0gIV6gaUyTWMH;rf5bAi7TKDP2w5l>kM>9jpy\UVy2^sMhiq8a5yKeUV:hfZKlY>w>no6QwH2Gre1zyJFoz[y=YL21hf`OT<cEfONkjs1B0_`nYeaj7w5f@C3:N@djyJ0dTUQHB"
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
566,0
567,","
588,"."
589,
568,""""
570,
571,
569,0
592,0
599,1000
560,2
pYear
pRunMode
561,2
2
1
590,2
pYear,"2019"
pRunMode,1
637,2
pYear,"Which Year?"
pRunMode,"Dev or Production (1 or 2) ?"
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,216

#****Begin: Generated Statements***
#****End: Generated Statements****

#===================
# Constants

cProcess = GetProcessName();
cTimeStamp = TimSt( Now, '\Y\m\d\h\i\s' );
sRandomInt = NumberToString( INT( RAND( ) * 1000 ));
sDebugFile = GetProcessErrorFileDirectory | cProcess | '.' | cTimeStamp | '.' | sRandomInt ;

#New Hires Allocation settings

NewHiresCube = 'New Hire Allocation Version';
NewHiresAllEmp = 'All Employees';

#========== Open ODBC Connection =========#

# Check RunMode if Development 1 or Production 2 to retrive server name

   If (pRunMode = 1 );
       sODBCname = CellGetS( 'cDB Configuration', 'Development', 'Export', 'ODBC Name' );
       sUser = CellGetS( 'cDB Configuration', 'Development', 'Export', 'User' );
       sPassword = CellGetS( 'cDB Configuration', 'Development', 'Export', 'Password' );
       sTableName = CellGetS( 'cDB Configuration', 'Development', 'Export', 'Table Name' );

   ElseIf (pRunMode = 2);
       sODBCname = CellGetS( 'cDB Configuration', 'Production', 'Export', 'ODBC Name' );
       sUser = CellGetS( 'cDB Configuration', 'Production', 'Export', 'User' );
       sPassword = CellGetS( 'cDB Configuration', 'Production', 'Export', 'Password' );
       sTableName = CellGetS( 'cDB Configuration', 'Development', 'Export', 'Table Name' );

   Else;
       ProcessQuit;
   EndIf;


ODBCOpen( sODBCname , sUser , sPassword);

CubeName =  'Payroll Allocation';
DimOPProg = 'Operation Program';
AccountNumber = 'All Employees';

#===========Global Variables=#

NumericGlobalVariable( 'gRequestResult' );
NumericGlobalVariable( 'gExistResult' );

#=========== Loop ========#

nElementIndex = 1;

 nDimSiz = DimSiz ( DimOPProg );
 sDimSiz = NumberToString( nDimSiz );


while ( nDimSiz >= nElementIndex  );


  sDimOPProg = DimNM( DimOPProg, nElementIndex);

 if (ELCOMPN( DimOPProg ,sDimOPProg ) =  0);

#=========== Sub string the value to get Dep & Prog numbers ========#


 sDepartmentNo = SUBST ( sDimOPProg , 1 , 4 );
 sProgramNo = SUBST (  sDimOPProg , 8 , 4 );

#============ Test Export request=============================#

 ExecuteProcess ( 'IFS.SQL.Export.Request' , 'pYear' ,  pYear ,
                                                                         'pDepartment' , sDepartmentNo ,
                                                                         'pProgram' , sProgramNo ,
                                                                         'pAccount' ,  '999981' ,
                                                                         'pSource' , 'IBM' );

 nRequest = gRequestResult ;
 nExist = gExistResult;

# ======= Log data count =======#
  AsciiOutput( sDebugFile, 'Rows found : '   | NumberToString( nExist ) );
  AsciiOutput( sDebugFile, 'Rows requested : '   | NumberToString( nRequest ) );

# ======= Log data delete =======#

   IF ( nExist > 0 &  nRequest = 0 );
      AsciiOutput( sDebugFile, 'Rows deleted ');
   ENDIF;

 IF ( nRequest = 0 );
#=========== Insert in DataBase =============#

#=========== Payroll for employees and new hire=#
# Calculate Payroll + New Hires value for every month

 nJanValue = CellGetN( CubeName , 'Budget' , sDimOPProg , AccountNumber , pYear , 'Jan' , 'Accrual' ) + CellGetN( NewHiresCube, sDimOPProg ,NewHiresAllEmp,  'Jan' , pYear , 'Budget' , 'Accrual' );
 nFebValue = CellGetN( CubeName , 'Budget' , sDimOPProg , AccountNumber , pYear , 'Feb' , 'Accrual' )  + CellGetN( NewHiresCube, sDimOPProg ,NewHiresAllEmp, 'Feb' , pYear , 'Budget' , 'Accrual' );
 nMarValue = CellGetN( CubeName , 'Budget' , sDimOPProg , AccountNumber , pYear , 'Mar' , 'Accrual' ) + CellGetN( NewHiresCube, sDimOPProg ,NewHiresAllEmp, 'Mar' , pYear , 'Budget' , 'Accrual' );
 nAprValue = CellGetN( CubeName , 'Budget' , sDimOPProg , AccountNumber , pYear , 'Apr' , 'Accrual' ) + CellGetN( NewHiresCube, sDimOPProg ,NewHiresAllEmp, 'Apr' , pYear , 'Budget' , 'Accrual' );
 nMayValue = CellGetN( CubeName , 'Budget' , sDimOPProg , AccountNumber , pYear , 'May' , 'Accrual' ) + CellGetN( NewHiresCube, sDimOPProg ,NewHiresAllEmp, 'May' , pYear , 'Budget' , 'Accrual' );
 nJunValue = CellGetN( CubeName , 'Budget' , sDimOPProg , AccountNumber , pYear , 'Jun' , 'Accrual' ) + CellGetN( NewHiresCube, sDimOPProg ,NewHiresAllEmp, 'Jun' , pYear , 'Budget' , 'Accrual' );
 nJulValue = CellGetN( CubeName , 'Budget' , sDimOPProg , AccountNumber , pYear , 'Jul' , 'Accrual' ) + CellGetN( NewHiresCube, sDimOPProg ,NewHiresAllEmp, 'Jul' , pYear , 'Budget' , 'Accrual' );
 nAugValue = CellGetN( CubeName , 'Budget' , sDimOPProg , AccountNumber , pYear , 'Aug' , 'Accrual' ) + CellGetN( NewHiresCube, sDimOPProg ,NewHiresAllEmp, 'Aug' , pYear , 'Budget' , 'Accrual' );
 nSepValue = CellGetN( CubeName , 'Budget' , sDimOPProg , AccountNumber , pYear , 'Sep' , 'Accrual' ) + CellGetN( NewHiresCube, sDimOPProg ,NewHiresAllEmp, 'Sep' , pYear , 'Budget' , 'Accrual' );
 nOctValue = CellGetN( CubeName , 'Budget' , sDimOPProg , AccountNumber , pYear , 'Oct' , 'Accrual' ) + CellGetN( NewHiresCube, sDimOPProg ,NewHiresAllEmp, 'Oct' , pYear , 'Budget' , 'Accrual' );
 nNovValue = CellGetN( CubeName , 'Budget' , sDimOPProg , AccountNumber , pYear , 'Nov' , 'Accrual' ) + CellGetN( NewHiresCube, sDimOPProg ,NewHiresAllEmp, 'Nov' , pYear , 'Budget' , 'Accrual' );
 nDecValue = CellGetN( CubeName , 'Budget' , sDimOPProg , AccountNumber , pYear , 'Dec' , 'Accrual' ) + CellGetN( NewHiresCube, sDimOPProg ,NewHiresAllEmp, 'Dec' , pYear , 'Budget' , 'Accrual' );

if (  nJanValue <> 0 %  nFebValue <> 0 %  nMarValue <> 0 %  nAprValue <> 0
%  nMayValue <> 0
% nJunValue <> 0
% nJulValue <> 0
% nAugValue <> 0
% nSepValue <> 0
% nOctValue <> 0
% nNovValue <> 0
%  nDecValue <> 0);


        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month ,Debit  , Journal_Source , Journal_Category,  Creation_Date, Created_By, Transfer_No) 
                                                      SELECT  ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999981'' , ''%pYear%'' , ''1'' , %nJanValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin'' , ''Initial Budget 2020'' FROM DUAL 
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999981'' , ''%pYear%'' , ''2'' , %nFebValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin'' , ''Initial Budget 2020'' FROM DUAL 
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999981'' , ''%pYear%'' , ''3'' , %nMarValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin'' , ''Initial Budget 2020'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999981'' , ''%pYear%'' , ''4'' , %nAprValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin'' , ''Initial Budget 2020'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999981'' , ''%pYear%'' , ''5'' , %nMayValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin'' , ''Initial Budget 2020'' FROM DUAL 
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999981'' , ''%pYear%'' , ''6'' , %nJunValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin'' , ''Initial Budget 2020'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999981'' , ''%pYear%'' , ''7'' , %nJulValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin'' , ''Initial Budget 2020'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999981'' , ''%pYear%'' , ''8'' , %nAugValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin'' , ''Initial Budget 2020'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999981'' , ''%pYear%'' , ''9'' , %nSepValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin'' , ''Initial Budget 2020'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999981'' , ''%pYear%'' , ''10'' , %nOctValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin'' , ''Initial Budget 2020'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999981'' , ''%pYear%'' , ''11'' , %nNovValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin'' , ''Initial Budget 2020'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999981'' , ''%pYear%'' , ''12'' , %nDecValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin'' , ''Initial Budget 2020'' FROM DUAL ;
                                                         ' ) 
                       );

# Log data inserted
  AsciiOutput( sDebugFile, 'HR allocation rows inserted for department : ' | sDepartmentNo | ' Program: ' | sProgramNo | ' and account: 999981' );

endif;

#=========================Other payroll accounts data==============================#

sOtherParollCube = 'Other Payroll Allocation';
sOtherPayrollAccount = 'المجموع';

 nJanValue = CellGetN( sOtherParollCube , sDimOPProg , sOtherPayrollAccount , pYear , 'Jan' , 'Budget' , 'Accrual' , 'Final Value' );
 nFebValue = CellGetN( sOtherParollCube , sDimOPProg , sOtherPayrollAccount , pYear , 'Feb' , 'Budget' , 'Accrual' , 'Final Value' );
 nMarValue = CellGetN( sOtherParollCube , sDimOPProg , sOtherPayrollAccount , pYear , 'Mar' , 'Budget' , 'Accrual' , 'Final Value' );
 nAprValue = CellGetN( sOtherParollCube , sDimOPProg , sOtherPayrollAccount , pYear , 'Apr' , 'Budget' , 'Accrual' , 'Final Value' );
 nMayValue = CellGetN( sOtherParollCube , sDimOPProg , sOtherPayrollAccount , pYear , 'May' , 'Budget' , 'Accrual' , 'Final Value' );
 nJunValue = CellGetN( sOtherParollCube , sDimOPProg , sOtherPayrollAccount , pYear , 'Jun' , 'Budget' , 'Accrual' , 'Final Value' );
 nJulValue = CellGetN( sOtherParollCube , sDimOPProg , sOtherPayrollAccount , pYear , 'Jul' , 'Budget' , 'Accrual' , 'Final Value' );
 nAugValue = CellGetN( sOtherParollCube , sDimOPProg , sOtherPayrollAccount , pYear , 'Aug' , 'Budget' , 'Accrual' , 'Final Value' );
 nSepValue = CellGetN( sOtherParollCube , sDimOPProg , sOtherPayrollAccount , pYear , 'Sep' , 'Budget' , 'Accrual' , 'Final Value' );
 nOctValue = CellGetN( sOtherParollCube , sDimOPProg , sOtherPayrollAccount , pYear , 'Oct' , 'Budget' , 'Accrual' , 'Final Value' );
 nNovValue = CellGetN( sOtherParollCube , sDimOPProg , sOtherPayrollAccount , pYear , 'Nov' , 'Budget' , 'Accrual' , 'Final Value' );
 nDecValue = CellGetN( sOtherParollCube , sDimOPProg , sOtherPayrollAccount , pYear , 'Dec' , 'Budget' , 'Accrual' , 'Final Value' );

if (  nJanValue <> 0 %  nFebValue <> 0 %  nMarValue <> 0 %  nAprValue <> 0
%  nMayValue <> 0
% nJunValue <> 0
% nJulValue <> 0
% nAugValue <> 0
% nSepValue <> 0
% nOctValue <> 0
% nNovValue <> 0
%  nDecValue <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category , Creation_Date, Created_By, Transfer_No) 
                                                                SELECT  ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999981'' , ''%pYear%'' , ''1'' , %nJanValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin''  , ''Initial Budget 2020'' FROM DUAL 
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999981'' , ''%pYear%'' , ''2'' , %nFebValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin''  , ''Initial Budget 2020'' FROM DUAL 
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999981'' , ''%pYear%'' , ''3'' , %nMarValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin''  , ''Initial Budget 2020'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999981'' , ''%pYear%'' , ''4'' , %nAprValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin''  , ''Initial Budget 2020'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999981'' , ''%pYear%'' , ''5'' , %nMayValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin''  , ''Initial Budget 2020'' FROM DUAL 
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999981'' , ''%pYear%'' , ''6'' , %nJunValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin''  , ''Initial Budget 2020'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999981'' , ''%pYear%'' , ''7'' , %nJulValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin''  , ''Initial Budget 2020'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999981'' , ''%pYear%'' , ''8'' , %nAugValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin''  , ''Initial Budget 2020'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999981'' , ''%pYear%'' , ''9'' , %nSepValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin''  , ''Initial Budget 2020'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999981'' , ''%pYear%'' , ''10'' , %nOctValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin''  , ''Initial Budget 2020'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999981'' , ''%pYear%'' , ''11'' , %nNovValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin''  , ''Initial Budget 2020'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999981'' , ''%pYear%'' , ''12'' , %nDecValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin''  , ''Initial Budget 2020'' FROM DUAL ;
                                                       ' ) 
                       );

# Log data inserted
  AsciiOutput( sDebugFile, 'HR other accounts rows inserted for department : ' | sDepartmentNo | ' Program: ' | sProgramNo | ' and account: 999981' );


endif;


else;

# Log data requested
  AsciiOutput( sDebugFile, 'Rows for department : ' | sDepartmentNo | ' Program: ' | sProgramNo | ' and account: 999981 has been requested before' );

endif; 

#=========== Close the programe level test =============#

ENDIF;

#================While loop count and Close=======#

 nElementIndex = nElementIndex +1 ;

END;

573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,6

#****Begin: Generated Statements***
#****End: Generated Statements****


ODBCClose('SQLSERVER');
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
