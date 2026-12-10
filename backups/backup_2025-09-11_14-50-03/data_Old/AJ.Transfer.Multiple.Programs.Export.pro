601,100
602,"AJ.Transfer.Multiple.Programs.Export"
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
560,1
pTransfer
561,1
2
590,1
pTransfer,""
637,1
pTransfer,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,318

#****Begin: Generated Statements***
#****End: Generated Statements****


#================================================================
#  Process Description:
#                    process will test the pTransfer  parameter value then call the proper export 
#                    process if this element was not exported before.            
#------------------------------------------------------------------
#
# Auther: Muhammad Eissa
#
# Date: 8 Jan 2018
#
#================================================================

#===================
# Constants

cProcess = GetProcessName();
cTimeStamp = TimSt( Now, '\Y\m\d\h\i\s' );
sRandomInt = NumberToString( INT( RAND( ) * 1000 ));
cDebugFile = GetProcessErrorFileDirectory | cProcess | '.' | cTimeStamp | '.' | sRandomInt ;

#===================
# Initialization

sCubeTransfer = 'Budget Transfers';

sTansferDim = 'Transfer';


  # Set debug file name
  sDebugFile = cDebugFile | 'Prolog.debug';

  # Log start time
  AsciiOutput( sDebugFile, 'Process Started: ' | TimSt( Now, '\d-\m-\Y \h:\i:\s' ) );

ErrorCount = 0;


   sElementName = DimensionElementPrincipalName ( sTansferDim , pTransfer );
   sElementDirection = AttrS ( sTansferDim , sElementName , 'Direction' );

   sExportStatus = CellGetS ( sCubeTransfer , sElementName , 'Export' );

#EDITED BY R.H ON 25TH JAN 2021

   sAccount1 = CellGetS ( sCubeTransfer , sElementName , 'Account 1' );
   sAccount2 = CellGetS ( sCubeTransfer , sElementName , 'Account 2' );
   sAccount3 = CellGetS ( sCubeTransfer , sElementName , 'Account 3' );
   sAccount4 = CellGetS ( sCubeTransfer , sElementName , 'Account 4' );
   sAccount5 = CellGetS ( sCubeTransfer , sElementName , 'Account 5' );
   sAccount6 = CellGetS ( sCubeTransfer , sElementName , 'Account 6' );
   sAccount7 = CellGetS ( sCubeTransfer , sElementName , 'Account 7' );
   sAccount8 = CellGetS ( sCubeTransfer , sElementName , 'Account 8' );
   sAccount9 = CellGetS ( sCubeTransfer , sElementName , 'Account 9' );
   sAccount10 = CellGetS ( sCubeTransfer , sElementName , 'Account 10' );




sOtherPayroll = AttrS ( 'Account Financial' , 'Other Payroll' , 'Account Number' );
sNewHires = AttrS ( 'Account Financial' , 'New Hires' , 'Account Number' );
sLocalizationdifferences = AttrS ( 'Account Financial' , 'Localization differences' , 'Account Number' );
sWorkerssalaries = AttrS ( 'Account Financial' , 'Workers salaries' , 'Account Number' );
sHealthInsurance = AttrS ( 'Account Financial' , 'Health Insurance' , 'Account Number' );
sLocalizationDifferenceHealthInsurance = AttrS ( 'Account Financial' , 'Localization Difference-Health Insurance' , 'Account Number' );
sPromotions = AttrS ( 'Account Financial' , 'Promotions' , 'Account Number' );
sPayroll = AttrS ( 'Account Financial' , 'Payroll' , 'Account Number' );



  # Log Variables
  AsciiOutput( sDebugFile, 'Current Element: ' | sElementName  );
  AsciiOutput( sDebugFile, 'Element Direction: ' | sElementDirection );
  AsciiOutput( sDebugFile, 'ElementStatus : ' | sExportStatus );
