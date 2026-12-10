601,100
602,"New.AJ.Transfer.Confirm.Director.Government.Budget.Department"
562,"NULL"
586,
585,
564,
565,"rRpIgvAyrOR\IFb7Csax^?]ZDwL4ZpiDg2NF20??:];XI@wz\8FgPC6le\jefRz6D5sHnikJB;76OPxmsSrIekaPJEkJ4GO14x<v:5o4n6Iqe]tQPWWN;H9S2hIAuN`KIJtnR4KrgBM6:NLQ2t9TvXTECJ[M[`6VAu?HQ?lRPQ737i\b58:1kJ>gVm0jbRqAeiG>MIIp"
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
572,269

#****Begin: Generated Statements***
#****End: Generated Statements****


#=================================================
#   Process Description:
#      
#      process called by 'IFS.Transfer.Confirm if status is 'Finance' for the from
#      element
#  Actions:    
#  Case 1 : measure element 'Approval status' = 'موافقة'                                                   
#            1- process change security of the element ( from and to ) to read for the
#                group 'Cognos/Finance_Approval' 
#             2- update the status to 'Closed'  to transfer from and transfer to elements
#                 and 'Active' to '0'
#  Case 2 : measure element 'Review status' = 'إرجاع الطلب'
#            1- process change security of the element ( from and to ) to read for the
#                group 'Cognos/Finance_Approval'  
#            2- process change security of the element ( from and to ) to write for the
#                Entry department 
#             3- update the status to 'New' to transfer from and transfer to elements
#             4- process will change the measure value 'Creator Status' to 'إدخال بيانات'
#                 Change the measure value 'Review Status' to ''
#                 Change the measure value 'Digital approve' to ''
#  Case 3 : measure element 'Review status' = 'رفض'
#            1- process change security of the element ( from and to ) to for the
#                group 'Cognos/Finance_Approval'  
#             2- update the status to 'Rejected' to transfer from and transfer to elements
#                and Active to 0
#             Deleted----> 3- Change elements wieght to 0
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

If ( DimIX ( 'Department' , sDepartment ) = 0 );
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

sReviewStatus = CellGetS ( sCubeTransfer , sTransferFrom , 'Director of government budgets department' );

If ( sReviewStatus @=  'موافقة' );

#============================================================================
#     Step 1: Change security of sTransferFrom and sTransferTo  to read for the group
#     'Cognos/Finance_Approval'

CELLPUTS('موافقة' , 'Budget Transfers', sTransferFrom, 'Approval status');
CELLPUTS('موافقة' , 'Budget Transfers', sTransferTo, 'Approval status');


CELLPUTS('موافقة' , 'Budget Transfers', sTransferFrom, 'General manager approval');
CELLPUTS('موافقة' , 'Budget Transfers', sTransferTo, 'General manager approval');

sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/Finance_Approval' );

ElementSecurityPut ( 'Read' , sTansferDim , sTransferFrom , sGroupName );
ElementSecurityPut ( 'Read' , sTansferDim , sTransferTo , sGroupName );

#============================================================================
#     Step 2: Update the status to 'Finance'  to sTransferFrom and sTransferTo elements

AttrPutS( 'Closed' , sTansferDim , sTransferFrom , 'Status' );
AttrPutS( 'Closed' , sTansferDim , sTransferTo , 'Status' );

AttrPutS( '0' , sTansferDim , sTransferFrom , 'Active' );
AttrPutS( '0' , sTansferDim , sTransferTo , 'Active' );



#========================EDITED BY RAQUEEN ON 02022020====================================================
#   Step 3: Change the weight to 0

#DimensionElementComponentDeleteDirect ( sTansferDim , 'Transfers' , sTransferFrom );
#DimensionElementComponentDeleteDirect ( sTansferDim , 'Transfers' , sTransferTo );

#DimensionElementComponentAddDirect ( sTansferDim , 'Transfers' , sTransferFrom , -1 );
#DimensionElementComponentAddDirect ( sTansferDim , 'Transfers' , sTransferTo , 1 );


IF ( SUBST (pTransferFrom, 1,4) @= '2019');

#DimensionElementComponentAddDirect ( sTansferDim , '2019 Transfer From' , sTransferFrom , 1 );
#DimensionElementComponentAddDirect ( sTansferDim , '2019 Transfer To' , sTransferTo , 1 );

#Elseif( SUBST (pTransferFrom, 1,4) @= '2020');

