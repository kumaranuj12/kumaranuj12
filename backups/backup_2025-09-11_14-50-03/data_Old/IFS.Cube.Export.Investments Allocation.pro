601,100
602,"IFS.Cube.Export.Investments Allocation"
562,"NULL"
586,
585,
564,
565,"dB>;aTF8oeL@=jeK`=abwUPUBFX8PeMu]cyb>e[2IMW\J]Gy>@HZ=d8`svNFWzLN`A8>KO]0Ba?86zd5eITl;N=[P5OmoUgRmc:uk8^w`hCtHAu_AC@uR658STTX[LBspOaxX2@j5MUtT53BmiZ8_V:39b136E>75oI7E<^05Ztlp]0l:<mC6n5E0bvwbfpcbR3eJ\^6"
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
pYear,"Which Year ? "
pRunMode,"Dev or Production (1 or 2) ?"
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,157

#****Begin: Generated Statements***
#****End: Generated Statements****

#===================
# Constants

cProcess = GetProcessName();
cTimeStamp = TimSt( Now, '\Y\m\d\h\i\s' );
sRandomInt = NumberToString( INT( RAND( ) * 1000 ));
sDebugFile = GetProcessErrorFileDirectory | cProcess | '.' | cTimeStamp | '.' | sRandomInt ;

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

CubeName =  'Investments Allocation';
DimOPProg = 'Operation Program';
AccountNumber = '999986';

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
                                                                         'pAccount' ,  '999986' ,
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

 nJanValue = CellGetN( CubeName , sDimOPProg , AccountNumber , 'Accrual' , pYear , 'Jan' , 'Budget' , 'Final Value' );
 nFebValue = CellGetN( CubeName , sDimOPProg , AccountNumber , 'Accrual' , pYear , 'Feb' , 'Budget' , 'Final Value' );
 nMarValue = CellGetN( CubeName , sDimOPProg , AccountNumber , 'Accrual' , pYear , 'Mar' , 'Budget' , 'Final Value' );
 nAprValue = CellGetN( CubeName , sDimOPProg , AccountNumber , 'Accrual' , pYear , 'Apr' , 'Budget' , 'Final Value' );
 nMayValue = CellGetN( CubeName , sDimOPProg , AccountNumber , 'Accrual' , pYear , 'May' , 'Budget' , 'Final Value' );
 nJunValue = CellGetN( CubeName , sDimOPProg , AccountNumber , 'Accrual' , pYear , 'Jun' , 'Budget' , 'Final Value' );
 nJulValue = CellGetN( CubeName , sDimOPProg , AccountNumber , 'Accrual' , pYear , 'Jul' , 'Budget' , 'Final Value' );
 nAugValue = CellGetN( CubeName , sDimOPProg , AccountNumber , 'Accrual' , pYear , 'Aug' , 'Budget' , 'Final Value' );
 nSepValue = CellGetN( CubeName , sDimOPProg , AccountNumber , 'Accrual' , pYear , 'Sep' , 'Budget' , 'Final Value' );
 nOctValue = CellGetN( CubeName , sDimOPProg , AccountNumber , 'Accrual' , pYear , 'Oct' , 'Budget' , 'Final Value' );
 nNovValue = CellGetN( CubeName , sDimOPProg , AccountNumber , 'Accrual' , pYear , 'Nov' , 'Budget' , 'Final Value' );
 nDecValue = CellGetN( CubeName , sDimOPProg , AccountNumber , 'Accrual' , pYear , 'Dec' , 'Budget' , 'Final Value' );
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
                                                      SELECT  ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999986'' , ''%pYear%'' , ''1'' , %nJanValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin'' , ''Initial Budget 2020'' FROM DUAL 
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999986'' , ''%pYear%'' , ''2'' , %nFebValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin'' , ''Initial Budget 2020'' FROM DUAL 
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999986'' , ''%pYear%'' , ''3'' , %nMarValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin'' , ''Initial Budget 2020'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999986'' , ''%pYear%'' , ''4'' , %nAprValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin'' , ''Initial Budget 2020'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999986'' , ''%pYear%'' , ''5'' , %nMayValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin'' , ''Initial Budget 2020'' FROM DUAL 
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999986'' , ''%pYear%'' , ''6'' , %nJunValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin'' , ''Initial Budget 2020'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999986'' , ''%pYear%'' , ''7'' , %nJulValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin'' , ''Initial Budget 2020'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999986'' , ''%pYear%'' , ''8'' , %nAugValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin'' , ''Initial Budget 2020'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999986'' , ''%pYear%'' , ''9'' , %nSepValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin'' , ''Initial Budget 2020'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999986'' , ''%pYear%'' , ''10'' , %nOctValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin'' , ''Initial Budget 2020'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999986'' , ''%pYear%'' , ''11'' , %nNovValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin'' , ''Initial Budget 2020'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999986'' , ''%pYear%'' , ''12'' , %nDecValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin'' , ''Initial Budget 2020'' FROM DUAL ;
                                                          ' ) 
                       );

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for department : ' | sDepartmentNo | ' Program: ' | sProgramNo | ' and account: 999986' );

endif;


else;

# Log data requested
  AsciiOutput( sDebugFile, 'Rows for department : ' | sDepartmentNo | ' Program: ' | sProgramNo | ' and account: 999986 has been requested before' );

endif; 

#=========== Close the programe level test =============#

ENDIF;

#================While loop count and Close=======#

 nElementIndex = nElementIndex +1 ;

END;

##===================================##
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