AsciiOutput( sDebugFile, 'ElementAccount : ' | sAccount1 );
AsciiOutput( sDebugFile, 'ElementAccount : ' | sAccount2 );
AsciiOutput( sDebugFile, 'ElementAccount : ' | sAccount3 );
AsciiOutput( sDebugFile, 'ElementAccount : ' | sAccount4 );
AsciiOutput( sDebugFile, 'ElementAccount : ' | sAccount5 );
AsciiOutput( sDebugFile, 'ElementAccount : ' | sAccount6 );
AsciiOutput( sDebugFile, 'ElementAccount : ' | sAccount7 );
AsciiOutput( sDebugFile, 'ElementAccount : ' | sAccount8 );
AsciiOutput( sDebugFile, 'ElementAccount : ' | sAccount9 );
AsciiOutput( sDebugFile, 'ElementAccount : ' | sAccount10 );

AsciiOutput( sDebugFile, 'ElementPayroll : ' | sPayroll );
AsciiOutput( sDebugFile, 'ElementOP : ' | sOtherPayroll );
AsciiOutput( sDebugFile, 'ElementNH : ' | sNewHires );
AsciiOutput( sDebugFile, 'ElementLD : ' | sLocalizationdifferences);
AsciiOutput( sDebugFile, 'ElementWS : ' | sWorkerssalaries );
AsciiOutput( sDebugFile, 'ElementHI : ' | sHealthInsurance );
AsciiOutput( sDebugFile, 'ElementP : ' | sPromotions );

## Test Export Status

   If ( sExportStatus @= 'Yes' );
       AsciiOutput( sDebugFile, 'Process will close, Data has been already exported');
       ProcessBreak;
   EndIf;


    




## in case Transfer  

