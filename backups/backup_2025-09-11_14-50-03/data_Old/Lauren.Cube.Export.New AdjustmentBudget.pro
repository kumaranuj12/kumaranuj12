601,100
602,"Lauren.Cube.Export.New AdjustmentBudget"
562,"NULL"
586,
585,
564,
565,"mSoHRQ5VetMVAaPwl]3CrzGuktjZhollxI113g1vWx8m<Jc5n:n@i>EjrvCdKlJ^9H4BX;9v6vR:QHlGya\sL>I\RVU0xE<ShLZn[CPMHvh:q2s9a^<\EbvgUtOQhS7^NPbY31n>w>3@>lcLjKcqXd3\eL5BQcp@faEsT^Tt0\tAgnSQCn_\[;?FfDV4X7gXCF9]Q6:Q"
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
560,1
pAdjustmentBudget
561,1
2
590,1
pAdjustmentBudget,"2021 - 1401 - 1 ADJ"
637,1
pAdjustmentBudget,"Write Additional Budget No"
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,628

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

#IF ( ATTRS ( 'Transfer', pAdditionalBudget , 'Status' ) @<> 'Closed');
 #  ProcessQuit;
#Endif;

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

CubeName =  'Budget Transfer Details Adjustment';

sAccountAlias = CELLGETS ( 'Adjustment Budget Transfer' , pAdjustmentBudget , 'Account' );
AsciiOutput( sDebugFile, sAccountAlias);

sExportAccount = ATTRS ( 'Account Financial' , DimensionElementPrincipalName('Account Financial' , sAccountAlias) , 'Account Number - Export' );
AsciiOutput( sDebugFile, sExportAccount);

sAccount =  ATTRS('Account Financial ' ,DimensionElementPrincipalName('Account Financial',sAccountAlias), 'Account Number');
AsciiOutput( sDebugFile, sAccount);

sProgram = CELLGETS ( 'Adjustment Budget Transfer' , pAdjustmentBudget , 'Program' );
AsciiOutput( sDebugFile, sProgram);

#sExportProgram = SUBST( DimensionElementPrincipalName('Operation Program' ,sProgram) ,8 , 4 ) ;

#EDITED BY R.H ON 19122019

sExportProgram = SUBST( DimensionElementPrincipalName('Program' ,sProgram) ,8 , 4 ) ;


AsciiOutput( sDebugFile, sExportProgram);

sYear = SUBST ( pAdjustmentBudget , 1 , 4 );
sDepartmentNo = SUBST ( pAdjustmentBudget , 8 , 4 );


####### EDITED ON 05082019 BY RAQUEEN HENDRIQUES #########

    sCreatorName = CELLGETS ( 'Adjustment Budget Transfer' , pAdjustmentBudget , 'Creator' );

    AsciiOutput( sDebugFile, 'Transfer from program Creator Name: ' |sCreatorName );


    sCreatorDate = CELLGETS ( 'Adjustment Budget Transfer' , pAdjustmentBudget , 'Create Date' );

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
                                                                         'pSource' , pAdjustmentBudget );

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



 nJanValue = CellGetN( CubeName  ,sYear ,'Jan' ,sProgram,sAccount ,pAdjustmentBudget,'Accrual Value' );
 nFebValue = CellGetN( CubeName  ,sYear ,'Feb' ,sProgram,sAccount ,pAdjustmentBudget,'Accrual Value' );
 nMarValue = CellGetN( CubeName  ,sYear ,'Mar' ,sProgram,sAccount ,pAdjustmentBudget,'Accrual Value' );
 nAprValue = CellGetN( CubeName ,sYear ,'Apr' ,sProgram,sAccount ,pAdjustmentBudget,'Accrual Value' );
 nMayValue = CellGetN( CubeName  ,sYear ,'May' ,sProgram,sAccount ,pAdjustmentBudget,'Accrual Value' );
 nJunValue = CellGetN( CubeName ,sYear ,'Jun' ,sProgram,sAccount ,pAdjustmentBudget,'Accrual Value' );
 nJulValue = CellGetN( CubeName  ,sYear ,'Jul' ,sProgram,sAccount ,pAdjustmentBudget,'Accrual Value' );
 nAugValue = CellGetN( CubeName  ,sYear ,'Aug' ,sProgram,sAccount ,pAdjustmentBudget,'Accrual Value' );
 nSepValue = CellGetN( CubeName  ,sYear ,'Sep' ,sProgram,sAccount ,pAdjustmentBudget,'Accrual Value' );
 nOctValue = CellGetN( CubeName  ,sYear ,'Oct' ,sProgram,sAccount ,pAdjustmentBudget,'Accrual Value' );
 nNovValue = CellGetN( CubeName  ,sYear ,'Nov' ,sProgram,sAccount ,pAdjustmentBudget,'Accrual Value' );
 nDecValue = CellGetN( CubeName  ,sYear ,'Dec' ,sProgram,sAccount ,pAdjustmentBudget,'Accrual Value' );
 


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
                                                                SELECT  ''%sDepartmentNo%'' , ''%sExportProgram%'' ,''%sExportAccount%'' , ''%sYear%'' , ''1'' , %nJanValue% , ''IBM'' , ''Adjustment Budget'', ''%sCreatorDateFinal%'' , ''%sCreatorName%'', ''%pAdjustmentBudget%'' FROM DUAL ;
                                                       ' ) 
                       );
# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount );

#=====MKamal 201901082110  =====#

#Write YES in Transfer Budget Cube when Export Data is successful

CellPutS ( 'Yes' , 'Adjustment Budget Transfer' ,  pAdjustmentBudget , 'Export' );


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
                                                                SELECT  ''%sDepartmentNo%'' , ''%sExportProgram%'' ,''%sExportAccount%'' , ''%sYear%'' , ''2'' , %nFebValue% , ''IBM'' , ''Adjustment Budget'', ''%sCreatorDateFinal%'' , ''%sCreatorName%'', ''%pAdjustmentBudget%'' FROM DUAL ;
                                                       ' ) 
                       );
# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount );

#=====MKamal 201901082110  =====#

#Write YES in Transfer Budget Cube when Export Data is successful

CellPutS ( 'Yes' , 'Adjustment Budget Transfer' ,  pAdjustmentBudget  , 'Export' );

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
                                                                SELECT  ''%sDepartmentNo%'' , ''%sExportProgram%'' ,''%sExportAccount%'' , ''%sYear%'' , ''3'' , %nMarValue% , ''IBM'' , ''Adjustment Budget'', ''%sCreatorDateFinal%'' , ''%sCreatorName%'', ''%pAdjustmentBudget%'' FROM DUAL ;
                                                       ' ) 
                       );
# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount );

#=====MKamal 201901082110  =====#

#Write YES in Transfer Budget Cube when Export Data is successful

CellPutS ( 'Yes' , 'Adjustment Budget Transfer' ,  pAdjustmentBudget , 'Export' );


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
                                                                SELECT  ''%sDepartmentNo%'' , ''%sExportProgram%'' ,''%sExportAccount%'' , ''%sYear%'' , ''4'' , %nAprValue% , ''IBM'' , ''Adjustment Budget '', ''%sCreatorDateFinal%'' , ''%sCreatorName%'', ''%pAdjustmentBudget %'' FROM DUAL ;
                                                       ' ) 
                       );
# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount );

#=====MKamal 201901082110  =====#

#Write YES in Transfer Budget Cube when Export Data is successful

CellPutS ( 'Yes' , 'Adjustment Budget Transfer' ,  pAdjustmentBudget  , 'Export' );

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
                                                                SELECT  ''%sDepartmentNo%'' , ''%sExportProgram%'' ,''%sExportAccount%'' , ''%sYear%'' , ''5'' , %nMayValue% , ''IBM'' , ''Adjustment Budget '', ''%sCreatorDateFinal%'' , ''%sCreatorName%'', ''%pAdjustmentBudget %'' FROM DUAL ;
                                                       ' ) 
                       );
# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount );

#=====MKamal 201901082110  =====#

#Write YES in Transfer Budget Cube when Export Data is successful

CellPutS ( 'Yes' , 'Adjustment Budget Transfer' ,  pAdjustmentBudget  , 'Export' );

else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount | ' has been requested before'  );

endif; 



##===================================##



###### Jun #####

if (  nJunValue <> 0 );

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                                SELECT  ''%sDepartmentNo%'' , ''%sExportProgram%'' ,''%sExportAccount%'' , ''%sYear%'' , ''6'' , %nJunValue% , ''IBM'' , ''Adjustment Budget'', ''%sCreatorDateFinal%'' , ''%sCreatorName%'', ''%pAdjustmentBudget%'' FROM DUAL ;
                                                       ' ) 
                       );
# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount );

#=====MKamal 201901082110  =====#

#Write YES in Transfer Budget Cube when Export Data is successful

CellPutS ( 'Yes' , 'Adjustment Budget Transfer' ,  pAdjustmentBudget , 'Export' );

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
                                                                SELECT  ''%sDepartmentNo%'' , ''%sExportProgram%'' ,''%sExportAccount%'' , ''%sYear%'' , ''7'' , %nJulValue% , ''IBM'' , ''Adjustment Budget '', ''%sCreatorDateFinal%'' , ''%sCreatorName%'', ''%pAdjustmentBudget %'' FROM DUAL ;
                                                       ' ) 
                       );
# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount );

#=====MKamal 201901082110  =====#

#Write YES in Transfer Budget Cube when Export Data is successful

CellPutS ( 'Yes' , 'Adjustment Budget Transfer' ,  pAdjustmentBudget  , 'Export' );

else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount | ' has been requested before'  );

endif; 




###### Aug #####

