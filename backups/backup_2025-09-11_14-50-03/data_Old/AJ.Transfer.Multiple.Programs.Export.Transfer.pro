601,100
602,"AJ.Transfer.Multiple.Programs.Export.Transfer"
562,"NULL"
586,
585,
564,
565,"rYpZ1pAS:C4<D4B6xXa3IW=CJzPWXHF1hg@x;_lt8CA9zukc=ik<Jb^vHf4rn^pkyf5[edsA??Hrh6sBO53^XWZ_eCD4a\y5v=d;O?paDLs0v:=?M9<RD^ko3ZSFBgy;z<7_O3A2RlCt?fU30`o`s<FNk;Gt@zmPhx]Noh`5DahnaS9?=TO9C0;xYb6e9Q]YEE?lqe7>"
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
572,8108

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

    sAccountFrom1Alias = CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Account 1' );
    sAccountTo1Alias = CELLGETS ( 'Budget Transfers' , pTransferTo , 'Account 1' );

    AsciiOutput( sDebugFile, 'Transfer from account alias: ' | sAccountFrom1Alias );
    AsciiOutput( sDebugFile, 'Transfer to account alias: ' | sAccountTo1Alias );

    sAccountFrom2Alias = CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Account 2' );
    sAccountTo2Alias = CELLGETS ( 'Budget Transfers' , pTransferTo , 'Account 2' );

    AsciiOutput( sDebugFile, 'Transfer from account alias: ' | sAccountFrom2Alias );
    AsciiOutput( sDebugFile, 'Transfer to account alias: ' | sAccountTo2Alias );

    sAccountFrom3Alias = CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Account 3' );
    sAccountTo3Alias = CELLGETS ( 'Budget Transfers' , pTransferTo , 'Account 3' );

    AsciiOutput( sDebugFile, 'Transfer from account alias: ' | sAccountFrom3Alias );
    AsciiOutput( sDebugFile, 'Transfer to account alias: ' | sAccountTo3Alias );

    sAccountFrom4Alias = CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Account 4' );
    sAccountTo4Alias = CELLGETS ( 'Budget Transfers' , pTransferTo , 'Account 4' );

    AsciiOutput( sDebugFile, 'Transfer from account alias: ' | sAccountFrom4Alias );
    AsciiOutput( sDebugFile, 'Transfer to account alias: ' | sAccountTo4Alias );


    sAccountFrom5Alias = CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Account 5' );
    sAccountTo5Alias = CELLGETS ( 'Budget Transfers' , pTransferTo , 'Account 5' );

    AsciiOutput( sDebugFile, 'Transfer from account alias: ' | sAccountFrom5Alias );
    AsciiOutput( sDebugFile, 'Transfer to account alias: ' | sAccountTo5Alias );

    sAccountFrom6Alias = CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Account 6' );
    sAccountTo6Alias = CELLGETS ( 'Budget Transfers' , pTransferTo , 'Account 6' );

    AsciiOutput( sDebugFile, 'Transfer from account alias: ' | sAccountFrom6Alias );
    AsciiOutput( sDebugFile, 'Transfer to account alias: ' | sAccountTo6Alias );

    sAccountFrom7Alias = CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Account 7' );
    sAccountTo7Alias = CELLGETS ( 'Budget Transfers' , pTransferTo , 'Account 7' );

    AsciiOutput( sDebugFile, 'Transfer from account alias: ' | sAccountFrom7Alias );
    AsciiOutput( sDebugFile, 'Transfer to account alias: ' | sAccountTo7Alias );

    sAccountFrom8Alias = CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Account 8' );
    sAccountTo8Alias = CELLGETS ( 'Budget Transfers' , pTransferTo , 'Account 8' );

    AsciiOutput( sDebugFile, 'Transfer from account alias: ' | sAccountFrom8Alias );
    AsciiOutput( sDebugFile, 'Transfer to account alias: ' | sAccountTo8Alias );

    sAccountFrom9Alias = CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Account 9' );
    sAccountTo9Alias = CELLGETS ( 'Budget Transfers' , pTransferTo , 'Account 9' );

    AsciiOutput( sDebugFile, 'Transfer from account alias: ' | sAccountFrom9Alias );
    AsciiOutput( sDebugFile, 'Transfer to account alias: ' | sAccountTo9Alias );

    sAccountFrom10Alias = CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Account 10' );
    sAccountTo10Alias = CELLGETS ( 'Budget Transfers' , pTransferTo , 'Account 10' );

    AsciiOutput( sDebugFile, 'Transfer from account alias: ' | sAccountFrom10Alias );
    AsciiOutput( sDebugFile, 'Transfer to account alias: ' | sAccountTo10Alias );

####################################################################################

    sAccountFromName1 =  ATTRS('Account Financial ' ,DimensionElementPrincipalName('Account Financial', sAccountFrom1Alias ), 'Account Number' );
    sAccountToName1 =  ATTRS('Account Financial ' ,DimensionElementPrincipalName('Account Financial', sAccountTo1Alias ), 'Account Number' );

    AsciiOutput( sDebugFile, 'Transfer from account name: ' | sAccountFromName1 );
    AsciiOutput( sDebugFile, 'Transfer to account name: ' | sAccountToName1 );


    sAccountFromName2 =  ATTRS('Account Financial ' ,DimensionElementPrincipalName('Account Financial', sAccountFrom2Alias ), 'Account Number' );
    sAccountToName2 =  ATTRS('Account Financial ' ,DimensionElementPrincipalName('Account Financial', sAccountTo2Alias ), 'Account Number' );

    AsciiOutput( sDebugFile, 'Transfer from account name: ' | sAccountFromName2 );
    AsciiOutput( sDebugFile, 'Transfer to account name: ' | sAccountToName2 );


    sAccountFromName3 =  ATTRS('Account Financial ' ,DimensionElementPrincipalName('Account Financial', sAccountFrom3Alias ), 'Account Number' );
    sAccountToName3 =  ATTRS('Account Financial ' ,DimensionElementPrincipalName('Account Financial', sAccountTo3Alias ), 'Account Number' );

    AsciiOutput( sDebugFile, 'Transfer from account name: ' | sAccountFromName3 );
    AsciiOutput( sDebugFile, 'Transfer to account name: ' | sAccountToName3 );

    sAccountFromName4 =  ATTRS('Account Financial ' ,DimensionElementPrincipalName('Account Financial', sAccountFrom4Alias ), 'Account Number' );
    sAccountToName4 =  ATTRS('Account Financial ' ,DimensionElementPrincipalName('Account Financial', sAccountTo4Alias ), 'Account Number' );

    AsciiOutput( sDebugFile, 'Transfer from account name: ' | sAccountFromName4 );
    AsciiOutput( sDebugFile, 'Transfer to account name: ' | sAccountToName4 );


    sAccountFromName5 =  ATTRS('Account Financial ' ,DimensionElementPrincipalName('Account Financial', sAccountFrom5Alias ), 'Account Number' );
    sAccountToName5 =  ATTRS('Account Financial ' ,DimensionElementPrincipalName('Account Financial', sAccountTo5Alias ), 'Account Number' );

    AsciiOutput( sDebugFile, 'Transfer from account name: ' | sAccountFromName5 );
    AsciiOutput( sDebugFile, 'Transfer to account name: ' | sAccountToName5 );



    sAccountFromName6 =  ATTRS('Account Financial ' ,DimensionElementPrincipalName('Account Financial', sAccountFrom6Alias ), 'Account Number' );
    sAccountToName6 =  ATTRS('Account Financial ' ,DimensionElementPrincipalName('Account Financial', sAccountTo6Alias ), 'Account Number' );

    AsciiOutput( sDebugFile, 'Transfer from account name: ' | sAccountFromName6 );
    AsciiOutput( sDebugFile, 'Transfer to account name: ' | sAccountToName6 );

    sAccountFromName7 =  ATTRS('Account Financial ' ,DimensionElementPrincipalName('Account Financial', sAccountFrom7Alias ), 'Account Number' );
    sAccountToName7 =  ATTRS('Account Financial ' ,DimensionElementPrincipalName('Account Financial', sAccountTo7Alias ), 'Account Number' );

    AsciiOutput( sDebugFile, 'Transfer from account name: ' | sAccountFromName7 );
    AsciiOutput( sDebugFile, 'Transfer to account name: ' | sAccountToName7 );

    sAccountFromName8 =  ATTRS('Account Financial ' ,DimensionElementPrincipalName('Account Financial', sAccountFrom8Alias ), 'Account Number' );
    sAccountToName8 =  ATTRS('Account Financial ' ,DimensionElementPrincipalName('Account Financial', sAccountTo8Alias ), 'Account Number' );

    AsciiOutput( sDebugFile, 'Transfer from account name: ' | sAccountFromName8 );
    AsciiOutput( sDebugFile, 'Transfer to account name: ' | sAccountToName8 );

    sAccountFromName9 =  ATTRS('Account Financial ' ,DimensionElementPrincipalName('Account Financial', sAccountFrom9Alias ), 'Account Number' );
    sAccountToName9 =  ATTRS('Account Financial ' ,DimensionElementPrincipalName('Account Financial', sAccountTo9Alias ), 'Account Number' );

    AsciiOutput( sDebugFile, 'Transfer from account name: ' | sAccountFromName9 );
    AsciiOutput( sDebugFile, 'Transfer to account name: ' | sAccountToName9 );

    sAccountFromName10 =  ATTRS('Account Financial ' ,DimensionElementPrincipalName('Account Financial', sAccountFrom10Alias ), 'Account Number' );
    sAccountToName10 =  ATTRS('Account Financial ' ,DimensionElementPrincipalName('Account Financial', sAccountTo10Alias ), 'Account Number' );

    AsciiOutput( sDebugFile, 'Transfer from account name: ' | sAccountFromName10 );
    AsciiOutput( sDebugFile, 'Transfer to account name: ' | sAccountToName10 );






################################################################################################

    sExportFromAccount1 = ATTRS ( 'Account Financial' , DimensionElementPrincipalName('Account Financial' , sAccountFrom1Alias ) , 'Account Number - Export' );
    sExportToAccount1 = ATTRS ( 'Account Financial' , DimensionElementPrincipalName('Account Financial' , sAccountTo1Alias ) , 'Account Number - Export' );

    AsciiOutput( sDebugFile, 'Transfer from export Account: ' | sExportFromAccount1 );
    AsciiOutput( sDebugFile, 'Transfer to export Account: ' | sExportToAccount1 );

    sExportFromAccount2 = ATTRS ( 'Account Financial' , DimensionElementPrincipalName('Account Financial' , sAccountFrom2Alias ) , 'Account Number - Export' );
    sExportToAccount2 = ATTRS ( 'Account Financial' , DimensionElementPrincipalName('Account Financial' , sAccountTo2Alias ) , 'Account Number - Export' );

    AsciiOutput( sDebugFile, 'Transfer from export Account: ' | sExportFromAccount2 );
    AsciiOutput( sDebugFile, 'Transfer to export Account: ' | sExportToAccount2 );

    sExportFromAccount3 = ATTRS ( 'Account Financial' , DimensionElementPrincipalName('Account Financial' , sAccountFrom3Alias ) , 'Account Number - Export' );
    sExportToAccount3 = ATTRS ( 'Account Financial' , DimensionElementPrincipalName('Account Financial' , sAccountTo3Alias ) , 'Account Number - Export' );

    AsciiOutput( sDebugFile, 'Transfer from export Account: ' | sExportFromAccount3 );
    AsciiOutput( sDebugFile, 'Transfer to export Account: ' | sExportToAccount3 );


    sExportFromAccount4 = ATTRS ( 'Account Financial' , DimensionElementPrincipalName('Account Financial' , sAccountFrom4Alias ) , 'Account Number - Export' );
    sExportToAccount4 = ATTRS ( 'Account Financial' , DimensionElementPrincipalName('Account Financial' , sAccountTo4Alias ) , 'Account Number - Export' );

    AsciiOutput( sDebugFile, 'Transfer from export Account: ' | sExportFromAccount4 );
    AsciiOutput( sDebugFile, 'Transfer to export Account: ' | sExportToAccount4 );

    sExportFromAccount5 = ATTRS ( 'Account Financial' , DimensionElementPrincipalName('Account Financial' , sAccountFrom5Alias ) , 'Account Number - Export' );
    sExportToAccount5 = ATTRS ( 'Account Financial' , DimensionElementPrincipalName('Account Financial' , sAccountTo5Alias ) , 'Account Number - Export' );

    AsciiOutput( sDebugFile, 'Transfer from export Account: ' | sExportFromAccount5 );
    AsciiOutput( sDebugFile, 'Transfer to export Account: ' | sExportToAccount5 );

    sExportFromAccount6 = ATTRS ( 'Account Financial' , DimensionElementPrincipalName('Account Financial' , sAccountFrom6Alias ) , 'Account Number - Export' );
    sExportToAccount6 = ATTRS ( 'Account Financial' , DimensionElementPrincipalName('Account Financial' , sAccountTo6Alias ) , 'Account Number - Export' );

    AsciiOutput( sDebugFile, 'Transfer from export Account: ' | sExportFromAccount6 );
    AsciiOutput( sDebugFile, 'Transfer to export Account: ' | sExportToAccount6 );

    sExportFromAccount7 = ATTRS ( 'Account Financial' , DimensionElementPrincipalName('Account Financial' , sAccountFrom7Alias ) , 'Account Number - Export' );
    sExportToAccount7 = ATTRS ( 'Account Financial' , DimensionElementPrincipalName('Account Financial' , sAccountTo7Alias ) , 'Account Number - Export' );

    AsciiOutput( sDebugFile, 'Transfer from export Account: ' | sExportFromAccount7 );
    AsciiOutput( sDebugFile, 'Transfer to export Account: ' | sExportToAccount7 );

    sExportFromAccount8 = ATTRS ( 'Account Financial' , DimensionElementPrincipalName('Account Financial' , sAccountFrom8Alias ) , 'Account Number - Export' );
    sExportToAccount8 = ATTRS ( 'Account Financial' , DimensionElementPrincipalName('Account Financial' , sAccountTo8Alias ) , 'Account Number - Export' );

    AsciiOutput( sDebugFile, 'Transfer from export Account: ' | sExportFromAccount8 );
    AsciiOutput( sDebugFile, 'Transfer to export Account: ' | sExportToAccount8 );

    sExportFromAccount9 = ATTRS ( 'Account Financial' , DimensionElementPrincipalName('Account Financial' , sAccountFrom9Alias ) , 'Account Number - Export' );
    sExportToAccount9 = ATTRS ( 'Account Financial' , DimensionElementPrincipalName('Account Financial' , sAccountTo9Alias ) , 'Account Number - Export' );

    AsciiOutput( sDebugFile, 'Transfer from export Account: ' | sExportFromAccount9 );
    AsciiOutput( sDebugFile, 'Transfer to export Account: ' | sExportToAccount9 );


    sExportFromAccount10 = ATTRS ( 'Account Financial' , DimensionElementPrincipalName('Account Financial' , sAccountFrom10Alias ) , 'Account Number - Export' );
    sExportToAccount10 = ATTRS ( 'Account Financial' , DimensionElementPrincipalName('Account Financial' , sAccountTo10Alias ) , 'Account Number - Export' );

    AsciiOutput( sDebugFile, 'Transfer from export Account: ' | sExportFromAccount10 );
    AsciiOutput( sDebugFile, 'Transfer to export Account: ' | sExportToAccount10 );














###################################################################################################33





