601,100
602,"AJ.Transfer.Confirm.New.New.Requirement"
562,"NULL"
586,
585,
564,
565,"aaLI3emrb?MiLv\0<1NhPdZ65oI99emmgpWmB8PXAg3Ocxx=IqhLCW_SX0j<IAzvnk\YD\iJ4D`Cz[FektpWND2@Boa[uihg[EblST<\v_aNcTxVCmF@yZh:@s3Sk_xEfZANOtBLPLMph66[p7vo[@3bi?8IT;YX5O?k<arg44Cd@^2bBoS0hoFuM96kPBNH;3@w;Mj`"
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
572,122

#****Begin: Generated Statements***
#****End: Generated Statements****


#=================================================
#   Process Description:
#      process called by 'IFS.Transfer.Confirm if status is new for the from
#      element and  value 'creator status' is 'رفع الطلب'
#  Actions:                                                          
#            1- process change security of the element ( from and to ) to read for the
#            entry department group
#             2- update the status to 'Review' to transfer from and transfer to elements
#             3- process will add read to digital approval group if the program is digital
#             4- process will add security write to department review group
#
#--------------------------------------------------------------------------------------------------
#
#   Auther: Muhammad Eissa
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

#============================================================================
#     Step 1: Change security of sTransferFrom and sTransferTo  to read for the group
#     'Cognos/' sDepartment '_Entry'

sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/' | sDepartment | '_Entry' );

ElementSecurityPut ( 'Read' , sTansferDim , sTransferFrom , sGroupName );
ElementSecurityPut ( 'Read' , sTansferDim , sTransferTo , sGroupName );

#============================================================================
#     Step 2: Update the status to 'Review' to sTransferFrom and sTransferTo elements

sAttrValue = 'Review' ;

AttrPutS( sAttrValue , sTansferDim , sTransferFrom , 'Status' );
AttrPutS( sAttrValue , sTansferDim , sTransferTo , 'Status' );

#============================================================================
#      Step 3:  Add 'Read' to 'Cognos/Digital_Approval' group if the program is digital

# Get source progam and destination program
sProgramSource = CellGets ( sCubeTransfer , sTransferFrom , 'Program' );
sProgramDestination = CellGets ( sCubeTransfer, sTransferTo , 'Program' );

If ( AttrS ( 'Operation Program' , sProgramSource , 'Digital' ) @= 'رقمية' % AttrS ( 'Operation Program' , sProgramDestination , 'Digital' ) @= 'رقمية' );
         sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/Digital_Approval' );
        ElementSecurityPut ( 'Read' , sTansferDim , sTransferFrom , sGroupName );
        ElementSecurityPut ( 'Read' , sTansferDim , sTransferTo , sGroupName );
EndIf;

#============================================================================
#     Step 4: Add security 'Write' to 'Cognos/' sDepartment '_Review' group

sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/' | sDepartment | '_Review' );

ElementSecurityPut ( 'Write' , sTansferDim , sTransferFrom , sGroupName );
ElementSecurityPut ( 'Write' , sTansferDim , sTransferTo , sGroupName );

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
