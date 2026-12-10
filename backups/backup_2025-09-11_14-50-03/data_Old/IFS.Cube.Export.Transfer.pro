601,100
602,"IFS.Cube.Export.Transfer"
562,"NULL"
586,
585,
564,
565,"iOKWyIX7Na@\;fcMH58>Y59UJ2>vM6d6_COMgr\mG_[]3yW5L8szMZcb[qa58xrMttzz?w_Bx1vAN3MSB[hR6V77QnFW`OO;QQiKgVAS<U=UqKBqwy>j;?k6W5ZQjyN>gTL9JbZL<Un=uR9qfqt:PVU5=ep=``0J19yEEP7klHz`i=K2p7\zmI;b_bPQeGeq[3ddesFv"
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
560,2
pTransferFrom
pTransferTo
561,2
2
2
590,2
pTransferFrom,""
pTransferTo,""
637,2
pTransferFrom,""
pTransferTo,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,268

#****Begin: Generated Statements***
#****End: Generated Statements****

#===================
# Constants

cProcess = GetProcessName();
cTimeStamp = TimSt( Now, '\Y\m\d\h\i\s' );
sRandomInt = NumberToString( INT( RAND( ) * 1000 ));
sDebugFile = GetProcessErrorFileDirectory | cProcess | '.' | cTimeStamp | '.' | sRandomInt ;

#========== Test pTransferFrom status =======#

IF ( ATTRS ( 'Transfer', pTransferFrom , 'Status' ) @<> 'Closed');
   AsciiOutput( sDebugFile, 'Transfer  is not closed yet' );
   ProcessQuit;
Endif;