#######################################

  If ( sElementDirection @= 'From' & sAccount1 @= 'الرواتب'  % sAccount2 @= 'الرواتب' % sAccount3 @= 'الرواتب'  % sAccount4 @= 'الرواتب' % sAccount5 @= 'الرواتب' % sAccount6 @= 'الرواتب' % sAccount7 @= 'الرواتب' % sAccount8 @= 'الرواتب' % sAccount9 @= 'الرواتب' % sAccount10 @= 'الرواتب' & sOtherPayroll @= 'Other Payroll');

      # Log action catched
      AsciiOutput( sDebugFile, 'Transfer element detected, process IFS.Cube.Export.Transfer will run' );
 
              sTransferFrom = sElementName ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;

              ReturnResult = Executeprocess ( 'AJ.Transfer.Multiple.Programs.Export.Transfer.Payroll' , 
                                                                  'pTransferFrom' , sTransferFrom ,
                                                                   'pTransferTo' , sTransferTo, 'pTransferAccountFrom1', '999931', 'pTranferAccountTo1', '999931', 'pAccountFrom1','Other Payroll','pAccountTo1','Other Payroll' ,
                                                                   'pTransferAccountFrom2', '999931', 'pTranferAccountTo2', '999931', 'pAccountFrom2','Other Payroll','pAccountTo2','Other Payroll',
                                                                   'pTransferAccountFrom3', '999931', 'pTranferAccountTo3', '999931', 'pAccountFrom3','Other Payroll','pAccountTo3','Other Payroll',
                                                                   'pTransferAccountFrom4', '999931', 'pTranferAccountTo4', '999931', 'pAccountFrom4','Other Payroll','pAccountTo4','Other Payroll',
                                                                   'pTransferAccountFrom5', '999931', 'pTranferAccountTo5', '999931', 'pAccountFrom5','Other Payroll','pAccountTo5','Other Payroll',
                                                                   'pTransferAccountFrom6', '999931', 'pTranferAccountTo6', '999931', 'pAccountFrom6','Other Payroll','pAccountTo6','Other Payroll',
                                                                   'pTransferAccountFrom7', '999931', 'pTranferAccountTo7', '999931', 'pAccountFrom7','Other Payroll','pAccountTo7','Other Payroll',
                                                                   'pTransferAccountFrom8', '999931', 'pTranferAccountTo8', '999931', 'pAccountFrom8','Other Payroll','pAccountTo8','Other Payroll',
                                                                   'pTransferAccountFrom9', '999931', 'pTranferAccountTo9', '999931', 'pAccountFrom9','Other Payroll','pAccountTo9','Other Payroll',
                                                                   'pTransferAccountFrom10', '999931', 'pTranferAccountTo10', '999931', 'pAccountFrom10','Other Payroll','pAccountTo10','Other Payroll');
   EndIf; 

 If ( sElementDirection @= 'From' & sAccount1 @= 'الرواتب'  % sAccount2 @= 'الرواتب' % sAccount3 @= 'الرواتب'  % sAccount4 @= 'الرواتب' % sAccount5 @= 'الرواتب' % sAccount6 @= 'الرواتب' % sAccount7 @= 'الرواتب' % sAccount8 @= 'الرواتب' % sAccount9 @= 'الرواتب' % sAccount10 @= 'الرواتب' & sNewHires @= 'New Hires');

      # Log action catched
      AsciiOutput( sDebugFile, 'Transfer element detected, process IFS.Cube.Export.Transfer will run' );
 
              sTransferFrom = sElementName ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;

              ReturnResult = Executeprocess ( 'AJ.Transfer.Multiple.Programs.Export.Transfer.Payroll' , 
                                                                  'pTransferFrom' , sTransferFrom ,
                                                                   'pTransferTo' , sTransferTo, 'pTransferAccountFrom1', '999934', 'pTranferAccountTo1', '999934', 'pAccountFrom1','New Hires','pAccountTo1','New Hires' ,
                                                                   'pTransferAccountFrom2', '999934', 'pTranferAccountTo2', '999934', 'pAccountFrom2','New Hires','pAccountTo2','New Hires',
                                                                   'pTransferAccountFrom3', '999934', 'pTranferAccountTo3', '999934', 'pAccountFrom3','New Hires','pAccountTo3','New Hires',
                                                                   'pTransferAccountFrom4', '999934', 'pTranferAccountTo4', '999934', 'pAccountFrom4','New Hires','pAccountTo4','New Hires',
                                                                   'pTransferAccountFrom5', '999934', 'pTranferAccountTo5', '999934', 'pAccountFrom5','New Hires','pAccountTo5','New Hires',
                                                                   'pTransferAccountFrom6', '999934', 'pTranferAccountTo6', '999934', 'pAccountFrom6','New Hires','pAccountTo6','New Hires',
                                                                   'pTransferAccountFrom7', '999934', 'pTranferAccountTo7', '999934', 'pAccountFrom7','New Hires','pAccountTo7','New Hires',
                                                                   'pTransferAccountFrom8', '999934', 'pTranferAccountTo8', '999934', 'pAccountFrom8','New Hires','pAccountTo8','New Hires',
                                                                   'pTransferAccountFrom9', '999934', 'pTranferAccountTo9', '999934', 'pAccountFrom9','New Hires','pAccountTo9','New Hires',
                                                                   'pTransferAccountFrom10', '999934', 'pTranferAccountTo10', '999934', 'pAccountFrom10','New Hires','pAccountTo10','New Hires');
   EndIf; 

 If ( sElementDirection @= 'From' & sAccount1 @= 'الرواتب'  % sAccount2 @= 'الرواتب' % sAccount3 @= 'الرواتب'  % sAccount4 @= 'الرواتب' % sAccount5 @= 'الرواتب' % sAccount6 @= 'الرواتب' % sAccount7 @= 'الرواتب' % sAccount8 @= 'الرواتب' % sAccount9 @= 'الرواتب' % sAccount10 @= 'الرواتب' & sLocalizationdifferences @= 'Localization differences');

      # Log action catched
      AsciiOutput( sDebugFile, 'Transfer element detected, process IFS.Cube.Export.Transfer will run' );
 
              sTransferFrom = sElementName ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;

              ReturnResult = Executeprocess ( 'AJ.Transfer.Multiple.Programs.Export.Transfer.Payroll' , 
                                                                  'pTransferFrom' , sTransferFrom ,
                                                                   'pTransferTo' , sTransferTo, 'pTransferAccountFrom1', '999934', 'pTranferAccountTo1', '999934', 'pAccountFrom1','Localization differences','pAccountTo1','Localization differences' ,
                                                                   'pTransferAccountFrom2', '999934', 'pTranferAccountTo2', '999934', 'pAccountFrom2','Localization differences','pAccountTo2','Localization differences',
                                                                   'pTransferAccountFrom3', '999934', 'pTranferAccountTo3', '999934', 'pAccountFrom3','Localization differences','pAccountTo3','Localization differences',
                                                                   'pTransferAccountFrom4', '999934', 'pTranferAccountTo4', '999934', 'pAccountFrom4','Localization differences','pAccountTo4','Localization differences',
                                                                   'pTransferAccountFrom5', '999934', 'pTranferAccountTo5', '999934', 'pAccountFrom5','Localization differences','pAccountTo5','Localization differences',
                                                                   'pTransferAccountFrom6', '999934', 'pTranferAccountTo6', '999934', 'pAccountFrom6','Localization differences','pAccountTo6','Localization differences',
                                                                   'pTransferAccountFrom7', '999934', 'pTranferAccountTo7', '999934', 'pAccountFrom7','Localization differences','pAccountTo7','Localization differences',
                                                                   'pTransferAccountFrom8', '999934', 'pTranferAccountTo8', '999934', 'pAccountFrom8','Localization differences','pAccountTo8','Localization differences',
                                                                   'pTransferAccountFrom9', '999934', 'pTranferAccountTo9', '999934', 'pAccountFrom9','Localization differences','pAccountTo9','Localization differences',
                                                                   'pTransferAccountFrom10', '999934', 'pTranferAccountTo10', '999934', 'pAccountFrom10','Localization differences','pAccountTo10','Localization differences');
   EndIf; 

 If ( sElementDirection @= 'From' & sAccount1 @= 'الرواتب'  % sAccount2 @= 'الرواتب' % sAccount3 @= 'الرواتب'  % sAccount4 @= 'الرواتب' % sAccount5 @= 'الرواتب' % sAccount6 @= 'الرواتب' % sAccount7 @= 'الرواتب' % sAccount8 @= 'الرواتب' % sAccount9 @= 'الرواتب' % sAccount10 @= 'الرواتب'  &  sWorkerssalaries @= 'Workers salaries');

      # Log action catched
      AsciiOutput( sDebugFile, 'Transfer element detected, process IFS.Cube.Export.Transfer will run' );
 
              sTransferFrom = sElementName ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;

              ReturnResult = Executeprocess ( 'AJ.Transfer.Multiple.Programs.Export.Transfer.Payroll' , 
                                                                  'pTransferFrom' , sTransferFrom ,
                                                                   'pTransferTo' , sTransferTo, 'pTransferAccountFrom1', '999932', 'pTranferAccountTo1', '999932', 'pAccountFrom1','Workers salaries','pAccountTo1','Workers salaries' ,
                                                                   'pTransferAccountFrom2', '999932', 'pTranferAccountTo2', '999932', 'pAccountFrom2','Workers salaries','pAccountTo2','Workers salaries',
                                                                   'pTransferAccountFrom3', '999932', 'pTranferAccountTo3', '999932', 'pAccountFrom3','Workers salaries','pAccountTo3','Workers salaries',
                                                                   'pTransferAccountFrom4', '999932', 'pTranferAccountTo4', '999932', 'pAccountFrom4','Workers salaries','pAccountTo4','Workers salaries',
                                                                   'pTransferAccountFrom5', '999932', 'pTranferAccountTo5', '999932', 'pAccountFrom5','Workers salaries','pAccountTo5','Workers salaries',
                                                                   'pTransferAccountFrom6', '999932', 'pTranferAccountTo6', '999932', 'pAccountFrom6','Workers salaries','pAccountTo6','Workers salaries',
                                                                   'pTransferAccountFrom7', '999932', 'pTranferAccountTo7', '999932', 'pAccountFrom7','Workers salaries','pAccountTo7','Workers salaries',
                                                                   'pTransferAccountFrom8', '999932', 'pTranferAccountTo8', '999932', 'pAccountFrom8','Workers salaries','pAccountTo8','Workers salaries',
                                                                   'pTransferAccountFrom9', '999932', 'pTranferAccountTo9', '999932', 'pAccountFrom9','Workers salaries','pAccountTo9','Workers salaries',
                                                                   'pTransferAccountFrom10', '999932', 'pTranferAccountTo10', '999932', 'pAccountFrom10','Workers salaries','pAccountTo10','Workers salaries');
   EndIf; 

 If ( sElementDirection @= 'From' & sAccount1 @= 'الرواتب'  % sAccount2 @= 'الرواتب' % sAccount3 @= 'الرواتب'  % sAccount4 @= 'الرواتب' % sAccount5 @= 'الرواتب' % sAccount6 @= 'الرواتب' % sAccount7 @= 'الرواتب' % sAccount8 @= 'الرواتب' % sAccount9 @= 'الرواتب' % sAccount10 @= 'الرواتب' & sHealthInsurance @= 'Health Insurance');

      # Log action catched
      AsciiOutput( sDebugFile, 'Transfer element detected, process IFS.Cube.Export.Transfer will run' );
 
              sTransferFrom = sElementName ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;

              ReturnResult = Executeprocess ( 'AJ.Transfer.Multiple.Programs.Export.Transfer.Payroll' , 
                                                                  'pTransferFrom' , sTransferFrom ,
                                                                   'pTransferTo' , sTransferTo, 'pTransferAccountFrom1', '999933', 'pTranferAccountTo1', '999933', 'pAccountFrom1','Health Insurance','pAccountTo1','Health Insurance' ,
                                                                   'pTransferAccountFrom2', '999933', 'pTranferAccountTo2', '999933', 'pAccountFrom2','Health Insurance','pAccountTo2','Health Insurance',
                                                                   'pTransferAccountFrom3', '999933', 'pTranferAccountTo3', '999933', 'pAccountFrom3','Health Insurance','pAccountTo3','Health Insurance',
                                                                   'pTransferAccountFrom4', '999933', 'pTranferAccountTo4', '999933', 'pAccountFrom4','Health Insurance','pAccountTo4','Health Insurance',
                                                                   'pTransferAccountFrom5', '999933', 'pTranferAccountTo5', '999933', 'pAccountFrom5','Health Insurance','pAccountTo5','Health Insurance',
                                                                   'pTransferAccountFrom6', '999933', 'pTranferAccountTo6', '999933', 'pAccountFrom6','Health Insurance','pAccountTo6','Health Insurance',
                                                                   'pTransferAccountFrom7', '999933', 'pTranferAccountTo7', '999933', 'pAccountFrom7','Health Insurance','pAccountTo7','Health Insurance',
                                                                   'pTransferAccountFrom8', '999933', 'pTranferAccountTo8', '999933', 'pAccountFrom8','Health Insurance','pAccountTo8','Health Insurance',
                                                                   'pTransferAccountFrom9', '999933', 'pTranferAccountTo9', '999933', 'pAccountFrom9','Health Insurance','pAccountTo9','Health Insurance',
                                                                   'pTransferAccountFrom10', '999933', 'pTranferAccountTo10', '999933', 'pAccountFrom10','Health Insurance','pAccountTo10','Health Insurance');
   EndIf; 



