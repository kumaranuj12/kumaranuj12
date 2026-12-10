601,100
602,"AJ.Cube.Export.Approved Budget.Payroll.Allocation.New.999933"
562,"NULL"
586,
585,
564,
565,"i<?uMQ6KHa3w0x98daMV2pjg3QqXkRO`\4uCSakMAiyuI=IwHvbWYNDWTju4zWVGjs<qTuSg?CAh=px9<pLySk=>s>Ws\ye5oRg<7N3SxpwjjVC\1??Cw?XcNOO]0MYZzxr5iIh1AdYBiwNnSImh=I]ptS_;BqOxU?;ZywK^w\WdOJEI2^?Xh7XbHU93=J26HjSVUI>W"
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
589,","
568,""""
570,
571,
569,0
592,0
599,1000
560,3
pYear
pRunMode
pDepartment
561,3
2
1
2
590,3
pYear,"2022"
pRunMode,1
pDepartment,"1401"
637,3
pYear,"Which Year?"
pRunMode,"Dev or Production (1 or 2) ?"
pDepartment,"Which Department"
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,280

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
NewHiresCubeWithoutHc = 'New Hire Allocation Version without HC';
NewHiresAllEmp = 'All Employees';
NewHiresPromotion = 'Total Promotions';
NewHiresAdjustmenst = 'Total Adjustements';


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

#CubeName =  'Payroll Allocation New';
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

 #if (ELCOMPN( DimOPProg ,sDimOPProg ) =  0);

IF( ELLEV( DimOPProg ,sDimOPProg ) = 0 &  SUBST ( sDimOPProg , 1 , 4 ) @= pDepartment );

#=========== Sub string the value to get Dep & Prog numbers ========#


# sDepartmentNo = SUBST ( sDimOPProg , 1 , 4 );

 sDepartmentNo = pDepartment ;


IF ( sDimOPProg @= '1701-5873' );

	sSubstProg = '1701 - 5873';

ELSEIF ( sDimOPProg @= '1701-5828' );

	sSubstProg = '1701 - 5828';

ELSEIF ( sDimOPProg @= '1701 - 5853' );

	sSubstProg = '1701 - 5853';

ELSE;

	sSubstProg = sDimOPProg;

ENDIF;



 sProgramNo = SUBST (  sSubstProg , 8 , 4 );

ASCIIOUTPUT('D:\TM1 Servers\AJDOF_Budget\Outputfiles\test1.txt',sProgramNo);

 #sProgramNo = SUBST (  '1701-5873' , 8 , 4 );


 #sProgramNo = SUBST (  sDimOPProg , 8 , 4 );
 #sProgramNo = SUBST (  '1701-5873' , 8 , 4 );

#============ Test Export request=============================#

 ExecuteProcess ( 'IFS.SQL.Export.Request' , 'pYear' ,  pYear ,
                                                                         'pDepartment' , sDepartmentNo ,
                                                                         'pProgram' , sProgramNo ,
                                                                         'pAccount' ,  '999933' ,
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


####################################################################################################################################

#=========== Payroll for Healthcare Contribution=#
# Calculate Payroll Healthcare Contribution value for every month

vCubeNameHealthcareContribution = 'Payroll Allocation Healthcare Contribution';
vCubeNameHealthcareContributionNewHire = 'New Hire Allocation Version Healthcare Contribution';

vEmpNewHire = 'All Employees';
vEmpPromotion = 'Total Promotions';
vEmpAdjustment = 'Total Adjustements';

 nJanValue = CellGetN( vCubeNameHealthcareContribution , 'Budget' , sSubstProg , AccountNumber , pYear , 'Jan' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpNewHire,  'Jan' , pYear , 'Budget' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpPromotion,  'Jan' , pYear , 'Budget' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpAdjustment,  'Jan' , pYear , 'Budget' , 'Accrual' );
 nFebValue = CellGetN( vCubeNameHealthcareContribution , 'Budget' , sSubstProg , AccountNumber , pYear , 'Feb' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpNewHire,  'Feb' , pYear , 'Budget' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpPromotion,  'Feb' , pYear , 'Budget' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpAdjustment,  'Feb' , pYear , 'Budget' , 'Accrual' );
 nMarValue = CellGetN( vCubeNameHealthcareContribution , 'Budget' , sSubstProg , AccountNumber , pYear , 'Mar' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpNewHire,  'Mar' , pYear , 'Budget' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpPromotion,  'Mar' , pYear , 'Budget' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpAdjustment,  'Mar' , pYear , 'Budget' , 'Accrual' );
 nAprValue = CellGetN( vCubeNameHealthcareContribution , 'Budget' , sSubstProg , AccountNumber , pYear , 'Apr' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpNewHire,  'Apr' , pYear , 'Budget' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpPromotion,  'Apr' , pYear , 'Budget' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpAdjustment,  'Apr' , pYear , 'Budget' , 'Accrual' );
 nMayValue = CellGetN( vCubeNameHealthcareContribution , 'Budget' , sSubstProg , AccountNumber , pYear , 'May' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpNewHire,  'May' , pYear , 'Budget' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpPromotion,  'May' , pYear , 'Budget' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpAdjustment,  'May' , pYear , 'Budget' , 'Accrual' );
 nJunValue = CellGetN( vCubeNameHealthcareContribution , 'Budget' , sSubstProg , AccountNumber , pYear , 'Jun' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpNewHire,  'Jun' , pYear , 'Budget' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpPromotion,  'Jun' , pYear , 'Budget' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpAdjustment,  'Jun' , pYear , 'Budget' , 'Accrual' );
 nJulValue = CellGetN( vCubeNameHealthcareContribution , 'Budget' , sSubstProg , AccountNumber , pYear , 'Jul' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpNewHire,  'Jul' , pYear , 'Budget' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpPromotion,  'Jul' , pYear , 'Budget' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpAdjustment,  'Jul' , pYear , 'Budget' , 'Accrual' );
 nAugValue = CellGetN( vCubeNameHealthcareContribution , 'Budget' , sSubstProg , AccountNumber , pYear , 'Aug' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpNewHire,  'Aug' , pYear , 'Budget' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpPromotion,  'Aug' , pYear , 'Budget' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpAdjustment,  'Aug' , pYear , 'Budget' , 'Accrual' );
 nSepValue = CellGetN( vCubeNameHealthcareContribution , 'Budget' , sSubstProg , AccountNumber , pYear , 'Sep' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpNewHire,  'Sep' , pYear , 'Budget' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpPromotion,  'Sep' , pYear , 'Budget' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpAdjustment,  'Sep' , pYear , 'Budget' , 'Accrual' );
 nOctValue = CellGetN( vCubeNameHealthcareContribution , 'Budget' , sSubstProg , AccountNumber , pYear , 'Oct' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpNewHire,  'Oct' , pYear , 'Budget' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpPromotion,  'Oct' , pYear , 'Budget' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpAdjustment,  'Oct' , pYear , 'Budget' , 'Accrual' );
 nNovValue = CellGetN( vCubeNameHealthcareContribution , 'Budget' , sSubstProg , AccountNumber , pYear , 'Nov' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpNewHire,  'Nov' , pYear , 'Budget' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpPromotion,  'Nov' , pYear , 'Budget' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpAdjustment,  'Nov' , pYear , 'Budget' , 'Accrual' );
 nDecValue = CellGetN( vCubeNameHealthcareContribution , 'Budget' , sSubstProg , AccountNumber , pYear , 'Dec' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpNewHire,  'Dec' , pYear , 'Budget' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpPromotion,  'Dec' , pYear , 'Budget' , 'Accrual' ) + CellGetN( vCubeNameHealthcareContributionNewHire, sDimOPProg ,vEmpAdjustment,  'Dec' , pYear , 'Budget' , 'Accrual' );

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
                                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month ,Debit  , Journal_Source , Journal_Category ) 
                                                      SELECT  ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999933'' , ''%pYear%'' , ''1'' , %nJanValue% , ''IBM'' , ''Approved Budget'' FROM DUAL 
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999933'' , ''%pYear%'' , ''2'' , %nFebValue% , ''IBM'' , ''Approved Budget'' FROM DUAL 
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999933'' , ''%pYear%'' , ''3'' , %nMarValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999933'' , ''%pYear%'' , ''4'' , %nAprValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999933'' , ''%pYear%'' , ''5'' , %nMayValue% , ''IBM'' , ''Approved Budget'' FROM DUAL 
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999933'' , ''%pYear%'' , ''6'' , %nJunValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999933'' , ''%pYear%'' , ''7'' , %nJulValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999933'' , ''%pYear%'' , ''8'' , %nAugValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999933'' , ''%pYear%'' , ''9'' , %nSepValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999933'' , ''%pYear%'' , ''10'' , %nOctValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999933'' , ''%pYear%'' , ''11'' , %nNovValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999933'' , ''%pYear%'' , ''12'' , %nDecValue% , ''IBM'' , ''Approved Budget'' FROM DUAL ;
                                                         ' ) 
                       );

# Log data inserted
  AsciiOutput( sDebugFile, 'HR allocation rows inserted for department : ' | sDepartmentNo | ' Program: ' | sProgramNo | ' and account: 999933' );

endif;

##################################################################################################################################

#=========================Other payroll accounts data(تأمين صحي – موظفين خارج نظام موارد)==============================#

sOtherParollCube = 'Other Payroll Allocation';
sOtherPayrollAccount = 'Total Accounts 999933';

 nJanValue = CellGetN( sOtherParollCube , sSubstProg , sOtherPayrollAccount , pYear , 'Jan' , 'Budget' , 'Accrual' , 'Final Value' );
 nFebValue = CellGetN( sOtherParollCube , sSubstProg , sOtherPayrollAccount , pYear , 'Feb' , 'Budget' , 'Accrual' , 'Final Value' );
 nMarValue = CellGetN( sOtherParollCube , sSubstProg , sOtherPayrollAccount , pYear , 'Mar' , 'Budget' , 'Accrual' , 'Final Value' );
 nAprValue = CellGetN( sOtherParollCube , sSubstProg , sOtherPayrollAccount , pYear , 'Apr' , 'Budget' , 'Accrual' , 'Final Value' );
 nMayValue = CellGetN( sOtherParollCube , sSubstProg , sOtherPayrollAccount , pYear , 'May' , 'Budget' , 'Accrual' , 'Final Value' );
 nJunValue = CellGetN( sOtherParollCube , sSubstProg , sOtherPayrollAccount , pYear , 'Jun' , 'Budget' , 'Accrual' , 'Final Value' );
 nJulValue = CellGetN( sOtherParollCube , sSubstProg , sOtherPayrollAccount , pYear , 'Jul' , 'Budget' , 'Accrual' , 'Final Value' );
 nAugValue = CellGetN( sOtherParollCube , sSubstProg , sOtherPayrollAccount , pYear , 'Aug' , 'Budget' , 'Accrual' , 'Final Value' );
 nSepValue = CellGetN( sOtherParollCube , sSubstProg , sOtherPayrollAccount , pYear , 'Sep' , 'Budget' , 'Accrual' , 'Final Value' );
 nOctValue = CellGetN( sOtherParollCube , sSubstProg , sOtherPayrollAccount , pYear , 'Oct' , 'Budget' , 'Accrual' , 'Final Value' );
 nNovValue = CellGetN( sOtherParollCube ,sSubstProg , sOtherPayrollAccount , pYear , 'Nov' , 'Budget' , 'Accrual' , 'Final Value' );
 nDecValue = CellGetN( sOtherParollCube , sSubstProg , sOtherPayrollAccount , pYear , 'Dec' , 'Budget' , 'Accrual' , 'Final Value' );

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
                                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category ) 
                                                                SELECT  ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999933'' , ''%pYear%'' , ''1'' , %nJanValue% , ''IBM'' , ''Approved Budget'' FROM DUAL 
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999933'' , ''%pYear%'' , ''2'' , %nFebValue% , ''IBM'' , ''Approved Budget'' FROM DUAL 
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999933'' , ''%pYear%'' , ''3'' , %nMarValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999933'' , ''%pYear%'' , ''4'' , %nAprValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999933'' , ''%pYear%'' , ''5'' , %nMayValue% , ''IBM'' , ''Approved Budget'' FROM DUAL 
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999933'' , ''%pYear%'' , ''6'' , %nJunValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999933'' , ''%pYear%'' , ''7'' , %nJulValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999933'' , ''%pYear%'' , ''8'' , %nAugValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999933'' , ''%pYear%'' , ''9'' , %nSepValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999933'' , ''%pYear%'' , ''10'' , %nOctValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999933'' , ''%pYear%'' , ''11'' , %nNovValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999933'' , ''%pYear%'' , ''12'' , %nDecValue% , ''IBM'' , ''Approved Budget'' FROM DUAL ;
                                                       ' ) 
                       );

# Log data inserted
  AsciiOutput( sDebugFile, 'HR other accounts rows inserted for department : ' | sDepartmentNo | ' Program: ' | sProgramNo | ' and account: 999933' );


endif;



###########################################################################################
else;

# Log data requested
  AsciiOutput( sDebugFile, 'Rows for department : ' | sDepartmentNo | ' Program: ' | sProgramNo | ' and account: 999933 has been requested before' );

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