#=====Initialize Variables =====#

    ErrorCount = 0;

    CubeName =  'Budget Transfer Details Accrual';

    sAccountFromAlias = CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Account' );
    sAccountToAlias = CELLGETS ( 'Budget Transfers' , pTransferTo , 'Account' );

    AsciiOutput( sDebugFile, 'Transfer from account alias: ' | sAccountFromAlias );
    AsciiOutput( sDebugFile, 'Transfer to account alias: ' | sAccountToAlias );

    sAccountFromName =  ATTRS('Account Financial ' ,DimensionElementPrincipalName('Account Financial', sAccountFromAlias ), 'Account Number' );
    sAccountToName =  ATTRS('Account Financial ' ,DimensionElementPrincipalName('Account Financial', sAccountToAlias ), 'Account Number' );

    AsciiOutput( sDebugFile, 'Transfer from account name: ' | sAccountFromName );
    AsciiOutput( sDebugFile, 'Transfer to account name: ' | sAccountToName );

    sExportFromAccount = ATTRS ( 'Account Financial' , DimensionElementPrincipalName('Account Financial' , sAccountFromAlias ) , 'Account Number - Export' );
    sExportToAccount = ATTRS ( 'Account Financial' , DimensionElementPrincipalName('Account Financial' , sAccountToAlias ) , 'Account Number - Export' );

    AsciiOutput( sDebugFile, 'Transfer from export Account: ' | sExportFromAccount );
    AsciiOutput( sDebugFile, 'Transfer to export Account: ' | sExportToAccount );


    sProgramFrom = DimensionElementPrincipalName('Operation Program' , CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Program' ) );
    sProgramTo = DimensionElementPrincipalName('Operation Program' , CELLGETS ( 'Budget Transfers' , pTransferTo , 'Program' ) );

#    sExportProgramFrom = SUBST( DimensionElementPrincipalName('Operation Program' ,sProgramFrom ) ,8 , 4 ) ;
#    sExportProgramTo = SUBST( DimensionElementPrincipalName('Operation Program' ,sProgramTo ) ,8 , 4 ) ;

    sExportProgramFrom = SUBST( DimensionElementPrincipalName('Program' ,sProgramFrom ) ,8 , 4 ) ;
    sExportProgramTo = SUBST( DimensionElementPrincipalName('Program' ,sProgramTo ) ,8 , 4 ) ;

    AsciiOutput( sDebugFile, 'Transfer from program: ' | sExportProgramFrom );
    AsciiOutput( sDebugFile, 'Transfer to program: ' | sExportProgramTo );


    sYear = SUBST ( pTransferFrom , 1 , 4 );
    sDepartmentNo = SUBST ( pTransferFrom , 8 , 4 );

#===========Validate Transfer Data======#

    If ( sAccountFromName @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element account data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sAccountToName @= '' );
        AsciiOutput( sDebugFile, 'Transfer To element account data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sExportFromAccount @= '' );
        AsciiOutput( sDebugFile, 'Account ' | sAccountFromName | ' has no export account attribute' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sExportToAccount @= '' );
        AsciiOutput( sDebugFile, 'Account ' | sAccountToName | ' has no export account attribute' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sProgramFrom @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element program data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sProgramTo @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element program data is invalid' );
        ErrorCount = ErrorCount + 1;
     EndIf;

     If ( ErrorCount > 0 );
         ProcessQuit;
     EndIf;

#===========Global Variables=#

    NumericGlobalVariable( 'gRequestResult' );
    NumericGlobalVariable( 'gExistResult' );

#========== Open ODBC Connection =========#

# Check Run Mode if Development or Production to retrive database connectio details
       
   sRunMode = CellGets ( 'cGeneral Settings' , 'Server Type' , 'Value' );
   If ( sRunMode @= 'Dev' );
       sODBCname = CellGetS( 'cDB Configuration', 'Development', 'Export', 'ODBC Name' );
       sUser = CellGetS( 'cDB Configuration', 'Development', 'Export', 'User' );
       sPassword = CellGetS( 'cDB Configuration', 'Development', 'Export', 'Password' );
       sTableName = CellGetS( 'cDB Configuration', 'Development', 'Export', 'Table Name' );

   ElseIf ( sRunMode @= 'Prod' );
       sODBCname = CellGetS( 'cDB Configuration', 'Production', 'Export', 'ODBC Name' );
       sUser = CellGetS( 'cDB Configuration', 'Production', 'Export', 'User' );
       sPassword = CellGetS( 'cDB Configuration', 'Production', 'Export', 'Password' );
       sTableName = CellGetS( 'cDB Configuration', 'Development', 'Export', 'Table Name' );

   Else;
        AsciiOutput( sDebugFile, 'No server type found' );
       ProcessQuit;
   EndIf;


ODBCOpen( sODBCname , sUser , sPassword);

#============ Test Export request=============================#

   ExecuteProcess ( 'IFS.SQL.Export.Request' , 'pYear' ,  sYear ,
                                                                          'pDepartment' , sDepartmentNo ,
                                                                          'pProgram' , sExportProgramFrom ,
                                                                          'pAccount' ,  sExportFromAccount , 
                                                                          'pSource' , pTransferFrom );

   nRequestFrom = gRequestResult ;
   nExistFrom = gExistResult;

   ExecuteProcess ( 'IFS.SQL.Export.Request' , 'pYear' ,  sYear ,
                                                                          'pDepartment' , sDepartmentNo ,
                                                                          'pProgram' , sExportProgramFrom ,
                                                                          'pAccount' ,  sExportToAccount , 
                                                                          'pSource' , pTransferTo );

   nRequestTo = gRequestResult ;
   nExistTo = gExistResult;

# ======= Log data count =======#
  
  AsciiOutput( sDebugFile, 'Transfer from Rows found : '   | NumberToString( nExistFrom ) );
  AsciiOutput( sDebugFile, 'Transfer from Rows requested : '   | NumberToString( nRequestFrom ) );

  AsciiOutput( sDebugFile, 'Transfer to Rows found : '   | NumberToString( nExistTo ) );
  AsciiOutput( sDebugFile, 'Transfer to Rows requested : '   | NumberToString( nRequestTo ) );

# ======= Log data delete =======#

   IF ( nExistFrom > 0 &  nRequestFrom = 0 );
      AsciiOutput( sDebugFile, 'Transfer from Rows deleted ');
   ENDIF;

   IF ( nExistTo > 0 &  nRequestTo = 0 );
      AsciiOutput( sDebugFile, 'Transfer to Rows deleted ');
   ENDIF;

#=========== Insert in DataBase pTransferFrom data =============#
IF ( nRequestFrom = 0 );
 
   nJanFromValue = CellGetN( CubeName , sAccountFromName , sProgramFrom , 'Jan' , sYear ,  pTransferFrom , 'Value' );
   nFebFromValue = CellGetN( CubeName , sAccountFromName , sProgramFrom, 'Feb' , sYear ,  pTransferFrom , 'Value' );
   nMarFromValue = CellGetN( CubeName , sAccountFromName , sProgramFrom, 'Mar' , sYear ,  pTransferFrom , 'Value' );
   nAprFromValue = CellGetN( CubeName , sAccountFromName , sProgramFrom, 'Apr' , sYear ,  pTransferFrom , 'Value' );
   nMayFromValue = CellGetN( CubeName , sAccountFromName , sProgramFrom, 'May' , sYear ,  pTransferFrom , 'Value' );
   nJunFromValue = CellGetN( CubeName , sAccountFromName , sProgramFrom, 'Jun' , sYear ,  pTransferFrom , 'Value' );
   nJulFromValue = CellGetN( CubeName , sAccountFromName , sProgramFrom, 'Jul' , sYear ,  pTransferFrom , 'Value' );
   nAugFromValue = CellGetN( CubeName , sAccountFromName , sProgramFrom, 'Aug' , sYear ,  pTransferFrom , 'Value' );
   nSepFromValue = CellGetN( CubeName , sAccountFromName , sProgramFrom, 'Sep' , sYear ,  pTransferFrom , 'Value' );
   nOctFromValue = CellGetN( CubeName , sAccountFromName , sProgramFrom, 'Oct' , sYear ,  pTransferFrom , 'Value' );
   nNovFromValue = CellGetN( CubeName , sAccountFromName , sProgramFrom, ' Nov' , sYear ,  pTransferFrom , 'Value' );
   nDecFromValue = CellGetN( CubeName , sAccountFromName , sProgramFrom, 'Dec' , sYear ,  pTransferFrom , 'Value' );

   if (  nJanFromValue <> 0 %  nFebFromValue <> 0 %  nMarFromValue <> 0 %  nAprFromValue <> 0
     %  nMayFromValue <> 0 % nJunFromValue <> 0 % nJulFromValue <> 0 % nAugFromValue <> 0
     % nSepFromValue <> 0 % nOctFromValue <> 0 % nNovFromValue <> 0 %  nDecFromValue <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Transfer_No ) 
                                             SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom%'' ,''%sExportFromAccount%'' , ''%sYear%'' , ''1'' , %nJanFromValue% , ''IBM'' , ''Transfer'', ''%pTransferFrom%'' FROM DUAL 
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sExportProgramFrom%'' ,''%sExportFromAccount%'' , ''%sYear%'' , ''2'' , %nFebFromValue% , ''IBM'' , ''Transfer'', ''%pTransferFrom%'' FROM DUAL 
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sExportProgramFrom%'' ,''%sExportFromAccount%'' , ''%sYear%'' , ''3'' , %nMarFromValue% , ''IBM'' , ''Transfer'', ''%pTransferFrom%'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sExportProgramFrom%'' ,''%sExportFromAccount%'' , ''%sYear%'' , ''4'' , %nAprFromValue% , ''IBM'' , ''Transfer'', ''%pTransferFrom%'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sExportProgramFrom%'' ,''%sExportFromAccount%'' , ''%sYear%'' , ''5'' , %nMayFromValue% , ''IBM'' , ''Transfer'', ''%pTransferFrom%'' FROM DUAL 
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sExportProgramFrom%'' ,''%sExportFromAccount%'' , ''%sYear%'' , ''6'' , %nJunFromValue% , ''IBM'' , ''Transfer'', ''%pTransferFrom%'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sExportProgramFrom%'' ,''%sExportFromAccount%'' , ''%sYear%'' , ''7'' , %nJulFromValue% , ''IBM'' , ''Transfer'', ''%pTransferFrom%'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sExportProgramFrom%'' ,''%sExportFromAccount%'' , ''%sYear%'' , ''8'' , %nAugFromValue% , ''IBM'' , ''Transfer'', ''%pTransferFrom%'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sExportProgramFrom%'' ,''%sExportFromAccount%'' , ''%sYear%'' , ''9'' , %nSepFromValue% , ''IBM'' , ''Transfer'', ''%pTransferFrom%'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sExportProgramFrom%'' ,''%sExportFromAccount%'' , ''%sYear%'' , ''10'' , %nOctFromValue% , ''IBM'' , ''Transfer'', ''%pTransferFrom%'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sExportProgramFrom%'' ,''%sExportFromAccount%'' , ''%sYear%'' , ''11'' , %nNovFromValue% , ''IBM'' , ''Transfer'', ''%pTransferFrom%'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sExportProgramFrom%'' ,''%sExportFromAccount%'' , ''%sYear%'' , ''12'' , %nDecFromValue% , ''IBM'' , ''Transfer'', ''%pTransferFrom%'' FROM DUAL ;
                                                       ' ) 
                       );

       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom | ' and account: ' | sExportFromAccount );
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export' );

    EndIf;

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 

  CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export' );

#=========== Insert in DataBase pTransferTo data =============#
IF ( nRequestTo = 0 );
 
   nJanToValue = CellGetN( CubeName , sAccountToName , sProgramTo , 'Jan' , sYear ,  pTransferTo , 'Value' );
   nFebToValue = CellGetN( CubeName , sAccountToName , sProgramTo, 'Feb' , sYear ,  pTransferTo , 'Value' );
   nMarToValue = CellGetN( CubeName , sAccountToName , sProgramTo, 'Mar' , sYear ,  pTransferTo , 'Value' );
   nAprToValue = CellGetN( CubeName , sAccountToName , sProgramTo, 'Apr' , sYear ,  pTransferTo , 'Value' );
   nMayToValue = CellGetN( CubeName , sAccountToName , sProgramTo, 'May' , sYear ,  pTransferTo , 'Value' );
   nJunToValue = CellGetN( CubeName , sAccountToName , sProgramTo, 'Jun' , sYear ,  pTransferTo , 'Value' );
   nJulToValue = CellGetN( CubeName , sAccountToName , sProgramTo, 'Jul' , sYear ,  pTransferTo , 'Value' );
   nAugToValue = CellGetN( CubeName , sAccountToName , sProgramTo, 'Aug' , sYear ,  pTransferTo , 'Value' );
   nSepToValue = CellGetN( CubeName , sAccountToName , sProgramTo, 'Sep' , sYear ,  pTransferTo , 'Value' );
   nOctToValue = CellGetN( CubeName , sAccountToName , sProgramTo, 'Oct' , sYear ,  pTransferTo , 'Value' );
   nNovToValue = CellGetN( CubeName , sAccountToName , sProgramTo, ' Nov' , sYear ,  pTransferTo , 'Value' );
   nDecToValue = CellGetN( CubeName , sAccountToName , sProgramTo, 'Dec' , sYear ,  pTransferTo , 'Value' );

   if (  nJanToValue <> 0 %  nFebToValue <> 0 %  nMarToValue <> 0 %  nAprToValue <> 0
     %  nMayToValue <> 0 % nJunToValue <> 0 % nJulToValue <> 0 % nAugToValue <> 0
     % nSepToValue <> 0 % nOctToValue <> 0 % nNovToValue <> 0 %  nDecToValue <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Transfer_No ) 
                                             SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo%'' ,''%sExportToAccount%'' , ''%sYear%'' , ''1'' , %nJanToValue% , ''IBM'' , ''Transfer'', ''%pTransferTo%'' FROM DUAL 
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sExportProgramTo%'' ,''%sExportToAccount%'' , ''%sYear%'' , ''2'' , %nFebToValue% , ''IBM'' , ''Transfer'', ''%pTransferTo%'' FROM DUAL 
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sExportProgramTo%'' ,''%sExportToAccount%'' , ''%sYear%'' , ''3'' , %nMarToValue% , ''IBM'' , ''Transfer'', ''%pTransferTo%'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sExportProgramTo%'' ,''%sExportToAccount%'' , ''%sYear%'' , ''4'' , %nAprToValue% , ''IBM'' , ''Transfer'', ''%pTransferTo%'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sExportProgramTo%'' ,''%sExportToAccount%'' , ''%sYear%'' , ''5'' , %nMayToValue% , ''IBM'' , ''Transfer'', ''%pTransferTo%'' FROM DUAL 
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sExportProgramTo%'' ,''%sExportToAccount%'' , ''%sYear%'' , ''6'' , %nJunToValue% , ''IBM'' , ''Transfer'', ''%pTransferTo%'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sExportProgramTo%'' ,''%sExportToAccount%'' , ''%sYear%'' , ''7'' , %nJulToValue% , ''IBM'' , ''Transfer'', ''%pTransferTo%'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sExportProgramTo%'' ,''%sExportToAccount%'' , ''%sYear%'' , ''8'' , %nAugToValue% , ''IBM'' , ''Transfer'', ''%pTransferTo%'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sExportProgramTo%'' ,''%sExportToAccount%'' , ''%sYear%'' , ''9'' , %nSepToValue% , ''IBM'' , ''Transfer'', ''%pTransferTo%'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sExportProgramTo%'' ,''%sExportToAccount%'' , ''%sYear%'' , ''10'' , %nOctToValue% , ''IBM'' , ''Transfer'', ''%pTransferTo%'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sExportProgramTo%'' ,''%sExportToAccount%'' , ''%sYear%'' , ''11'' , %nNovToValue% , ''IBM'' , ''Transfer'', ''%pTransferTo%'' FROM DUAL  
                                            UNION ALL SELECT ''%sDepartmentNo%'' , ''%sExportProgramTo%'' ,''%sExportToAccount%'' , ''%sYear%'' , ''12'' , %nDecToValue% , ''IBM'' , ''Transfer'', ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );

       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo | ' and account: ' | sExportToAccount );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export' );

    EndIf;

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

 CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export' );



573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,8

#****Begin: Generated Statements***
#****End: Generated Statements****


ODBCOutput( sODBCname , 'commit;' );

ODBCClose(sODBCname);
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
