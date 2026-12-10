601,100
602,"Lauren.Cube.Export.AdditionalBudget.Payroll"
562,"NULL"
586,
585,
564,
565,"nLexlAf[[;4YYLambFT<irZT6n9ey8;g`RZ=iXrXNrH5_[mop3;JlQxhUxTeorrS[]L;MrHbE0hUNOQSJ?XsK6\<\EhOwwZFeo>2TjQewb1qYqp;sbvr;eVR5NLKbal;jBvanAjbZ`0KfT81OgLtHas<0GF:?VImkL9GxvjS9Jcf@`w@OSnHD57XW\t\MpsFWtSItHS;"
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
572,593

#****Begin: Generated Statements***
#****End: Generated Statements****

#===================
# Constants

cProcess = GetProcessName();
cTimeStamp = TimSt( Now, '\Y\m\d\h\i\s' );
sRandomInt = NumberToString( INT( RAND( ) * 1000 ));
sDebugFile = GetProcessErrorFileDirectory | cProcess | '.' | cTimeStamp | '.' | sRandomInt ;

#=====MKamal 201901081400 =====#
#========== Test pAdditionalBudget status=======#

IF ( ATTRS ( 'Transfer', pAdditionalBudget , 'Status' ) @<> 'Closed');
   ProcessQuit;
Endif;

#========== Open ODBC Connection =========#
       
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
       ProcessQuit;
   EndIf;


ODBCOpen( sODBCname , sUser , sPassword);

#=====MKamal 201901081400 =====#

CubeName =  'Budget Transfer Details Accrual';

sAccountAlias = CELLGETS ( 'Budget Transfers' , pAdditionalBudget , 'Account' );
 AsciiOutput( sDebugFile, sAccountAlias);

#sExportAccount = ATTRS ( 'Account Financial' , DimensionElementPrincipalName('Account Financial' , sAccountAlias) , 'Account Number - Export' );
 
sExportAccount = pTransferAccount;

AsciiOutput( sDebugFile, sExportAccount);

#sAccount =  ATTRS('Account Financial ' ,DimensionElementPrincipalName('Account Financial',sAccountAlias), 'Account Number');

sAccount = pAccount;

AsciiOutput( sDebugFile, sAccount);

sProgram = CELLGETS ( 'Budget Transfers' , pAdditionalBudget , 'Program' );
AsciiOutput( sDebugFile, sProgram);

#sExportProgram = SUBST( DimensionElementPrincipalName('Operation Program' ,sProgram) ,8 , 4 ) ;

#EDITED BY R.H ON 19122019

sExportProgram = SUBST( DimensionElementPrincipalName('Program' ,sProgram) ,8 , 4 ) ;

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

NumericGlobalVariable( 'gRequestResult' );
NumericGlobalVariable( 'gExistResult' );

#============ Test Export request=============================#

 ExecuteProcess ( 'IFS.SQL.Export.Request' , 'pYear' ,  sYear ,
                                                                         'pDepartment' , sDepartmentNo ,
                                                                         'pProgram' , sExportProgram ,
                                                                         'pAccount' ,  sExportAccount ,
                                                                         'pSource' , pAdditionalBudget );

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
#=====MKamal 201901081400 Modify =====#
 
nJanValue = CellGetN( CubeName ,sAccount , sProgram, 'Jan' , sYear ,  pAdditionalBudget , 'Value' );
 nFebValue = CellGetN( CubeName , sAccount , sProgram, 'Feb' , sYear ,  pAdditionalBudget , 'Value' );
 nMarValue = CellGetN( CubeName , sAccount , sProgram, 'Mar' , sYear ,  pAdditionalBudget , 'Value' );
 nAprValue = CellGetN( CubeName , sAccount , sProgram, 'Apr' , sYear ,  pAdditionalBudget , 'Value' );
 nMayValue = CellGetN( CubeName , sAccount , sProgram, 'May' , sYear ,  pAdditionalBudget , 'Value' );
 nJunValue = CellGetN( CubeName , sAccount , sProgram, 'Jun' , sYear ,  pAdditionalBudget , 'Value' );
 nJulValue = CellGetN( CubeName , sAccount , sProgram, 'Jul' , sYear ,  pAdditionalBudget , 'Value' );
 nAugValue = CellGetN( CubeName , sAccount , sProgram, 'Aug' , sYear ,  pAdditionalBudget , 'Value' );
 nSepValue = CellGetN( CubeName , sAccount , sProgram, 'Sep' , sYear ,  pAdditionalBudget , 'Value' );
 nOctValue = CellGetN( CubeName , sAccount , sProgram, 'Oct' , sYear ,  pAdditionalBudget , 'Value' );
 nNovValue = CellGetN( CubeName , sAccount , sProgram, ' Nov' , sYear ,  pAdditionalBudget , 'Value' );
 nDecValue = CellGetN( CubeName , sAccount , sProgram, 'Dec' , sYear ,  pAdditionalBudget , 'Value' );

