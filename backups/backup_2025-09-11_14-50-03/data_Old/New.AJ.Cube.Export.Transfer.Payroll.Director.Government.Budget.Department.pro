601,100
602,"New.AJ.Cube.Export.Transfer.Payroll.Director.Government.Budget.Department"
562,"NULL"
586,
585,
564,
565,"vIp2j1<Iil2Qz1HuwQkj=Da4QT:R81a6q]h9dqx6o9nQEOTH05xwoTpicwgI\cYTAv13[puQKBFw4R8R9cy3]9]ni6oH?F?eT1tKQW`b9@OTdRQkVhUhAMCpdT1p[\jA3CZ>Ld8P8By9SrDO4rkq6wvAVyjag2kEI[bX>unJS==?To_RAq[ju8G6Jxl1lX;3bQ0K1?zL"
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
560,6
pTransferFrom
pTransferTo
pAccountFrom
pAccountTo
pTransferAccountFrom
pTranferAccountTo
561,6
2
2
2
2
2
2
590,6
pTransferFrom,"2022 - 1001 - 41 From"
pTransferTo,"2022 - 1001 - 41 To"
pAccountFrom,"الرواتب"
pAccountTo,"الرواتب"
pTransferAccountFrom,"1001 - خ.م/ إدارة الموارد المالية بكفاءة و فعالية"
pTranferAccountTo,"1001 - خ.م/توفير الخدمات المشتركة لكافة الوحدات"
637,6
pTransferFrom,""
pTransferTo,""
pAccountFrom,""
pAccountTo,""
pTransferAccountFrom,""
pTranferAccountTo,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,386

#****Begin: Generated Statements***
#****End: Generated Statements****

#===================
# Constants

cProcess = GetProcessName();
cTimeStamp = TimSt( Now, '\Y\m\d\h\i\s' );
sRandomInt = NumberToString( INT( RAND( ) * 1000 ));
sDebugFile = GetProcessErrorFileDirectory | cProcess | '.' | cTimeStamp | '.' | sRandomInt ;
SetODBCUnicodeInterface=1;
#========== Test pTransferFrom status =======#

IF ( ATTRS ( 'Transfer', pTransferFrom , 'Status' ) @<> 'Government Budget Department');
   AsciiOutput( sDebugFile, 'Transfer  Status is not Director of Government Budget Department' );
   ProcessQuit;
Endif;

#=====Initialize Variables =====#

    ErrorCount = 0;

    CubeName =  'Budget Transfer Details Accrual';

sStatusFrom = ATTRS ( 'Transfer', pTransferFrom, 'Status');
sStatusTo = ATTRS ( 'Transfer', pTransferTo, 'Status');

    sAccountFromAlias = CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Account' );
    sAccountToAlias = CELLGETS ( 'Budget Transfers' , pTransferTo , 'Account' );

    AsciiOutput( sDebugFile, 'Transfer from account alias: ' | sAccountFromAlias );
    AsciiOutput( sDebugFile, 'Transfer to account alias: ' | sAccountToAlias );

#    sAccountFromName =  ATTRS('Account Financial ' ,DimensionElementPrincipalName('Account Financial', sAccountFromAlias ), 'Account Number' );
#    sAccountToName =  ATTRS('Account Financial ' ,DimensionElementPrincipalName('Account Financial', sAccountToAlias ), 'Account Number' );


    sAccountFromName =  pAccountFrom;
    sAccountToName =  pAccountTo;

    AsciiOutput( sDebugFile, 'Transfer from account name: ' | sAccountFromName );
    AsciiOutput( sDebugFile, 'Transfer to account name: ' | sAccountToName );

    sExportFromAccount = ATTRS ( 'Account Financial' , DimensionElementPrincipalName('Account Financial' , sAccountFromAlias ) , 'Account Number - Export' );
    sExportToAccount = ATTRS ( 'Account Financial' , DimensionElementPrincipalName('Account Financial' , sAccountToAlias ) , 'Account Number - Export' );