#DimensionElementComponentAddDirect ( sTansferDim , '2020 Transfer From' , sTransferFrom , 1 );
#DimensionElementComponentAddDirect ( sTansferDim , '2020 Transfer To' , sTransferTo , 1 );

#Elseif( SUBST (pTransferFrom, 1,4) @= '2021');

#DimensionElementComponentAddDirect ( sTansferDim , '2021 Transfer From' , sTransferFrom , 1 );
#DimensionElementComponentAddDirect ( sTansferDim , '2021 Transfer To' , sTransferTo , 1 );

#Elseif( SUBST (pTransferFrom, 1,4) @= '2022');

#DimensionElementComponentAddDirect ( sTansferDim , '2022 Transfer From' , sTransferFrom , 1 );
#DimensionElementComponentAddDirect ( sTansferDim , '2022 Transfer To' , sTransferTo , 1 );

Endif;

ElseIf ( sReviewStatus @=  'إرجاع الطلب' );

#============================================================================
#   Step 1: Change security of the elements sTransferFrom and sTransferTo to 'Read' for the group
#               'Cognos/Finance_Approval' 

sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/Finance_Approval' );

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
#                and Active to 0

AttrPutS( 'New' , sTansferDim , sTransferFrom , 'Status' );
AttrPutS( 'New' , sTansferDim , sTransferTo , 'Status' );

#=============================================================================
#   Step 4: Change the measure value 'Creator Status' to 'إدخال بيانات'
#               Change the measure value 'Review Status' to ''
#               Change the measure value 'Digital approve' to ''

CellPutS (  'إدخال بيانات' , sCubeTransfer , sTransferFrom , 'Creator Status' );
CellPutS (  '' , sCubeTransfer , sTransferFrom , 'Review Status' );
CellPutS (  '' , sCubeTransfer , sTransferFrom , 'Digital approve' );
CellPutS (  '' , sCubeTransfer , sTransferFrom , 'Administration Approval' );
CellPutS (  '' , sCubeTransfer , sTransferFrom , 'Director of Department' );
CellPutS (  '' , sCubeTransfer , sTransferFrom , 'Government budget department approval' );


#===========================================================================
#                                                                                                                                                      ||
#                 Case 2 :   Measure element 'Review status' = 'رفض'                                                     ||
#                                                                                                                                                      ||
#===========================================================================

ElseIf ( sReviewStatus @=  'رفض' );

#============================================================================
#   Step 1: Change security of the elements sTransferFrom and sTransferTo to 'Read' for the group
#               'Cognos/Finance_Approval' 

sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/Finance_Approval' );

ElementSecurityPut ( 'Read' , sTansferDim , sTransferFrom , sGroupName );
ElementSecurityPut ( 'Read' , sTansferDim , sTransferTo , sGroupName );

#=============================================================================
#   Step 2: Update the status to 'New' for the elements sTransferFrom and sTransferTo

AttrPutS( 'Rejected' , sTansferDim , sTransferFrom , 'Status' );
AttrPutS( 'Rejected' , sTansferDim , sTransferTo , 'Status' );

#=============================================================================
#   Step 3: Change the weight to 0

#DimensionElementComponentDeleteDirect ( sTansferDim , 'Transfers' , sTransferFrom );
#DimensionElementComponentDeleteDirect ( sTansferDim , 'Transfers' , sTransferTo );

#DimensionElementComponentAddDirect ( sTansferDim , 'Transfers' , sTransferFrom , 0 );
#DimensionElementComponentAddDirect ( sTansferDim , 'Transfers' , sTransferTo , 0 );

#===========================================================================
#                                                                                                                                                      ||
#                 Case 2 :   Measure element 'Review status' = 'رفع التوصية'                                    ||
#                                                                                                                                                      ||
#===========================================================================

ElseIf ( sReviewStatus @=  'رفع التوصية' );

#============================================================================
#   Step 1: Change security of the elements sTransferFrom and sTransferTo to 'Read' for the group
#               'Cognos/Finance_Approval' 

sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/Finance_Approval' );

ElementSecurityPut ( 'WRITE' , sTansferDim , sTransferFrom , sGroupName );
ElementSecurityPut ( 'WRITE' , sTansferDim , sTransferTo , sGroupName );


#=============================================================================
#   Step 3: Update the status to 'New' for the elements sTransferFrom and sTransferTo
#                and Active to 0

AttrPutS( 'General Director' , sTansferDim , sTransferFrom , 'Status' );
AttrPutS( 'General Director' , sTansferDim , sTransferTo , 'Status' );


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
