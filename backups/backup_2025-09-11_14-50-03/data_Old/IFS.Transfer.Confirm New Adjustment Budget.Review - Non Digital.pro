601,100
602,"IFS.Transfer.Confirm New Adjustment Budget.Review - Non Digital"
562,"NULL"
586,
585,
564,
565,"uHu:W`m_je55M4muh7SrTa4vcQb;8b[Su\>y>SFFJrDmL1OQ5lMjGN1::=<w1G^BOZgfk6ItxTFP4kXOGtRu1X1EgoY477i4sb7Z?AoUMq3Nt8gCELRqZuw`nY43O=^Jgsl[^nLmmaHrmLb0b3g@E[Gi[hn9cu3<j@ox[Lhq_HtiKOhS;?LetF@VEqVzwhRN_@fWtQs]"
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
pAdjustmentBudget,""
637,1
pAdjustmentBudget,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,209

#****Begin: Generated Statements***
#****End: Generated Statements****

#=================================================
#  Eissa
#  Date: 11 Nov 2018
#  Change:
#                Skipping Digital step to Finanial directly
#
#=================================================
#   Process Description:
#      
#      process called by 'IFS.Transfer.Confirm additional budget if status is 'Review' for the from
#      element
#  Actions:    
#  Case 1 : measure element 'Review status' = 'موافقة'                                                   
#            1- process change security of the element ( ADD ) to read for the
#                Review department 
#             -----------------------------------------
#             Changed ----> 2- update the status to 'Digital' if program is digital else change it to 'Finance'  
#             New       ----->      update the status to 'Finance'          
#             Changed ----> 3- process will add security write to 'Cognos/Digital_Approval' group if program is
#                                       digital else change it write for 'Cognos/Finance_Approval'
#              New       ----> process will add security write to 'Cognos/Finance_Approval'
#             ----------------------------------------
#  Case 2 : measure element 'Review status' = 'إرجاع الطلب'
#            1- process change security of the element (ADD ) to read for the
#                review department 
#            2- process change security of the element ( ADD ) to write for the
#                Entry department 
#             3- update the status to 'New' to transfer from and transfer to elements
#             4- process will change the measure value 'Creator Status' to 'إدخال بيانات'
#  Case 3 : measure element 'Review status' = 'رفض'
#            1- process change security of the element to 'Read' for the
#                group Review department and 'Cognos/Finance_Approval'  
#             2- update the status to 'Rejected' and Active to 0
#             Deleted---->3- Change element wieght to 0
#
#--------------------------------------------------------------------------------------------------
#
#   Auther: Ahmed reda
#
#   Date: 12 August 2018
#
#=================================================

#===================
# Constants

cProcess = GetProcessName();
cTimeStamp = TimSt( Now, '\Y\m\d\h\i\s' );
sRandomInt = NumberToString( INT( RAND( ) * 1000 ));
cDebugFile = GetProcessErrorFileDirectory | cProcess | '.' | cTimeStamp | '.' | sRandomInt ;

#===================
# Initialization

sCubeTransfer = 'Budget Transfers';
sSourceCube = 'Budget Transfer Details Adjustment';

sTansferDim = 'Adjustment Transfer';
sYearDim = 'Year';
sDepartmentDim = 'Department';

sAdjustmentBudget = DimensionElementPrincipalName( sTansferDim , pAdjustmentBudget );
sDepartment = AttrS ( 'Adjustment Transfer' , pAdjustmentBudget , 'Department');

  # Set debug file name
  sDebugFile = cDebugFile | 'Prolog.debug';

  # Log start time
  AsciiOutput( sDebugFile, 'Process Started: ' | TimSt( Now, '\d-\m-\Y \h:\i:\s' ) );

ErrorCount = 0;

#===================
# Validate parameters

If ( DimIX ( sTansferDim , pAdjustmentBudget ) = 0 % AttrS ( sTansferDim , sAdjustmentBudget , 'Direction'  ) @<> 'ADJ' );
   sMessage = 'Invalid transfer from element: ' | sAdjustmentBudget ;
   AsciiOutput( sDebugFile, sMessage );
   ItemReject( sMessage );
  ErrorCount = ErrorCount + 1;
EndIf;


If ( DimIX ( sDepartmentDim , sDepartment ) = 0 );
   sMessage = 'Invalid department element: ' | sDepartment ;
   AsciiOutput( sDebugFile, sMessage );
   ItemReject( sMessage );
  ErrorCount = ErrorCount + 1;
