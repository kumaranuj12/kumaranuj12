601,100
602,"Lauren.Budget.Export.Account.Debit.Issue.20.06.2019"
562,"NULL"
586,
585,
564,
565,"gKM@>gwaG_gt8niwS2UdN<gTeVoY@\i1F^UHrZJNMdV<BELAs[hrhJ0K^h5Zn5wZ62^2fwwqBVa1bRbJ9:6LRVg=N:dPm@ah=am1nqkS39zScomTK9>O<D62yl\E9aa0NsLvNMJqPoomPm^go\6xcDU<<cER>WvE[lDZR15llf447]yuOCT;?2opNN>X7hOIw[h@_PPQ"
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
pTransferFrom,"2019 - 0801 - 22 From"
pTransferTo,"2019 - 0801 - 22 To"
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
572,77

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

    sExportProgramFrom = SUBST( DimensionElementPrincipalName('Operation Program' ,sProgramFrom ) ,8 , 4 ) ;
    sExportProgramTo = SUBST( DimensionElementPrincipalName('Operation Program' ,sProgramTo ) ,8 , 4 ) ;

    AsciiOutput( sDebugFile, 'Transfer from program: ' | sExportProgramFrom );
    AsciiOutput( sDebugFile, 'Transfer to program: ' | sExportProgramTo );


    sYear = SUBST ( pTransferFrom , 1 , 4 );
    sDepartmentNo = SUBST ( pTransferFrom , 8 , 4 );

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


    AsciiOutput( sDebugFile, 'Transferto Jun: ' | NumberToString(nJunToValue) );
    AsciiOutput( sDebugFile, 'Transferto Jul: ' | NumberToString(nJulToValue) );



573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,3

#****Begin: Generated Statements***
#****End: Generated Statements****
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
