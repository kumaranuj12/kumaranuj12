601,100
602,"IFS.Transfer.Calculate New Adjustment Budget"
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
572,181

#****Begin: Generated Statements***
#****End: Generated Statements****


#=================================================
#   Process Description:
#      
#       to calculate the values for Additional Budget
#          Total budget
#          Available budget
#          Transfers percentage
#      for   (ADD ) directions
#
#--------------------------------------------------------------------------------------------------
#
#   Auther:Ahmed reda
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

  # Set debug file name
  sDebugFile = cDebugFile | 'Prolog.debug';

  # Log start time
  AsciiOutput( sDebugFile, 'Process Started: ' | TimSt( Now, '\d-\m-\Y \h:\i:\s' ) );


#===================
# Initialization


sCubeTransfer = 'Adjustment Budget Transfer';
sSourceCube = 'Budget Transfer Details Adjustment';

sTansferDim = 'Adjustment Transfer';

# Get department from header cube rather that Element attribute
sDepartment = AttrS( 'Adjustment Transfer' , pAdjustmentBudget, 'Department' );
sProgram = CellGetS ( sCubeTransfer , pAdjustmentBudget, 'Program' );
#sDepartment = SubSt ( DimensionElementPrincipalName ( 'Operation Program' , sProgram ) , 1 , 4 );

TransferYear = CellGetS('cGeneral Settings', 'Current Year','Value');

sYear = SubSt ( pAdjustmentBudget, 1 , 4 );

sAdjustmentBudget = DimensionElementPrincipalName( sTansferDim , pAdjustmentBudget );
nAdjustmentValue  = CellGetN ( sCubeTransfer , sAdjustmentBudget , 'TransferValue' );
ErrorCount = 0;

#===================
# Validate parameters

If ( DimIX ( sTansferDim , sAdjustmentBudget ) = 0 % AttrS ( sTansferDim ,sAdjustmentBudget , 'Direction'  ) @<> 'ADJ' );
   sMessage = 'Invalid transfer from element: ' | sAdjustmentBudget ;
  AsciiOutput( sDebugFile, sMessage );
 ErrorCount = ErrorCount + 1;
EndIf;

If ( ErrorCount > 0 );
  ProcessQuit;
EndIf;


#=================================================================
#  Calculate Transfers percentage
# Considering Expenditure budget are in 'Budget Report' Cube

sMeasure = 'Transfers percentage' ;

sExpenditureCube = 'Budget Report' ;

# Read department expenditure approved budget 
nExpenditureApprovedBudget = CellGetN ( sExpenditureCube , 'Dep - ' | sDepartment , sYear , 'All Accounts' , 'Budget' , 'Value' );

# Read total aprroved transfers for the department
sDimName = 'Adjustment Transfer';
nApprovedTransfers = 0;

nDimSize = DIMSIZ ( sDimName );

#While ( nDimSize > 0 );  
#   sTransferElement = DimNM ( sDimName , nDimSize );
#   If ( AttrS ( sDimName , sTransferElement , 'Direction' ) @= 'ADJ' );
#          sApproval = ATTRS ( 'Transfer' , sTransferElement , 'Status' );
#          sElDepartment = ATTRS ( sDimName , sTransferElement , 'Department' );
#          If ( sApproval @= 'Closed' & sELDepartment @= sDepartment );
#              nApprovedTransfers = nApprovedTransfers + CellGetN ( sCubeTransfer , sTransferElement , 'TransferValue' );
#         EndIf;
#  EndIf;
#  nDimSize = nDimSize - 1;
#End;

#nTotalTransfers = nApprovedTransfers + nAdditionalValue ;

#nTransferPrecentage = nTotalTransfers \ nExpenditureApprovedBudget ;

