601,100
602,"IFS.Transfer.Export"
562,"NULL"
586,
585,
564,
565,"zT3pC2MM=aKiBWYF9UpweW=ax1a2TM=V?7GTzZ1kH5lync8DQ6unQ1eeAeQunv=O;2T@X5\5@K_2`tv1cYi7J4mkFa4Bsgzu@f>4g8OlxBeP[mzfP0Rl8MQG;[foetSq;iA3yx`3n>A808n=qQ]rqmp;qeU=pnxlFG]NR72IHg?qCQTfHnj4]tM<E3y]=`l:mR_GwK@M"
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
572,386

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

   sAccount = CellGetS ( sCubeTransfer , sElementName , 'Account' );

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
AsciiOutput( sDebugFile, 'ElementAccount : ' | sAccount );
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

#   If ( sElementDirection @= 'From' );

      # Log action catched
#      AsciiOutput( sDebugFile, 'Transfer element detected, process IFS.Cube.Export.Transfer will run' );
 
#              sTransferFrom = sElementName ;
#              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;

#              ReturnResult = Executeprocess ( 'Lauren.Cube.Export.Transfer' , 
#                                                                   'pTransferFrom' , sTransferFrom ,
#                                                                   'pTransferTo' , sTransferTo);
#   EndIf; 
    
## in case addititonal budget 

#   If ( sElementDirection @= 'ADD' );

       # Log action catched
#       AsciiOutput( sDebugFile, 'Additional Budget element detected, process IFS.Cube.Export.AdditionalBudget will run' );
 
#       sAdditionalBudget = sElementName ;

 #      ReturnResult = Executeprocess ( 'Lauren.Cube.Export.AdditionalBudget' , 
#                                                           'pAdditionalBudget' , sAdditionalBudget);

#   EndIf; 



## in case Transfer  

#######################################

  If ( sElementDirection @= 'From' & sAccount @= 'الرواتب' & sOtherPayroll @= 'Other Payroll');

      # Log action catched
      AsciiOutput( sDebugFile, 'Transfer element detected, process IFS.Cube.Export.Transfer will run' );
 
              sTransferFrom = sElementName ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;

              ReturnResult = Executeprocess ( 'Lauren.Cube.Export.Transfer.Payroll' , 
                                                                  'pTransferFrom' , sTransferFrom ,
                                                                   'pTransferTo' , sTransferTo, 'pTransferAccountFrom', '999931', 'pTranferAccountTo', '999931', 'pAccountFrom','Other Payroll','pAccountTo','Other Payroll' );
   EndIf; 

 If ( sElementDirection @= 'From' & sAccount @= 'الرواتب' & sNewHires @= 'New Hires');

      # Log action catched
      AsciiOutput( sDebugFile, 'Transfer element detected, process IFS.Cube.Export.Transfer will run' );
 
              sTransferFrom = sElementName ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;

              ReturnResult = Executeprocess ( 'Lauren.Cube.Export.Transfer.Payroll' , 
                                                                  'pTransferFrom' , sTransferFrom ,
                                                                   'pTransferTo' , sTransferTo, 'pTransferAccountFrom', '999934', 'pTranferAccountTo', '999934',  'pAccountFrom','New Hires','pAccountTo','New Hires' );
   EndIf; 

 If ( sElementDirection @= 'From' & sAccount @= 'الرواتب' & sLocalizationdifferences @= 'Localization differences');

      # Log action catched
      AsciiOutput( sDebugFile, 'Transfer element detected, process IFS.Cube.Export.Transfer will run' );
 
              sTransferFrom = sElementName ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;

              ReturnResult = Executeprocess ( 'Lauren.Cube.Export.Transfer.Payroll' , 
                                                                   'pTransferFrom' , sTransferFrom ,
                                                                   'pTransferTo' , sTransferTo, 'pTransferAccountFrom', '999934', 'pTranferAccountTo', '999934' , 'pAccountFrom','Localization differences','pAccountTo','Localization differences' );
   EndIf; 

 If ( sElementDirection @= 'From' & sAccount @= 'الرواتب' &  sWorkerssalaries @= 'Workers salaries');

      # Log action catched
      AsciiOutput( sDebugFile, 'Transfer element detected, process IFS.Cube.Export.Transfer will run' );
 
              sTransferFrom = sElementName ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;

              ReturnResult = Executeprocess ( 'Lauren.Cube.Export.Transfer.Payroll' , 
                                                                   'pTransferFrom' , sTransferFrom ,
                                                                   'pTransferTo' , sTransferTo, 'pTransferAccountFrom', '999932', 'pTranferAccountTo', '999932'  , 'pAccountFrom','Workers salaries','pAccountTo','Workers salaries');
   EndIf; 

 If ( sElementDirection @= 'From' & sAccount @= 'الرواتب' & sHealthInsurance @= 'Health Insurance');

      # Log action catched
      AsciiOutput( sDebugFile, 'Transfer element detected, process IFS.Cube.Export.Transfer will run' );
 
              sTransferFrom = sElementName ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;

              ReturnResult = Executeprocess ( 'Lauren.Cube.Export.Transfer.Payroll' , 
                                                                   'pTransferFrom' , sTransferFrom ,
                                                                   'pTransferTo' , sTransferTo, 'pTransferAccountFrom', '999933', 'pTranferAccountTo', '999933' , 'pAccountFrom','Health Insurance','pAccountTo','Health Insurance');
   EndIf; 