#    sExportFromAccount = pTransferAccountFrom;
#    sExportToAccount = pTranferAccountTo; 

sExportFromAccountAr = CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Account' );
sExportToAccountAr = CELLGETS ( 'Budget Transfers' , pTransferTo , 'Account' );

    AsciiOutput( sDebugFile, 'Transfer from export Account: ' | sExportFromAccount );
    AsciiOutput( sDebugFile, 'Transfer to export Account: ' | sExportToAccount );


#    sProgramFrom = DimensionElementPrincipalName('Operation Program' , CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Program' ) );
#    sProgramTo = DimensionElementPrincipalName('Operation Program' , CELLGETS ( 'Budget Transfers' , pTransferTo , 'Program' ) );

#    sExportProgramFrom = SUBST( DimensionElementPrincipalName('Operation Program' ,sProgramFrom ) ,8 , 4 ) ;
#    sExportProgramTo = SUBST( DimensionElementPrincipalName('Operation Program' ,sProgramTo ) ,8 , 4 ) ;


#######EDITED BY R.H 19122019

    sProgramFrom = DimensionElementPrincipalName('Program' , CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Program' ) );
    sProgramTo = DimensionElementPrincipalName('Program' , CELLGETS ( 'Budget Transfers' , pTransferTo , 'Program' ) );

    
#    sExportProgramFrom = SUBST( DimensionElementPrincipalName('Program' ,sProgramFrom ) ,8 , 4 ) ;
#    sExportProgramTo = SUBST( DimensionElementPrincipalName('Program' ,sProgramTo ) ,8 , 4 ) ;

    sExportProgramFrom = CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Program' ) ;
    sExportProgramTo = CELLGETS ( 'Budget Transfers' , pTransferTo , 'Program' ) ;

    AsciiOutput( sDebugFile, 'Transfer from program: ' | sExportProgramFrom );
    AsciiOutput( sDebugFile, 'Transfer to program: ' | sExportProgramTo );


####### EDITED ON 05082019 BY RAQUEEN HENDRIQUES #########

    sCreatorNameFrom = CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Creator' );
    sCreatorNameTo = CELLGETS ( 'Budget Transfers' , pTransferTo , 'Creator' );

    AsciiOutput( sDebugFile, 'Transfer from program Creator Name: ' |sCreatorNameFrom );
    AsciiOutput( sDebugFile, 'Transfer to program Creator Name: ' |  sCreatorNameTo );

    sCreatorDateFrom = CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Create Date' );
    sCreatorDateTo = CELLGETS ( 'Budget Transfers' , pTransferTo , 'Create Date' );

sJustificationFrom = CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Reason' ) ;
sJustificationTo = CELLGETS ( 'Budget Transfers' , pTransferTo , 'Reason' ) ;

sCreatorDateFromYear = Subst(sCreatorDateFrom,3,2);
sCreatorDateFromMonth = Subst(sCreatorDateFrom,5,2);
sCreatorDateFromDay = Subst(sCreatorDateFrom,7,2);


IF( sCreatorDateFromMonth @= '01');

   sCreatorDateFromMonth = 'Jan';

ELSEIF( sCreatorDateFromMonth @= '02');

  sCreatorDateFromMonth = 'Feb';

ELSEIF( sCreatorDateFromMonth @= '03');

  sCreatorDateFromMonth = 'Mar';

ELSEIF( sCreatorDateFromMonth @= '04');

  sCreatorDateFromMonth = 'Apr';

ELSEIF( sCreatorDateFromMonth @= '05');

  sCreatorDateFromMonth = 'May';


ELSEIF( sCreatorDateFromMonth @= '06');

  sCreatorDateFromMonth = 'Jun';


ELSEIF( sCreatorDateFromMonth @= '07');

  sCreatorDateFromMonth = 'Jul';


ELSEIF( sCreatorDateFromMonth @= '08');

  sCreatorDateFromMonth = 'Aug';


ELSEIF( sCreatorDateFromMonth @= '09');

  sCreatorDateFromMonth = 'Sep';


ELSEIF( sCreatorDateFromMonth @= '10');

  sCreatorDateFromMonth = 'Oct';


ELSEIF( sCreatorDateFromMonth @= '11');

  sCreatorDateFromMonth = 'Nov';


ELSEIF( sCreatorDateFromMonth @= '12');

  sCreatorDateFromMonth = 'Dec';


ENDIF;


sCreatorDateToYear = Subst(sCreatorDateTo,3,2);
sCreatorDateToMonth = Subst(sCreatorDateTo,5,2);
sCreatorDateToDay = Subst(sCreatorDateTo,7,2);


IF( sCreatorDateToMonth @= '01');

   sCreatorDateToMonth = 'Jan';

ELSEIF( sCreatorDateToMonth @= '02');

  sCreatorDateToMonth = 'Feb';

ELSEIF( sCreatorDateToMonth @= '03');

  sCreatorDateToMonth = 'Mar';

ELSEIF( sCreatorDateToMonth @= '04');

  sCreatorDateToMonth = 'Apr';

ELSEIF( sCreatorDateToMonth @= '05');

  sCreatorDateToMonth = 'May';


ELSEIF( sCreatorDateToMonth @= '06');

  sCreatorDateToMonth = 'Jun';


ELSEIF( sCreatorDateToMonth @= '07');

  sCreatorDateToMonth = 'Jul';


ELSEIF( sCreatorDateToMonth @= '08');

  sCreatorDateToMonth = 'Aug';


ELSEIF( sCreatorDateToMonth @= '09');

  sCreatorDateToMonth = 'Sep';


ELSEIF( sCreatorDateToMonth @= '10');

  sCreatorDateToMonth = 'Oct';


ELSEIF( sCreatorDateToMonth @= '11');

  sCreatorDateToMonth = 'Nov';


ELSEIF( sCreatorDateToMonth @= '12');

  sCreatorDateToMonth = 'Dec';


ENDIF;

sCreatorDateFinalFrom = sCreatorDateFromDay|'-'|sCreatorDateFromMonth|'-'|sCreatorDateFromYear;
sCreatorDateFinalTo = sCreatorDateToDay|'-'|sCreatorDateToMonth|'-'|sCreatorDateToYear;

    AsciiOutput( sDebugFile, 'Transfer from program Creator Date: ' | sCreatorDateFinalFrom );
    AsciiOutput( sDebugFile, 'Transfer to program Creator Date: ' | sCreatorDateFinalTo );


#####################################################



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
       sODBCname = CellGetS( 'cDB Configuration', 'Development', 'Export to approval table', 'ODBC Name' );
       sUser = CellGetS( 'cDB Configuration', 'Development', 'Export to approval table', 'User' );
       sPassword = CellGetS( 'cDB Configuration', 'Development', 'Export to approval table', 'Password' );
       sTableName = CellGetS( 'cDB Configuration', 'Development', 'Export to approval table', 'Table Name' );

   ElseIf ( sRunMode @= 'Prod' );
       sODBCname = CellGetS( 'cDB Configuration', 'Production', 'Export to approval table', 'ODBC Name' );
       sUser = CellGetS( 'cDB Configuration', 'Production', 'Export to approval table', 'User' );
       sPassword = CellGetS( 'cDB Configuration', 'Production', 'Export to approval table', 'Password' );
       sTableName = CellGetS( 'cDB Configuration', 'Development', 'Export to approval table', 'Table Name' );

   Else;
        AsciiOutput( sDebugFile, 'No server type found' );
       ProcessQuit;
   EndIf;


ODBCOpenEx( sODBCname , sUser , sPassword,1);

#============ Test Export request=============================#


#   ExecuteProcess ( 'AJ.SQL.Export.Request' , 'pTransferFrom',pTransferFrom );

#   nRequestFrom = gRequestResult ;
#   nExistFrom = gExistResult;

#   ExecuteProcess ( 'AJ.SQL.Export.Request' , 'pTransferTo ',pTransferTo );

#   nRequestTo = gRequestResult ;
#   nExistTo = gExistResult;

#   nRequestTo = gRequestResult ;
#   nExistTo = gExistResult;

# ======= Log data count =======#
  
#  AsciiOutput( sDebugFile, 'Transfer from Rows found : '   | NumberToString( nExistFrom ) );
#  AsciiOutput( sDebugFile, 'Transfer from Rows requested : '   | NumberToString( nRequestFrom ) );

#  AsciiOutput( sDebugFile, 'Transfer to Rows found : '   | NumberToString( nExistTo ) );
#  AsciiOutput( sDebugFile, 'Transfer to Rows requested : '   | NumberToString( nRequestTo ) );

# ======= Log data delete =======#

#   IF ( nExistFrom > 0 &  nRequestFrom = 0 );
#      AsciiOutput( sDebugFile, 'Transfer from Rows deleted ');
#   ENDIF;

#   IF ( nExistTo > 0 &  nRequestTo = 0 );
#      AsciiOutput( sDebugFile, 'Transfer to Rows deleted ');
#   ENDIF;


#ViewZeroOut( 'Budget Transfer Details Accrual', 'ViewZeroOut_Accrual');

#ViewExtractSkipZeroesSet ( 'Budget Transfer Details Accrual', 'ViewZeroOut_Accrual',1);

#=========== Insert in DataBase pTransferFrom data =============#
#IF ( nRequestFrom = 0 );
 
vStatus = CellGetS('Budget Transfers',pTransferFrom, 'Approval status');
vTStatus = CellGetS('Budget Transfers',pTransferFrom, 'Transfer status');
   nTotalFromValue = CellGetN( CubeName , sAccountFromName , sProgramFrom, 'Total Year' , sYear ,  pTransferFrom , 'Value' );

vYear = subst( pTransferFrom, 1,4);
vDepno = subst( pTransferFrom, 8,4);
vTransferNo = subst( pTransferFrom, 15,2);
vRandomNo = vYear|vDepno|vTransferNo;

#vTransfer = vYear|' '|vDepno|' '|vTransferNo|' '|' From '|' To ';
vTransfer = vYear|'-'|vDepno|'-'|vTransferNo;

#If ( vStatus @= 'REJECT' );

#vRandomNo = vYear|vDepno|vTransferNo|'00';

#ELSE;

#vRandomNo = vYear|vDepno|vTransferNo;

#ENDIF;


If ( vStatus @= 'APPROVE'  % vTStatus @= 'COMPLETED');

PROCESSQUIT;

ENDIF;

IF( nTotalFromValue <> 0);

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% (DOCUMENT_ID, DOCUMENT_NUMBER, DOCUMENT_TYPE, DESCRIPTION, FROM_PROGRAM, TO_PROGRAM,  FROM_ACCOUNT, TO_ACCOUNT, STATUS, SOURCE, AMOUNT, SUBMIT_DATE, APPROVER_NAME, APPROVER_NUMBER, JUSTIFICATION, IBM_APPROVAL_SEQ, NOTIF_RESPOND ) 
                                                               SELECT  %vRandomNo%, ''%vTransfer%''  , ''TRANSFERS'', ''%sJustificationFrom%'', ''% sExportProgramFrom%'', ''%sExportProgramTo%'', ''%sExportFromAccountAr%'', ''%sExportToAccountAr%'', ''IN PROGRESS'', ''IBM'', %nTotalFromValue%,  ''%sCreatorDateFinalFrom%'', ''Khalifa Saeed Al Aleeli'', ''FD100143'', ''%sJustificationFrom%'', ''7'', ''IN PROGRESS'' From  DUAL ;
                                                       ' ) 
                       );


       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Director of government budgets department Export Status' );

  EndIf;









573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,9

#****Begin: Generated Statements***
#****End: Generated Statements****

ODBCOutput( sODBCname , 'commit;' );

ODBCClose(sODBCname);

#EXECUTEPROCESS('AJ.Cube.Import.Transfer.Status');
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
