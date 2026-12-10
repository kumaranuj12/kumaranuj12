601,100
602,"Lauren.Cube.Export.Expenses.Allocation"
562,"NULL"
586,
585,
564,
565,"qA:`@BpTVu=Z;AC<PaUxJ?X76ElZNPkY=O<y_;PBkY7FLt6foW2Mf5[:RuPQlimU84sH`NilDdWJNo4M<]4=GrZqHZr_Z\w`^7?X9dN[Y^f2A`H^l^qQYy[c]h44:^?C[5Bf0RxNtzVPuzWoOjfzA_KOsrpC:>fZ<lpzH9N0AZ>ajFJzR:bztgWWuKcw[Vj]5Bil2=7y"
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
pYear,"2021"
pRunMode,2
pDepartment,"0101"
637,3
pYear,"Which Year ?"
pRunMode,"Dev or Production (1 or 2) ?"
pDepartment,"Which department?"
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,194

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

CubeName =  'Expenses Allocation';
DimOPProg = 'Operation Program';
AccountNumber = '050000';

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

sDepartmentNo = pDepartment;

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

#============ Test Export request=============================#

 ExecuteProcess ( 'IFS.SQL.Export.Request' , 'pYear' ,  pYear ,
                                                                         'pDepartment' , sDepartmentNo ,
                                                                         'pProgram' , sProgramNo ,
                                                                         'pAccount' ,  '999985' );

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


 nJanValue = CellGetN( CubeName , sSubstProg, AccountNumber , pYear , 'Jan' , 'Budget' , 'Accrual' , 'Final Value' );
 nFebValue = CellGetN( CubeName , sSubstProg , AccountNumber , pYear , 'Feb' , 'Budget' , 'Accrual' , 'Final Value' );
 nMarValue = CellGetN( CubeName , sSubstProg , AccountNumber , pYear , 'Mar' , 'Budget' , 'Accrual' , 'Final Value' );
 nAprValue = CellGetN( CubeName , sSubstProg , AccountNumber , pYear , 'Apr' , 'Budget' , 'Accrual' , 'Final Value' );
 nMayValue = CellGetN( CubeName , sSubstProg , AccountNumber , pYear , 'May' , 'Budget' , 'Accrual' , 'Final Value' );
 nJunValue = CellGetN( CubeName , sSubstProg , AccountNumber , pYear , 'Jun' , 'Budget' , 'Accrual' , 'Final Value' );
 nJulValue = CellGetN( CubeName , sSubstProg, AccountNumber , pYear , 'Jul' , 'Budget' , 'Accrual' , 'Final Value' );
 nAugValue = CellGetN( CubeName , sSubstProg , AccountNumber , pYear , 'Aug' , 'Budget' , 'Accrual' , 'Final Value' );
 nSepValue = CellGetN( CubeName , sSubstProg , AccountNumber , pYear , 'Sep' , 'Budget' , 'Accrual' , 'Final Value' );
 nOctValue = CellGetN( CubeName , sSubstProg , AccountNumber , pYear , 'Oct' , 'Budget' , 'Accrual' , 'Final Value' );
 nNovValue = CellGetN( CubeName , sSubstProg , AccountNumber , pYear , 'Nov' , 'Budget' , 'Accrual' , 'Final Value' );
 nDecValue = CellGetN( CubeName , sSubstProg , AccountNumber , pYear , 'Dec' , 'Budget' , 'Accrual' , 'Final Value' );


ASCIIOUTPUT('D:\TM1 Servers\AJDOF_Budget\Outputfiles\test3.txt',NUMBERTOSTRING( nDecValue),sSubstProg,sProgramNo);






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
                                                      SELECT  ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999984'' , ''%pYear%'' , ''1'' , %nJanValue% , ''IBM'' , ''Approved Budget''  FROM DUAL 
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999984'' , ''%pYear%'' , ''2'' , %nFebValue% ,  ''IBM'' , ''Approved Budget'' FROM DUAL 
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999984'' , ''%pYear%'' , ''3'' , %nMarValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999984'' , ''%pYear%'' , ''4'' , %nAprValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999984'' , ''%pYear%'' , ''5'' , %nMayValue% , ''IBM'' , ''Approved Budget'' FROM DUAL 
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999984'' , ''%pYear%'' , ''6'' , %nJunValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999984'' , ''%pYear%'' , ''7'' , %nJulValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999984'' , ''%pYear%'' , ''8'' , %nAugValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999984'' , ''%pYear%'' , ''9'' , %nSepValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999984'' , ''%pYear%'' , ''10'' , %nOctValue% , ''IBM'' , ''Approved Budget'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999984'' , ''%pYear%'' , ''11'' , %nNovValue% , ''IBM'' , ''Approved Budget''  FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999984'' , ''%pYear%'' , ''12'' , %nDecValue% , ''IBM'' , ''Approved Budget''  FROM DUAL ;
                                                      ')
                       );

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for department : ' | sDepartmentNo | ' Program: ' | sProgramNo | ' and account: 999984' );

endif;


else;

# Log data requested
  AsciiOutput( sDebugFile, 'Rows for department : ' | sDepartmentNo | ' Program: ' | sProgramNo | ' and account: 999984 has been requested before' );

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
575,7

#****Begin: Generated Statements***
#****End: Generated Statements****

ODBCOutput( sODBCname , 'commit;' );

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