If ( sElementDirection @= 'From' & sAccount @= 'الرواتب' & sLocalizationDifferenceHealthInsurance @= 'Localization Difference-Health Insurance');

      # Log action catched
      AsciiOutput( sDebugFile, 'Transfer element detected, process IFS.Cube.Export.Transfer will run' );
 
             sTransferFrom = sElementName ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;

              ReturnResult = Executeprocess ( 'Lauren.Cube.Export.Transfer.Payroll' , 
                                                                   'pTransferFrom' , sTransferFrom ,
                                                                   'pTransferTo' , sTransferTo, 'pTransferAccountFrom', '999933', 'pTranferAccountTo', '999933' , 'pAccountFrom','Localization Difference-Health Insurance','pAccountTo','Localization Difference-Health Insurance');
   EndIf; 


 If ( sElementDirection @= 'From' & sAccount @= 'الرواتب' & sPromotions @= 'Promotions');

      # Log action catched
      AsciiOutput( sDebugFile, 'Transfer element detected, process IFS.Cube.Export.Transfer will run' );
 
              sTransferFrom = sElementName ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;

              ReturnResult = Executeprocess ( 'Lauren.Cube.Export.Transfer.Payroll' , 
                                                                   'pTransferFrom' , sTransferFrom ,
                                                                   'pTransferTo' , sTransferTo, 'pTransferAccountFrom', '999934', 'pTranferAccountTo', '999934' ,  'pAccountFrom','Promotions','pAccountTo','Promotions');
   EndIf; 


 If ( sElementDirection @= 'From' & sAccount @= 'الرواتب' & sPayroll @= 'Payroll');

      # Log action catched
      AsciiOutput( sDebugFile, 'Transfer element detected, process IFS.Cube.Export.Transfer will run' );
 
              sTransferFrom = sElementName ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;

              ReturnResult = Executeprocess ( 'Lauren.Cube.Export.Transfer.Payroll' , 
                                                                   'pTransferFrom' , sTransferFrom ,
                                                                   'pTransferTo' , sTransferTo, 'pTransferAccountFrom', '999934', 'pTranferAccountTo', '999934' ,  'pAccountFrom','Payroll','pAccountTo','Payroll');
   EndIf; 



######################################



   If ( sElementDirection @= 'From' & sAccount @<> 'الرواتب'  );

      # Log action catched
      AsciiOutput( sDebugFile, 'Transfer element detected, process IFS.Cube.Export.Transfer will run' );
 
              sTransferFrom = sElementName ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;

              ReturnResult = Executeprocess ( 'Lauren.Cube.Export.Transfer' , 
                                                                   'pTransferFrom' , sTransferFrom ,
                                                                   'pTransferTo' , sTransferTo);
   EndIf; 

###########################################
    

#   If ( sElementDirection @= 'From' & sAccount @= 'الرواتب'  );

      # Log action catched
#      AsciiOutput( sDebugFile, 'Transfer element detected, process IFS.Cube.Export.Transfer will run' );
 
#              sTransferFrom = sElementName ;
#              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;

#              ReturnResult = Executeprocess ( 'Lauren.Cube.Export.Transfer' , 
#                                                                   'pTransferFrom' , sTransferFrom ,
#                                                                   'pTransferTo' , sTransferTo);
#  EndIf; 

## in case addititonal budget 

