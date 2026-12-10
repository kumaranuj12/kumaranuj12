601,100
602,"IFS.Transfer.Confirm - Non Digital Adjustment"
562,"NULL"
586,
585,
564,
565,"l1gfwM=5?hlRaPUsYzwiOqu[ptNzo<aQcVPf^8cc^i2?X89;CLYL?wcA8HCJPl4cYP3J<DEnd;f3U75[oV^m]LWLXPKHUY]1fOpZL6fRSf@pPSXhvF02[ZF1JIA[js1r36;9GnrBB@K@YgT66id^><y`X6KpERY`^pfThW`dOn6ouKytRF3tLmvuP8`eJ7A7`nI3Y5Wb"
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
572,98

#****Begin: Generated Statements***
#****End: Generated Statements****


#=================================================
#  Eissa
#  Date: 11 Nov 2018
#  Change:
#                Skipping Digital Step
#
#================================================================
#  Process Description:
#                    process loop on transfer dimension elements and find 
#                    'transfer from' elements and additional budget elment  and test the element status 
#                    then call proper confirmation process according to the status    (New ,review ,Digital ,Finance )            
#------------------------------------------------------------------
#
# Auther: Muhammad Eissa && Ahmed reda
#
# Date: 12  August 2018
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


sTansferDimAdj = 'Adjustment Transfer';
sYearDim = 'Year';
sDepartmentDim = 'Department';


  # Set debug file name
  sDebugFile = cDebugFile | 'Prolog.debug';

  # Log start time
  AsciiOutput( sDebugFile, 'Process Started: ' | TimSt( Now, '\d-\m-\Y \h:\i:\s' ) );

ErrorCount = 0;

   sElementNameAdj = DimensionElementPrincipalName ( sTansferDimAdj , pTransfer );
   sElementDirectionAdj = AttrS ( sTansferDimAdj , sElementNameAdj , 'Direction' );
   sElementStatusAdj = Attrs ( sTansferDimAdj , sElementNameAdj , 'Status' );
   sElementDepartmentAdj = Attrs ( sTansferDimAdj , sElementNameAdj , 'Department' );

  # Log Variables
  AsciiOutput( sDebugFile, 'Current Element: ' | sElementNameAdj  );
  AsciiOutput( sDebugFile, 'Element Direction: ' | sElementDirectionAdj );
  AsciiOutput( sDebugFile, 'ElementStatus : ' | sElementStatusAdj );
  AsciiOutput( sDebugFile, 'ElementDepartment: ' | sElementDepartmentAdj  );



## in case adjustment  budget 

  If ( sElementDirectionAdj @= 'ADJ' );
      sCreatorStatus = CellGetS ( sCubeTransferAdj , sElementNameAdj , 'Creator Status' );
      If ( sElementStatusAdj @= 'New'  & sCreatorStatus @= 'رفع الطلب'); 
              sAdjustmentBudget = sElementNameAdj ;
              ReturnResult = Executeprocess ( 'IFS.Transfer.Confirm New Adjustment Budget.New' , 
                                                                    'pAdjustmentBudget' , sAdjustmentBudget);

      ElseIf ( sElementStatusAdj @= 'Review' ) ;
               sAdjustmentBudget = sElementNameAdj ;
              ReturnResult = Executeprocess ( 'IFS.Transfer.Confirm New Adjustment Budget.Review - Non Digital' , 
                                                                  'pAdjustmentBudget' , sAdjustmentBudget);   

       
      ElseIf ( sElementStatusAdj @= 'Finance' ) ;
             sAdjustmentBudget  = sElementNameAdj ;
             ReturnResult = Executeprocess ( 'IFS.Transfer.Confirm New Adjustment Budget.Finance - Non Digital' , 
                                                                'pAdjustmentBudget' , sAdjustmentBudget);    



ENDIF;
              #====== Export Transfer ======#

              Executeprocess ( 'IFS.Transfer.Export Adjustment' , 
                                    'pTransfer' , pTransfer );       
      EndIf;





   
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,8

#****Begin: Generated Statements***
#****End: Generated Statements****


Executeprocess ( 'IFS.Transfer.Export Adjustment' , 'pTransfer' , pTransfer );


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
