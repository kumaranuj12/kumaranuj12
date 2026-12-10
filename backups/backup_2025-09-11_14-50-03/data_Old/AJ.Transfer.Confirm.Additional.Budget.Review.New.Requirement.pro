601,100
602,"AJ.Transfer.Confirm.Additional.Budget.Review.New.Requirement"
562,"NULL"
586,
585,
564,
565,"b5a\?@wVRIn07DsTe3HojH@S[kUgA=Nr;FSS]uayKGFqZ6mAdTLJUjqonhU`@6mO80VAX4a_m3v:KkxB\ab^ehRr8gV0K[x^x8mtzgENp51dFt4DC8ixjIyuO]TA9MfWK6eiaVcgNl1[gvf2T5;=V[IJSw_d]h4NkacUV6PGO\73zcg2`eg?ZfYC2aigvHHPV7eoUVNT"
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
pAdditionalBudget
561,1
2
590,1
pAdditionalBudget,""
637,1
pAdditionalBudget,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,221

#****Begin: Generated Statements***
#****End: Generated Statements****


#=================================================
#   Process Description:
#      
#      process called by 'IFS.Transfer.Confirm additional budget if status is 'Review' for the from
#      element
#  Actions:    
#  Case 1 : measure element 'Review status' = 'موافقة'                                                   
#            1- process change security of the element ( ADD ) to read for the
#                Review department 
#             2- update the status to 'Digital' if program is digital else change it to 'Finance'                 
#             3- process will add security write to 'Cognos/Digital_Approval' group if program is
#                 digital else change it write for 'Cognos/Finance_Approval'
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
sSourceCube = 'Budget Transfer Details Accrual';

sTansferDim = 'Transfer';
sYearDim = 'Year';
sDepartmentDim = 'Department';

sAdditionalBudget = DimensionElementPrincipalName( sTansferDim , pAdditionalBudget );
sDepartment = AttrS ( 'Transfer' , pAdditionalBudget , 'Department');

  # Set debug file name
  sDebugFile = cDebugFile | 'Prolog.debug';

  # Log start time
  AsciiOutput( sDebugFile, 'Process Started: ' | TimSt( Now, '\d-\m-\Y \h:\i:\s' ) );

ErrorCount = 0;

#===================
# Validate parameters

If ( DimIX ( sTansferDim , pAdditionalBudget ) = 0 % AttrS ( sTansferDim , sAdditionalBudget , 'Direction'  ) @<> 'ADD' );
   sMessage = 'Invalid transfer from element: ' | sAdditionalBudget ;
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

sReviewStatus = CellGetS ( sCubeTransfer ,  sAdditionalBudget , 'Review status' );

If ( sReviewStatus @=  'موافقة' );

#============================================================================
#     Step 1: Change security of  sAdditionalBudget  to read for the group
#     'Cognos/' sDepartment '_Review'

sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/' | sDepartment | '_Review' );

ElementSecurityPut ( 'Read' , sTansferDim , sAdditionalBudget , sGroupName );


#============================================================================
#     Step 2: Update the status to 'Digital' Or 'Finance'  to sAdditionalBudget elements
#                  depending on program digital or not

# Get  program
sProgram = CellGets ( sCubeTransfer ,  sAdditionalBudget , 'Program' );


#If ( AttrS ( 'Operation Program' , sProgram , 'Digital' ) @= 'رقمية'  );


#EDITED BY RAQUEEN HENDRIQUES ON 02022020
If ( AttrS ( 'Program' , sProgram , 'Digital' ) @= 'رقمية'  );
           AttrPutS( 'Digital' , sTansferDim , sAdditionalBudget , 'Status' );
           
Else;
#           AttrPutS( 'Finance' , sTansferDim , sAdditionalBudget , 'Status' );
             AttrPutS( 'Review of budget government management' , sTansferDim , sAdditionalBudget , 'Status' );
           
EndIf;

#============================================================================
#      Step 3:  Add 'Write' to 'Cognos/Digital_Approval' group or 'Cognos/Finance_Approval'
#                   depending if the program is digital

#If ( AttrS ( 'Operation Program' , sProgram , 'Digital' ) @= 'رقمية' );

If ( AttrS ( 'Program' , sProgram , 'Digital' ) @= 'رقمية' );
         sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/Digital_Approval' );
        ElementSecurityPut ( 'Write' , sTansferDim , sAdditionalBudget , sGroupName );
        
Else;
         sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/Finance_Approval' );
        ElementSecurityPut ( 'Write' , sTansferDim , sAdditionalBudget , sGroupName );
        
EndIf;


#===========================================================================
#                                                                                                                                                      ||
#                 Case 2 :   Measure element 'Review status' = 'إرجاع الطلب'                                          ||
#                                                                                                                                                      ||
#===========================================================================

ElseIf ( sReviewStatus @= 'إرجاع الطلب' );

#============================================================================
#   Step 1: Change security of the elements sAdditionalBudget  to 'Read' for the group
#                'Cognos/' sDepartment '_Review' 

sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/' | sDepartment | '_Review' );

ElementSecurityPut ( 'Read' , sTansferDim , sAdditionalBudget , sGroupName );


#=============================================================================
#   Step 2: Change security of the elements sAdditionalBudget  to 'Write' for the group
#                'Cognos/' sDepartment '_Entry' 

sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/' | sDepartment | '_Entry' );

ElementSecurityPut ( 'Write' , sTansferDim , sAdditionalBudget , sGroupName );


#=============================================================================
#   Step 3: Update the status to 'New' for the elements sAdditionalBudget

AttrPutS( 'New' , sTansferDim , sAdditionalBudget , 'Status' );

#=============================================================================
#   Step 4: Change the measure value 'Creator Status' to 'إدخال بيانات'

CellPutS (  'إدخال بيانات' , sCubeTransfer , sAdditionalBudget , 'Creator Status' );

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
ElementSecurityPut ( 'Read' , sTansferDim , sAdditionalBudget , sGroupName );

sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/' | sDepartment | '_Review'  );
ElementSecurityPut ( 'Read' , sTansferDim , sAdditionalBudget , sGroupName );

#=============================================================================
#   Step 2: Update the status to 'Rejected' and Active to 0 for the element

AttrPutS( 'Rejected' , sTansferDim , sAdditionalBudget , 'Status' );
AttrPutS( '0' , sTansferDim , sAdditionalBudget , 'Active' );

#=============================================================================
#   Step 3: Change the weight to 0

#DimensionElementComponentDeleteDirect ( sTansferDim , 'Transfers' , sAdditionalBudget );

#DimensionElementComponentAddDirect ( sTansferDim , 'Transfers' , sAdditionalBudget , 0 );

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
                                     'pTransfer' , pAdditionalBudget );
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
