601,100
602,"AJ.Transfer.Confirm.Digital.New.Requirement"
562,"NULL"
586,
585,
564,
565,"lP_=O>x2OkW^a:g8PAtE2lZjlIGvtJj]H32e1Gms]@dyTA<;>YTo<W0w[>s90`vRMyVi7b5_y^cYD:gS\a;ecNViX2bTIx`wfeZ>B8Xd7jj?xzCTXG66fC@5q>jEVTIGkw77^FN7lj;Bh5L^Oe2vJxV<JDhEDwMA8P6pJ`Rmfs?ZH_eoN=SCnhoCEeR4QbuIlQbjZi3c"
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
572,230

#****Begin: Generated Statements***
#****End: Generated Statements****


#=================================================
#   Process Description:
#      
#      process called by 'IFS.Transfer.Confirm if status is 'Digital' for the from
#      element
#  Actions:    
#  Case 1 : measure element 'Digital approve' = 'موافقة'                                                   
#            1- process change security of the element ( from and to ) to read for the
#                group 'Cognos/Digital_Approval' 
#            2- process change security of the element ( from and to ) to write for the
#                group 'Cognos/Finance_Approval'
#             3- update the status to 'Finance' to transfer from and transfer to elements
#             4- process will add security write to 'Cognos/Finance_Approval' group
#  Case 2 : measure element 'Review status' = 'إرجاع الطلب'
#            1- process change security of the element ( from and to ) to read for the
#                group 'Cognos/Digital_Approval'
#            2- process change security of the element ( from and to ) to write for the
#                Entry department 
#             3- update the status to 'New' to transfer from and transfer to elements
#             4- process will change the measure value 'Creator Status' to 'إدخال بيانات'
#               Change the measure value 'Review Status' to ''
#  Case 3 : measure element 'Review status' = 'رفض'
#            1- process change security of the element ( from and to ) to for the
#                group digital department and Cognos/Finance_Approval
#             2- update the status to 'Rejected' to transfer from and transfer to elements
#                 and Active to 0
#             Deleted---->3- Change elements wieght to 0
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
#                 Case 1 :   Measure element 'Digital approve' = 'موافقة'                                                 ||
#                                                                                                                                                      ||
#===========================================================================

sReviewStatus = CellGetS ( sCubeTransfer , sTransferFrom , 'Digital approve' );

If ( sReviewStatus @=  'موافقة' );

#============================================================================
#     Step 1: Change security of sTransferFrom and sTransferTo  to read for the group
#     'Cognos/Digital_Approval'

sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/Digital_Approval' );

ElementSecurityPut ( 'Read' , sTansferDim , sTransferFrom , sGroupName );
ElementSecurityPut ( 'Read' , sTansferDim , sTransferTo , sGroupName );

#============================================================================
#     Step 2: Update the status to 'Finance'  to sTransferFrom and sTransferTo elements

#AttrPutS( 'Finance' , sTansferDim , sTransferFrom , 'Status' );
#AttrPutS( 'Finance' , sTansferDim , sTransferTo , 'Status' );

#AttrPutS( 'Review of budget government management' , sTansferDim , sTransferFrom , 'Status' );
#AttrPutS( 'Review of budget government management' , sTansferDim , sTransferTo , 'Status' );

AttrPutS( 'Administration Review' , sTansferDim , sTransferFrom , 'Status' );
AttrPutS( 'Administration Review' , sTansferDim , sTransferTo , 'Status' );



#============================================================================
#      Step 3:  Add 'Write' to 'Cognos/Finance_Approval' group 


sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/Finance_Approval' );
ElementSecurityPut ( 'Write' , sTansferDim , sTransferFrom , sGroupName );
ElementSecurityPut ( 'Write' , sTansferDim , sTransferTo , sGroupName );


#===========================================================================
#                                                                                                                                                      ||
#                 Case 2 :   Measure element 'Review status' =  'إرجاع الطلب'                                         ||
#                                                                                                                                                      ||
#===========================================================================

ElseIf ( sReviewStatus @=  'إرجاع الطلب' );

#============================================================================
#   Step 1: Change security of the elements sTransferFrom and sTransferTo to 'Read' for the group
#                'Cognos/Digital_Approval' 

sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/Digital_Approval' );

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
#               Change the measure value 'Review Status' to ''

CellPutS (  'إدخال بيانات' , sCubeTransfer , sTransferFrom , 'Creator Status' );
CellPutS (  '' , sCubeTransfer , sTransferFrom , 'Review Status' );

#===========================================================================
#                                                                                                                                                      ||
#                 Case 3 :   Measure element 'Review status' = 'رفض'                                                     ||
#                                                                                                                                                      ||
#===========================================================================

ElseIf ( sReviewStatus @=  'رفض' );

#============================================================================
#   Step 1: Change security of the elements sTransferFrom and sTransferTo to 'Read' for the group
#               digital department and 'Cognos/Finance_Approval' 

sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/Finance_Approval' );

ElementSecurityPut ( 'Read' , sTansferDim , sTransferFrom , sGroupName );
ElementSecurityPut ( 'Read' , sTansferDim , sTransferTo , sGroupName );


sGroupName = DimensionElementPrincipalName ( '}Groups' ,  'Cognos/' | 'Digital_Approval' );

ElementSecurityPut ( 'Read' , sTansferDim , sTransferFrom , sGroupName );
ElementSecurityPut ( 'Read' , sTansferDim , sTransferTo , sGroupName );

#=============================================================================
#   Step 2: Update the status to 'Rejected' for the elements sTransferFrom and sTransferTo
#                and Active to 0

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
575,12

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