#########################################################################
While ( nDimSize > 0 );  
   sTransferElement = DimNM ( sDimName , nDimSize );
   If ( AttrS ( sDimName , sTransferElement , 'Direction' ) @= 'ADJ'  &  SUBST(sTransferElement,1,4) @= TransferYear );
          sApproval = ATTRS ( 'Adjustment Transfer' , sTransferElement , 'Status' );
          sElDepartment = ATTRS ( sDimName , sTransferElement , 'Department' );
          If ( sApproval @= 'Closed' & sELDepartment @= sDepartment &  SUBST(sTransferElement,1,4) @= TransferYear );
              nApprovedTransfers = nApprovedTransfers + CellGetN ( sCubeTransfer , sTransferElement , 'TransferValue' );
         EndIf;
  EndIf;
  nDimSize = nDimSize - 1;
End;

nTotalTransfers = nApprovedTransfers + nAdjustmentValue ;

nTransferPrecentage = nTotalTransfers \ nExpenditureApprovedBudget ;

##################################################################

#EDITED ON 12-12-2019

IF(CellIsUpdateable(  sCubeTransfer , sAdjustmentBudget , sMeasure  )=1);

CellPutN ( nTransferPrecentage , sCubeTransfer , sAdjustmentBudget , sMeasure ); 

ENDIF;



#=============================================================================
# Calculate Total Budget for program
# Total budget = Total transfers + current request
# Where total transfer is the final budget 
# considering other accepted requests

TotalAdjustmentBudget = CELLGETN ( 'Budget Transfer Details Adjustment' , 'Adjustment Transfers','ALL Accounts' , CELLGETS ( sCubeTransfer , sAdjustmentBudget , 'Program' ) , 'Total Year' , SubSt ( sAdjustmentBudget , 1 , 4 ),  'Accrual Value') 
                                 +  CELLGETN ( sCubeTransfer , sAdjustmentBudget , 'Transfer Value' );

#EDITED ON 12-12-2019

IF(CellIsUpdateable(   sCubeTransfer , sAdjustmentBudget , 'Total Budget'  )=1);

CellPutN ( TotalAdjustmentBudget , sCubeTransfer , sAdjustmentBudget , 'Total Budget' );

ENDIF;

#=================================================================================
# Calculate Avaible budget
# By program
# Available budget = Total transfers - Actual

#IF (  ATTRS ( 'Program' , CELLGETS('Budget Transfers',sAdjustmentBudget,'Program') , 'Program Type' ) @= 'عملية تشغيلية' );
#                             AvailableBudget = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program' ) , 'Total Year' , SubSt ( sAdditionalBudget , 1 , 4 ), 'Transfers', 'Value') 
#                                                                             -   CELLGETN( 'Budget Total', CELLGETS('Budget Transfers',sAdditionalBudget,'Program') , SubSt ( sAdditionalBudget , 1 , 4 ),'Total Year','All Accounts' , 'Cash', 'Actual', 'Value') ;
#ELSE;   
#                             AvailableBudget = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program' ) , 'Total Year' , SubSt ( sAdditionalBudget , 1 , 4 ), 'Transfers', 'Value') 
#                                                                            -  CELLGETN( 'Initiatives Budget' , CELLGETS('Budget Transfers', sAdditionalBudget , 'Program') , 'All Accounts' , 'Actual' , SubSt ( sAdditionalBudget , 1 , 4 ) ,'Total Year','Cash');
#ENDIF;


   AvailableBudget = CELLGETN('Adjustment Budget Transfer', pAdjustmentBudget, 'Total budget')
                                                 -   CELLGETN( 'Financial Performance', CELLGETS('Adjustment Budget Transfer',sAdjustmentBudget,'Program') , SubSt (sAdjustmentBudget , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;
                                                     


#EDITED ON 12-12-2019

IF(CellIsUpdateable(  sCubeTransfer , sAdjustmentBudget , 'Available budget'  )=1);

CellPutN ( AvailableBudget , sCubeTransfer , sAdjustmentBudget , 'Available budget' );

ENDIF;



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
1217,0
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
