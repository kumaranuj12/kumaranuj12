601,100
602,"New.AJ.Additional.Budget.Confirm.New"
562,"NULL"
586,
585,
564,
565,"xV;8JTaQDzzdT9rp]u\Lrgl;aTW<:p\BtanjupMr8H?GC^>tvW:5lMXH0JKqsRu_<aHK_qV2X>64>suC\^[K5udfdejxE>@h52[3W507[ucro\0Z4XU7M8=i0119yH@8qJfuScUoyQGSM9iOkQDnCjQ:SmzDo?hgd:c`Fwp]jm^7HD5sOh?9fS0`6UusZ65Mlt=\l^dp"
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
pTransferFrom
561,1
2
590,1
pTransferFrom,"2022 - 1001 - 6 ADD"
637,1
pTransferFrom,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,117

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

sDepartment = AttrS ( 'Transfer' , pTransferFrom , 'Department');

  # Set debug file name
  sDebugFile = cDebugFile | 'Prolog.debug';

  # Log start time
  AsciiOutput( sDebugFile, 'Process Started: ' | TimSt( Now, '\d-\m-\Y \h:\i:\s' ) );

ErrorCount = 0;

#===================
# Validate parameters

If ( DimIX ( sTansferDim , sTransferFrom ) = 0 % AttrS ( sTansferDim , sTransferFrom , 'Direction'  ) @<> 'ADD' );
   sMessage = 'Invalid transfer from element: ' | sTransferFrom ;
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


#============================================================================
#     Step 2: Update the status to 'Review' to sTransferFrom and sTransferTo elements

sAttrValue = 'Review' ;

AttrPutS( sAttrValue , sTansferDim , sTransferFrom , 'Status' );


#============================================================================
#      Step 3:  Add 'Read' to 'Cognos/Digital_Approval' group if the program is digital

# Get source progam and destination program
sProgramSource = CellGets ( sCubeTransfer , sTransferFrom , 'Program' );


If ( AttrS ( 'Operation Program' , sProgramSource , 'Digital' ) @= 'رقمية'  );
         sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/Digital_Approval' );
        ElementSecurityPut ( 'Read' , sTansferDim , sTransferFrom , sGroupName );

EndIf;

#============================================================================
#     Step 4: Add security 'Write' to 'Cognos/' sDepartment '_Review' group

sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/' | sDepartment | '_Review' );

ElementSecurityPut ( 'Write' , sTansferDim , sTransferFrom , sGroupName );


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