#if (  nJanValue <> 0 %  nFebValue <> 0 %  nMarValue <> 0 %  nAprValue <> 0
#%  nMayValue <> 0
#% nJunValue <> 0
#% nJulValue <> 0
#% nAugValue <> 0
#% nSepValue <> 0
#% nOctValue <> 0
#% nNovValue <> 0
#%  nDecValue <> 0);


###### Jan #####

if (  nJanValue <> 0 );

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                                SELECT  ''%sDepartmentNo%'' , ''%sExportProgram%'' ,''%sExportAccount%'' , ''%sYear%'' , ''1'' , %nJanValue% , ''IBM'' , ''Additional Budget'', ''%sCreatorDateFinal%'' , ''%sCreatorName%'', ''%pAdditionalBudget%'' FROM DUAL ;
                                                       ' ) 
                       );
# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount );

#=====MKamal 201901082110  =====#

#Write YES in Transfer Budget Cube when Export Data is successful

CellPutS ( 'Yes' , 'Budget Transfers' ,  pAdditionalBudget , 'Export to old table' );


else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount | ' has been requested before'  );

endif; 


##===================================##t



###### Feb #####

if (  nFebValue <> 0 );

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                                SELECT  ''%sDepartmentNo%'' , ''%sExportProgram%'' ,''%sExportAccount%'' , ''%sYear%'' , ''2'' , %nFebValue% , ''IBM'' , ''Additional Budget'', ''%sCreatorDateFinal%'' , ''%sCreatorName%'', ''%pAdditionalBudget%'' FROM DUAL ;
                                                       ' ) 
                       );
# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount );

#=====MKamal 201901082110  =====#

#Write YES in Transfer Budget Cube when Export Data is successful

CellPutS ( 'Yes' , 'Budget Transfers' ,  pAdditionalBudget , 'Export to old table' );

else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount | ' has been requested before'  );

endif; 


##===================================##t




###### Mar #####

if (  nMarValue <> 0 );

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                                SELECT  ''%sDepartmentNo%'' , ''%sExportProgram%'' ,''%sExportAccount%'' , ''%sYear%'' , ''3'' , %nMarValue% , ''IBM'' , ''Additional Budget'', ''%sCreatorDateFinal%'' , ''%sCreatorName%'', ''%pAdditionalBudget%'' FROM DUAL ;
                                                       ' ) 
                       );
# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount );

#=====MKamal 201901082110  =====#

#Write YES in Transfer Budget Cube when Export Data is successful

CellPutS ( 'Yes' , 'Budget Transfers' ,  pAdditionalBudget , 'Export to old table' );


else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount | ' has been requested before'  );

endif; 


##===================================##t




###### Apr #####

if (  nAprValue <> 0 );

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                                SELECT  ''%sDepartmentNo%'' , ''%sExportProgram%'' ,''%sExportAccount%'' , ''%sYear%'' , ''4'' , %nAprValue% , ''IBM'' , ''Additional Budget'', ''%sCreatorDateFinal%'' , ''%sCreatorName%'', ''%pAdditionalBudget%'' FROM DUAL ;
                                                       ' ) 
                       );
# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount );

#=====MKamal 201901082110  =====#

#Write YES in Transfer Budget Cube when Export Data is successful

CellPutS ( 'Yes' , 'Budget Transfers' ,  pAdditionalBudget , 'Export to old table' );

else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount | ' has been requested before'  );

endif; 


##===================================##t



###### May #####

if (  nMayValue <> 0 );

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                                SELECT  ''%sDepartmentNo%'' , ''%sExportProgram%'' ,''%sExportAccount%'' , ''%sYear%'' , ''5'' , %nMayValue% , ''IBM'' , ''Additional Budget'', ''%sCreatorDateFinal%'' , ''%sCreatorName%'', ''%pAdditionalBudget%'' FROM DUAL ;
                                                       ' ) 
                       );
# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount );

#=====MKamal 201901082110  =====#

#Write YES in Transfer Budget Cube when Export Data is successful

CellPutS ( 'Yes' , 'Budget Transfers' ,  pAdditionalBudget , 'Export to old table' );

else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount | ' has been requested before'  );

endif; 


##===================================##t



###### Jun #####

if (  nJunValue <> 0 );

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                                SELECT  ''%sDepartmentNo%'' , ''%sExportProgram%'' ,''%sExportAccount%'' , ''%sYear%'' , ''6'' , %nJunValue% , ''IBM'' , ''Additional Budget'', ''%sCreatorDateFinal%'' , ''%sCreatorName%'', ''%pAdditionalBudget%'' FROM DUAL ;
                                                       ' ) 
                       );
# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount );

#=====MKamal 201901082110  =====#

