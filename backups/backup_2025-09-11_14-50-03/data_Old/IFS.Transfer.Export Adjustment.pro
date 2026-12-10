601,100
602,"IFS.Transfer.Export Adjustment"
562,"NULL"
586,
585,
564,
565,"xzhPn[Y_Xp3Tm;Fhqm4eq\BWatH@KC?gF1[c:kZ5U0@6fYNGe6e]Y_JKFy>Etfjytm8^=xTL]B=_taPZ<@nxfv2Kf2Ou[5>^GY>MRK=PJ`br5QgX>eeAQ44\sdQ5bG@J9Cl4\04BC<b>w8fqg7Mmk>3UZ:6ni5D21d^@vT9[jNWwb31_t6?lM<e1Vq;b72r0^N^eMm16"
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
572,199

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


sCubeTransferAdj = 'Adjustment Budget Transfer';


sTransferDimAdj = 'Adjustment Transfer';


  # Set debug file name
  sDebugFile = cDebugFile | 'Prolog.debug';

  # Log start time
  AsciiOutput( sDebugFile, 'Process Started: ' | TimSt( Now, '\d-\m-\Y \h:\i:\s' ) );

ErrorCount = 0;

    sElementNameAdj = DimensionElementPrincipalName ( sTransferDimAdj , pTransfer );
   sElementDirectionAdj = AttrS ( sTransferDimAdj , sElementNameAdj , 'Direction' );
   sExportStatusAdj = CellGetS ( sCubeTransferAdj , sElementNameAdj , 'Export' );

#EDITED BY R.H ON 25TH JAN 2021

   sAccount = CellGetS ( sCubeTransferAdj , sElementNameAdj , 'Account' );


sOtherPayroll = AttrS ( 'Account Financial' , 'Other Payroll' , 'Account Number' );
sNewHires = AttrS ( 'Account Financial' , 'New Hires' , 'Account Number' );
sLocalizationdifferences = AttrS ( 'Account Financial' , 'Localization differences' , 'Account Number' );
sWorkerssalaries = AttrS ( 'Account Financial' , 'Workers salaries' , 'Account Number' );
sHealthInsurance = AttrS ( 'Account Financial' , 'Health Insurance' , 'Account Number' );
sLocalizationDifferenceHealthInsurance = AttrS ( 'Account Financial' , 'Localization Difference-Health Insurance' , 'Account Number' );
sPromotions = AttrS ( 'Account Financial' , 'Promotions' , 'Account Number' );
sPayroll = AttrS ( 'Account Financial' , 'Payroll' , 'Account Number' );


  # Log Variables
  AsciiOutput( sDebugFile, 'Current Element: ' | sElementNameAdj  );
  AsciiOutput( sDebugFile, 'Element Direction: ' | sElementDirectionAdj );
  AsciiOutput( sDebugFile, 'ElementStatus : ' | sExportStatusAdj );

## Test Export Status

   If ( sExportStatusAdj @= 'Yes' );
       AsciiOutput( sDebugFile, 'Process will close, Data has been already exported');
       ProcessBreak;
   EndIf;

  

## in case adjustmentl budget 

