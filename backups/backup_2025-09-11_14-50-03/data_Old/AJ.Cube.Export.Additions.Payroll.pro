601,100
602,"AJ.Cube.Export.Additions.Payroll"
562,"NULL"
586,
585,
564,
565,"ubB1Sg]3i9?asJC\1rJgBattO;]LeNnQDAE4>:T0fEuQJKfL;O4pSJsn3x^sGgVTW1Yq9Y5RcqQh_aZF[03m>6RBfpG]omm26eK1IgRw7<c7fecONOqcuI=y>Aa?VRrdQ1clarZgKcapPr2c6Zc`1wbvjj6dxUdmG^MqzweexG9g;wk3FFBTXL_\Cg@rznvcSfsGwhmR"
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
pAdditionalBudget
pTransferAccount
pAccount
561,3
2
2
2
590,3
pAdditionalBudget,""
pTransferAccount,""
pAccount,""
637,3
pAdditionalBudget,"Write Additional Budget No"
pTransferAccount,""
pAccount,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,245

#****Begin: Generated Statements***
#****End: Generated Statements****

#===================
# Constants

cProcess = GetProcessName();
cTimeStamp = TimSt( Now, '\Y\m\d\h\i\s' );
sRandomInt = NumberToString( INT( RAND( ) * 1000 ));
sDebugFile = GetProcessErrorFileDirectory | cProcess | '.' | cTimeStamp | '.' | sRandomInt ;
SetODBCUnicodeInterface=1;
#=====MKamal 201901081400 =====#
#========== Test pAdditionalBudget status=======#

IF ( ATTRS ( 'Transfer', pAdditionalBudget , 'Status' ) @<> 'Finance');
   AsciiOutput( sDebugFile, 'Transfer  is not closed yet' );
   ProcessQuit;
Endif;

#========== Open ODBC Connection =========#
       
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
       ProcessQuit;
   EndIf;


ODBCOpenEx( sODBCname , sUser , sPassword,1);

#=====MKamal 201901081400 =====#

CubeName =  'Budget Transfer Details Accrual';

sStatus = ATTRS ( 'Transfer', pAdditionalBudget, 'Status');

sAccountAlias = CELLGETS ( 'Budget Transfers' , pAdditionalBudget , 'Account' );
 AsciiOutput( sDebugFile, sAccountAlias);

sExportAccount = ATTRS ( 'Account Financial' , DimensionElementPrincipalName('Account Financial' , sAccountAlias) , 'Account Number - Export' );
 
#sExportAccount = pTransferAccount;

sExportAccountName = CELLGETS ( 'Budget Transfers' , pAdditionalBudget , 'Account' );

AsciiOutput( sDebugFile, sExportAccount);

#sAccount =  ATTRS('Account Financial ' ,DimensionElementPrincipalName('Account Financial',sAccountAlias), 'Account Number');

sAccount = pAccount;

AsciiOutput( sDebugFile, sAccount);

sProgram = CELLGETS ( 'Budget Transfers' , pAdditionalBudget , 'Program' );
AsciiOutput( sDebugFile, sProgram);

#sExportProgram = SUBST( DimensionElementPrincipalName('Operation Program' ,sProgram) ,8 , 4 ) ;

#EDITED BY R.H ON 19122019

sExportProgram = SUBST( DimensionElementPrincipalName('Program' ,sProgram) ,8 , 4 ) ;


sExportProgramName = CELLGETS ( 'Budget Transfers' , pAdditionalBudget , 'Program' );

sJustification = CELLGETS ( 'Budget Transfers' , pAdditionalBudget , 'Reason' );

AsciiOutput( sDebugFile, sExportProgram);

sYear = SUBST ( pAdditionalBudget , 1 , 4 );
sDepartmentNo = SUBST ( pAdditionalBudget , 8 , 4 );



####### EDITED ON 05082019 BY RAQUEEN HENDRIQUES #########

    sCreatorName = CELLGETS ( 'Budget Transfers' , pAdditionalBudget , 'Creator' );

    AsciiOutput( sDebugFile, 'Transfer from program Creator Name: ' |sCreatorName );


    sCreatorDate = CELLGETS ( 'Budget Transfers' , pAdditionalBudget , 'Create Date' );

sCreatorDateFromYear = Subst(sCreatorDate,3,2);
sCreatorDateMonth = Subst(sCreatorDate,5,2);
sCreatorDateFromDay = Subst(sCreatorDate,7,2);


IF( sCreatorDateMonth @= '01');

   sCreatorDateMonth = 'Jan';

ELSEIF( sCreatorDateMonth @= '02');

   sCreatorDateMonth = 'Feb';

