601,100
602,"New.AJ.Cube.Export.Additional.Budget.Payroll.Government.Budget.Department"
562,"NULL"
586,
585,
564,
565,"gPfelOcaL<n6iw[ZpRpHY]rK91rDBYT`G<sFj5BW5lSm\8VXm^f>[leABAM>Mds1\8m>5_zw66P<]KkF<M24pkX9;y0hZ1vITFe2R6vWeD[[^l@uwGLSkzFxr`RB_bIjGMGEZ:^N9HT:SX5ooNS<1?tX^?m]S6GlB4Dsd1U=fn1hz9u;Rsz6Nx[Qao8=t?hB7u9k4xrE"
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
pTransferFrom
pAccountFrom
pTransferAccountFrom
561,3
2
2
2
590,3
pTransferFrom,"2022 - 1001 - 43 From"
pAccountFrom,"الرواتب"
pTransferAccountFrom,"1001 - خ.م/ إدارة الموارد المالية بكفاءة و فعالية"
637,3
pTransferFrom,""
pAccountFrom,""
pTransferAccountFrom,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,261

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
   AsciiOutput( sDebugFile, 'Transfer  Status is not Government Budget Department' );
   ProcessQuit;
Endif;

#=====Initialize Variables =====#

    ErrorCount = 0;

    CubeName =  'Budget Transfer Details Accrual';

sStatusFrom = ATTRS ( 'Transfer', pTransferFrom, 'Status');


    sAccountFromAlias = CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Account' );


    AsciiOutput( sDebugFile, 'Transfer from account alias: ' | sAccountFromAlias );




    sAccountFromName =  pAccountFrom;


    AsciiOutput( sDebugFile, 'Transfer from account name: ' | sAccountFromName );


    sExportFromAccount = ATTRS ( 'Account Financial' , DimensionElementPrincipalName('Account Financial' , sAccountFromAlias ) , 'Account Number - Export' );



sExportFromAccountAr = CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Account' );


    AsciiOutput( sDebugFile, 'Transfer from export Account: ' | sExportFromAccount );





#######EDITED BY R.H 19122019

    sProgramFrom = DimensionElementPrincipalName('Program' , CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Program' ) );


    


    sExportProgramFrom = CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Program' ) ;


    AsciiOutput( sDebugFile, 'Transfer from program: ' | sExportProgramFrom );



####### EDITED ON 05082019 BY RAQUEEN HENDRIQUES #########

    sCreatorNameFrom = CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Creator' );
 

    AsciiOutput( sDebugFile, 'Transfer from program Creator Name: ' |sCreatorNameFrom );


    sCreatorDateFrom = CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Create Date' );


sJustificationFrom = CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Reason' ) ;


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




sCreatorDateFinalFrom = sCreatorDateFromDay|'-'|sCreatorDateFromMonth|'-'|sCreatorDateFromYear;


    AsciiOutput( sDebugFile, 'Transfer from program Creator Date: ' | sCreatorDateFinalFrom );



#####################################################



    sYear = SUBST ( pTransferFrom , 1 , 4 );
    sDepartmentNo = SUBST ( pTransferFrom , 8 , 4 );

#===========Validate Transfer Data======#

    If ( sAccountFromName @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element account data is invalid' );
        ErrorCount = ErrorCount + 1;

    ElseIf ( sExportFromAccount @= '' );
        AsciiOutput( sDebugFile, 'Account ' | sAccountFromName | ' has no export account attribute' );
        ErrorCount = ErrorCount + 1;

    ElseIf ( sProgramFrom @= '' );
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


 
vStatus = CellGetS('Budget Transfers',pTransferFrom, 'Approval status');
vTStatus = CellGetS('Budget Transfers',pTransferFrom, 'Transfer status');
   nTotalFromValue = CellGetN( CubeName , sAccountFromName , sProgramFrom, 'Total Year' , sYear ,  pTransferFrom , 'Value' );

vYear = subst( pTransferFrom, 1,4);
vDepno = subst( pTransferFrom, 8,4);
vTransferNo = subst( pTransferFrom, 15,2);
vRandomNo = vYear|vDepno|vTransferNo;


vTransfer = vYear|'-'|vDepno|'-'|vTransferNo;




If ( vStatus @= 'APPROVE'  % vTStatus @= 'COMPLETED');

PROCESSQUIT;

ENDIF;

IF( nTotalFromValue <> 0);

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% (DOCUMENT_ID, DOCUMENT_NUMBER, DOCUMENT_TYPE, DESCRIPTION, FROM_PROGRAM, TO_PROGRAM,  FROM_ACCOUNT, TO_ACCOUNT, STATUS, SOURCE, AMOUNT, SUBMIT_DATE, APPROVER_NAME, APPROVER_NUMBER, JUSTIFICATION, IBM_APPROVAL_SEQ, NOTIF_RESPOND ) 
                                                               SELECT  %vRandomNo%, ''%vTransfer%''  , ''ADDITIONAL BUDGET'', ''%sJustificationFrom%'', ''% sExportProgramFrom%'', ''Null'', ''%sExportFromAccountAr%'', ''Null'', ''IN PROGRESS'', ''IBM'', %nTotalFromValue%,  ''%sCreatorDateFinalFrom%'', ''Khalifa Saeed Al Aleeli'', ''FD100143'', ''%sJustificationFrom%'', ''6'', ''APPROVE'' From  DUAL ;
                                                       ' ) 
                       );


       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Government budget department Review Export Status' );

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