##########################################################################################

   If ( sElementDirectionAdj @= 'ADJ'  & sAccount @= 'الرواتب' & sOtherPayroll @= 'Other Payroll' );

       # Log action catched
       AsciiOutput( sDebugFile, 'Adjustment Budget element detected, process IFS.Cube.Export.AdjustmentBudget will run' );
 
       sAdjustmentBudget = sElementNameAdj ;

       ReturnResult = Executeprocess ( 'Lauren.Cube.Data.Export New Adjustment Budget Payroll' , 
                                                           'pAdjustmentBudget' , sAdjustmentBudget, 'pTransferAccount','999931', 'pAccount', 'Other Payroll' );

   EndIf;   


   If ( sElementDirectionAdj @= 'ADJ'  & sAccount @= 'الرواتب' & sNewHires @= 'New Hires' );

       # Log action catched
       AsciiOutput( sDebugFile, 'Adjustment Budget element detected, process IFS.Cube.Export.AdjustmentBudget will run' );
 
       sAdjustmentBudget = sElementNameAdj ;

       ReturnResult = Executeprocess ( 'Lauren.Cube.Data.Export New Adjustment Budget Payroll' , 
                                                           'pAdjustmentBudget' , sAdjustmentBudget, 'pTransferAccount','999934', 'pAccount', 'New Hires' );

   EndIf;  


   If ( sElementDirectionAdj @= 'ADJ' & sAccount @= 'الرواتب' & sLocalizationdifferences @= 'Localization differences' );

       # Log action catched
       AsciiOutput( sDebugFile, 'Adjustment Budget element detected, process IFS.Cube.Export.AdjustmentBudget will run' );
 
       sAdjustmentBudget = sElementNameAdj ;

       ReturnResult = Executeprocess ( 'Lauren.Cube.Data.Export New Adjustment Budget Payroll' , 
                                                           'pAdjustmentBudget' , sAdjustmentBudget, 'pTransferAccount','999934', 'pAccount', 'Localization differences' );

   EndIf;  

   If ( sElementDirectionAdj @= 'ADJ' & sAccount @= 'الرواتب' &  sWorkerssalaries @= 'Workers salaries' );

       # Log action catched
       AsciiOutput( sDebugFile, 'Adjustment Budget element detected, process IFS.Cube.Export.AdjustmentBudget will run' );
 
       sAdjustmentBudget = sElementNameAdj ;

       ReturnResult = Executeprocess ( 'Lauren.Cube.Data.Export New Adjustment Budget Payroll' , 
                                                           'pAdjustmentBudget' , sAdjustmentBudget, 'pTransferAccount','999932', 'pAccount', 'Workers salaries' );

   EndIf;  

   If ( sElementDirectionAdj @= 'ADJ' & sAccount @= 'الرواتب' & sHealthInsurance @= 'Health Insurance' );

       # Log action catched
       AsciiOutput( sDebugFile, 'Adjustment Budget element detected, process IFS.Cube.Export.AdjustmentBudget will run' );
 
       sAdjustmentBudget = sElementNameAdj ;

       ReturnResult = Executeprocess ( 'Lauren.Cube.Data.Export New Adjustment Budget Payroll' , 
                                                           'pAdjustmentBudget' , sAdjustmentBudget, 'pTransferAccount','999933', 'pAccount', 'Health Insurance' );

   EndIf;  

If ( sElementDirectionAdj @= 'ADJ' & sAccount @= 'الرواتب' & sLocalizationDifferenceHealthInsurance @= 'Localization Difference-Health Insurance' );

       # Log action catched
       AsciiOutput( sDebugFile, 'Adjustment Budget element detected, process IFS.Cube.Export.AdjustmentBudget will run' );
 
       sAdjustmentBudget = sElementNameAdj ;

       ReturnResult = Executeprocess ( 'Lauren.Cube.Data.Export New Adjustment Budget Payroll' , 
                                                           'pAdjustmentBudget' , sAdjustmentBudget, 'pTransferAccount','999933', 'pAccount', 'Localization Difference-Health Insurance' );

   EndIf;  

   If ( sElementDirectionAdj @= 'ADJ' & sAccount @= 'الرواتب' & sPromotions @= 'Promotions' );

       # Log action catched
       AsciiOutput( sDebugFile, 'Adjustment Budget element detected, process IFS.Cube.Export.AdjustmentBudget will run' );
 
       sAdjustmentBudget = sElementNameAdj ;

       ReturnResult = Executeprocess ( 'Lauren.Cube.Data.Export New Adjustment Budget Payroll' , 
                                                           'pAdjustmentBudget' , sAdjustmentBudget, 'pTransferAccount','999934', 'pAccount', 'Promotions' );

   EndIf; 

   If ( sElementDirectionAdj @= 'ADJ' & sAccount @= 'الرواتب' & sPayroll @= 'Payroll' );

       # Log action catched
       AsciiOutput( sDebugFile, 'Adjustment Budget element detected, process IFS.Cube.Export.AdjustmentBudget will run' );
 
       sAdjustmentBudget = sElementNameAdj ;

       ReturnResult = Executeprocess ( 'Lauren.Cube.Data.Export New Adjustment Budget Payroll' , 
                                                           'pAdjustmentBudget' , sAdjustmentBudget, 'pTransferAccount','999934', 'pAccount', 'Payroll' );

   EndIf; 






##############################################################################################

   If ( sElementDirectionAdj @= 'ADJ'  & sAccount @<> 'الرواتب' );

       # Log action catched
       AsciiOutput( sDebugFile, 'Adjustment Budget element detected, process IFS.Cube.Export.AdjustmentBudget will run' );
 
       sAdjustmentBudget = sElementNameAdj ;

       ReturnResult = Executeprocess ( 'Lauren.Cube.Export.New.AdjustmentBudget.New' , 
                                                           'pAdjustmentBudget' , sAdjustmentBudget);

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
