601,100
602,"IFS.Transfer.Confirm New Adjustment Budget.New"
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
572,117

#****Begin: Generated Statements***
#****End: Generated Statements****


#=================================================
#   Process Description:
#      process called by 'IFS.Transfer.Confirm additional budget  if status is new for the from
#      element and  value 'creator status' is 'رفع الطلب'
#  Actions:                                                          
#            1- process change security of the element ( ADD ) to read for the
#            entry department group
#             2- update the status to 'Review' 
#             3- process will add read to digital approval group if the program is digital
#             4- process will add security write to department review group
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

sCubeTransfer = 'Adjustment Budget Transfer';
sSourceCube = 'Budget Transfer Details Adjustment';

sTansferDim = 'Adjustment Transfer';
sYearDim = 'Year';
sDepartmentDim = 'Department';

sAdjustmentBudget = DimensionElementPrincipalName( sTansferDim ,pAdjustmentBudget );
sDepartment = AttrS ( 'Adjustment Transfer' ,pAdjustmentBudget , 'Department');

  # Set debug file name
  sDebugFile = cDebugFile | 'Prolog.debug';

  # Log start time
  AsciiOutput( sDebugFile, 'Process Started: ' | TimSt( Now, '\d-\m-\Y \h:\i:\s' ) );

ErrorCount = 0;

#===================
# Validate parameters

If ( DimIX ( sTansferDim , sAdjustmentBudget  ) = 0 % AttrS ( sTansferDim , sAdjustmentBudget  , 'Direction'  ) @<> 'ADJ' );
   sMessage = 'Invalid transfer from element: ' | sAdjustmentBudget  ;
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
#     Step 1: Change security of  sAddjustmeng Budget   to read for the group
#     'Cognos/' sDepartment '_Entry'

sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/' | sDepartment | '_Entry' );

ElementSecurityPut ( 'Read' , sTansferDim , sAdjustmentBudget  , sGroupName );


#============================================================================
#     Step 2: Update the status to 'Review' to sAdjustmentBudget  elements

sAttrValue = 'Review' ;

AttrPutS( sAttrValue , sTansferDim , sAdjustmentBudget  , 'Status' );


#============================================================================
#      Step 3:  Add 'Read' to 'Cognos/Digital_Approval' group if the program is digital

# Get  program
sProgram = CellGets ( sCubeTransfer , sAdjustmentBudget  , 'Program' );


If ( AttrS ( 'Operation Program' , sProgram , 'Digital' ) @= 'رقمية' );
         sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/Digital_Approval' );
        ElementSecurityPut ( 'Read' , sTansferDim , sAdjustmentBudget  , sGroupName );
       
EndIf;

#============================================================================
#     Step 4: Add security 'Write' to 'Cognos/' sDepartment '_Review' group

sGroupName = DimensionElementPrincipalName ( '}Groups' , 'Cognos/' | sDepartment | '_Review' );

ElementSecurityPut ( 'Write' , sTansferDim , sAdjustmentBudget  , sGroupName );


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
