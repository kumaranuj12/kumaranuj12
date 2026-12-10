601,100
602,"AJ.Transfer.Confirm.Review.New.Requirement"
562,"NULL"
586,
585,
564,
565,"d:w^ar]HJWxm_FV4@hL^0R\szz@DOPCl_qcK96csPkHE55^FW[pwrT@x58S8nUhqLAt;oUe1S:]1R:WUL@a<B_ytc1=M_`^\:qJJNFGA2Sox7Pb612Sy[ML>mBm`iedxY646W^lybtX\iy`DeearI^x@qr`:ZLsEZ:A>`QW2BD9s6ZNVvmZDGQPDeXtWdXJFHZh4:j]b"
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
572,248

#****Begin: Generated Statements***
#****End: Generated Statements****


#=================================================
#   Process Description:
#      
#      process called by 'IFS.Transfer.Confirm if status is 'Review' for the from
#      element
#  Actions:    
#  Case 1 : measure element 'Review status' = 'موافقة'                                                   
#            1- process change security of the element ( from and to ) to read for the
#                Review department 
#             2- update the status to 'Digital' if program is digital else change it to 'Finance' 
#                 to transfer from and transfer to elements
#             3- process will add security write to 'Cognos/Digital_Approval' group if program is
#                 digital else change it write for 'Cognos/Finance_Approval'
#  Case 2 : measure element 'Review status' = 'إرجاع الطلب'
#            1- process change security of the element ( from and to ) to read for the
#                review department 
#            2- process change security of the element ( from and to ) to write for the
#                Entry department 
#             3- update the status to 'New' to transfer from and transfer to elements
#             4- process will change the measure value 'Creator Status' to 'إدخال بيانات'
#  Case 3 : measure element 'Review status' = 'رفض'
#            1- process change security of the element ( from and to ) to Read for the
#                group Review department and Cognos/Finance_Approval
#             2- update the status to 'Rejected' to transfer from and transfer to elements
#                and Active to 0
#             Deleted-----> 3- Change elements wieght to 0
#
#--------------------------------------------------------------------------------------------------
#
#   Auther: Muhammad Eissa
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
sSourceCube = 'Budget Transfer Details Accrual';

sTansferDim = 'Transfer';
sYearDim = 'Year';
sDepartmentDim = 'Department';

sTransferFrom = DimensionElementPrincipalName( sTansferDim , pTransferFrom );
sTransferTo = DimensionElementPrincipalName( sTansferDim , pTransferto );
sDepartment = AttrS ( 'Transfer' , pTransferFrom , 'Department');

  # Set debug file name
  sDebugFile = cDebugFile | 'Prolog.debug';

  # Log start time
  AsciiOutput( sDebugFile, 'Process Started: ' | TimSt( Now, '\d-\m-\Y \h:\i:\s' ) );

ErrorCount = 0;

#===================
# Validate parameters

If ( DimIX ( sTansferDim , sTransferFrom ) = 0 % AttrS ( sTansferDim , sTransferFrom , 'Direction'  ) @<> 'From' );
   sMessage = 'Invalid transfer from element: ' | sTransferFrom ;
   AsciiOutput( sDebugFile, sMessage );
   ItemReject( sMessage );
  ErrorCount = ErrorCount + 1;
EndIf;

If ( DimIX ( sTansferDim , sTransferTo) = 0 % AttrS ( sTansferDim , sTransferTo , 'Direction'  ) @<> 'To' );
   sMessage = 'Invalid transfer to element: ' | sTransferTo ;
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

sReviewStatus = CellGetS ( sCubeTransfer , sTransferFrom , 'Review status' );

If ( sReviewStatus @=  'موافقة' );

#============================================================================
#     Step 1: Change security of sTransferFrom and sTransferTo  to read for the group
#     'Cognos/' sDepartment '_Review'

sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/' | sDepartment | '_Review' );

ElementSecurityPut ( 'Read' , sTansferDim , sTransferFrom , sGroupName );
ElementSecurityPut ( 'Read' , sTansferDim , sTransferTo , sGroupName );

#============================================================================
#     Step 2: Update the status to 'Digital' Or 'Finance'  to sTransferFrom and sTransferTo elements
#                  depending on program digital or not

# Get source progam and destination program
sProgramSource = CellGets ( sCubeTransfer , sTransferFrom  , 'Program' );
sProgramDestination = CellGets ( sCubeTransfer , sTransferTo , 'Program' );

#If ( AttrS ( 'Operation Program' , sProgramSource , 'Digital' ) @= 'رقمية' % AttrS ( 'Operation Program' , sProgramDestination , 'Digital' ) @= 'رقمية' );
#EDITED BY RAQUEEN HENDRIQUES ON 02022020
If ( AttrS ( 'Program' , sProgramSource , 'Digital' ) @= 'رقمية' % AttrS ( 'Program' , sProgramDestination , 'Digital' ) @= 'رقمية' );
           AttrPutS( 'Digital' , sTansferDim , sTransferFrom , 'Status' );
           AttrPutS( 'Digital' , sTansferDim , sTransferTo , 'Status' );
Else;
#           AttrPutS( 'Finance' , sTansferDim , sTransferFrom , 'Status' );
#           AttrPutS( 'Finance' , sTansferDim , sTransferTo , 'Status' );

