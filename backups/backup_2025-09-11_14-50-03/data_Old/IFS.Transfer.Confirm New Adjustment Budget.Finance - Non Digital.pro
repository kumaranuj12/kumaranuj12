601,100
602,"IFS.Transfer.Confirm New Adjustment Budget.Finance - Non Digital"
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
572,201

#****Begin: Generated Statements***
#****End: Generated Statements****

#=================================================
#  Eissa
#  Date: 11 Nov 2018
#  Change:
#                Skipping Digital when return
#
#=================================================
#   Process Description:
#      
#      process called by 'IFS.Transfer.Confirm additional budget if status is 'Finance' for the from
#      element
#  Actions:    
#  Case 1 : measure element 'Approval status' = 'موافقة'                                                   
#            1- process change security of the element ( ADD) to read for the
#                group 'Cognos/Finance_Approval' 
#             2- update the status to 'Closed' and Active to '0'
#  Case 2 : measure element 'Review status' = 'إرجاع الطلب'
#            1- process change security of the element ( ADD ) to read for the
#                group 'Cognos/Finance_Approval'  
#            2- process change security of the element ( ADD ) to write for the
#                Entry department 
#             3- update the status to 'New'
#             4- process will change the measure value 'Creator Status' to 'إدخال بيانات'
#               Change the measure value 'Review Status' to ''
#-----------------------------------------------------
#             Removed --->  Change the measure value 'Digital approve' to ''
#-----------------------------------------------------
#  Case 3 : measure element 'Review status' = 'رفض'
#            1- process change security of the element to 'Read' for the
#                group 'Cognos/Finance_Approval'  
#             2- update the status to 'Rejected' and Active to 0
#             Deleted----> 3- Change elements wieght to 0
#
#--------------------------------------------------------------------------------------------------
#
#   Auther: Ahmed reda
#
#   Date: 11 August 2018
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

If ( DimIX ( sTansferDim , sAdjustmentBudget ) = 0 % AttrS ( sTansferDim , sAdjustmentBudget , 'Direction'  ) @<> 'ADJ' );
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
#                 Case 1 :   Measure element 'Approval status' = 'موافقة'                                                ||
#                                                                                                                                                      ||
#===========================================================================

sReviewStatus = CellGetS ( sCubeTransfer , sAdjustmentBudget , 'Approval status' );

If ( sReviewStatus @=  'موافقة' );

#============================================================================
#     Step 1: Change security of sAdjustmentBudget  to read for the group
#     'Cognos/Finance_Approval'

sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/Finance_Approval' );

ElementSecurityPut ( 'Read' , sTansferDim , sAdjustmentBudget , sGroupName );


#============================================================================
#     Step 2: Update the status to 'Finance'  sAdjustmentBudget elements

AttrPutS( 'Closed' , sTansferDim , sAdjustmentBudget , 'Status' );
AttrPutS( '0' , sTansferDim , sAdjustmentBudget , 'Active' );

#============================================================================
#     Step 3: Set sAdjustmentBudget  weight to 1

DimensionElementComponentDeleteDirect ( sTansferDim , 'Adjustment Transfers' , sAdjustmentBudget );
DimensionElementComponentAddDirect ( sTansferDim , 'Adjustment Transfers' , sAdjustmentBudget , 1 );

#===========================================================================
#                                                                                                                                                      ||
#                 Case 2 :   Measure element 'Review status' = 'إرجاع الطلب'                                          ||
#                                                                                                                                                      ||
#===========================================================================

ElseIf ( sReviewStatus @=  'إرجاع الطلب' );

#============================================================================
#   Step 1: Change security of the elements sAdjustmentBudget to 'Read' for the group
#               'Cognos/Finance_Approval' 

sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/Finance_Approval' );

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
#               Change the measure value 'Review Status' to ''

CellPutS (  'إدخال بيانات' , sCubeTransfer, sAdjustmentBudget , 'Creator Status' );
CellPutS (  '' , sCubeTransfer , sAdjustmentBudget , 'Review Status' );

#===========================================================================
#                                                                                                                                                      ||
#                 Case 3 :   Measure element 'Review status' = 'رفض'                                                     ||
#                                                                                                                                                      ||
#===========================================================================

ElseIf ( sReviewStatus @=  'رفض' );

#============================================================================
#   Step 1: Change security of the elements sTransferFrom and sTransferTo to 'Read' for the group
#               'Cognos/Finance_Approval' 

sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/Finance_Approval' );

ElementSecurityPut ( 'Read' , sTansferDim , sAdjustmentBudget , sGroupName );

#=============================================================================
#   Step 2: Update the status to 'Rejected' and Active to 0 for the element

AttrPutS( 'Rejected' , sTansferDim , sAdjustmentBudget , 'Status' );
AttrPutS( '0' , sTansferDim , sAdjustmentBudget , 'Active' );

#=============================================================================
#   Step 3: Change the weight to 0

#DimensionElementComponentDeleteDirect ( sTansferDim , 'Adjustment Transfers' , sAdjustmentBudget );

#DimensionElementComponentAddDirect ( sTansferDim , 'Adjustment Transfers' , sAdjustmentBudget , 0 );

#=============================================================================
EndIf;

  # Log end time
  AsciiOutput( sDebugFile, 'Process finished Prolog: ' | TimSt( Now, '\d-\m-\Y \h:\i:\s' ) );

573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,6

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