ELSEIF( sCreatorDateMonth @= '03');

   sCreatorDateMonth = 'Mar';

ELSEIF( sCreatorDateMonth @= '04');

   sCreatorDateMonth = 'Apr';

ELSEIF( sCreatorDateMonth @= '05');

   sCreatorDateMonth = 'May';


ELSEIF( sCreatorDateMonth @= '06');

   sCreatorDateMonth = 'Jun';


ELSEIF( sCreatorDateMonth @= '07');

   sCreatorDateMonth = 'Jul';


ELSEIF( sCreatorDateMonth @= '08');

   sCreatorDateMonth = 'Aug';


ELSEIF( sCreatorDateMonth @= '09');

   sCreatorDateMonth = 'Sep';


ELSEIF( sCreatorDateMonth @= '10');

   sCreatorDateMonth = 'Oct';


ELSEIF( sCreatorDateMonth @= '11');

   sCreatorDateMonth = 'Nov';


ELSEIF( sCreatorDateMonth @= '12');

  sCreatorDateMonth = 'Dec';


ENDIF;

sCreatorDateFinal = sCreatorDateFromDay|'-'|sCreatorDateMonth|'-'|sCreatorDateFromYear;

#===========Global Variables=#

#NumericGlobalVariable( 'gRequestResult' );
#NumericGlobalVariable( 'gExistResult' );

#============ Test Export request=============================#


#   ExecuteProcess ( 'AJ.SQL.Export.Request.Additions' , 'pAdditionalBudget',pAdditionalBudget );

# nRequest = gRequestResult ;
# nExist = gExistResult;

# ======= Log data count =======#
#  AsciiOutput( sDebugFile, 'Rows found : '   | NumberToString( nExist ) );
#  AsciiOutput( sDebugFile, 'Rows requested : '   | NumberToString( nRequest ) );

# ======= Log data delete =======#

#   IF ( nExist > 0 &  nRequest = 0 );
#      AsciiOutput( sDebugFile, 'Rows deleted ');
#   ENDIF;

# IF ( nRequest = 0 );


#=========== Insert in DataBase =============#
#=====MKamal 201901081400 Modify =====#
 vStatus = CellGetS('Budget Transfers',pAdditionalBudget, 'Approval status');
vTStatus = CellGetS('Budget Transfers',pAdditionalBudget, 'Transfer status');
 nTotalValue = CellGetN( CubeName , sAccount , sProgram, 'Total Year' , sYear ,  pAdditionalBudget , 'Value' );

vYear = subst( pAdditionalBudget, 1,4);
vDepno = subst( pAdditionalBudget, 8,4);
vTransferNo = subst( pAdditionalBudget, 15,2);
vRandomNo = vYear|vDepno|vTransferNo;

vAdditionalBudget = vYear|'-'|vDepno|'-'|vTransferNo;

If ( vStatus @= 'REJECT' );

vRandomNo = vYear|vDepno|vTransferNo|'00';

ELSE;

vRandomNo = vYear|vDepno|vTransferNo;

ENDIF;

If ( vStatus @= 'APPROVE'  % vTStatus @= 'COMPLETED');

PROCESSQUIT;

ENDIF;

###### Jan #####

if (   nTotalValue <> 0 );


ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( DOCUMENT_ID, DOCUMENT_NUMBER, DOCUMENT_TYPE, DESCRIPTION, FROM_PROGRAM, TO_PROGRAM,  FROM_ACCOUNT, TO_ACCOUNT,STATUS, SOURCE, AMOUNT, SUBMIT_DATE, APPROVER_NAME, APPROVER_NUMBER, JUSTIFICATION ) 
                                                               SELECT  %vRandomNo%, ''%vAdditionalBudget%''  ,  ''ADDITIONAL BUDGET'', ''Additional Budget'',''%sExportProgramName%'', ''Null'', ''%sExportAccountName%'', ''Null'' ,''IN PROGRESS'', ''IBM'', % nTotalValue%,  ''%sCreatorDateFinal%'', ''مروان احمد عبدالله العلي'', ''AG100702'', ''%sJustification%''  FROM DUAL  ;
                                                       ' ) 
                       );




#=====MKamal 201901082110  =====#

#Write YES in Transfer Budget Cube when Export Data is successful

CellPutS ( 'Yes' , 'Budget Transfers' ,  pAdditionalBudget , 'Export' );




endif; 


#endif; 

573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,10

#****Begin: Generated Statements***
#****End: Generated Statements****


ODBCOutput( sODBCname , 'commit;' );

ODBCClose(sODBCname);

EXECUTEPROCESS('AJ.Cube.Import.Additional.Budget.Status');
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