#           AttrPutS( 'Review of budget government management' , sTansferDim , sTransferFrom , 'Status' );
#           AttrPutS( 'Review of budget government management' , sTansferDim , sTransferTo , 'Status' );

           AttrPutS( 'Administration Review' , sTansferDim , sTransferFrom , 'Status' );
           AttrPutS( 'Administration Review' , sTansferDim , sTransferTo , 'Status' );

EndIf;

#============================================================================
#      Step 3:  Add 'Write' to 'Cognos/Digital_Approval' group or 'Cognos/Finance_Approval'
#                   depending if the program is digital

#If ( AttrS ( 'Operation Program' , sProgramSource , 'Digital' ) @= 'رقمية' % AttrS ( 'Operation Program' , sProgramDestination , 'Digital' ) @= 'رقمية' );


If ( AttrS ( 'Program' , sProgramSource , 'Digital' ) @= 'رقمية' % AttrS ( 'Program' , sProgramDestination , 'Digital' ) @= 'رقمية' );
         sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/Digital_Approval' );
        ElementSecurityPut ( 'Write' , sTansferDim , sTransferFrom , sGroupName );
        ElementSecurityPut ( 'Write' , sTansferDim , sTransferTo , sGroupName );
Else;
         sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/Finance_Approval' );
        ElementSecurityPut ( 'Write' , sTansferDim , sTransferFrom , sGroupName );
        ElementSecurityPut ( 'Write' , sTansferDim , sTransferTo , sGroupName );
EndIf;


#===========================================================================
#                                                                                                                                                      ||
#                 Case 2 :   Measure element 'Review status' = 'إرجاع الطلب'                                          ||
#                                                                                                                                                      ||
#===========================================================================

ElseIf ( sReviewStatus @=  'إرجاع الطلب'  );

#============================================================================
#   Step 1: Change security of the elements sTransferFrom and sTransferTo to 'Read' for the group
#                'Cognos/' sDepartment '_Review' 

sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/' | sDepartment | '_Review' );

ElementSecurityPut ( 'Read' , sTansferDim , sTransferFrom , sGroupName );
ElementSecurityPut ( 'Read' , sTansferDim , sTransferTo , sGroupName );

#=============================================================================
#   Step 2: Change security of the elements sTransferFrom and sTransferTo to 'Write' for the group
#                'Cognos/' sDepartment '_Entry' 

sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/' | sDepartment | '_Entry' );

ElementSecurityPut ( 'Write' , sTansferDim , sTransferFrom , sGroupName );
ElementSecurityPut ( 'Write' , sTansferDim , sTransferTo , sGroupName );

#=============================================================================
#   Step 3: Update the status to 'New' for the elements sTransferFrom and sTransferTo

AttrPutS( 'New' , sTansferDim , sTransferFrom , 'Status' );
AttrPutS( 'New' , sTansferDim , sTransferTo , 'Status' );

#=============================================================================
#   Step 4: Change the measure value 'Creator Status' to 'إدخال بيانات'

CellPutS (  'إدخال بيانات' , sCubeTransfer , sTransferFrom , 'Creator Status' );

#===========================================================================
#                                                                                                                                                      ||
#                 Case 3 :   Measure element 'Review status' = 'رفض'                                                     ||
#                                                                                                                                                      ||
#===========================================================================

ElseIf ( sReviewStatus @=  'رفض' );

#============================================================================
#   Step 1: Change security of the elements sTransferFrom and sTransferTo to 'Read' for the group
#               Review department and 'Cognos/Finance_Approval' 


sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/Finance_Approval' );

ElementSecurityPut ( 'Read' , sTansferDim , sTransferFrom , sGroupName );
ElementSecurityPut ( 'Read' , sTansferDim , sTransferTo , sGroupName );


sGroupName = DimensionElementPrincipalName ( '}Groups' ,  'Cognos/' | sDepartment | '_Review' );

ElementSecurityPut ( 'Read' , sTansferDim , sTransferFrom , sGroupName );
ElementSecurityPut ( 'Read' , sTansferDim , sTransferTo , sGroupName );

#=============================================================================
#   Step 2: Update the status to 'Rejected' for the elements sTransferFrom and sTransferTo
#               and Active to 0

AttrPutS( 'Rejected' , sTansferDim , sTransferFrom , 'Status' );
AttrPutS( 'Rejected' , sTansferDim , sTransferTo , 'Status' );
AttrPutS( '0' , sTansferDim , sTransferFrom , 'Active' );
AttrPutS( '0' , sTansferDim , sTransferTo , 'Active' );

#=============================================================================
#   Step 3: Change the weight to 0

#DimensionElementComponentDeleteDirect ( sTansferDim , 'Transfers' , sTransferFrom );
#DimensionElementComponentDeleteDirect ( sTansferDim , 'Transfers' , sTransferTo );

#DimensionElementComponentAddDirect ( sTansferDim , 'Transfers' , sTransferFrom , 0 );
#DimensionElementComponentAddDirect ( sTansferDim , 'Transfers' , sTransferTo , 0 );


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
575,11

#****Begin: Generated Statements***
#****End: Generated Statements****


#=======================================
# Eissa 20 Nov 2018
# Calcualte transfer percentage for each approve

EXECUTEPROCESS ( 'IFS.Transfer.Calculate' ,
                                     'pTransfer' , pTransferFrom );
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