#Write YES in Transfer Budget Cube when Export Data is successful

CellPutS ( 'Yes' , 'Budget Transfers' ,  pAdditionalBudget , 'Export to old table' );

else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount | ' has been requested before'  );

endif; 


##===================================##t



###### Jul #####

if (  nJulValue <> 0 );

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                                SELECT  ''%sDepartmentNo%'' , ''%sExportProgram%'' ,''%sExportAccount%'' , ''%sYear%'' , ''7'' , %nJulValue% , ''IBM'' , ''Additional Budget'', ''%sCreatorDateFinal%'' , ''%sCreatorName%'', ''%pAdditionalBudget%'' FROM DUAL ;
                                                       ' ) 
                       );
# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount );

#=====MKamal 201901082110  =====#

#Write YES in Transfer Budget Cube when Export Data is successful

CellPutS ( 'Yes' , 'Budget Transfers' ,  pAdditionalBudget , 'Export to old table' );

else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount | ' has been requested before'  );

endif; 


##===================================##t



###### Aug #####

if (  nAugValue <> 0 );

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                                SELECT  ''%sDepartmentNo%'' , ''%sExportProgram%'' ,''%sExportAccount%'' , ''%sYear%'' , ''8'' , %nAugValue% , ''IBM'' , ''Additional Budget'', ''%sCreatorDateFinal%'' , ''%sCreatorName%'', ''%pAdditionalBudget%'' FROM DUAL ;
                                                       ' ) 
                       );
# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount );

#=====MKamal 201901082110  =====#

#Write YES in Transfer Budget Cube when Export Data is successful

CellPutS ( 'Yes' , 'Budget Transfers' ,  pAdditionalBudget , 'Export to old table' );


else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount | ' has been requested before'  );

endif; 


##===================================##t



###### Sep #####

if (  nSepValue <> 0 );

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                                SELECT  ''%sDepartmentNo%'' , ''%sExportProgram%'' ,''%sExportAccount%'' , ''%sYear%'' , ''9'' , %nSepValue% , ''IBM'' , ''Additional Budget'', ''%sCreatorDateFinal%'' , ''%sCreatorName%'', ''%pAdditionalBudget%'' FROM DUAL ;
                                                       ' ) 
                       );
# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount );

#=====MKamal 201901082110  =====#

#Write YES in Transfer Budget Cube when Export Data is successful

CellPutS ( 'Yes' , 'Budget Transfers' ,  pAdditionalBudget , 'Export to old table' );

else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount | ' has been requested before'  );

endif; 


##===================================##t



###### Oct #####

if (  nOctValue <> 0 );

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                                SELECT  ''%sDepartmentNo%'' , ''%sExportProgram%'' ,''%sExportAccount%'' , ''%sYear%'' , ''10'' , %nOctValue% , ''IBM'' , ''Additional Budget'', ''%sCreatorDateFinal%'' , ''%sCreatorName%'', ''%pAdditionalBudget%'' FROM DUAL ;
                                                       ' ) 
                       );
# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount );

#=====MKamal 201901082110  =====#

#Write YES in Transfer Budget Cube when Export Data is successful

CellPutS ( 'Yes' , 'Budget Transfers' ,  pAdditionalBudget , 'Export to old table' );

else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount | ' has been requested before'  );

endif; 


##===================================##t



###### Nov #####

if (  nNovValue <> 0 );

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                                SELECT  ''%sDepartmentNo%'' , ''%sExportProgram%'' ,''%sExportAccount%'' , ''%sYear%'' , ''11'' , %nNovValue% , ''IBM'' , ''Additional Budget'', ''%sCreatorDateFinal%'' , ''%sCreatorName%'', ''%pAdditionalBudget%'' FROM DUAL ;
                                                       ' ) 
                       );
# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount );

#=====MKamal 201901082110  =====#

#Write YES in Transfer Budget Cube when Export Data is successful

CellPutS ( 'Yes' , 'Budget Transfers' ,  pAdditionalBudget , 'Export to old table' );

else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount | ' has been requested before'  );

endif; 


##===================================##t



###### Dec #####

if (  nDecValue <> 0 );

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                                SELECT  ''%sDepartmentNo%'' , ''%sExportProgram%'' ,''%sExportAccount%'' , ''%sYear%'' , ''12'' , %nDecValue% , ''IBM'' , ''Additional Budget'', ''%sCreatorDateFinal%'' , ''%sCreatorName%'', ''%pAdditionalBudget%'' FROM DUAL ;
                                                       ' ) 
                       );
# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount );

#=====MKamal 201901082110  =====#

#Write YES in Transfer Budget Cube when Export Data is successful

CellPutS ( 'Yes' , 'Budget Transfers' ,  pAdditionalBudget , 'Export to old table' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount | ' has been requested before'  );

endif; 


endif; 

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
