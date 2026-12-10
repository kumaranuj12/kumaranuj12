601,100
602,"Lauren.Cube.Export.Investments.Allocation"
562,"NULL"
586,
585,
564,
565,"l>?TbfKcI3?EaC^abCbvZ5D=pMPZg57LX=GacKtvhoEsEz;=kQ\BbQhe[DP_mciN8VxpLs;r^lEmbTqgIrvJmJj[ltAjvVJdUHa3vmNYGvzCRjCRqT78IOei@QM;b9WSSqjp6>p1G4TKezMI\=KX_CeAYknP6L4pCJ\9x;BHE6tLRXkgruxeiY_nct[^xE5_l\GdtQ53"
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
560,3
pYear
pRunMode
pDepartment
561,3
2
1
2
590,3
pYear,"2020"
pRunMode,2
pDepartment,""
637,3
pYear,"Which Year ? "
pRunMode,"Dev or Production (1 or 2) ?"
pDepartment,"Which Department?"
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,182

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


# if (ELCOMPN( DimOPProg ,sDimOPProg ) =  0);

IF( ELLEV( DimOPProg ,sDimOPProg ) = 0 &  SUBST ( sDimOPProg , 1 , 4 ) @= pDepartment );

#=========== Sub string the value to get Dep & Prog numbers ========#

 #sDepartmentNo = SUBST ( sDimOPProg , 1 , 4 );

 sDepartmentNo = pDepartment ;

 sProgramNo = SUBST (  sDimOPProg , 8 , 4 );
 sProgramNo = SUBST (  '1701-5873' , 8 , 4 );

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


#============= 1701 - 5873 ============#

 nJanValue = CellGetN( CubeName , '1701-5873'  , AccountNumber , 'Accrual' , pYear , 'Jan' , 'Budget' , 'Final Value' );
 nFebValue = CellGetN( CubeName , '1701-5873'  , AccountNumber , 'Accrual' , pYear , 'Feb' , 'Budget' , 'Final Value' );
 nMarValue = CellGetN( CubeName , '1701-5873'  , AccountNumber , 'Accrual' , pYear , 'Mar' , 'Budget' , 'Final Value' );
 nAprValue = CellGetN( CubeName , '1701-5873'  , AccountNumber , 'Accrual' , pYear , 'Apr' , 'Budget' , 'Final Value' );
 nMayValue = CellGetN( CubeName , '1701-5873'  , AccountNumber , 'Accrual' , pYear , 'May' , 'Budget' , 'Final Value' );
 nJunValue = CellGetN( CubeName , '1701-5873'  , AccountNumber , 'Accrual' , pYear , 'Jun' , 'Budget' , 'Final Value' );
 nJulValue = CellGetN( CubeName , '1701-5873'  , AccountNumber , 'Accrual' , pYear , 'Jul' , 'Budget' , 'Final Value' );
 nAugValue = CellGetN( CubeName , '1701-5873'  , AccountNumber , 'Accrual' , pYear , 'Aug' , 'Budget' , 'Final Value' );
 nSepValue = CellGetN( CubeName , '1701-5873'  , AccountNumber , 'Accrual' , pYear , 'Sep' , 'Budget' , 'Final Value' );
 nOctValue = CellGetN( CubeName , '1701-5873'  , AccountNumber , 'Accrual' , pYear , 'Oct' , 'Budget' , 'Final Value' );
 nNovValue = CellGetN( CubeName , '1701-5873'  , AccountNumber , 'Accrual' , pYear , 'Nov' , 'Budget' , 'Final Value' );
 nDecValue = CellGetN( CubeName , '1701-5873'  , AccountNumber , 'Accrual' , pYear , 'Dec' , 'Budget' , 'Final Value' );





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
                                                      SELECT  ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999986'' , ''%pYear%'' , ''1'' , %nJanValue% , ''IBM'' , ''Approved Budget'' FROM DUAL 
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999986'' , ''%pYear%'' , ''2'' , %nFebValue% , ''IBM'' , ''Approved Budget'' FROM DUAL 
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999986'' , ''%pYear%'' , ''3'' , %nMarValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999986'' , ''%pYear%'' , ''4'' , %nAprValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999986'' , ''%pYear%'' , ''5'' , %nMayValue% , ''IBM'' , ''Approved Budget'' FROM DUAL 
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999986'' , ''%pYear%'' , ''6'' , %nJunValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999986'' , ''%pYear%'' , ''7'' , %nJulValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999986'' , ''%pYear%'' , ''8'' , %nAugValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999986'' , ''%pYear%'' , ''9'' , %nSepValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999986'' , ''%pYear%'' , ''10'' , %nOctValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999986'' , ''%pYear%'' , ''11'' , %nNovValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999986'' , ''%pYear%'' , ''12'' , %nDecValue% , ''IBM'' , ''Approved Budget'' FROM DUAL ;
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