EndIf;

If ( ErrorCount > 0 );
  ProcessQuit;
EndIf;

#===========================================================================
#                                                                                                                                                      ||
#                 Case 1 :   Measure element 'Review status' = 'موافقة'                                                  ||
#                                                                                                                                                      ||
#===========================================================================

sReviewStatus = CellGetS ( sCubeTransfer ,  sAdjustmentBudget , 'Review status' );

If ( sReviewStatus @=  'موافقة' );

#============================================================================
#     Step 1: Change security of  sAdjustmentBudget  to read for the group
#     'Cognos/' sDepartment '_Review'

sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/' | sDepartment | '_Review' );

ElementSecurityPut ( 'Read' , sTansferDim , sAdjustmentBudget , sGroupName );


#============================================================================
#     Step 2: Update the status to'Finance'  to sAdjustmentBudget elements

# Get  program
sProgram = CellGets ( sCubeTransfer ,  sAdjustmentBudget , 'Program' );

          AttrPutS( 'Finance' , sTansferDim , sAdjustmentBudget , 'Status' );




#============================================================================
#      Step 3:  ADJ 'Write' to 'Cognos/Finance_Approval'

         sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/Finance_Approval' );
        ElementSecurityPut ( 'Write' , sTansferDim , sAdjustmentBudget , sGroupName );

#===========================================================================
#                                                                                                                                                      ||
#                 Case 2 :   Measure element 'Review status' = 'إرجاع الطلب'                                          ||
#                                                                                                                                                      ||
#===========================================================================

ElseIf ( sReviewStatus @= 'إرجاع الطلب' );

#============================================================================
#   Step 1: Change security of the elements sAdjustmentBudget  to 'Read' for the group
#                'Cognos/' sDepartment '_Review' 

sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/' | sDepartment | '_Review' );

ElementSecurityPut ( 'Read' , sTansferDim , sAdjustmentBudget , sGroupName );


#=============================================================================
#   Step 2: Change security of the elements sAdjustmentBudget  to 'Write' for the group
#                'Cognos/' sDepartment '_Entry' 

sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/' | sDepartment | '_Entry' );

ElementSecurityPut ( 'Write' , sTansferDim , sAdjustmentBudget , sGroupName );


#=============================================================================
#   Step 3: Update the status to 'New' for the elements sAdjustmentBudget

AttrPutS( 'New' , sTansferDim , sAdjustmentBudget , 'Status' );

#=============================================================================
#   Step 4: Change the measure value 'Creator Status' to 'إدخال بيانات'

CellPutS (  'إدخال بيانات' , sCubeTransfer , sAdjustmentBudget , 'Creator Status' );

#===========================================================================
#                                                                                                                                                      ||
#                 Case 3 :   Measure element 'Review status' = 'رفض'                                                     ||
#                                                                                                                                                      ||
#===========================================================================

ElseIf ( sReviewStatus @=  'رفض' );

#============================================================================
#   Step 1: Change security of the elements sTransferFrom and sTransferTo to 'Read' for the group
#              Review and  'Cognos/Finance_Approval' 

sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/Finance_Approval' );
ElementSecurityPut ( 'Read' , sTansferDim , sAdjustmentBudget , sGroupName );

sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/' | sDepartment | '_Review'  );
ElementSecurityPut ( 'Read' , sTansferDim , sAdjustmentBudget , sGroupName );

#=============================================================================
#   Step 2: Update the status to 'Rejected' and Active to 0 for the element

AttrPutS( 'Rejected' , sTansferDim , sAdjustmentBudget , 'Status' );
AttrPutS( '0' , sTansferDim , sAdjustmentBudget , 'Active' );

#=============================================================================
#   Step 3: Change the weight to 0

#DimensionElementComponentDeleteDirect ( sTansferDim , 'Transfers' , sAdjustmentBudget );

#DimensionElementComponentADJDirect ( sTansferDim , 'Transfers' , sAdjustmentBudget , 0 );

#=============================================================================

EndIf;


# Log start time
AsciiOutput( sDebugFile, 'Process Prolog Ended: ' | TimSt( Now, '\d-\m-\Y \h:\i:\s' ) );

573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,12

#****Begin: Generated Statements***
#****End: Generated Statements****


#=======================================
# Eissa 20 Nov 2018
# Calcualte transfer percentage for each approve


EXECUTEPROCESS ( 'IFS.Transfer.Calculate.Adjustment' ,
                                     'pTransferAdj' , pAdjustmentBudget );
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