If ( sElementDirection @= 'From' & sAccount1 @= 'الرواتب'  % sAccount2 @= 'الرواتب' % sAccount3 @= 'الرواتب'  % sAccount4 @= 'الرواتب' % sAccount5 @= 'الرواتب' % sAccount6 @= 'الرواتب' % sAccount7 @= 'الرواتب' % sAccount8 @= 'الرواتب' % sAccount9 @= 'الرواتب' % sAccount10 @= 'الرواتب'  & sLocalizationDifferenceHealthInsurance @= 'Localization Difference-Health Insurance');

      # Log action catched
      AsciiOutput( sDebugFile, 'Transfer element detected, process IFS.Cube.Export.Transfer will run' );
 
             sTransferFrom = sElementName ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;

              ReturnResult = Executeprocess ( 'AJ.Transfer.Multiple.Programs.Export.Transfer.Payroll' , 
                                                                  'pTransferFrom' , sTransferFrom ,
                                                                   'pTransferTo' , sTransferTo, 'pTransferAccountFrom1', '999933', 'pTranferAccountTo1', '999933', 'pAccountFrom1','Localization Difference-Health Insurance','pAccountTo1','Localization Difference-Health Insurance' ,
                                                                   'pTransferAccountFrom2', '999933', 'pTranferAccountTo2', '999933', 'pAccountFrom2','Localization Difference-Health Insurance','pAccountTo2','Localization Difference-Health Insurance',
                                                                   'pTransferAccountFrom3', '999933', 'pTranferAccountTo3', '999933', 'pAccountFrom3','Localization Difference-Health Insurance','pAccountTo3','Localization Difference-Health Insurance',
                                                                   'pTransferAccountFrom4', '999933', 'pTranferAccountTo4', '999933', 'pAccountFrom4','Localization Difference-Health Insurance','pAccountTo4','Localization Difference-Health Insurance',
                                                                   'pTransferAccountFrom5', '999933', 'pTranferAccountTo5', '999933', 'pAccountFrom5','Localization Difference-Health Insurance','pAccountTo5','Localization Difference-Health Insurance',
                                                                   'pTransferAccountFrom6', '999933', 'pTranferAccountTo6', '999933', 'pAccountFrom6','Localization Difference-Health Insurance','pAccountTo6','Localization Difference-Health Insurance',
                                                                   'pTransferAccountFrom7', '999933', 'pTranferAccountTo7', '999933', 'pAccountFrom7','Localization Difference-Health Insurance','pAccountTo7','Localization Difference-Health Insurance',
                                                                   'pTransferAccountFrom8', '999933', 'pTranferAccountTo8', '999933', 'pAccountFrom8','Localization Difference-Health Insurance','pAccountTo8','Localization Difference-Health Insurance',
                                                                   'pTransferAccountFrom9', '999933', 'pTranferAccountTo9', '999933', 'pAccountFrom9','Localization Difference-Health Insurance','pAccountTo9','Localization Difference-Health Insurance',
                                                                   'pTransferAccountFrom10', '999933', 'pTranferAccountTo10', '999933', 'pAccountFrom10','Localization Difference-Health Insurance','pAccountTo10','Localization Difference-Health Insurance');
   EndIf; 


 If ( sElementDirection @= 'From' & sAccount1 @= 'الرواتب'  % sAccount2 @= 'الرواتب' % sAccount3 @= 'الرواتب'  % sAccount4 @= 'الرواتب' % sAccount5 @= 'الرواتب' % sAccount6 @= 'الرواتب' % sAccount7 @= 'الرواتب' % sAccount8 @= 'الرواتب' % sAccount9 @= 'الرواتب' % sAccount10 @= 'الرواتب' & sPromotions @= 'Promotions');

      # Log action catched
      AsciiOutput( sDebugFile, 'Transfer element detected, process IFS.Cube.Export.Transfer will run' );
 
              sTransferFrom = sElementName ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;

              ReturnResult = Executeprocess ( 'AJ.Transfer.Multiple.Programs.Export.Transfer.Payroll' , 
                                                                  'pTransferFrom' , sTransferFrom ,
                                                                   'pTransferTo' , sTransferTo, 'pTransferAccountFrom1', '999934', 'pTranferAccountTo1', '999934', 'pAccountFrom1','Promotions','pAccountTo1','Promotions' ,
                                                                   'pTransferAccountFrom2', '999934', 'pTranferAccountTo2', '999934', 'pAccountFrom2','Promotions','pAccountTo2','Promotions',
                                                                   'pTransferAccountFrom3', '999934', 'pTranferAccountTo3', '999934', 'pAccountFrom3','Promotions','pAccountTo3','Promotions',
                                                                   'pTransferAccountFrom4', '999934', 'pTranferAccountTo4', '999934', 'pAccountFrom4','Promotions','pAccountTo4','Promotions',
                                                                   'pTransferAccountFrom5', '999934', 'pTranferAccountTo5', '999934', 'pAccountFrom5','Promotions','pAccountTo5','Promotions',
                                                                   'pTransferAccountFrom6', '999934', 'pTranferAccountTo6', '999934', 'pAccountFrom6','Promotions','pAccountTo6','Promotions',
                                                                   'pTransferAccountFrom7', '999934', 'pTranferAccountTo7', '999934', 'pAccountFrom7','Promotions','pAccountTo7','Promotions',
                                                                   'pTransferAccountFrom8', '999934', 'pTranferAccountTo8', '999934', 'pAccountFrom8','Promotions','pAccountTo8','Promotions',
                                                                   'pTransferAccountFrom9', '999934', 'pTranferAccountTo9', '999934', 'pAccountFrom9','Promotions','pAccountTo9','Promotions',
                                                                   'pTransferAccountFrom10', '999934', 'pTranferAccountTo10', '999934', 'pAccountFrom10','Promotions','pAccountTo10','Promotions');
   EndIf; 


 If ( sElementDirection @= 'From' & sAccount1 @= 'الرواتب'  % sAccount2 @= 'الرواتب' % sAccount3 @= 'الرواتب'  % sAccount4 @= 'الرواتب' % sAccount5 @= 'الرواتب' % sAccount6 @= 'الرواتب' % sAccount7 @= 'الرواتب' % sAccount8 @= 'الرواتب' % sAccount9 @= 'الرواتب' % sAccount10 @= 'الرواتب' & sPayroll @= 'Payroll');

      # Log action catched
      AsciiOutput( sDebugFile, 'Transfer element detected, process IFS.Cube.Export.Transfer will run' );
 
              sTransferFrom = sElementName ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;

              ReturnResult = Executeprocess ( 'AJ.Transfer.Multiple.Programs.Export.Transfer.Payroll' , 
                                                                  'pTransferFrom' , sTransferFrom ,
                                                                   'pTransferTo' , sTransferTo, 'pTransferAccountFrom1', '999934', 'pTranferAccountTo1', '999934', 'pAccountFrom1','Payroll','pAccountTo1','Payroll' ,
                                                                   'pTransferAccountFrom2', '999934', 'pTranferAccountTo2', '999934', 'pAccountFrom2','Payroll','pAccountTo2','Payroll',
                                                                   'pTransferAccountFrom3', '999934', 'pTranferAccountTo3', '999934', 'pAccountFrom3','Payroll','pAccountTo3','Payroll',
                                                                   'pTransferAccountFrom4', '999934', 'pTranferAccountTo4', '999934', 'pAccountFrom4','Payroll','pAccountTo4','Payroll',
                                                                   'pTransferAccountFrom5', '999934', 'pTranferAccountTo5', '999934', 'pAccountFrom5','Payroll','pAccountTo5','Payroll',
                                                                   'pTransferAccountFrom6', '999934', 'pTranferAccountTo6', '999934', 'pAccountFrom6','Payroll','pAccountTo6','Payroll',
                                                                   'pTransferAccountFrom7', '999934', 'pTranferAccountTo7', '999934', 'pAccountFrom7','Payroll','pAccountTo7','Payroll',
                                                                   'pTransferAccountFrom8', '999934', 'pTranferAccountTo8', '999934', 'pAccountFrom8','Payroll','pAccountTo8','Payroll',
                                                                   'pTransferAccountFrom9', '999934', 'pTranferAccountTo9', '999934', 'pAccountFrom9','Payroll','pAccountTo9','Payroll',
                                                                   'pTransferAccountFrom10', '999934', 'pTranferAccountTo10', '999934', 'pAccountFrom10','Payroll','pAccountTo10','Payroll');
   EndIf; 



######################################



   If ( sElementDirection @= 'From' & sAccount1 @= 'الرواتب'  % sAccount2 @= 'الرواتب' % sAccount3 @= 'الرواتب'  % sAccount4 @= 'الرواتب' % sAccount5 @= 'الرواتب' % sAccount6 @= 'الرواتب' % sAccount7 @= 'الرواتب' % sAccount8 @= 'الرواتب' % sAccount9 @= 'الرواتب' % sAccount10 @= 'الرواتب' );

      # Log action catched
      AsciiOutput( sDebugFile, 'Transfer element detected, process IFS.Cube.Export.Transfer will run' );
 
              sTransferFrom = sElementName ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;

              ReturnResult = Executeprocess ( 'AJ.Transfer.Multiple.Programs.Export.Transfer' , 
                                                                   'pTransferFrom' , sTransferFrom ,
                                                                   'pTransferTo' , sTransferTo);
   EndIf; 

###########################################
    



573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,4

#****Begin: Generated Statements***
#****End: Generated Statements****

576,CubeAction=1511DataAction=1503CubeLogChanges=0
930,0
638,1
804,0
1217,1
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