if (  nAugValue <> 0 );

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                                SELECT  ''%sDepartmentNo%'' , ''%sExportProgram%'' ,''%sExportAccount%'' , ''%sYear%'' , ''8'' , %nAugValue% , ''IBM'' , ''Adjustment Budget '', ''%sCreatorDateFinal%'' , ''%sCreatorName%'', ''%pAdjustmentBudget %'' FROM DUAL ;
                                                       ' ) 
                       );
# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount );

#=====MKamal 201901082110  =====#

#Write YES in Transfer Budget Cube when Export Data is successful

CellPutS ( 'Yes' , 'Adjustment Budget Transfer' ,  pAdjustmentBudget  , 'Export' );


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
                                                                SELECT  ''%sDepartmentNo%'' , ''%sExportProgram%'' ,''%sExportAccount%'' , ''%sYear%'' , ''9'' , %nSepValue% , ''IBM'' , ''Adjustment Budget '', ''%sCreatorDateFinal%'' , ''%sCreatorName%'', ''%pAdjustmentBudget %'' FROM DUAL ;
                                                       ' ) 
                       );
# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount );

#=====MKamal 201901082110  =====#

#Write YES in Transfer Budget Cube when Export Data is successful

CellPutS ( 'Yes' , 'Adjustment Budget Transfer' ,  pAdjustmentBudget  , 'Export' );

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
                                                                SELECT  ''%sDepartmentNo%'' , ''%sExportProgram%'' ,''%sExportAccount%'' , ''%sYear%'' , ''10'' , %nOctValue% , ''IBM'' , ''Adjustment Budget '', ''%sCreatorDateFinal%'' , ''%sCreatorName%'', ''%pAdjustmentBudget %'' FROM DUAL ;
                                                       ' ) 
                       );
# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount );

#=====MKamal 201901082110  =====#

#Write YES in Transfer Budget Cube when Export Data is successful

CellPutS ( 'Yes' , 'Adjustment Budget Transfer' ,  pAdjustmentBudget  , 'Export' );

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
                                                                SELECT  ''%sDepartmentNo%'' , ''%sExportProgram%'' ,''%sExportAccount%'' , ''%sYear%'' , ''11'' , %nNovValue% , ''IBM'' , ''Adjustment Budget '', ''%sCreatorDateFinal%'' , ''%sCreatorName%'', ''%pAdjustmentBudget %'' FROM DUAL ;
                                                       ' ) 
                       );
# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount );

#=====MKamal 201901082110  =====#

#Write YES in Transfer Budget Cube when Export Data is successful

CellPutS ( 'Yes' , 'Adjustment Budget Transfer' ,  pAdjustmentBudget  , 'Export' );

else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount | ' has been requested before'  );

endif; 

##===================================##

###### Dec #####

if (  nDecValue <> 0 );

        ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                                            %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
                                                                SELECT  ''%sDepartmentNo%'' , ''%sExportProgram%'' ,''%sExportAccount%'' , ''%sYear%'' , ''12'' , %nDecValue% , ''IBM'' , ''Adjustment Budget '', ''%sCreatorDateFinal%'' , ''%sCreatorName%'', ''%pAdjustmentBudget %'' FROM DUAL ;
                                                       ' ) 
                       );
# Log data inserted
  AsciiOutput( sDebugFile, 'Rows inserted for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount );

#=====MKamal 201901082110  =====#

#Write YES in Transfer Budget Cube when Export Data is successful

CellPutS ( 'Yes' , 'Adjustment Budget Transfer' ,  pAdjustmentBudget  , 'Export' );

Else;

# Log data inserted
  AsciiOutput( sDebugFile, 'Rows for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount | ' has been requested before'  );

endif; 


#if (  nDecValue <> 0 );

#        ODBCOutput( sODBCname , 
#                                            Expand( '
 #                                                     INSERT INTO 
 #                                                           %sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category, Creation_Date, Created_By, Transfer_No ) 
#                                                                SELECT  ''%sDepartmentNo%'' , ''%sExportProgram%'' ,''%sExportAccount%'' , ''%sYear%'' , ''12'' , %nDecValue% , ''IBM'' , ''Adjustment Budget '', ''%sCreatorDateFinal%'' , ''%sCreatorName%'', ''%pAdjustmentBudget %'' FROM DUAL ;
#                                                       ' ) 
#                       );
# Log data inserted
#  AsciiOutput( sDebugFile, 'Rows inserted for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount );

#=====MKamal 201901082110  =====#

#Write YES in Transfer Budget Cube when Export Data is successful

#CellPutS ( 'Yes' , 'Adjustment Budget Transfer' ,  pAdjustmentBudget  , 'Export' );

#Else;

# Log data inserted
#  AsciiOutput( sDebugFile, 'Rows for department : ' | sDepartmentNo | ' Program: ' | sExportProgram | ' and account: ' | sExportAccount | ' has been requested before'  );

#endif; 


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