#######EDITED BY R.H 19122019

    sProgramFrom1 = DimensionElementPrincipalName('Program' , CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Program 1' ) );
    sProgramTo1 = DimensionElementPrincipalName('Program' , CELLGETS ( 'Budget Transfers' , pTransferTo , 'Program 1' ) );

    sProgramFrom2 = DimensionElementPrincipalName('Program' , CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Program 2' ) );
    sProgramTo2 = DimensionElementPrincipalName('Program' , CELLGETS ( 'Budget Transfers' , pTransferTo , 'Program 2' ) );

    sProgramFrom3 = DimensionElementPrincipalName('Program' , CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Program 3' ) );
    sProgramTo3 = DimensionElementPrincipalName('Program' , CELLGETS ( 'Budget Transfers' , pTransferTo , 'Program 3' ) );

    sProgramFrom4 = DimensionElementPrincipalName('Program' , CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Program 4' ) );
    sProgramTo4 = DimensionElementPrincipalName('Program' , CELLGETS ( 'Budget Transfers' , pTransferTo , 'Program 4' ) );

    sProgramFrom5 = DimensionElementPrincipalName('Program' , CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Program 5' ) );
    sProgramTo5 = DimensionElementPrincipalName('Program' , CELLGETS ( 'Budget Transfers' , pTransferTo , 'Program 5' ) );

    sProgramFrom6 = DimensionElementPrincipalName('Program' , CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Program 6' ) );
    sProgramTo6 = DimensionElementPrincipalName('Program' , CELLGETS ( 'Budget Transfers' , pTransferTo , 'Program 6' ) );

    sProgramFrom7 = DimensionElementPrincipalName('Program' , CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Program 7' ) );
    sProgramTo7 = DimensionElementPrincipalName('Program' , CELLGETS ( 'Budget Transfers' , pTransferTo , 'Program 7' ) );

    sProgramFrom8 = DimensionElementPrincipalName('Program' , CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Program 8' ) );
    sProgramTo8 = DimensionElementPrincipalName('Program' , CELLGETS ( 'Budget Transfers' , pTransferTo , 'Program 8' ) );

    sProgramFrom9 = DimensionElementPrincipalName('Program' , CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Program 9' ) );
    sProgramTo9 = DimensionElementPrincipalName('Program' , CELLGETS ( 'Budget Transfers' , pTransferTo , 'Program 9' ) );

    sProgramFrom10 = DimensionElementPrincipalName('Program' , CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Program 10' ) );
    sProgramTo10 = DimensionElementPrincipalName('Program' , CELLGETS ( 'Budget Transfers' , pTransferTo , 'Program 10' ) );

    
   sExportProgramFrom1 = SUBST( DimensionElementPrincipalName('Program' ,sProgramFrom1 ) ,8 , 4 ) ;
    sExportProgramTo1 = SUBST( DimensionElementPrincipalName('Program' ,sProgramTo1 ) ,8 , 4 ) ;

    AsciiOutput( sDebugFile, 'Transfer from program: ' | sExportProgramFrom1 );
    AsciiOutput( sDebugFile, 'Transfer to program: ' | sExportProgramTo1 );

    sExportProgramFrom2 = SUBST( DimensionElementPrincipalName('Program' ,sProgramFrom2 ) ,8 , 4 ) ;
    sExportProgramTo2 = SUBST( DimensionElementPrincipalName('Program' ,sProgramTo2 ) ,8 , 4 ) ;


    AsciiOutput( sDebugFile, 'Transfer from program: ' | sExportProgramFrom2 );
    AsciiOutput( sDebugFile, 'Transfer to program: ' | sExportProgramTo2 );

    sExportProgramFrom3 = SUBST( DimensionElementPrincipalName('Program' ,sProgramFrom3 ) ,8 , 4 ) ;
    sExportProgramTo3 = SUBST( DimensionElementPrincipalName('Program' ,sProgramTo3 ) ,8 , 4 ) ;


    AsciiOutput( sDebugFile, 'Transfer from program: ' | sExportProgramFrom3 );
    AsciiOutput( sDebugFile, 'Transfer to program: ' | sExportProgramTo3 );

    sExportProgramFrom4 = SUBST( DimensionElementPrincipalName('Program' ,sProgramFrom4 ) ,8 , 4 ) ;
    sExportProgramTo4 = SUBST( DimensionElementPrincipalName('Program' ,sProgramTo4 ) ,8 , 4 ) ;


    AsciiOutput( sDebugFile, 'Transfer from program: ' | sExportProgramFrom4 );
    AsciiOutput( sDebugFile, 'Transfer to program: ' | sExportProgramTo4 );

    sExportProgramFrom5 = SUBST( DimensionElementPrincipalName('Program' ,sProgramFrom5 ) ,8 , 4 ) ;
    sExportProgramTo5 = SUBST( DimensionElementPrincipalName('Program' ,sProgramTo5 ) ,8 , 4 ) ;


    AsciiOutput( sDebugFile, 'Transfer from program: ' | sExportProgramFrom5 );
    AsciiOutput( sDebugFile, 'Transfer to program: ' | sExportProgramTo5 );

    sExportProgramFrom6 = SUBST( DimensionElementPrincipalName('Program' ,sProgramFrom6 ) ,8 , 4 ) ;
    sExportProgramTo6 = SUBST( DimensionElementPrincipalName('Program' ,sProgramTo6 ) ,8 , 4 ) ;


    AsciiOutput( sDebugFile, 'Transfer from program: ' | sExportProgramFrom6 );
    AsciiOutput( sDebugFile, 'Transfer to program: ' | sExportProgramTo6 );

    sExportProgramFrom7 = SUBST( DimensionElementPrincipalName('Program' ,sProgramFrom7 ) ,8 , 4 ) ;
    sExportProgramTo7 = SUBST( DimensionElementPrincipalName('Program' ,sProgramTo7 ) ,8 , 4 ) ;


    AsciiOutput( sDebugFile, 'Transfer from program: ' | sExportProgramFrom7 );
    AsciiOutput( sDebugFile, 'Transfer to program: ' | sExportProgramTo7 );

    sExportProgramFrom8 = SUBST( DimensionElementPrincipalName('Program' ,sProgramFrom8 ) ,8 , 4 ) ;
    sExportProgramTo8 = SUBST( DimensionElementPrincipalName('Program' ,sProgramTo8 ) ,8 , 4 ) ;


    AsciiOutput( sDebugFile, 'Transfer from program: ' | sExportProgramFrom8 );
    AsciiOutput( sDebugFile, 'Transfer to program: ' | sExportProgramTo8 );

    sExportProgramFrom9 = SUBST( DimensionElementPrincipalName('Program' ,sProgramFrom9 ) ,8 , 4 ) ;
    sExportProgramTo9 = SUBST( DimensionElementPrincipalName('Program' ,sProgramTo9 ) ,8 , 4 ) ;


    AsciiOutput( sDebugFile, 'Transfer from program: ' | sExportProgramFrom9 );
    AsciiOutput( sDebugFile, 'Transfer to program: ' | sExportProgramTo9 );

    sExportProgramFrom10 = SUBST( DimensionElementPrincipalName('Program' ,sProgramFrom10 ) ,8 , 4 ) ;
    sExportProgramTo10 = SUBST( DimensionElementPrincipalName('Program' ,sProgramTo10 ) ,8 , 4 ) ;


    AsciiOutput( sDebugFile, 'Transfer from program: ' | sExportProgramFrom10 );
    AsciiOutput( sDebugFile, 'Transfer to program: ' | sExportProgramTo10 );


####### EDITED ON 05082019 BY RAQUEEN HENDRIQUES #########

    sCreatorNameFrom = CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Creator' );
    sCreatorNameTo = CELLGETS ( 'Budget Transfers' , pTransferTo , 'Creator' );

    AsciiOutput( sDebugFile, 'Transfer from program Creator Name: ' |sCreatorNameFrom );
    AsciiOutput( sDebugFile, 'Transfer to program Creator Name: ' |  sCreatorNameTo );

    sCreatorDateFrom = CELLGETS ( 'Budget Transfers' , pTransferFrom , 'Create Date' );
    sCreatorDateTo = CELLGETS ( 'Budget Transfers' , pTransferTo , 'Create Date' );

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
    If ( sAccountFromName1 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element account data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sAccountFromName2 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element account data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sAccountFromName3 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element account data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sAccountFromName4 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element account data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sAccountFromName5 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element account data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sAccountFromName6 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element account data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sAccountFromName7 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element account data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sAccountFromName8 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element account data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sAccountFromName9 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element account data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sAccountFromName10 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element account data is invalid' );
        ErrorCount = ErrorCount + 1;


    ElseIf ( sAccountToName1 @= '' );
        AsciiOutput( sDebugFile, 'Transfer To element account data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sAccountToName2 @= '' );
        AsciiOutput( sDebugFile, 'Transfer To element account data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sAccountToName3 @= '' );
        AsciiOutput( sDebugFile, 'Transfer To element account data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sAccountToName4 @= '' );
        AsciiOutput( sDebugFile, 'Transfer To element account data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sAccountToName5 @= '' );
        AsciiOutput( sDebugFile, 'Transfer To element account data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sAccountToName6 @= '' );
        AsciiOutput( sDebugFile, 'Transfer To element account data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sAccountToName7 @= '' );
        AsciiOutput( sDebugFile, 'Transfer To element account data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sAccountToName8 @= '' );
        AsciiOutput( sDebugFile, 'Transfer To element account data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sAccountToName9 @= '' );
        AsciiOutput( sDebugFile, 'Transfer To element account data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sAccountToName10 @= '' );
        AsciiOutput( sDebugFile, 'Transfer To element account data is invalid' );
        ErrorCount = ErrorCount + 1;


    ElseIf ( sExportFromAccount1 @= '' );
        AsciiOutput( sDebugFile, 'Account ' | sAccountFromName1 | ' has no export account attribute' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sExportFromAccount2 @= '' );
        AsciiOutput( sDebugFile, 'Account ' | sAccountFromName2 | ' has no export account attribute' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sExportFromAccount3 @= '' );
        AsciiOutput( sDebugFile, 'Account ' | sAccountFromName3 | ' has no export account attribute' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sExportFromAccount4 @= '' );
        AsciiOutput( sDebugFile, 'Account ' | sAccountFromName4 | ' has no export account attribute' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sExportFromAccount5 @= '' );
        AsciiOutput( sDebugFile, 'Account ' | sAccountFromName5 | ' has no export account attribute' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sExportFromAccount6 @= '' );
        AsciiOutput( sDebugFile, 'Account ' | sAccountFromName6 | ' has no export account attribute' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sExportFromAccount7 @= '' );
        AsciiOutput( sDebugFile, 'Account ' | sAccountFromName7 | ' has no export account attribute' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sExportFromAccount8 @= '' );
        AsciiOutput( sDebugFile, 'Account ' | sAccountFromName8 | ' has no export account attribute' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sExportFromAccount9 @= '' );
        AsciiOutput( sDebugFile, 'Account ' | sAccountFromName9 | ' has no export account attribute' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sExportFromAccount10 @= '' );
        AsciiOutput( sDebugFile, 'Account ' | sAccountFromName10 | ' has no export account attribute' );
        ErrorCount = ErrorCount + 1;


    ElseIf ( sExportToAccount1 @= '' );
        AsciiOutput( sDebugFile, 'Account ' | sAccountToName1 | ' has no export account attribute' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sExportToAccount2 @= '' );
        AsciiOutput( sDebugFile, 'Account ' | sAccountToName2 | ' has no export account attribute' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sExportToAccount3 @= '' );
        AsciiOutput( sDebugFile, 'Account ' | sAccountToName3 | ' has no export account attribute' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sExportToAccount4 @= '' );
        AsciiOutput( sDebugFile, 'Account ' | sAccountToName4 | ' has no export account attribute' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sExportToAccount5 @= '' );
        AsciiOutput( sDebugFile, 'Account ' | sAccountToName5 | ' has no export account attribute' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sExportToAccount6 @= '' );
        AsciiOutput( sDebugFile, 'Account ' | sAccountToName6 | ' has no export account attribute' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sExportToAccount7 @= '' );
        AsciiOutput( sDebugFile, 'Account ' | sAccountToName7 | ' has no export account attribute' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sExportToAccount8 @= '' );
        AsciiOutput( sDebugFile, 'Account ' | sAccountToName8 | ' has no export account attribute' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sExportToAccount9 @= '' );
        AsciiOutput( sDebugFile, 'Account ' | sAccountToName9 | ' has no export account attribute' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sExportToAccount10 @= '' );
        AsciiOutput( sDebugFile, 'Account ' | sAccountToName10 | ' has no export account attribute' );
        ErrorCount = ErrorCount + 1;


    ElseIf ( sProgramFrom1 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element program data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sProgramFrom2 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element program data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sProgramFrom3 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element program data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sProgramFrom4 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element program data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sProgramFrom5 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element program data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sProgramFrom6 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element program data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sProgramFrom7 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element program data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sProgramFrom8 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element program data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sProgramFrom9 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element program data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sProgramFrom10 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element program data is invalid' );
        ErrorCount = ErrorCount + 1;


    ElseIf ( sProgramTo1 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element program data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sProgramTo2 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element program data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sProgramTo3 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element program data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sProgramTo4 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element program data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sProgramTo5 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element program data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sProgramTo6 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element program data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sProgramTo7 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element program data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sProgramTo8 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element program data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sProgramTo9 @= '' );
        AsciiOutput( sDebugFile, 'Transfer From element program data is invalid' );
        ErrorCount = ErrorCount + 1;
    ElseIf ( sProgramTo10 @= '' );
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

   ExecuteProcess ( 'AJ.Transfer.Multiple.Programs.SQL.Export.Request' , 'pYear' ,  sYear ,
                                                                          'pDepartment' , sDepartmentNo ,
                                                                          'pProgram1' , sExportProgramFrom1 ,
                                                                          'pProgram2' , sExportProgramFrom2 ,
                                                                          'pProgram3' , sExportProgramFrom3 ,
                                                                          'pProgram4' , sExportProgramFrom4 ,
                                                                          'pProgram5' , sExportProgramFrom5 ,
                                                                          'pProgram6' , sExportProgramFrom6 ,
                                                                          'pProgram7' , sExportProgramFrom7 ,
                                                                          'pProgram8' , sExportProgramFrom8 ,
                                                                          'pProgram9' , sExportProgramFrom9 ,
                                                                          'pProgram10' , sExportProgramFrom10 ,
                                                                          'pAccount1' ,  sExportFromAccount1 , 
                                                                          'pAccount2' ,  sExportFromAccount2 , 
                                                                          'pAccount3' ,  sExportFromAccount3 , 
                                                                          'pAccount4' ,  sExportFromAccount4 , 
                                                                          'pAccount5' ,  sExportFromAccount5 , 
                                                                          'pAccount6' ,  sExportFromAccount6 , 
                                                                          'pAccount7' ,  sExportFromAccount7 , 
                                                                          'pAccount8' ,  sExportFromAccount8 , 
                                                                          'pAccount9' ,  sExportFromAccount9 , 
                                                                          'pAccount10' ,  sExportFromAccount10 , 
                                                                          'pSource' , pTransferFrom );

   nRequestFrom = gRequestResult ;
   nExistFrom = gExistResult;

   ExecuteProcess ( 'AJ.Transfer.Multiple.Programs.SQL.Export.Request' , 'pYear' ,  sYear ,
                                                                          'pDepartment' , sDepartmentNo ,
                                                                          'pProgram1' , sExportProgramTo1 ,
                                                                          'pProgram2' , sExportProgramTo2 ,
                                                                          'pProgram3' , sExportProgramTo3 ,
                                                                          'pProgram4' , sExportProgramTo4 ,
                                                                          'pProgram5' , sExportProgramTo5 ,
                                                                          'pProgram6' , sExportProgramTo6 ,
                                                                          'pProgram7' , sExportProgramTo7 ,
                                                                          'pProgram8' , sExportProgramTo8 ,
                                                                          'pProgram9' , sExportProgramTo9 ,
                                                                          'pProgram10' , sExportProgramTo10 ,
                                                                          'pAccount1' ,  sExportToAccount1 , 
                                                                          'pAccount2' ,  sExportToAccount2 , 
                                                                          'pAccount3' ,  sExportToAccount3 , 
                                                                          'pAccount4' ,  sExportToAccount4 , 
                                                                          'pAccount5' ,  sExportToAccount5 , 
                                                                          'pAccount6' ,  sExportToAccount6 , 
                                                                          'pAccount7' ,  sExportToAccount7 , 
                                                                          'pAccount8' ,  sExportToAccount8 , 
                                                                          'pAccount9' ,  sExportToAccount9 , 
                                                                          'pAccount10' ,  sExportToAccount10 , 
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


#ViewZeroOut( 'Budget Transfer Details Accrual', 'ViewZeroOut_Accrual');

#ViewExtractSkipZeroesSet ( 'Budget Transfer Details Accrual', 'ViewZeroOut_Accrual',1);




######



#=========== Insert in DataBase pTransferFrom data =============#
IF ( nRequestFrom = 0 );
 
   nJanFromValue1 = CellGetN( CubeName , sAccountFromName1 , sProgramFrom1 , 'Jan' , sYear ,  pTransferFrom , 'Value' );
   nFebFromValue1 = CellGetN( CubeName , sAccountFromName1 , sProgramFrom1, 'Feb' , sYear ,  pTransferFrom , 'Value' );
   nMarFromValue1 = CellGetN( CubeName , sAccountFromName1 , sProgramFrom1, 'Mar' , sYear ,  pTransferFrom , 'Value' );
   nAprFromValue1 = CellGetN( CubeName , sAccountFromName1 , sProgramFrom1, 'Apr' , sYear ,  pTransferFrom , 'Value' );
   nMayFromValue1 = CellGetN( CubeName , sAccountFromName1 , sProgramFrom1, 'May' , sYear ,  pTransferFrom , 'Value' );
   nJunFromValue1 = CellGetN( CubeName , sAccountFromName1 , sProgramFrom1, 'Jun' , sYear ,  pTransferFrom , 'Value' );
   nJulFromValue1 = CellGetN( CubeName , sAccountFromName1 , sProgramFrom1, 'Jul' , sYear ,  pTransferFrom , 'Value' );
   nAugFromValue1 = CellGetN( CubeName , sAccountFromName1 , sProgramFrom1, 'Aug' , sYear ,  pTransferFrom , 'Value' );
   nSepFromValue1 = CellGetN( CubeName , sAccountFromName1 , sProgramFrom1, 'Sep' , sYear ,  pTransferFrom , 'Value' );
   nOctFromValue1 = CellGetN( CubeName , sAccountFromName1 , sProgramFrom1, 'Oct' , sYear ,  pTransferFrom , 'Value' );
   nNovFromValue1 = CellGetN( CubeName , sAccountFromName1 , sProgramFrom1, ' Nov' , sYear ,  pTransferFrom , 'Value' );
   nDecFromValue1 = CellGetN( CubeName , sAccountFromName1 , sProgramFrom1, 'Dec' , sYear ,  pTransferFrom , 'Value' );

   nJanFromValue2 = CellGetN( CubeName , sAccountFromName2 , sProgramFrom2 , 'Jan' , sYear ,  pTransferFrom , 'Value' );
   nFebFromValue2 = CellGetN( CubeName , sAccountFromName2 , sProgramFrom2, 'Feb' , sYear ,  pTransferFrom , 'Value' );
   nMarFromValue2 = CellGetN( CubeName , sAccountFromName2 , sProgramFrom2, 'Mar' , sYear ,  pTransferFrom , 'Value' );
   nAprFromValue2 = CellGetN( CubeName , sAccountFromName2 , sProgramFrom2, 'Apr' , sYear ,  pTransferFrom , 'Value' );
   nMayFromValue2 = CellGetN( CubeName , sAccountFromName2 , sProgramFrom2, 'May' , sYear ,  pTransferFrom , 'Value' );
   nJunFromValue2 = CellGetN( CubeName , sAccountFromName2 , sProgramFrom2, 'Jun' , sYear ,  pTransferFrom , 'Value' );
   nJulFromValue2 = CellGetN( CubeName , sAccountFromName2 , sProgramFrom2, 'Jul' , sYear ,  pTransferFrom , 'Value' );
   nAugFromValue2 = CellGetN( CubeName , sAccountFromName2 , sProgramFrom2, 'Aug' , sYear ,  pTransferFrom , 'Value' );
   nSepFromValue2 = CellGetN( CubeName , sAccountFromName2 , sProgramFrom2, 'Sep' , sYear ,  pTransferFrom , 'Value' );
   nOctFromValue2 = CellGetN( CubeName , sAccountFromName2 , sProgramFrom2, 'Oct' , sYear ,  pTransferFrom , 'Value' );
   nNovFromValue2 = CellGetN( CubeName , sAccountFromName2 , sProgramFrom2, ' Nov' , sYear ,  pTransferFrom , 'Value' );
   nDecFromValue2 = CellGetN( CubeName , sAccountFromName2 , sProgramFrom2, 'Dec' , sYear ,  pTransferFrom , 'Value' );

   nJanFromValue3 = CellGetN( CubeName , sAccountFromName3 , sProgramFrom3 , 'Jan' , sYear ,  pTransferFrom , 'Value' );
   nFebFromValue3 = CellGetN( CubeName , sAccountFromName3 , sProgramFrom3, 'Feb' , sYear ,  pTransferFrom , 'Value' );
   nMarFromValue3 = CellGetN( CubeName , sAccountFromName3 , sProgramFrom3, 'Mar' , sYear ,  pTransferFrom , 'Value' );
   nAprFromValue3 = CellGetN( CubeName , sAccountFromName3 , sProgramFrom3, 'Apr' , sYear ,  pTransferFrom , 'Value' );
   nMayFromValue3 = CellGetN( CubeName , sAccountFromName3 , sProgramFrom3, 'May' , sYear ,  pTransferFrom , 'Value' );
   nJunFromValue3 = CellGetN( CubeName , sAccountFromName3 , sProgramFrom3, 'Jun' , sYear ,  pTransferFrom , 'Value' );
   nJulFromValue3 = CellGetN( CubeName , sAccountFromName3 , sProgramFrom3, 'Jul' , sYear ,  pTransferFrom , 'Value' );
   nAugFromValue3 = CellGetN( CubeName , sAccountFromName3 , sProgramFrom3, 'Aug' , sYear ,  pTransferFrom , 'Value' );
   nSepFromValue3 = CellGetN( CubeName , sAccountFromName3 , sProgramFrom3, 'Sep' , sYear ,  pTransferFrom , 'Value' );
   nOctFromValue3 = CellGetN( CubeName , sAccountFromName3 , sProgramFrom3, 'Oct' , sYear ,  pTransferFrom , 'Value' );
   nNovFromValue3 = CellGetN( CubeName , sAccountFromName3 , sProgramFrom3, ' Nov' , sYear ,  pTransferFrom , 'Value' );
   nDecFromValue3 = CellGetN( CubeName , sAccountFromName3 , sProgramFrom3, 'Dec' , sYear ,  pTransferFrom , 'Value' );

   nJanFromValue4 = CellGetN( CubeName , sAccountFromName4 , sProgramFrom4 , 'Jan' , sYear ,  pTransferFrom , 'Value' );
   nFebFromValue4 = CellGetN( CubeName , sAccountFromName4 , sProgramFrom4, 'Feb' , sYear ,  pTransferFrom , 'Value' );
   nMarFromValue4 = CellGetN( CubeName , sAccountFromName4 , sProgramFrom4, 'Mar' , sYear ,  pTransferFrom , 'Value' );
   nAprFromValue4 = CellGetN( CubeName , sAccountFromName4 , sProgramFrom4, 'Apr' , sYear ,  pTransferFrom , 'Value' );
   nMayFromValue4 = CellGetN( CubeName , sAccountFromName4 , sProgramFrom4, 'May' , sYear ,  pTransferFrom , 'Value' );
   nJunFromValue4 = CellGetN( CubeName , sAccountFromName4 , sProgramFrom4, 'Jun' , sYear ,  pTransferFrom , 'Value' );
   nJulFromValue4 = CellGetN( CubeName , sAccountFromName4 , sProgramFrom4, 'Jul' , sYear ,  pTransferFrom , 'Value' );
   nAugFromValue4 = CellGetN( CubeName , sAccountFromName4 , sProgramFrom4, 'Aug' , sYear ,  pTransferFrom , 'Value' );
   nSepFromValue4 = CellGetN( CubeName , sAccountFromName4 , sProgramFrom4, 'Sep' , sYear ,  pTransferFrom , 'Value' );
   nOctFromValue4 = CellGetN( CubeName , sAccountFromName4 , sProgramFrom4, 'Oct' , sYear ,  pTransferFrom , 'Value' );
   nNovFromValue4 = CellGetN( CubeName , sAccountFromName4 , sProgramFrom4, ' Nov' , sYear ,  pTransferFrom , 'Value' );
   nDecFromValue4 = CellGetN( CubeName , sAccountFromName4 , sProgramFrom4, 'Dec' , sYear ,  pTransferFrom , 'Value' );

   nJanFromValue5 = CellGetN( CubeName , sAccountFromName5 , sProgramFrom5 , 'Jan' , sYear ,  pTransferFrom , 'Value' );
   nFebFromValue5 = CellGetN( CubeName , sAccountFromName5 , sProgramFrom5, 'Feb' , sYear ,  pTransferFrom , 'Value' );
   nMarFromValue5 = CellGetN( CubeName , sAccountFromName5 , sProgramFrom5, 'Mar' , sYear ,  pTransferFrom , 'Value' );
   nAprFromValue5 = CellGetN( CubeName , sAccountFromName5 , sProgramFrom5, 'Apr' , sYear ,  pTransferFrom , 'Value' );
   nMayFromValue5 = CellGetN( CubeName , sAccountFromName5 , sProgramFrom5, 'May' , sYear ,  pTransferFrom , 'Value' );
   nJunFromValue5 = CellGetN( CubeName , sAccountFromName5 , sProgramFrom5, 'Jun' , sYear ,  pTransferFrom , 'Value' );
   nJulFromValue5 = CellGetN( CubeName , sAccountFromName5 , sProgramFrom5, 'Jul' , sYear ,  pTransferFrom , 'Value' );
   nAugFromValue5 = CellGetN( CubeName , sAccountFromName5 , sProgramFrom5, 'Aug' , sYear ,  pTransferFrom , 'Value' );
   nSepFromValue5 = CellGetN( CubeName , sAccountFromName5 , sProgramFrom5, 'Sep' , sYear ,  pTransferFrom , 'Value' );
   nOctFromValue5 = CellGetN( CubeName , sAccountFromName5 , sProgramFrom5, 'Oct' , sYear ,  pTransferFrom , 'Value' );
   nNovFromValue5 = CellGetN( CubeName , sAccountFromName5 , sProgramFrom5, ' Nov' , sYear ,  pTransferFrom , 'Value' );
   nDecFromValue5 = CellGetN( CubeName , sAccountFromName5 , sProgramFrom5, 'Dec' , sYear ,  pTransferFrom , 'Value' );

   nJanFromValue6 = CellGetN( CubeName , sAccountFromName6 , sProgramFrom6 , 'Jan' , sYear ,  pTransferFrom , 'Value' );
   nFebFromValue6 = CellGetN( CubeName , sAccountFromName6 , sProgramFrom6, 'Feb' , sYear ,  pTransferFrom , 'Value' );
   nMarFromValue6 = CellGetN( CubeName , sAccountFromName6 , sProgramFrom6, 'Mar' , sYear ,  pTransferFrom , 'Value' );
   nAprFromValue6 = CellGetN( CubeName , sAccountFromName6 , sProgramFrom6, 'Apr' , sYear ,  pTransferFrom , 'Value' );
   nMayFromValue6 = CellGetN( CubeName , sAccountFromName6 , sProgramFrom6, 'May' , sYear ,  pTransferFrom , 'Value' );
   nJunFromValue6 = CellGetN( CubeName , sAccountFromName6 , sProgramFrom6, 'Jun' , sYear ,  pTransferFrom , 'Value' );
   nJulFromValue6 = CellGetN( CubeName , sAccountFromName6 , sProgramFrom6, 'Jul' , sYear ,  pTransferFrom , 'Value' );
   nAugFromValue6 = CellGetN( CubeName , sAccountFromName6 , sProgramFrom6, 'Aug' , sYear ,  pTransferFrom , 'Value' );
   nSepFromValue6 = CellGetN( CubeName , sAccountFromName6 , sProgramFrom6, 'Sep' , sYear ,  pTransferFrom , 'Value' );
   nOctFromValue6 = CellGetN( CubeName , sAccountFromName6 , sProgramFrom6, 'Oct' , sYear ,  pTransferFrom , 'Value' );
   nNovFromValue6 = CellGetN( CubeName , sAccountFromName6 , sProgramFrom6, ' Nov' , sYear ,  pTransferFrom , 'Value' );
   nDecFromValue6 = CellGetN( CubeName , sAccountFromName6 , sProgramFrom6, 'Dec' , sYear ,  pTransferFrom , 'Value' );

   nJanFromValue7 = CellGetN( CubeName , sAccountFromName7 , sProgramFrom7 , 'Jan' , sYear ,  pTransferFrom , 'Value' );
   nFebFromValue7 = CellGetN( CubeName , sAccountFromName7 , sProgramFrom7, 'Feb' , sYear ,  pTransferFrom , 'Value' );
   nMarFromValue7 = CellGetN( CubeName , sAccountFromName7 , sProgramFrom7, 'Mar' , sYear ,  pTransferFrom , 'Value' );
   nAprFromValue7 = CellGetN( CubeName , sAccountFromName7 , sProgramFrom7, 'Apr' , sYear ,  pTransferFrom , 'Value' );
   nMayFromValue7 = CellGetN( CubeName , sAccountFromName7 , sProgramFrom7, 'May' , sYear ,  pTransferFrom , 'Value' );
   nJunFromValue7 = CellGetN( CubeName , sAccountFromName7 , sProgramFrom7, 'Jun' , sYear ,  pTransferFrom , 'Value' );
   nJulFromValue7 = CellGetN( CubeName , sAccountFromName7 , sProgramFrom7, 'Jul' , sYear ,  pTransferFrom , 'Value' );
   nAugFromValue7 = CellGetN( CubeName , sAccountFromName7 , sProgramFrom7, 'Aug' , sYear ,  pTransferFrom , 'Value' );
   nSepFromValue7 = CellGetN( CubeName , sAccountFromName7 , sProgramFrom7, 'Sep' , sYear ,  pTransferFrom , 'Value' );
   nOctFromValue7 = CellGetN( CubeName , sAccountFromName7 , sProgramFrom7, 'Oct' , sYear ,  pTransferFrom , 'Value' );
   nNovFromValue7 = CellGetN( CubeName , sAccountFromName7 , sProgramFrom7, ' Nov' , sYear ,  pTransferFrom , 'Value' );
   nDecFromValue7 = CellGetN( CubeName , sAccountFromName7 , sProgramFrom7, 'Dec' , sYear ,  pTransferFrom , 'Value' );


   nJanFromValue8 = CellGetN( CubeName , sAccountFromName8 , sProgramFrom8 , 'Jan' , sYear ,  pTransferFrom , 'Value' );
   nFebFromValue8 = CellGetN( CubeName , sAccountFromName8 , sProgramFrom8, 'Feb' , sYear ,  pTransferFrom , 'Value' );
   nMarFromValue8 = CellGetN( CubeName , sAccountFromName8 , sProgramFrom8, 'Mar' , sYear ,  pTransferFrom , 'Value' );
   nAprFromValue8 = CellGetN( CubeName , sAccountFromName8 , sProgramFrom8, 'Apr' , sYear ,  pTransferFrom , 'Value' );
   nMayFromValue8 = CellGetN( CubeName , sAccountFromName8 , sProgramFrom8, 'May' , sYear ,  pTransferFrom , 'Value' );
   nJunFromValue8 = CellGetN( CubeName , sAccountFromName8 , sProgramFrom8, 'Jun' , sYear ,  pTransferFrom , 'Value' );
   nJulFromValue8 = CellGetN( CubeName , sAccountFromName8 , sProgramFrom8, 'Jul' , sYear ,  pTransferFrom , 'Value' );
   nAugFromValue8 = CellGetN( CubeName , sAccountFromName8 , sProgramFrom8, 'Aug' , sYear ,  pTransferFrom , 'Value' );
   nSepFromValue8 = CellGetN( CubeName , sAccountFromName8 , sProgramFrom8, 'Sep' , sYear ,  pTransferFrom , 'Value' );
   nOctFromValue8 = CellGetN( CubeName , sAccountFromName8 , sProgramFrom8, 'Oct' , sYear ,  pTransferFrom , 'Value' );
   nNovFromValue8 = CellGetN( CubeName , sAccountFromName8 , sProgramFrom8, ' Nov' , sYear ,  pTransferFrom , 'Value' );
   nDecFromValue8 = CellGetN( CubeName , sAccountFromName8 , sProgramFrom8, 'Dec' , sYear ,  pTransferFrom , 'Value' );

   nJanFromValue9 = CellGetN( CubeName , sAccountFromName9 , sProgramFrom9 , 'Jan' , sYear ,  pTransferFrom , 'Value' );
   nFebFromValue9 = CellGetN( CubeName , sAccountFromName9 , sProgramFrom9, 'Feb' , sYear ,  pTransferFrom , 'Value' );
   nMarFromValue9 = CellGetN( CubeName , sAccountFromName9 , sProgramFrom9, 'Mar' , sYear ,  pTransferFrom , 'Value' );
   nAprFromValue9 = CellGetN( CubeName , sAccountFromName9 , sProgramFrom9, 'Apr' , sYear ,  pTransferFrom , 'Value' );
   nMayFromValue9 = CellGetN( CubeName , sAccountFromName9 , sProgramFrom9, 'May' , sYear ,  pTransferFrom , 'Value' );
   nJunFromValue9 = CellGetN( CubeName , sAccountFromName9 , sProgramFrom9, 'Jun' , sYear ,  pTransferFrom , 'Value' );
   nJulFromValue9 = CellGetN( CubeName , sAccountFromName9 , sProgramFrom9, 'Jul' , sYear ,  pTransferFrom , 'Value' );
   nAugFromValue9 = CellGetN( CubeName , sAccountFromName9 , sProgramFrom9, 'Aug' , sYear ,  pTransferFrom , 'Value' );
   nSepFromValue9 = CellGetN( CubeName , sAccountFromName9 , sProgramFrom9, 'Sep' , sYear ,  pTransferFrom , 'Value' );
   nOctFromValue9 = CellGetN( CubeName , sAccountFromName9 , sProgramFrom9, 'Oct' , sYear ,  pTransferFrom , 'Value' );
   nNovFromValue9 = CellGetN( CubeName , sAccountFromName9 , sProgramFrom9, ' Nov' , sYear ,  pTransferFrom , 'Value' );
   nDecFromValue9 = CellGetN( CubeName , sAccountFromName9 , sProgramFrom9, 'Dec' , sYear ,  pTransferFrom , 'Value' );

   nJanFromValue10 = CellGetN( CubeName , sAccountFromName10 , sProgramFrom10 , 'Jan' , sYear ,  pTransferFrom , 'Value' );
   nFebFromValue10 = CellGetN( CubeName , sAccountFromName10 , sProgramFrom10, 'Feb' , sYear ,  pTransferFrom , 'Value' );
   nMarFromValue10 = CellGetN( CubeName , sAccountFromName10 , sProgramFrom10, 'Mar' , sYear ,  pTransferFrom , 'Value' );
   nAprFromValue10 = CellGetN( CubeName , sAccountFromName10 , sProgramFrom10, 'Apr' , sYear ,  pTransferFrom , 'Value' );
   nMayFromValue10 = CellGetN( CubeName , sAccountFromName10 , sProgramFrom10, 'May' , sYear ,  pTransferFrom , 'Value' );
   nJunFromValue10 = CellGetN( CubeName , sAccountFromName10 , sProgramFrom10, 'Jun' , sYear ,  pTransferFrom , 'Value' );
   nJulFromValue10 = CellGetN( CubeName , sAccountFromName10 , sProgramFrom10, 'Jul' , sYear ,  pTransferFrom , 'Value' );
   nAugFromValue10 = CellGetN( CubeName , sAccountFromName10 , sProgramFrom10, 'Aug' , sYear ,  pTransferFrom , 'Value' );
   nSepFromValue10 = CellGetN( CubeName , sAccountFromName10 , sProgramFrom10, 'Sep' , sYear ,  pTransferFrom , 'Value' );
   nOctFromValue10 = CellGetN( CubeName , sAccountFromName10 , sProgramFrom10, 'Oct' , sYear ,  pTransferFrom , 'Value' );
   nNovFromValue10 = CellGetN( CubeName , sAccountFromName10 , sProgramFrom10, ' Nov' , sYear ,  pTransferFrom , 'Value' );
   nDecFromValue10 = CellGetN( CubeName , sAccountFromName10 , sProgramFrom10, 'Dec' , sYear ,  pTransferFrom , 'Value' );

 #  if (  nJanFromValue <> 0 %  nFebFromValue <> 0 %  nMarFromValue <> 0 %  nAprFromValue <> 0
 #    %  nMayFromValue <> 0 % nJunFromValue <> 0 % nJulFromValue <> 0 % nAugFromValue <> 0
 #    % nSepFromValue <> 0 % nOctFromValue <> 0 % nNovFromValue <> 0 %  nDecFromValue <> 0);

# AsciiOutput( sDebugFile,NumberToString(nJanFromValue) ,NumberToString(nFebFromValue),NumberToString(nMarFromValue), NumberToString(nAprFromValue) , NumberToString(nMayFromValue),NumberToString(nJunFromValue),NumberToString(nJulFromValue ),NumberToString(nAugFromValue) ,  
#NumberToString(nSepFromValue), NumberToString( nOctFromValue) , NumberToString(nNovFromValue) , NumberToString(nDecFromValue)   );


###### START - 1##############################
#### JAN ####

 if (  nJanFromValue1 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom1%'' ,''%sExportFromAccount1%'' , ''%sYear%'' , ''1'' , %nJanFromValue1% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );

       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom1 | ' and account: ' | sExportToAccount1 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

    EndIf;

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### FEB ####

 if (  nFebFromValue1 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom1%'' ,''%sExportFromAccount1%'' , ''%sYear%'' , ''2'' , %nFebFromValue1% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom1 | ' and account: ' | sExportFromAccount1 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########

#### MAR ####

 if (  nMarFromValue1 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom1%'' ,''%sExportFromAccount1%'' , ''%sYear%'' , ''3'' , %nMarFromValue1% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom1 | ' and account: ' | sExportFromAccount1 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### APR ####

 if (  nAprFromValue1 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom1%'' ,''%sExportFromAccount1%'' , ''%sYear%'' , ''4'' , %nAprFromValue1% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom1 | ' and account: ' | sExportFromAccount1 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### MAY ####

 if (  nMayFromValue1 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom1%'' ,''%sExportFromAccount1%'' , ''%sYear%'' , ''5'' , %nMayFromValue1% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom1 | ' and account: ' | sExportFromAccount1 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### JUN ####

 if (  nJunFromValue1 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom1%'' ,''%sExportFromAccount1%'' , ''%sYear%'' , ''6'' , %nJunFromValue1% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom1 | ' and account: ' | sExportFromAccount1 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### JUL ####

 if (  nJulFromValue1 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom1%'' ,''%sExportFromAccount1%'' , ''%sYear%'' , ''7'' , %nJulFromValue1% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom1 | ' and account: ' | sExportFromAccount1 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### AUG ####

 if (  nAugFromValue1 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom1%'' ,''%sExportFromAccount1%'' , ''%sYear%'' , ''8'' , %nAugFromValue1% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom1 | ' and account: ' | sExportFromAccount1 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### SEP ####

 if (  nSepFromValue1 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom1%'' ,''%sExportFromAccount1%'' , ''%sYear%'' , ''9'' , %nSepFromValue1% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom1 | ' and account: ' | sExportFromAccount1 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### OCT ####

 if (  nOctFromValue1 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom1%'' ,''%sExportFromAccount1%'' , ''%sYear%'' , ''10'' , %nOctFromValue1% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom1 | ' and account: ' | sExportFromAccount1 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### NOV ####

 if (  nNovFromValue1 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom1%'' ,''%sExportFromAccount1%'' , ''%sYear%'' , ''11'' , %nNovFromValue1% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom1 | ' and account: ' | sExportFromAccount1 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### DEC ####

 if (  nDecFromValue1 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom1%'' ,''%sExportFromAccount1%'' , ''%sYear%'' , ''12'' , %nDecFromValue1% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );

       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom1 | ' and account: ' | sExportFromAccount1 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


############# END - 1#########################################

###### START - 2##############################
#### JAN ####

 if (  nJanFromValue2 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom2%'' ,''%sExportFromAccount2%'' , ''%sYear%'' , ''1'' , %nJanFromValue2% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );

       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom2 | ' and account: ' | sExportToAccount2 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

#    EndIf;

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### FEB ####

 if (  nFebFromValue2 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom2%'' ,''%sExportFromAccount2%'' , ''%sYear%'' , ''2'' , %nFebFromValue2% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom2 | ' and account: ' | sExportFromAccount2 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########

#### MAR ####

 if (  nMarFromValue2 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom2%'' ,''%sExportFromAccount2%'' , ''%sYear%'' , ''3'' , %nMarFromValue2% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom2 | ' and account: ' | sExportFromAccount2 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### APR ####

 if (  nAprFromValue2 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom2%'' ,''%sExportFromAccount2%'' , ''%sYear%'' , ''4'' , %nAprFromValue2% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom2 | ' and account: ' | sExportFromAccount2 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### MAY ####

 if (  nMayFromValue2 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom2%'' ,''%sExportFromAccount2%'' , ''%sYear%'' , ''5'' , %nMayFromValue2% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom2 | ' and account: ' | sExportFromAccount2 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### JUN ####

 if (  nJunFromValue2 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom2%'' ,''%sExportFromAccount2%'' , ''%sYear%'' , ''6'' , %nJunFromValue2% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom2 | ' and account: ' | sExportFromAccount2 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### JUL ####

 if (  nJulFromValue2 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom2%'' ,''%sExportFromAccount2%'' , ''%sYear%'' , ''7'' , %nJulFromValue2% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom2 | ' and account: ' | sExportFromAccount2 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### AUG ####

 if (  nAugFromValue2 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom2%'' ,''%sExportFromAccount2%'' , ''%sYear%'' , ''8'' , %nAugFromValue2% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom2 | ' and account: ' | sExportFromAccount2 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### SEP ####

 if (  nSepFromValue2 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom2%'' ,''%sExportFromAccount2%'' , ''%sYear%'' , ''9'' , %nSepFromValue2% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom2 | ' and account: ' | sExportFromAccount2 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### OCT ####

 if (  nOctFromValue2 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom2%'' ,''%sExportFromAccount2%'' , ''%sYear%'' , ''10'' , %nOctFromValue2% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom2 | ' and account: ' | sExportFromAccount2 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### NOV ####

 if (  nNovFromValue2 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom2%'' ,''%sExportFromAccount2%'' , ''%sYear%'' , ''11'' , %nNovFromValue2% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom2 | ' and account: ' | sExportFromAccount2 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### DEC ####

 if (  nDecFromValue2 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom2%'' ,''%sExportFromAccount2%'' , ''%sYear%'' , ''12'' , %nDecFromValue2% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );

       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom2 | ' and account: ' | sExportFromAccount2 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


############# END - 2#########################################

###### START - 3##############################
#### JAN ####

 if (  nJanFromValue3 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom3%'' ,''%sExportFromAccount3%'' , ''%sYear%'' , ''1'' , %nJanFromValue3% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );

       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom3 | ' and account: ' | sExportToAccount3 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

#    EndIf;

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### FEB ####

 if (  nFebFromValue3 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom3%'' ,''%sExportFromAccount3%'' , ''%sYear%'' , ''2'' , %nFebFromValue3% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom3 | ' and account: ' | sExportFromAccount3 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########

#### MAR ####

 if (  nMarFromValue3 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom3%'' ,''%sExportFromAccount3%'' , ''%sYear%'' , ''3'' , %nMarFromValue3% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom3 | ' and account: ' | sExportFromAccount3 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### APR ####

 if (  nAprFromValue3 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom3%'' ,''%sExportFromAccount3%'' , ''%sYear%'' , ''4'' , %nAprFromValue3% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom3 | ' and account: ' | sExportFromAccount3 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### MAY ####

 if (  nMayFromValue3 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom3%'' ,''%sExportFromAccount3%'' , ''%sYear%'' , ''5'' , %nMayFromValue3% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom3 | ' and account: ' | sExportFromAccount3 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### JUN ####

 if (  nJunFromValue3 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom3%'' ,''%sExportFromAccount3%'' , ''%sYear%'' , ''6'' , %nJunFromValue3% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom3 | ' and account: ' | sExportFromAccount3 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### JUL ####

 if (  nJulFromValue3 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom3%'' ,''%sExportFromAccount3%'' , ''%sYear%'' , ''7'' , %nJulFromValue3% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom3 | ' and account: ' | sExportFromAccount3 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### AUG ####

 if (  nAugFromValue3 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom3%'' ,''%sExportFromAccount3%'' , ''%sYear%'' , ''8'' , %nAugFromValue3% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom3 | ' and account: ' | sExportFromAccount3 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### SEP ####

 if (  nSepFromValue3 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom3%'' ,''%sExportFromAccount3%'' , ''%sYear%'' , ''9'' , %nSepFromValue3% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom3 | ' and account: ' | sExportFromAccount3 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### OCT ####

 if (  nOctFromValue3 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom3%'' ,''%sExportFromAccount3%'' , ''%sYear%'' , ''10'' , %nOctFromValue3% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom3 | ' and account: ' | sExportFromAccount3 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### NOV ####

 if (  nNovFromValue3 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom3%'' ,''%sExportFromAccount3%'' , ''%sYear%'' , ''11'' , %nNovFromValue3% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom3 | ' and account: ' | sExportFromAccount3 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### DEC ####

 if (  nDecFromValue3 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom3%'' ,''%sExportFromAccount3%'' , ''%sYear%'' , ''12'' , %nDecFromValue3% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );

       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom3 | ' and account: ' | sExportFromAccount3 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


############# END - 3#########################################

###### START - 4##############################
#### JAN ####

 if (  nJanFromValue4 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom4%'' ,''%sExportFromAccount4%'' , ''%sYear%'' , ''1'' , %nJanFromValue4% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );

       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom4 | ' and account: ' | sExportToAccount3 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

#    EndIf;

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### FEB ####

 if (  nFebFromValue4 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom4%'' ,''%sExportFromAccount4%'' , ''%sYear%'' , ''2'' , %nFebFromValue4% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom4 | ' and account: ' | sExportFromAccount4 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########

#### MAR ####

 if (  nMarFromValue4 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom4%'' ,''%sExportFromAccount4%'' , ''%sYear%'' , ''3'' , %nMarFromValue4% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom4 | ' and account: ' | sExportFromAccount4 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### APR ####

 if (  nAprFromValue4 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom4%'' ,''%sExportFromAccount4%'' , ''%sYear%'' , ''4'' , %nAprFromValue4% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom4 | ' and account: ' | sExportFromAccount4 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### MAY ####

 if (  nMayFromValue4 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom4%'' ,''%sExportFromAccount4%'' , ''%sYear%'' , ''5'' , %nMayFromValue4% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom4 | ' and account: ' | sExportFromAccount4 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### JUN ####

 if (  nJunFromValue4 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom4%'' ,''%sExportFromAccount4%'' , ''%sYear%'' , ''6'' , %nJunFromValue4% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom4 | ' and account: ' | sExportFromAccount4 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### JUL ####

 if (  nJulFromValue4 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom4%'' ,''%sExportFromAccount4%'' , ''%sYear%'' , ''7'' , %nJulFromValue4% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom4 | ' and account: ' | sExportFromAccount4 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### AUG ####

 if (  nAugFromValue4 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom4%'' ,''%sExportFromAccount4%'' , ''%sYear%'' , ''8'' , %nAugFromValue4% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom4 | ' and account: ' | sExportFromAccount4 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### SEP ####

 if (  nSepFromValue4 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom4%'' ,''%sExportFromAccount4%'' , ''%sYear%'' , ''9'' , %nSepFromValue4% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom4 | ' and account: ' | sExportFromAccount4 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### OCT ####

 if (  nOctFromValue4 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom4%'' ,''%sExportFromAccount4%'' , ''%sYear%'' , ''10'' , %nOctFromValue4% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom4 | ' and account: ' | sExportFromAccount4 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### NOV ####

 if (  nNovFromValue4 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom4%'' ,''%sExportFromAccount4%'' , ''%sYear%'' , ''11'' , %nNovFromValue4% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom4 | ' and account: ' | sExportFromAccount4 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### DEC ####

 if (  nDecFromValue4 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom4%'' ,''%sExportFromAccount4%'' , ''%sYear%'' , ''12'' , %nDecFromValue4% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );

       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom4 | ' and account: ' | sExportFromAccount4 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


############# END - 4#########################################

###### START - 5##############################
#### JAN ####

 if (  nJanFromValue5 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom5%'' ,''%sExportFromAccount5%'' , ''%sYear%'' , ''1'' , %nJanFromValue5% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );

       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom5 | ' and account: ' | sExportToAccount3 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

 #   EndIf;

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### FEB ####

 if (  nFebFromValue5 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom5%'' ,''%sExportFromAccount5%'' , ''%sYear%'' , ''2'' , %nFebFromValue5% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom5 | ' and account: ' | sExportFromAccount5 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########

#### MAR ####

 if (  nMarFromValue5 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom5%'' ,''%sExportFromAccount5%'' , ''%sYear%'' , ''3'' , %nMarFromValue5% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom5 | ' and account: ' | sExportFromAccount5 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### APR ####

 if (  nAprFromValue5 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom5%'' ,''%sExportFromAccount5%'' , ''%sYear%'' , ''4'' , %nAprFromValue5% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom5 | ' and account: ' | sExportFromAccount5 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### MAY ####

 if (  nMayFromValue5 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom5%'' ,''%sExportFromAccount5%'' , ''%sYear%'' , ''5'' , %nMayFromValue5% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom5 | ' and account: ' | sExportFromAccount5 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### JUN ####

 if (  nJunFromValue5 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom5%'' ,''%sExportFromAccount5%'' , ''%sYear%'' , ''6'' , %nJunFromValue5% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom5 | ' and account: ' | sExportFromAccount5 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### JUL ####

 if (  nJulFromValue5 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom5%'' ,''%sExportFromAccount5%'' , ''%sYear%'' , ''7'' , %nJulFromValue5% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom5 | ' and account: ' | sExportFromAccount5 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### AUG ####

 if (  nAugFromValue5 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom5%'' ,''%sExportFromAccount5%'' , ''%sYear%'' , ''8'' , %nAugFromValue5% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom5 | ' and account: ' | sExportFromAccount5 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### SEP ####

 if (  nSepFromValue5 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom5%'' ,''%sExportFromAccount5%'' , ''%sYear%'' , ''9'' , %nSepFromValue5% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom5 | ' and account: ' | sExportFromAccount5 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### OCT ####

 if (  nOctFromValue5 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom5%'' ,''%sExportFromAccount5%'' , ''%sYear%'' , ''10'' , %nOctFromValue5% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom5 | ' and account: ' | sExportFromAccount5 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### NOV ####

 if (  nNovFromValue5 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom5%'' ,''%sExportFromAccount5%'' , ''%sYear%'' , ''11'' , %nNovFromValue5% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom5 | ' and account: ' | sExportFromAccount5 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### DEC ####

 if (  nDecFromValue5 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom5%'' ,''%sExportFromAccount5%'' , ''%sYear%'' , ''12'' , %nDecFromValue5% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );

       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom5 | ' and account: ' | sExportFromAccount5 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


############# END - 5#########################################

###### START - 6##############################
#### JAN ####

 if (  nJanFromValue6 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom6%'' ,''%sExportFromAccount6%'' , ''%sYear%'' , ''1'' , %nJanFromValue6% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );

       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom6 | ' and account: ' | sExportToAccount3 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

#    EndIf;

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### FEB ####

 if (  nFebFromValue6 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom6%'' ,''%sExportFromAccount6%'' , ''%sYear%'' , ''2'' , %nFebFromValue6% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom6 | ' and account: ' | sExportFromAccount6 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########

#### MAR ####

 if (  nMarFromValue6 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom6%'' ,''%sExportFromAccount6%'' , ''%sYear%'' , ''3'' , %nMarFromValue6% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom6 | ' and account: ' | sExportFromAccount6 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### APR ####

 if (  nAprFromValue6 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom6%'' ,''%sExportFromAccount6%'' , ''%sYear%'' , ''4'' , %nAprFromValue6% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom6 | ' and account: ' | sExportFromAccount6 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### MAY ####

 if (  nMayFromValue6 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom6%'' ,''%sExportFromAccount6%'' , ''%sYear%'' , ''5'' , %nMayFromValue6% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom6 | ' and account: ' | sExportFromAccount6 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### JUN ####

 if (  nJunFromValue6 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom6%'' ,''%sExportFromAccount6%'' , ''%sYear%'' , ''6'' , %nJunFromValue6% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom6 | ' and account: ' | sExportFromAccount6 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### JUL ####

 if (  nJulFromValue6 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom6%'' ,''%sExportFromAccount6%'' , ''%sYear%'' , ''7'' , %nJulFromValue6% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom6 | ' and account: ' | sExportFromAccount6 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### AUG ####

 if (  nAugFromValue6 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom6%'' ,''%sExportFromAccount6%'' , ''%sYear%'' , ''8'' , %nAugFromValue6% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom6 | ' and account: ' | sExportFromAccount6 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### SEP ####

 if (  nSepFromValue6 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom6%'' ,''%sExportFromAccount6%'' , ''%sYear%'' , ''9'' , %nSepFromValue6% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom6 | ' and account: ' | sExportFromAccount6 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### OCT ####

 if (  nOctFromValue6 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom6%'' ,''%sExportFromAccount6%'' , ''%sYear%'' , ''10'' , %nOctFromValue6% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom6 | ' and account: ' | sExportFromAccount6 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### NOV ####

 if (  nNovFromValue6 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom6%'' ,''%sExportFromAccount6%'' , ''%sYear%'' , ''11'' , %nNovFromValue6% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom6 | ' and account: ' | sExportFromAccount6 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### DEC ####

 if (  nDecFromValue6 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom6%'' ,''%sExportFromAccount6%'' , ''%sYear%'' , ''12'' , %nDecFromValue6% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );

       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom6 | ' and account: ' | sExportFromAccount6 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


############# END - 6#########################################

###### START - 7##############################
#### JAN ####

 if (  nJanFromValue7 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom7%'' ,''%sExportFromAccount7%'' , ''%sYear%'' , ''1'' , %nJanFromValue7% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );

       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom7 | ' and account: ' | sExportToAccount3 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

#    EndIf;

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### FEB ####

 if (  nFebFromValue7 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom7%'' ,''%sExportFromAccount7%'' , ''%sYear%'' , ''2'' , %nFebFromValue7% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom7 | ' and account: ' | sExportFromAccount7 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########

#### MAR ####

 if (  nMarFromValue7 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom7%'' ,''%sExportFromAccount7%'' , ''%sYear%'' , ''3'' , %nMarFromValue7% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom7 | ' and account: ' | sExportFromAccount7 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### APR ####

 if (  nAprFromValue7 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom7%'' ,''%sExportFromAccount7%'' , ''%sYear%'' , ''4'' , %nAprFromValue7% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom7 | ' and account: ' | sExportFromAccount7 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### MAY ####

 if (  nMayFromValue7 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom7%'' ,''%sExportFromAccount7%'' , ''%sYear%'' , ''5'' , %nMayFromValue7% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom7 | ' and account: ' | sExportFromAccount7 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### JUN ####

 if (  nJunFromValue7 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom7%'' ,''%sExportFromAccount7%'' , ''%sYear%'' , ''6'' , %nJunFromValue7% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom7 | ' and account: ' | sExportFromAccount7 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### JUL ####

 if (  nJulFromValue7 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom7%'' ,''%sExportFromAccount7%'' , ''%sYear%'' , ''7'' , %nJulFromValue7% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom7 | ' and account: ' | sExportFromAccount7 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### AUG ####

 if (  nAugFromValue7 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom7%'' ,''%sExportFromAccount7%'' , ''%sYear%'' , ''8'' , %nAugFromValue7% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom7 | ' and account: ' | sExportFromAccount7 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### SEP ####

 if (  nSepFromValue7 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom7%'' ,''%sExportFromAccount7%'' , ''%sYear%'' , ''9'' , %nSepFromValue7% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom7 | ' and account: ' | sExportFromAccount7 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### OCT ####

 if (  nOctFromValue7 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom7%'' ,''%sExportFromAccount7%'' , ''%sYear%'' , ''10'' , %nOctFromValue7% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom7 | ' and account: ' | sExportFromAccount7 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### NOV ####

 if (  nNovFromValue7 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom7%'' ,''%sExportFromAccount7%'' , ''%sYear%'' , ''11'' , %nNovFromValue7% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom7 | ' and account: ' | sExportFromAccount7 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### DEC ####

 if (  nDecFromValue7 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom7%'' ,''%sExportFromAccount7%'' , ''%sYear%'' , ''12'' , %nDecFromValue7% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );

       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom7 | ' and account: ' | sExportFromAccount7 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


############# END - 7#########################################

###### START - 8##############################
#### JAN ####

 if (  nJanFromValue8 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom8%'' ,''%sExportFromAccount8%'' , ''%sYear%'' , ''1'' , %nJanFromValue8% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );

       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom8 | ' and account: ' | sExportToAccount3 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

 #   EndIf;

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### FEB ####

 if (  nFebFromValue8 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom8%'' ,''%sExportFromAccount8%'' , ''%sYear%'' , ''2'' , %nFebFromValue8% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom8 | ' and account: ' | sExportFromAccount8 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########

#### MAR ####

 if (  nMarFromValue8 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom8%'' ,''%sExportFromAccount8%'' , ''%sYear%'' , ''3'' , %nMarFromValue8% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom8 | ' and account: ' | sExportFromAccount8 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### APR ####

 if (  nAprFromValue8 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom8%'' ,''%sExportFromAccount8%'' , ''%sYear%'' , ''4'' , %nAprFromValue8% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom8 | ' and account: ' | sExportFromAccount8 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### MAY ####

 if (  nMayFromValue8 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom8%'' ,''%sExportFromAccount8%'' , ''%sYear%'' , ''5'' , %nMayFromValue8% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom8 | ' and account: ' | sExportFromAccount8 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### JUN ####

 if (  nJunFromValue8 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom8%'' ,''%sExportFromAccount8%'' , ''%sYear%'' , ''6'' , %nJunFromValue8% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom8 | ' and account: ' | sExportFromAccount8 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### JUL ####

 if (  nJulFromValue8 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom8%'' ,''%sExportFromAccount8%'' , ''%sYear%'' , ''7'' , %nJulFromValue8% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom8 | ' and account: ' | sExportFromAccount8 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### AUG ####

 if (  nAugFromValue8 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom8%'' ,''%sExportFromAccount8%'' , ''%sYear%'' , ''8'' , %nAugFromValue8% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom8 | ' and account: ' | sExportFromAccount8 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### SEP ####

 if (  nSepFromValue8 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom8%'' ,''%sExportFromAccount8%'' , ''%sYear%'' , ''9'' , %nSepFromValue8% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom8 | ' and account: ' | sExportFromAccount8 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### OCT ####

 if (  nOctFromValue8 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom8%'' ,''%sExportFromAccount8%'' , ''%sYear%'' , ''10'' , %nOctFromValue8% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom8 | ' and account: ' | sExportFromAccount8 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### NOV ####

 if (  nNovFromValue8 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom8%'' ,''%sExportFromAccount8%'' , ''%sYear%'' , ''11'' , %nNovFromValue8% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom8 | ' and account: ' | sExportFromAccount8 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### DEC ####

 if (  nDecFromValue8 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom8%'' ,''%sExportFromAccount8%'' , ''%sYear%'' , ''12'' , %nDecFromValue8% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );

       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom8 | ' and account: ' | sExportFromAccount8 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


############# END - 8#########################################

###### START - 9##############################
#### JAN ####

 if (  nJanFromValue9 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom9%'' ,''%sExportFromAccount9%'' , ''%sYear%'' , ''1'' , %nJanFromValue9% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );

       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom9 | ' and account: ' | sExportToAccount3 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

#    EndIf;

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### FEB ####

 if (  nFebFromValue9 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom9%'' ,''%sExportFromAccount9%'' , ''%sYear%'' , ''2'' , %nFebFromValue9% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom9 | ' and account: ' | sExportFromAccount9 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########

#### MAR ####

 if (  nMarFromValue9 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom9%'' ,''%sExportFromAccount9%'' , ''%sYear%'' , ''3'' , %nMarFromValue9% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom9 | ' and account: ' | sExportFromAccount9 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### APR ####

 if (  nAprFromValue9 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom9%'' ,''%sExportFromAccount9%'' , ''%sYear%'' , ''4'' , %nAprFromValue9% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom9 | ' and account: ' | sExportFromAccount9 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### MAY ####

 if (  nMayFromValue9 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom9%'' ,''%sExportFromAccount9%'' , ''%sYear%'' , ''5'' , %nMayFromValue9% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom9 | ' and account: ' | sExportFromAccount9 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### JUN ####

 if (  nJunFromValue9 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom9%'' ,''%sExportFromAccount9%'' , ''%sYear%'' , ''6'' , %nJunFromValue9% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom9 | ' and account: ' | sExportFromAccount9 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### JUL ####

 if (  nJulFromValue9 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom9%'' ,''%sExportFromAccount9%'' , ''%sYear%'' , ''7'' , %nJulFromValue9% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom9 | ' and account: ' | sExportFromAccount9 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### AUG ####

 if (  nAugFromValue9 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom9%'' ,''%sExportFromAccount9%'' , ''%sYear%'' , ''8'' , %nAugFromValue9% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom9 | ' and account: ' | sExportFromAccount9 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### SEP ####

 if (  nSepFromValue9 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom9%'' ,''%sExportFromAccount9%'' , ''%sYear%'' , ''9'' , %nSepFromValue9% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom9 | ' and account: ' | sExportFromAccount9 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### OCT ####

 if (  nOctFromValue9 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom9%'' ,''%sExportFromAccount9%'' , ''%sYear%'' , ''10'' , %nOctFromValue9% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom9 | ' and account: ' | sExportFromAccount9 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### NOV ####

 if (  nNovFromValue9 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom9%'' ,''%sExportFromAccount9%'' , ''%sYear%'' , ''11'' , %nNovFromValue9% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom9 | ' and account: ' | sExportFromAccount9 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### DEC ####

 if (  nDecFromValue9 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom9%'' ,''%sExportFromAccount9%'' , ''%sYear%'' , ''12'' , %nDecFromValue9% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );

       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom9 | ' and account: ' | sExportFromAccount9 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


############# END - 9#########################################

###### START - 10##############################
#### JAN ####

 if (  nJanFromValue10 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom10%'' ,''%sExportFromAccount10%'' , ''%sYear%'' , ''1'' , %nJanFromValue10% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );

       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom10 | ' and account: ' | sExportToAccount3 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

#    EndIf;

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### FEB ####

 if (  nFebFromValue10 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom10%'' ,''%sExportFromAccount10%'' , ''%sYear%'' , ''2'' , %nFebFromValue10% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom10 | ' and account: ' | sExportFromAccount10 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########

#### MAR ####

 if (  nMarFromValue10 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom10%'' ,''%sExportFromAccount10%'' , ''%sYear%'' , ''3'' , %nMarFromValue10% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom10 | ' and account: ' | sExportFromAccount10 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### APR ####

 if (  nAprFromValue10 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom10%'' ,''%sExportFromAccount10%'' , ''%sYear%'' , ''4'' , %nAprFromValue10% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom10 | ' and account: ' | sExportFromAccount10 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### MAY ####

 if (  nMayFromValue10 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom10%'' ,''%sExportFromAccount10%'' , ''%sYear%'' , ''5'' , %nMayFromValue10% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom10 | ' and account: ' | sExportFromAccount10 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### JUN ####

 if (  nJunFromValue10 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom10%'' ,''%sExportFromAccount10%'' , ''%sYear%'' , ''6'' , %nJunFromValue10% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom10 | ' and account: ' | sExportFromAccount10 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### JUL ####

 if (  nJulFromValue10 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom10%'' ,''%sExportFromAccount10%'' , ''%sYear%'' , ''7'' , %nJulFromValue10% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom10 | ' and account: ' | sExportFromAccount10 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### AUG ####

 if (  nAugFromValue10 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom10%'' ,''%sExportFromAccount10%'' , ''%sYear%'' , ''8'' , %nAugFromValue10% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom10 | ' and account: ' | sExportFromAccount10 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### SEP ####

 if (  nSepFromValue10 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom10%'' ,''%sExportFromAccount10%'' , ''%sYear%'' , ''9'' , %nSepFromValue10% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom10 | ' and account: ' | sExportFromAccount10 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########



#### OCT ####

 if (  nOctFromValue10 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom10%'' ,''%sExportFromAccount10%'' , ''%sYear%'' , ''10'' , %nOctFromValue10% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom10 | ' and account: ' | sExportFromAccount10 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### NOV ####

 if (  nNovFromValue10 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom10%'' ,''%sExportFromAccount10%'' , ''%sYear%'' , ''11'' , %nNovFromValue10% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom10 | ' and account: ' | sExportFromAccount10 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


##########


#### DEC ####

 if (  nDecFromValue10 <> 0 );

ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Credit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramFrom10%'' ,''%sExportFromAccount10%'' , ''%sYear%'' , ''12'' , %nDecFromValue10% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalFrom%'' , ''%sCreatorNameFrom%'' ,  ''%pTransferFrom%'' FROM DUAL  ;
                                                       ' ) 
                       );

       # Log data inserted
      AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | ' for Program: ' | sExportProgramFrom10 | ' and account: ' | sExportFromAccount10 );
#       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : Test);
 
      # Update transfer element Export status
      CellPutS ( 'Yes' , 'Budget Transfers' , pTransferFrom , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferFrom | 'has been requested before'  );

EndIf; 


############# END - 10#########################################

#=========== Insert in DataBase pTransferTo data =============#
IF ( nRequestTo = 0 );
 
   nJanToValue1 = CellGetN( CubeName , sAccountToName1 , sProgramTo1 , 'Jan' , sYear ,  pTransferTo , 'Value' );
   nFebToValue1 = CellGetN( CubeName , sAccountToName1 , sProgramTo1, 'Feb' , sYear ,  pTransferTo , 'Value' );
   nMarToValue1 = CellGetN( CubeName , sAccountToName1 , sProgramTo1, 'Mar' , sYear ,  pTransferTo , 'Value' );
   nAprToValue1 = CellGetN( CubeName , sAccountToName1 , sProgramTo1, 'Apr' , sYear ,  pTransferTo , 'Value' );
   nMayToValue1 = CellGetN( CubeName , sAccountToName1 , sProgramTo1, 'May' , sYear ,  pTransferTo , 'Value' );
   nJunToValue1 = CellGetN( CubeName , sAccountToName1 , sProgramTo1, 'Jun' , sYear ,  pTransferTo , 'Value' );
   nJulToValue1 = CellGetN( CubeName , sAccountToName1 , sProgramTo1, 'Jul' , sYear ,  pTransferTo , 'Value' );
   nAugToValue1 = CellGetN( CubeName , sAccountToName1 , sProgramTo1, 'Aug' , sYear ,  pTransferTo , 'Value' );
   nSepToValue1 = CellGetN( CubeName , sAccountToName1 , sProgramTo1, 'Sep' , sYear ,  pTransferTo , 'Value' );
   nOctToValue1 = CellGetN( CubeName , sAccountToName1 , sProgramTo1, 'Oct' , sYear ,  pTransferTo , 'Value' );
   nNovToValue1 = CellGetN( CubeName , sAccountToName1 , sProgramTo1, ' Nov' , sYear ,  pTransferTo , 'Value' );
   nDecToValue1 = CellGetN( CubeName , sAccountToName1 , sProgramTo1, 'Dec' , sYear ,  pTransferTo , 'Value' );

   nJanToValue2 = CellGetN( CubeName , sAccountToName2 , sProgramTo2 , 'Jan' , sYear ,  pTransferTo , 'Value' );
   nFebToValue2 = CellGetN( CubeName , sAccountToName2 , sProgramTo2, 'Feb' , sYear ,  pTransferTo , 'Value' );
   nMarToValue2 = CellGetN( CubeName , sAccountToName2 , sProgramTo2, 'Mar' , sYear ,  pTransferTo , 'Value' );
   nAprToValue2 = CellGetN( CubeName , sAccountToName2 , sProgramTo2, 'Apr' , sYear ,  pTransferTo , 'Value' );
   nMayToValue2 = CellGetN( CubeName , sAccountToName2 , sProgramTo2, 'May' , sYear ,  pTransferTo , 'Value' );
   nJunToValue2 = CellGetN( CubeName , sAccountToName2 , sProgramTo2, 'Jun' , sYear ,  pTransferTo , 'Value' );
   nJulToValue2 = CellGetN( CubeName , sAccountToName2 , sProgramTo2, 'Jul' , sYear ,  pTransferTo , 'Value' );
   nAugToValue2 = CellGetN( CubeName , sAccountToName2 , sProgramTo2, 'Aug' , sYear ,  pTransferTo , 'Value' );
   nSepToValue2 = CellGetN( CubeName , sAccountToName2 , sProgramTo2, 'Sep' , sYear ,  pTransferTo , 'Value' );
   nOctToValue2 = CellGetN( CubeName , sAccountToName2 , sProgramTo2, 'Oct' , sYear ,  pTransferTo , 'Value' );
   nNovToValue2 = CellGetN( CubeName , sAccountToName2 , sProgramTo2, ' Nov' , sYear ,  pTransferTo , 'Value' );
   nDecToValue2 = CellGetN( CubeName , sAccountToName2 , sProgramTo2, 'Dec' , sYear ,  pTransferTo , 'Value' );

   nJanToValue3 = CellGetN( CubeName , sAccountToName3 , sProgramTo3 , 'Jan' , sYear ,  pTransferTo , 'Value' );
   nFebToValue3 = CellGetN( CubeName , sAccountToName3 , sProgramTo3, 'Feb' , sYear ,  pTransferTo , 'Value' );
   nMarToValue3 = CellGetN( CubeName , sAccountToName3 , sProgramTo3, 'Mar' , sYear ,  pTransferTo , 'Value' );
   nAprToValue3 = CellGetN( CubeName , sAccountToName3 , sProgramTo3, 'Apr' , sYear ,  pTransferTo , 'Value' );
   nMayToValue3 = CellGetN( CubeName , sAccountToName3 , sProgramTo3, 'May' , sYear ,  pTransferTo , 'Value' );
   nJunToValue3 = CellGetN( CubeName , sAccountToName3 , sProgramTo3, 'Jun' , sYear ,  pTransferTo , 'Value' );
   nJulToValue3 = CellGetN( CubeName , sAccountToName3 , sProgramTo3, 'Jul' , sYear ,  pTransferTo , 'Value' );
   nAugToValue3 = CellGetN( CubeName , sAccountToName3 , sProgramTo3, 'Aug' , sYear ,  pTransferTo , 'Value' );
   nSepToValue3 = CellGetN( CubeName , sAccountToName3 , sProgramTo3, 'Sep' , sYear ,  pTransferTo , 'Value' );
   nOctToValue3 = CellGetN( CubeName , sAccountToName3 , sProgramTo3, 'Oct' , sYear ,  pTransferTo , 'Value' );
   nNovToValue3 = CellGetN( CubeName , sAccountToName3 , sProgramTo3, ' Nov' , sYear ,  pTransferTo , 'Value' );
   nDecToValue3 = CellGetN( CubeName , sAccountToName3 , sProgramTo3, 'Dec' , sYear ,  pTransferTo , 'Value' );

   nJanToValue4 = CellGetN( CubeName , sAccountToName4 , sProgramTo4 , 'Jan' , sYear ,  pTransferTo , 'Value' );
   nFebToValue4 = CellGetN( CubeName , sAccountToName4 , sProgramTo4, 'Feb' , sYear ,  pTransferTo , 'Value' );
   nMarToValue4 = CellGetN( CubeName , sAccountToName4 , sProgramTo4, 'Mar' , sYear ,  pTransferTo , 'Value' );
   nAprToValue4 = CellGetN( CubeName , sAccountToName4 , sProgramTo4, 'Apr' , sYear ,  pTransferTo , 'Value' );
   nMayToValue4 = CellGetN( CubeName , sAccountToName4 , sProgramTo4, 'May' , sYear ,  pTransferTo , 'Value' );
   nJunToValue4 = CellGetN( CubeName , sAccountToName4 , sProgramTo4, 'Jun' , sYear ,  pTransferTo , 'Value' );
   nJulToValue4 = CellGetN( CubeName , sAccountToName4 , sProgramTo4, 'Jul' , sYear ,  pTransferTo , 'Value' );
   nAugToValue4 = CellGetN( CubeName , sAccountToName4 , sProgramTo4, 'Aug' , sYear ,  pTransferTo , 'Value' );
   nSepToValue4 = CellGetN( CubeName , sAccountToName4 , sProgramTo4, 'Sep' , sYear ,  pTransferTo , 'Value' );
   nOctToValue4 = CellGetN( CubeName , sAccountToName4 , sProgramTo4, 'Oct' , sYear ,  pTransferTo , 'Value' );
   nNovToValue4 = CellGetN( CubeName , sAccountToName4 , sProgramTo4, ' Nov' , sYear ,  pTransferTo , 'Value' );
   nDecToValue4 = CellGetN( CubeName , sAccountToName4 , sProgramTo4, 'Dec' , sYear ,  pTransferTo , 'Value' );

  nJanToValue5 = CellGetN( CubeName , sAccountToName5 , sProgramTo5 , 'Jan' , sYear ,  pTransferTo , 'Value' );
   nFebToValue5 = CellGetN( CubeName , sAccountToName5 , sProgramTo5, 'Feb' , sYear ,  pTransferTo , 'Value' );
   nMarToValue5 = CellGetN( CubeName , sAccountToName5 , sProgramTo5, 'Mar' , sYear ,  pTransferTo , 'Value' );
   nAprToValue5 = CellGetN( CubeName , sAccountToName5 , sProgramTo5, 'Apr' , sYear ,  pTransferTo , 'Value' );
   nMayToValue5 = CellGetN( CubeName , sAccountToName5 , sProgramTo5, 'May' , sYear ,  pTransferTo , 'Value' );
   nJunToValue5 = CellGetN( CubeName , sAccountToName5 , sProgramTo5, 'Jun' , sYear ,  pTransferTo , 'Value' );
   nJulToValue5 = CellGetN( CubeName , sAccountToName5 , sProgramTo5, 'Jul' , sYear ,  pTransferTo , 'Value' );
   nAugToValue5 = CellGetN( CubeName , sAccountToName5 , sProgramTo5, 'Aug' , sYear ,  pTransferTo , 'Value' );
   nSepToValue5 = CellGetN( CubeName , sAccountToName5 , sProgramTo5, 'Sep' , sYear ,  pTransferTo , 'Value' );
   nOctToValue5 = CellGetN( CubeName , sAccountToName5 , sProgramTo5, 'Oct' , sYear ,  pTransferTo , 'Value' );
   nNovToValue5 = CellGetN( CubeName , sAccountToName5 , sProgramTo5, ' Nov' , sYear ,  pTransferTo , 'Value' );
   nDecToValue5 = CellGetN( CubeName , sAccountToName5 , sProgramTo5, 'Dec' , sYear ,  pTransferTo , 'Value' );

   nJanToValue6 = CellGetN( CubeName , sAccountToName6 , sProgramTo6 , 'Jan' , sYear ,  pTransferTo , 'Value' );
   nFebToValue6 = CellGetN( CubeName , sAccountToName6 , sProgramTo6, 'Feb' , sYear ,  pTransferTo , 'Value' );
   nMarToValue6 = CellGetN( CubeName , sAccountToName6 , sProgramTo6, 'Mar' , sYear ,  pTransferTo , 'Value' );
   nAprToValue6 = CellGetN( CubeName , sAccountToName6 , sProgramTo6, 'Apr' , sYear ,  pTransferTo , 'Value' );
   nMayToValue6 = CellGetN( CubeName , sAccountToName6 , sProgramTo6, 'May' , sYear ,  pTransferTo , 'Value' );
   nJunToValue6 = CellGetN( CubeName , sAccountToName6 , sProgramTo6, 'Jun' , sYear ,  pTransferTo , 'Value' );
   nJulToValue6 = CellGetN( CubeName , sAccountToName6 , sProgramTo6, 'Jul' , sYear ,  pTransferTo , 'Value' );
   nAugToValue6 = CellGetN( CubeName , sAccountToName6 , sProgramTo6, 'Aug' , sYear ,  pTransferTo , 'Value' );
   nSepToValue6 = CellGetN( CubeName , sAccountToName6 , sProgramTo6, 'Sep' , sYear ,  pTransferTo , 'Value' );
   nOctToValue6 = CellGetN( CubeName , sAccountToName6 , sProgramTo6, 'Oct' , sYear ,  pTransferTo , 'Value' );
   nNovToValue6 = CellGetN( CubeName , sAccountToName6 , sProgramTo6, ' Nov' , sYear ,  pTransferTo , 'Value' );
   nDecToValue6 = CellGetN( CubeName , sAccountToName6 , sProgramTo6, 'Dec' , sYear ,  pTransferTo , 'Value' );

   nJanToValue7 = CellGetN( CubeName , sAccountToName7 , sProgramTo7 , 'Jan' , sYear ,  pTransferTo , 'Value' );
   nFebToValue7 = CellGetN( CubeName , sAccountToName7 , sProgramTo7, 'Feb' , sYear ,  pTransferTo , 'Value' );
   nMarToValue7 = CellGetN( CubeName , sAccountToName7 , sProgramTo7, 'Mar' , sYear ,  pTransferTo , 'Value' );
   nAprToValue7 = CellGetN( CubeName , sAccountToName7 , sProgramTo7, 'Apr' , sYear ,  pTransferTo , 'Value' );
   nMayToValue7 = CellGetN( CubeName , sAccountToName7 , sProgramTo7, 'May' , sYear ,  pTransferTo , 'Value' );
   nJunToValue7 = CellGetN( CubeName , sAccountToName7 , sProgramTo7, 'Jun' , sYear ,  pTransferTo , 'Value' );
   nJulToValue7 = CellGetN( CubeName , sAccountToName7 , sProgramTo7, 'Jul' , sYear ,  pTransferTo , 'Value' );
   nAugToValue7 = CellGetN( CubeName , sAccountToName7 , sProgramTo7, 'Aug' , sYear ,  pTransferTo , 'Value' );
   nSepToValue7 = CellGetN( CubeName , sAccountToName7 , sProgramTo7, 'Sep' , sYear ,  pTransferTo , 'Value' );
   nOctToValue7 = CellGetN( CubeName , sAccountToName7 , sProgramTo7, 'Oct' , sYear ,  pTransferTo , 'Value' );
   nNovToValue7 = CellGetN( CubeName , sAccountToName7 , sProgramTo7, ' Nov' , sYear ,  pTransferTo , 'Value' );
   nDecToValue7 = CellGetN( CubeName , sAccountToName7 , sProgramTo7, 'Dec' , sYear ,  pTransferTo , 'Value' );

   nJanToValue8 = CellGetN( CubeName , sAccountToName8 , sProgramTo8 , 'Jan' , sYear ,  pTransferTo , 'Value' );
   nFebToValue8 = CellGetN( CubeName , sAccountToName8 , sProgramTo8, 'Feb' , sYear ,  pTransferTo , 'Value' );
   nMarToValue8 = CellGetN( CubeName , sAccountToName8 , sProgramTo8, 'Mar' , sYear ,  pTransferTo , 'Value' );
   nAprToValue8 = CellGetN( CubeName , sAccountToName8 , sProgramTo8, 'Apr' , sYear ,  pTransferTo , 'Value' );
   nMayToValue8 = CellGetN( CubeName , sAccountToName8 , sProgramTo8, 'May' , sYear ,  pTransferTo , 'Value' );
   nJunToValue8 = CellGetN( CubeName , sAccountToName8 , sProgramTo8, 'Jun' , sYear ,  pTransferTo , 'Value' );
   nJulToValue8 = CellGetN( CubeName , sAccountToName8 , sProgramTo8, 'Jul' , sYear ,  pTransferTo , 'Value' );
   nAugToValue8 = CellGetN( CubeName , sAccountToName8 , sProgramTo8, 'Aug' , sYear ,  pTransferTo , 'Value' );
   nSepToValue8 = CellGetN( CubeName , sAccountToName8 , sProgramTo8, 'Sep' , sYear ,  pTransferTo , 'Value' );
   nOctToValue8 = CellGetN( CubeName , sAccountToName8 , sProgramTo8, 'Oct' , sYear ,  pTransferTo , 'Value' );
   nNovToValue8 = CellGetN( CubeName , sAccountToName8 , sProgramTo8, ' Nov' , sYear ,  pTransferTo , 'Value' );
   nDecToValue8 = CellGetN( CubeName , sAccountToName8 , sProgramTo8, 'Dec' , sYear ,  pTransferTo , 'Value' );

   nJanToValue9 = CellGetN( CubeName , sAccountToName9 , sProgramTo9 , 'Jan' , sYear ,  pTransferTo , 'Value' );
   nFebToValue9 = CellGetN( CubeName , sAccountToName9 , sProgramTo9, 'Feb' , sYear ,  pTransferTo , 'Value' );
   nMarToValue9 = CellGetN( CubeName , sAccountToName9 , sProgramTo9, 'Mar' , sYear ,  pTransferTo , 'Value' );
   nAprToValue9 = CellGetN( CubeName , sAccountToName9 , sProgramTo9, 'Apr' , sYear ,  pTransferTo , 'Value' );
   nMayToValue9 = CellGetN( CubeName , sAccountToName9 , sProgramTo9, 'May' , sYear ,  pTransferTo , 'Value' );
   nJunToValue9 = CellGetN( CubeName , sAccountToName9 , sProgramTo9, 'Jun' , sYear ,  pTransferTo , 'Value' );
   nJulToValue9 = CellGetN( CubeName , sAccountToName9 , sProgramTo9, 'Jul' , sYear ,  pTransferTo , 'Value' );
   nAugToValue9 = CellGetN( CubeName , sAccountToName9 , sProgramTo9, 'Aug' , sYear ,  pTransferTo , 'Value' );
   nSepToValue9 = CellGetN( CubeName , sAccountToName9 , sProgramTo9, 'Sep' , sYear ,  pTransferTo , 'Value' );
   nOctToValue9 = CellGetN( CubeName , sAccountToName9 , sProgramTo9, 'Oct' , sYear ,  pTransferTo , 'Value' );
   nNovToValue9 = CellGetN( CubeName , sAccountToName9 , sProgramTo9, ' Nov' , sYear ,  pTransferTo , 'Value' );
   nDecToValue9 = CellGetN( CubeName , sAccountToName9 , sProgramTo9, 'Dec' , sYear ,  pTransferTo , 'Value' );

   nJanToValue10 = CellGetN( CubeName , sAccountToName10 , sProgramTo10 , 'Jan' , sYear ,  pTransferTo , 'Value' );
   nFebToValue10 = CellGetN( CubeName , sAccountToName10 , sProgramTo10, 'Feb' , sYear ,  pTransferTo , 'Value' );
   nMarToValue10 = CellGetN( CubeName , sAccountToName10 , sProgramTo10, 'Mar' , sYear ,  pTransferTo , 'Value' );
   nAprToValue10 = CellGetN( CubeName , sAccountToName10 , sProgramTo10, 'Apr' , sYear ,  pTransferTo , 'Value' );
   nMayToValue10 = CellGetN( CubeName , sAccountToName10 , sProgramTo10, 'May' , sYear ,  pTransferTo , 'Value' );
   nJunToValue10 = CellGetN( CubeName , sAccountToName10 , sProgramTo10, 'Jun' , sYear ,  pTransferTo , 'Value' );
   nJulToValue10 = CellGetN( CubeName , sAccountToName10 , sProgramTo10, 'Jul' , sYear ,  pTransferTo , 'Value' );
   nAugToValue10 = CellGetN( CubeName , sAccountToName10 , sProgramTo10, 'Aug' , sYear ,  pTransferTo , 'Value' );
   nSepToValue10 = CellGetN( CubeName , sAccountToName10 , sProgramTo10, 'Sep' , sYear ,  pTransferTo , 'Value' );
   nOctToValue10 = CellGetN( CubeName , sAccountToName10 , sProgramTo10, 'Oct' , sYear ,  pTransferTo , 'Value' );
   nNovToValue10 = CellGetN( CubeName , sAccountToName10 , sProgramTo10, ' Nov' , sYear ,  pTransferTo , 'Value' );
   nDecToValue10 = CellGetN( CubeName , sAccountToName10 , sProgramTo10, 'Dec' , sYear ,  pTransferTo , 'Value' );


################## start - 1###########

####JAN ###

 if (  nJanToValue1 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo1%'' ,''%sExportToAccount1%'' , ''%sYear%'' , ''1'' , %nJanToValue1% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo1 | ' and account: ' | sExportToAccount1 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

    EndIf;

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####FEB ###

 if (  nFebToValue1 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo1%'' ,''%sExportToAccount1%'' , ''%sYear%'' , ''2'' , %nFebToValue1% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo1 | ' and account: ' | sExportToAccount1 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######





#### MAR ###

 if (  nMarToValue1 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo1%'' ,''%sExportToAccount1%'' , ''%sYear%'' , ''3'' , %nMarToValue1% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo1 | ' and account: ' | sExportToAccount1 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### APR ###

 if (  nAprToValue1 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo1%'' ,''%sExportToAccount1%'' , ''%sYear%'' , ''4'' , %nAprToValue1% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo1 | ' and account: ' | sExportToAccount1 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### MAY ###

 if (  nMayToValue1 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo1%'' ,''%sExportToAccount1%'' , ''%sYear%'' , ''5'' , %nMayToValue1% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo1 | ' and account: ' | sExportToAccount1 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### JUN ###

 if (  nJunToValue1 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo1%'' ,''%sExportToAccount1%'' , ''%sYear%'' , ''6'' , %nJunToValue1% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo1 | ' and account: ' | sExportToAccount1 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### JUL ###

 if (  nJulToValue1 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo1%'' ,''%sExportToAccount1%'' , ''%sYear%'' , ''7'' , %nJulToValue1% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo1 | ' and account: ' | sExportToAccount1 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####AUG ###

 if (  nAugToValue1 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo1%'' ,''%sExportToAccount1%'' , ''%sYear%'' , ''8'' , %nAugToValue1% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo1 | ' and account: ' | sExportToAccount1 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####SEP ###

 if (  nSepToValue1 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit, Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo1%'' ,''%sExportToAccount1%'' , ''%sYear%'' , ''9'' , %nSepToValue1% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo1 | ' and account: ' | sExportToAccount1 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######




####OCT ###

 if (  nOctToValue1 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month ,Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo1%'' ,''%sExportToAccount1%'' , ''%sYear%'' , ''10'' , %nOctToValue1% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo1 | ' and account: ' | sExportToAccount1 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####NOV ###

 if (  nNovToValue1 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo1%'' ,''%sExportToAccount1%'' , ''%sYear%'' , ''11'' , %nNovToValue1% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo1 | ' and account: ' | sExportToAccount1 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



### DEC ###

 if (  nDecToValue1 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month ,Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo1%'' ,''%sExportToAccount1%'' , ''%sYear%'' , ''12'' , %nDecToValue1% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo1 | ' and account: ' | sExportToAccount1 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



##### End - 1##################

################## start - 2###########

####JAN ###

 if (  nJanToValue2 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo2%'' ,''%sExportToAccount2%'' , ''%sYear%'' , ''1'' , %nJanToValue2% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo2 | ' and account: ' | sExportToAccount2 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

 #   EndIf;

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####FEB ###

 if (  nFebToValue2 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo2%'' ,''%sExportToAccount2%'' , ''%sYear%'' , ''2'' , %nFebToValue2% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo2 | ' and account: ' | sExportToAccount2 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######





#### MAR ###

 if (  nMarToValue2 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo2%'' ,''%sExportToAccount2%'' , ''%sYear%'' , ''3'' , %nMarToValue2% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo2 | ' and account: ' | sExportToAccount2 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### APR ###

 if (  nAprToValue2 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo2%'' ,''%sExportToAccount2%'' , ''%sYear%'' , ''4'' , %nAprToValue2% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo2 | ' and account: ' | sExportToAccount2 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### MAY ###

 if (  nMayToValue2 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo2%'' ,''%sExportToAccount2%'' , ''%sYear%'' , ''5'' , %nMayToValue2% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo2 | ' and account: ' | sExportToAccount2 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### JUN ###

 if (  nJunToValue2 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo2%'' ,''%sExportToAccount2%'' , ''%sYear%'' , ''6'' , %nJunToValue2% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo2 | ' and account: ' | sExportToAccount2 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### JUL ###

 if (  nJulToValue2 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo2%'' ,''%sExportToAccount2%'' , ''%sYear%'' , ''7'' , %nJulToValue2% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo2 | ' and account: ' | sExportToAccount2 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####AUG ###

 if (  nAugToValue2 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo2%'' ,''%sExportToAccount2%'' , ''%sYear%'' , ''8'' , %nAugToValue2% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo2 | ' and account: ' | sExportToAccount2 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####SEP ###

 if (  nSepToValue2 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit, Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo2%'' ,''%sExportToAccount2%'' , ''%sYear%'' , ''9'' , %nSepToValue2% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo2 | ' and account: ' | sExportToAccount2 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######




####OCT ###

 if (  nOctToValue2 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month ,Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo2%'' ,''%sExportToAccount2%'' , ''%sYear%'' , ''10'' , %nOctToValue2% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo2 | ' and account: ' | sExportToAccount2 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####NOV ###

 if (  nNovToValue2 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo2%'' ,''%sExportToAccount2%'' , ''%sYear%'' , ''11'' , %nNovToValue2% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo2 | ' and account: ' | sExportToAccount2 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



### DEC ###

 if (  nDecToValue2 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month ,Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo2%'' ,''%sExportToAccount2%'' , ''%sYear%'' , ''12'' , %nDecToValue2% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo2 | ' and account: ' | sExportToAccount2 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



##### End - 2##################

################## start - 2###########

####JAN ###

 if (  nJanToValue3 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo3%'' ,''%sExportToAccount3%'' , ''%sYear%'' , ''1'' , %nJanToValue3% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo3 | ' and account: ' | sExportToAccount3 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

#    EndIf;

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####FEB ###

 if (  nFebToValue3 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo3%'' ,''%sExportToAccount3%'' , ''%sYear%'' , ''2'' , %nFebToValue3% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo3 | ' and account: ' | sExportToAccount3 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######





#### MAR ###

 if (  nMarToValue3 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo3%'' ,''%sExportToAccount3%'' , ''%sYear%'' , ''3'' , %nMarToValue3% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo3 | ' and account: ' | sExportToAccount3 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### APR ###

 if (  nAprToValue3 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo3%'' ,''%sExportToAccount3%'' , ''%sYear%'' , ''4'' , %nAprToValue3% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo3 | ' and account: ' | sExportToAccount3 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### MAY ###

 if (  nMayToValue3 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo3%'' ,''%sExportToAccount3%'' , ''%sYear%'' , ''5'' , %nMayToValue3% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo3 | ' and account: ' | sExportToAccount3 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### JUN ###

 if (  nJunToValue3 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo3%'' ,''%sExportToAccount3%'' , ''%sYear%'' , ''6'' , %nJunToValue3% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo3 | ' and account: ' | sExportToAccount3 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### JUL ###

 if (  nJulToValue3 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo3%'' ,''%sExportToAccount3%'' , ''%sYear%'' , ''7'' , %nJulToValue3% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo3 | ' and account: ' | sExportToAccount3 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####AUG ###

 if (  nAugToValue3 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo3%'' ,''%sExportToAccount3%'' , ''%sYear%'' , ''8'' , %nAugToValue3% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo3 | ' and account: ' | sExportToAccount3 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####SEP ###

 if (  nSepToValue3 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit, Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo3%'' ,''%sExportToAccount3%'' , ''%sYear%'' , ''9'' , %nSepToValue3% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo3 | ' and account: ' | sExportToAccount3 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######




####OCT ###

 if (  nOctToValue3 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month ,Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo3%'' ,''%sExportToAccount3%'' , ''%sYear%'' , ''10'' , %nOctToValue3% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo3 | ' and account: ' | sExportToAccount3 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####NOV ###

 if (  nNovToValue3 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo3%'' ,''%sExportToAccount3%'' , ''%sYear%'' , ''11'' , %nNovToValue3% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo3 | ' and account: ' | sExportToAccount3 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



### DEC ###

 if (  nDecToValue3 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month ,Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo3%'' ,''%sExportToAccount3%'' , ''%sYear%'' , ''12'' , %nDecToValue3% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo3 | ' and account: ' | sExportToAccount3 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



##### End - 3##################

################## start - 4###########

####JAN ###

 if (  nJanToValue4 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo4%'' ,''%sExportToAccount4%'' , ''%sYear%'' , ''1'' , %nJanToValue4% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo4 | ' and account: ' | sExportToAccount4 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

#    EndIf;

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####FEB ###

 if (  nFebToValue4 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo4%'' ,''%sExportToAccount4%'' , ''%sYear%'' , ''2'' , %nFebToValue4% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo4 | ' and account: ' | sExportToAccount4 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######





#### MAR ###

 if (  nMarToValue4 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo4%'' ,''%sExportToAccount4%'' , ''%sYear%'' , ''3'' , %nMarToValue4% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo4 | ' and account: ' | sExportToAccount4 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### APR ###

 if (  nAprToValue4 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo4%'' ,''%sExportToAccount4%'' , ''%sYear%'' , ''4'' , %nAprToValue4% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo4 | ' and account: ' | sExportToAccount4 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### MAY ###

 if (  nMayToValue4 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo4%'' ,''%sExportToAccount4%'' , ''%sYear%'' , ''5'' , %nMayToValue4% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo4 | ' and account: ' | sExportToAccount4 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### JUN ###

 if (  nJunToValue4 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo4%'' ,''%sExportToAccount4%'' , ''%sYear%'' , ''6'' , %nJunToValue4% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo4 | ' and account: ' | sExportToAccount4 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### JUL ###

 if (  nJulToValue4 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo4%'' ,''%sExportToAccount4%'' , ''%sYear%'' , ''7'' , %nJulToValue4% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo4 | ' and account: ' | sExportToAccount4 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####AUG ###

 if (  nAugToValue4 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo4%'' ,''%sExportToAccount4%'' , ''%sYear%'' , ''8'' , %nAugToValue4% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo4 | ' and account: ' | sExportToAccount4 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####SEP ###

 if (  nSepToValue4 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit, Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo4%'' ,''%sExportToAccount4%'' , ''%sYear%'' , ''9'' , %nSepToValue4% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo4 | ' and account: ' | sExportToAccount4 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######




####OCT ###

 if (  nOctToValue4 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month ,Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo4%'' ,''%sExportToAccount4%'' , ''%sYear%'' , ''10'' , %nOctToValue4% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo4 | ' and account: ' | sExportToAccount4 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####NOV ###

 if (  nNovToValue4 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo4%'' ,''%sExportToAccount4%'' , ''%sYear%'' , ''11'' , %nNovToValue4% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo4 | ' and account: ' | sExportToAccount4 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



### DEC ###

 if (  nDecToValue4 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month ,Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo4%'' ,''%sExportToAccount4%'' , ''%sYear%'' , ''12'' , %nDecToValue4% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo4 | ' and account: ' | sExportToAccount4 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



##### End - 4##################

################## start - 5###########

####JAN ###

 if (  nJanToValue5 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo5%'' ,''%sExportToAccount5%'' , ''%sYear%'' , ''1'' , %nJanToValue5% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo5 | ' and account: ' | sExportToAccount5 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

#    EndIf;

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####FEB ###

 if (  nFebToValue5 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo5%'' ,''%sExportToAccount5%'' , ''%sYear%'' , ''2'' , %nFebToValue5% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo5 | ' and account: ' | sExportToAccount5 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######





#### MAR ###

 if (  nMarToValue5 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo5%'' ,''%sExportToAccount5%'' , ''%sYear%'' , ''3'' , %nMarToValue5% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo5 | ' and account: ' | sExportToAccount5 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### APR ###

 if (  nAprToValue5 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo5%'' ,''%sExportToAccount5%'' , ''%sYear%'' , ''4'' , %nAprToValue5% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo5 | ' and account: ' | sExportToAccount5 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### MAY ###

 if (  nMayToValue5 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo5%'' ,''%sExportToAccount5%'' , ''%sYear%'' , ''5'' , %nMayToValue5% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo5 | ' and account: ' | sExportToAccount5 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### JUN ###

 if (  nJunToValue5 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo5%'' ,''%sExportToAccount5%'' , ''%sYear%'' , ''6'' , %nJunToValue5% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo5 | ' and account: ' | sExportToAccount5 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### JUL ###

 if (  nJulToValue5 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo5%'' ,''%sExportToAccount5%'' , ''%sYear%'' , ''7'' , %nJulToValue5% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo5 | ' and account: ' | sExportToAccount5 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####AUG ###

 if (  nAugToValue5 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo5%'' ,''%sExportToAccount5%'' , ''%sYear%'' , ''8'' , %nAugToValue5% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo5 | ' and account: ' | sExportToAccount5 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####SEP ###

 if (  nSepToValue5 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit, Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo5%'' ,''%sExportToAccount5%'' , ''%sYear%'' , ''9'' , %nSepToValue5% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo5 | ' and account: ' | sExportToAccount5 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######




####OCT ###

 if (  nOctToValue5 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month ,Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo5%'' ,''%sExportToAccount5%'' , ''%sYear%'' , ''10'' , %nOctToValue5% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo5 | ' and account: ' | sExportToAccount5 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####NOV ###

 if (  nNovToValue5 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo5%'' ,''%sExportToAccount5%'' , ''%sYear%'' , ''11'' , %nNovToValue5% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo5 | ' and account: ' | sExportToAccount5 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



### DEC ###

 if (  nDecToValue5 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month ,Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo5%'' ,''%sExportToAccount5%'' , ''%sYear%'' , ''12'' , %nDecToValue5% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo5 | ' and account: ' | sExportToAccount5 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



##### End - 5##################


################## start - 6###########

####JAN ###

 if (  nJanToValue6 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo6%'' ,''%sExportToAccount6%'' , ''%sYear%'' , ''1'' , %nJanToValue6% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo6 | ' and account: ' | sExportToAccount6 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

#    EndIf;

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####FEB ###

 if (  nFebToValue6 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo6%'' ,''%sExportToAccount6%'' , ''%sYear%'' , ''2'' , %nFebToValue6% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo6 | ' and account: ' | sExportToAccount6 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######





#### MAR ###

 if (  nMarToValue6 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo6%'' ,''%sExportToAccount6%'' , ''%sYear%'' , ''3'' , %nMarToValue6% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo6 | ' and account: ' | sExportToAccount6 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### APR ###

 if (  nAprToValue6 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo6%'' ,''%sExportToAccount6%'' , ''%sYear%'' , ''4'' , %nAprToValue6% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo6 | ' and account: ' | sExportToAccount6 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### MAY ###

 if (  nMayToValue6 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo6%'' ,''%sExportToAccount6%'' , ''%sYear%'' , ''5'' , %nMayToValue6% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo6 | ' and account: ' | sExportToAccount6 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### JUN ###

 if (  nJunToValue6 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo6%'' ,''%sExportToAccount6%'' , ''%sYear%'' , ''6'' , %nJunToValue6% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo6 | ' and account: ' | sExportToAccount6 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### JUL ###

 if (  nJulToValue6 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo6%'' ,''%sExportToAccount6%'' , ''%sYear%'' , ''7'' , %nJulToValue6% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo6 | ' and account: ' | sExportToAccount6 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####AUG ###

 if (  nAugToValue6 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo6%'' ,''%sExportToAccount6%'' , ''%sYear%'' , ''8'' , %nAugToValue6% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo6 | ' and account: ' | sExportToAccount6 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####SEP ###

 if (  nSepToValue6 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit, Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo6%'' ,''%sExportToAccount6%'' , ''%sYear%'' , ''9'' , %nSepToValue6% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo6 | ' and account: ' | sExportToAccount6 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######




####OCT ###

 if (  nOctToValue6 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month ,Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo6%'' ,''%sExportToAccount6%'' , ''%sYear%'' , ''10'' , %nOctToValue6% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo6 | ' and account: ' | sExportToAccount6 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####NOV ###

 if (  nNovToValue6 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo6%'' ,''%sExportToAccount6%'' , ''%sYear%'' , ''11'' , %nNovToValue6% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo6 | ' and account: ' | sExportToAccount6 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



### DEC ###

 if (  nDecToValue6 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month ,Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo6%'' ,''%sExportToAccount6%'' , ''%sYear%'' , ''12'' , %nDecToValue6% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo6 | ' and account: ' | sExportToAccount6 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



##### End - 6##################

################## start - 7###########

####JAN ###

 if (  nJanToValue7 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo7%'' ,''%sExportToAccount7%'' , ''%sYear%'' , ''1'' , %nJanToValue7% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo7 | ' and account: ' | sExportToAccount7 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

#    EndIf;

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####FEB ###

 if (  nFebToValue7 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo7%'' ,''%sExportToAccount7%'' , ''%sYear%'' , ''2'' , %nFebToValue7% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo7 | ' and account: ' | sExportToAccount7 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######





#### MAR ###

 if (  nMarToValue7 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo7%'' ,''%sExportToAccount7%'' , ''%sYear%'' , ''3'' , %nMarToValue7% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo7 | ' and account: ' | sExportToAccount7 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### APR ###

 if (  nAprToValue7 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo7%'' ,''%sExportToAccount7%'' , ''%sYear%'' , ''4'' , %nAprToValue7% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo7 | ' and account: ' | sExportToAccount7 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### MAY ###

 if (  nMayToValue7 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo7%'' ,''%sExportToAccount7%'' , ''%sYear%'' , ''5'' , %nMayToValue7% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo7 | ' and account: ' | sExportToAccount7 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### JUN ###

 if (  nJunToValue7 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo7%'' ,''%sExportToAccount7%'' , ''%sYear%'' , ''6'' , %nJunToValue7% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo7 | ' and account: ' | sExportToAccount7 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### JUL ###

 if (  nJulToValue7 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo7%'' ,''%sExportToAccount7%'' , ''%sYear%'' , ''7'' , %nJulToValue7% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo7 | ' and account: ' | sExportToAccount7 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####AUG ###

 if (  nAugToValue7 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo7%'' ,''%sExportToAccount7%'' , ''%sYear%'' , ''8'' , %nAugToValue7% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo7 | ' and account: ' | sExportToAccount7 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####SEP ###

 if (  nSepToValue7 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit, Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo7%'' ,''%sExportToAccount7%'' , ''%sYear%'' , ''9'' , %nSepToValue7% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo7 | ' and account: ' | sExportToAccount7 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######




####OCT ###

 if (  nOctToValue7 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month ,Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo7%'' ,''%sExportToAccount7%'' , ''%sYear%'' , ''10'' , %nOctToValue7% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo7 | ' and account: ' | sExportToAccount7 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####NOV ###

 if (  nNovToValue7 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo7%'' ,''%sExportToAccount7%'' , ''%sYear%'' , ''11'' , %nNovToValue7% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo7 | ' and account: ' | sExportToAccount7 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



### DEC ###

 if (  nDecToValue7 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month ,Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo7%'' ,''%sExportToAccount7%'' , ''%sYear%'' , ''12'' , %nDecToValue7% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo7 | ' and account: ' | sExportToAccount7 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



##### End - 7##################

################## start - 8###########

####JAN ###

 if (  nJanToValue8 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo8%'' ,''%sExportToAccount8%'' , ''%sYear%'' , ''1'' , %nJanToValue8% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo8 | ' and account: ' | sExportToAccount8 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

#    EndIf;

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####FEB ###

 if (  nFebToValue8 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo8%'' ,''%sExportToAccount8%'' , ''%sYear%'' , ''2'' , %nFebToValue8% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo8 | ' and account: ' | sExportToAccount8 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######





#### MAR ###

 if (  nMarToValue8 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo8%'' ,''%sExportToAccount8%'' , ''%sYear%'' , ''3'' , %nMarToValue8% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo8 | ' and account: ' | sExportToAccount8 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### APR ###

 if (  nAprToValue8 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo8%'' ,''%sExportToAccount8%'' , ''%sYear%'' , ''4'' , %nAprToValue8% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo8 | ' and account: ' | sExportToAccount8 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### MAY ###

 if (  nMayToValue8 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo8%'' ,''%sExportToAccount8%'' , ''%sYear%'' , ''5'' , %nMayToValue8% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo8 | ' and account: ' | sExportToAccount8 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### JUN ###

 if (  nJunToValue8 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo8%'' ,''%sExportToAccount8%'' , ''%sYear%'' , ''6'' , %nJunToValue8% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo8 | ' and account: ' | sExportToAccount8 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### JUL ###

 if (  nJulToValue8 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo8%'' ,''%sExportToAccount8%'' , ''%sYear%'' , ''7'' , %nJulToValue8% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo8 | ' and account: ' | sExportToAccount8 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####AUG ###

 if (  nAugToValue8 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo8%'' ,''%sExportToAccount8%'' , ''%sYear%'' , ''8'' , %nAugToValue8% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo8 | ' and account: ' | sExportToAccount8 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####SEP ###

 if (  nSepToValue8 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit, Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo8%'' ,''%sExportToAccount8%'' , ''%sYear%'' , ''9'' , %nSepToValue8% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo8 | ' and account: ' | sExportToAccount8 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######




####OCT ###

 if (  nOctToValue8 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month ,Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo8%'' ,''%sExportToAccount8%'' , ''%sYear%'' , ''10'' , %nOctToValue8% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo8 | ' and account: ' | sExportToAccount8 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####NOV ###

 if (  nNovToValue8 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo8%'' ,''%sExportToAccount8%'' , ''%sYear%'' , ''11'' , %nNovToValue8% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo8 | ' and account: ' | sExportToAccount8 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



### DEC ###

 if (  nDecToValue8 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month ,Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo8%'' ,''%sExportToAccount8%'' , ''%sYear%'' , ''12'' , %nDecToValue8% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo8 | ' and account: ' | sExportToAccount8 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



##### End - 8##################


################## start - 9###########

####JAN ###

 if (  nJanToValue9 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo9%'' ,''%sExportToAccount9%'' , ''%sYear%'' , ''1'' , %nJanToValue9% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo9 | ' and account: ' | sExportToAccount9 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

#    EndIf;

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####FEB ###

 if (  nFebToValue9 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo9%'' ,''%sExportToAccount9%'' , ''%sYear%'' , ''2'' , %nFebToValue9% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo9 | ' and account: ' | sExportToAccount9 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######





#### MAR ###

 if (  nMarToValue9 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo9%'' ,''%sExportToAccount9%'' , ''%sYear%'' , ''3'' , %nMarToValue9% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo9 | ' and account: ' | sExportToAccount9 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### APR ###

 if (  nAprToValue9 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo9%'' ,''%sExportToAccount9%'' , ''%sYear%'' , ''4'' , %nAprToValue9% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo9 | ' and account: ' | sExportToAccount9 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### MAY ###

 if (  nMayToValue9 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo9%'' ,''%sExportToAccount9%'' , ''%sYear%'' , ''5'' , %nMayToValue9% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo9 | ' and account: ' | sExportToAccount9 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### JUN ###

 if (  nJunToValue9 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo9%'' ,''%sExportToAccount9%'' , ''%sYear%'' , ''6'' , %nJunToValue9% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo9 | ' and account: ' | sExportToAccount9 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### JUL ###

 if (  nJulToValue9 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo9%'' ,''%sExportToAccount9%'' , ''%sYear%'' , ''7'' , %nJulToValue9% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo9 | ' and account: ' | sExportToAccount9 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####AUG ###

 if (  nAugToValue9 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo9%'' ,''%sExportToAccount9%'' , ''%sYear%'' , ''8'' , %nAugToValue9% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo9 | ' and account: ' | sExportToAccount9 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####SEP ###

 if (  nSepToValue9 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit, Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo9%'' ,''%sExportToAccount9%'' , ''%sYear%'' , ''9'' , %nSepToValue9% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo9 | ' and account: ' | sExportToAccount9 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######




####OCT ###

 if (  nOctToValue9 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month ,Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo9%'' ,''%sExportToAccount9%'' , ''%sYear%'' , ''10'' , %nOctToValue9% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo9 | ' and account: ' | sExportToAccount9 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####NOV ###

 if (  nNovToValue9 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo9%'' ,''%sExportToAccount9%'' , ''%sYear%'' , ''11'' , %nNovToValue9% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo9 | ' and account: ' | sExportToAccount9 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



### DEC ###

 if (  nDecToValue9 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month ,Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo9%'' ,''%sExportToAccount9%'' , ''%sYear%'' , ''12'' , %nDecToValue9% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo9 | ' and account: ' | sExportToAccount9 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



##### End - 9##################



################## start - 10###########

####JAN ###

 if (  nJanToValue10 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo10%'' ,''%sExportToAccount10%'' , ''%sYear%'' , ''1'' , %nJanToValue10% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo10 | ' and account: ' | sExportToAccount10 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

#    EndIf;

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####FEB ###

 if (  nFebToValue10 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo10%'' ,''%sExportToAccount10%'' , ''%sYear%'' , ''2'' , %nFebToValue10% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo10 | ' and account: ' | sExportToAccount10 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######





#### MAR ###

 if (  nMarToValue10 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo10%'' ,''%sExportToAccount10%'' , ''%sYear%'' , ''3'' , %nMarToValue10% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo10 | ' and account: ' | sExportToAccount10 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### APR ###

 if (  nAprToValue10 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo10%'' ,''%sExportToAccount10%'' , ''%sYear%'' , ''4'' , %nAprToValue10% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo10 | ' and account: ' | sExportToAccount10 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### MAY ###

 if (  nMayToValue10 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo10%'' ,''%sExportToAccount10%'' , ''%sYear%'' , ''5'' , %nMayToValue10% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo10 | ' and account: ' | sExportToAccount10 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### JUN ###

 if (  nJunToValue10 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo10%'' ,''%sExportToAccount10%'' , ''%sYear%'' , ''6'' , %nJunToValue10% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo10 | ' and account: ' | sExportToAccount10 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



#### JUL ###

 if (  nJulToValue10 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo10%'' ,''%sExportToAccount10%'' , ''%sYear%'' , ''7'' , %nJulToValue10% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo10 | ' and account: ' | sExportToAccount10 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####AUG ###

 if (  nAugToValue10 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo10%'' ,''%sExportToAccount10%'' , ''%sYear%'' , ''8'' , %nAugToValue10% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo10 | ' and account: ' | sExportToAccount10 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####SEP ###

 if (  nSepToValue10 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit, Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo10%'' ,''%sExportToAccount10%'' , ''%sYear%'' , ''9'' , %nSepToValue10% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo10 | ' and account: ' | sExportToAccount10 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######




####OCT ###

 if (  nOctToValue10 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month ,Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo10%'' ,''%sExportToAccount10%'' , ''%sYear%'' , ''10'' , %nOctToValue10% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo10 | ' and account: ' | sExportToAccount10 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



####NOV ###

 if (  nNovToValue10 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo10%'' ,''%sExportToAccount10%'' , ''%sYear%'' , ''11'' , %nNovToValue10% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo10 | ' and account: ' | sExportToAccount10 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



### DEC ###

 if (  nDecToValue10 <> 0);

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month ,Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                               SELECT  ''%sDepartmentNo%'' , ''%sExportProgramTo10%'' ,''%sExportToAccount10%'' , ''%sYear%'' , ''12'' , %nDecToValue10% ,  ''IBM'' , ''Transfer'' , ''%sCreatorDateFinalTo%'', ''% sCreatorNameTo%'' ,  ''%pTransferTo%'' FROM DUAL  ;
                                                       ' ) 
                       );
       # Log data inserted
       AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | ' for Program: ' | sExportProgramTo10 | ' and account: ' | sExportToAccount10 );

       # Update transfer element Export status
       CellPutS ( 'Yes' , 'Budget Transfers' , pTransferTo , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for transfer element : ' | pTransferTo | 'has been requested before'  );

EndIf; 

######



##### End - 10##################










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