##########################################################################################

   If ( sElementDirection @= 'ADD'  & sAccount @= 'الرواتب' & sOtherPayroll @= 'Other Payroll' );

       # Log action catched
       AsciiOutput( sDebugFile, 'Additional Budget element detected, process IFS.Cube.Export.AdditionalBudget will run' );
 
       sAdditionalBudget = sElementName ;

       ReturnResult = Executeprocess ( 'Lauren.Cube.Export.AdditionalBudget.Payroll' , 
                                                           'pAdditionalBudget' , sAdditionalBudget, 'pTransferAccount','999931', 'pAccount', 'Other Payroll' );

   EndIf;   


   If ( sElementDirection @= 'ADD'  & sAccount @= 'الرواتب' & sNewHires @= 'New Hires' );

       # Log action catched
       AsciiOutput( sDebugFile, 'Additional Budget element detected, process IFS.Cube.Export.AdditionalBudget will run' );
 
       sAdditionalBudget = sElementName ;

       ReturnResult = Executeprocess ( 'Lauren.Cube.Export.AdditionalBudget.Payroll' , 
                                                           'pAdditionalBudget' , sAdditionalBudget, 'pTransferAccount','999934', 'pAccount', 'New Hires' );

   EndIf;  


   If ( sElementDirection @= 'ADD' & sAccount @= 'الرواتب' & sLocalizationdifferences @= 'Localization differences' );

       # Log action catched
       AsciiOutput( sDebugFile, 'Additional Budget element detected, process IFS.Cube.Export.AdditionalBudget will run' );
 
       sAdditionalBudget = sElementName ;

       ReturnResult = Executeprocess ( 'Lauren.Cube.Export.AdditionalBudget.Payroll' , 
                                                           'pAdditionalBudget' , sAdditionalBudget, 'pTransferAccount','999934', 'pAccount', 'Localization differences' );

   EndIf;  


   If ( sElementDirection @= 'ADD' & sAccount @= 'الرواتب' &  sWorkerssalaries @= 'Workers salaries' );

       # Log action catched
       AsciiOutput( sDebugFile, 'Additional Budget element detected, process IFS.Cube.Export.AdditionalBudget will run' );
 
       sAdditionalBudget = sElementName ;

       ReturnResult = Executeprocess ( 'Lauren.Cube.Export.AdditionalBudget.Payroll' , 
                                                           'pAdditionalBudget' , sAdditionalBudget, 'pTransferAccount','999932', 'pAccount', 'Workers salaries' );

   EndIf;  

   If ( sElementDirection @= 'ADD' & sAccount @= 'الرواتب' & sHealthInsurance @= 'Health Insurance' );

       # Log action catched
       AsciiOutput( sDebugFile, 'Additional Budget element detected, process IFS.Cube.Export.AdditionalBudget will run' );
 
       sAdditionalBudget = sElementName ;

       ReturnResult = Executeprocess ( 'Lauren.Cube.Export.AdditionalBudget.Payroll' , 
                                                           'pAdditionalBudget' , sAdditionalBudget, 'pTransferAccount','999933', 'pAccount', 'Health Insurance' );

   EndIf;  



If ( sElementDirection @= 'ADD' & sAccount @= 'الرواتب' & sLocalizationDifferenceHealthInsurance @= 'Localization Difference-Health Insurance' );

       # Log action catched
       AsciiOutput( sDebugFile, 'Additional Budget element detected, process IFS.Cube.Export.AdditionalBudget will run' );
 
       sAdditionalBudget = sElementName ;

       ReturnResult = Executeprocess ( 'Lauren.Cube.Export.AdditionalBudget.Payroll' , 
                                                           'pAdditionalBudget' , sAdditionalBudget, 'pTransferAccount','999933', 'pAccount', 'Localization Difference-Health Insurance' );

   EndIf;  

   If ( sElementDirection @= 'ADD' & sAccount @= 'الرواتب' & sPromotions @= 'Promotions' );

       # Log action catched
       AsciiOutput( sDebugFile, 'Additional Budget element detected, process IFS.Cube.Export.AdditionalBudget will run' );
 
       sAdditionalBudget = sElementName ;

       ReturnResult = Executeprocess ( 'Lauren.Cube.Export.AdditionalBudget.Payroll' , 
                                                           'pAdditionalBudget' , sAdditionalBudget, 'pTransferAccount','999934', 'pAccount', 'Promotions' );

   EndIf; 

   If ( sElementDirection @= 'ADD' & sAccount @= 'الرواتب' & sPayroll @= 'Payroll' );

       # Log action catched
       AsciiOutput( sDebugFile, 'Additional Budget element detected, process IFS.Cube.Export.AdditionalBudget will run' );
 
       sAdditionalBudget = sElementName ;

       ReturnResult = Executeprocess ( 'Lauren.Cube.Export.AdditionalBudget.Payroll' , 
                                                           'pAdditionalBudget' , sAdditionalBudget, 'pTransferAccount','999934', 'pAccount', 'Payroll' );

   EndIf; 






##############################################################################################

   If ( sElementDirection @= 'ADD'  & sAccount @<> 'الرواتب' );

       # Log action catched
       AsciiOutput( sDebugFile, 'Additional Budget element detected, process IFS.Cube.Export.AdditionalBudget will run' );
 
       sAdditionalBudget = sElementName ;

       ReturnResult = Executeprocess ( 'Lauren.Cube.Export.AdditionalBudget' , 
                                                           'pAdditionalBudget' , sAdditionalBudget);

   EndIf; 
  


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
