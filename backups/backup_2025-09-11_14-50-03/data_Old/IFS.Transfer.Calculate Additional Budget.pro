601,100
602,"IFS.Transfer.Calculate Additional Budget"
562,"NULL"
586,
585,
564,
565,"kdK>=kym\3Ca<v2vZADm6qelyWydA8MD8AEoIv5IEG4RjDNchINW5UfOt4sMik>dN35iwgdfmC;rNdbU8Lw?Jf5XWlRZ>8yv9E7dsGHG>MwcNCgY4d[>`^HWZ?cTV0d:S]]XrxJHLyQRLu2wVTUXV6_Vo5pe0^UEiM1avSIX9@c[Bvub=J22rnE=up`yzE8o:5lAt[SA"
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
572,180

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

sCubeTransfer = 'Budget Transfers';
sSourceCube = 'Budget Transfer Details Accrual';

sTansferDim = 'Transfer';

# Get department from header cube rather that Element attribute
sDepartment = AttrS( 'Transfer' , pAdditionalBudget, 'Department' );
sProgram = CellGetS ( sCubeTransfer , pAdditionalBudget, 'Program' );
#sDepartment = SubSt ( DimensionElementPrincipalName ( 'Operation Program' , sProgram ) , 1 , 4 );

TransferYear = CellGetS('cGeneral Settings', 'Current Year','Value');

sYear = SubSt ( pAdditionalBudget, 1 , 4 );

sAdditionalBudget = DimensionElementPrincipalName( sTansferDim , pAdditionalBudget );
nAdditionalValue  = CellGetN ( sCubeTransfer , sAdditionalBudget , 'TransferValue' );
ErrorCount = 0;

#===================
# Validate parameters

If ( DimIX ( sTansferDim , sAdditionalBudget ) = 0 % AttrS ( sTansferDim ,sAdditionalBudget , 'Direction'  ) @<> 'ADD' );
   sMessage = 'Invalid transfer from element: ' | sAdditionalBudget ;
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
sDimName = 'Transfer';
nApprovedTransfers = 0;

nDimSize = DIMSIZ ( sDimName );

#While ( nDimSize > 0 );  
#   sTransferElement = DimNM ( sDimName , nDimSize );
#   If ( AttrS ( sDimName , sTransferElement , 'Direction' ) @= 'ADD' );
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
   If ( AttrS ( sDimName , sTransferElement , 'Direction' ) @= 'ADD'  &  SUBST(sTransferElement,1,4) @= TransferYear );
          sApproval = ATTRS ( 'Transfer' , sTransferElement , 'Status' );
          sElDepartment = ATTRS ( sDimName , sTransferElement , 'Department' );
          If ( sApproval @= 'Closed' & sELDepartment @= sDepartment &  SUBST(sTransferElement,1,4) @= TransferYear );
              nApprovedTransfers = nApprovedTransfers + CellGetN ( sCubeTransfer , sTransferElement , 'TransferValue' );
         EndIf;
  EndIf;
  nDimSize = nDimSize - 1;
End;

nTotalTransfers = nApprovedTransfers + nAdditionalValue ;

nTransferPrecentage = nTotalTransfers \ nExpenditureApprovedBudget ;

##################################################################

#EDITED ON 12-12-2019

IF(CellIsUpdateable(  sCubeTransfer , sAdditionalBudget , sMeasure  )=1);

CellPutN ( nTransferPrecentage , sCubeTransfer , sAdditionalBudget , sMeasure ); 

ENDIF;



#=============================================================================
# Calculate Total Budget for program
# Total budget = Total transfers + current request
# Where total transfer is the final budget 
# considering other accepted requests

TotalAdditionalBudget = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program' ) , 'Total Year' , SubSt ( sAdditionalBudget , 1 , 4 ), 'Transfers', 'Value') 
                                 +  CELLGETN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value' );

#EDITED ON 12-12-2019

IF(CellIsUpdateable(   sCubeTransfer , sAdditionalBudget , 'Total Budget'  )=1);

CellPutN ( TotalAdditionalBudget , sCubeTransfer , sAdditionalBudget , 'Total Budget' );

ENDIF;

#=================================================================================
# Calculate Avaible budget
# By program
# Available budget = Total transfers - Actual

#IF (  ATTRS ( 'Program' , CELLGETS('Budget Transfers',sAdditionalBudget,'Program') , 'Program Type' ) @= 'عملية تشغيلية' );
#                             AvailableBudget = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program' ) , 'Total Year' , SubSt ( sAdditionalBudget , 1 , 4 ), 'Transfers', 'Value') 
#                                                                             -   CELLGETN( 'Budget Total', CELLGETS('Budget Transfers',sAdditionalBudget,'Program') , SubSt ( sAdditionalBudget , 1 , 4 ),'Total Year','All Accounts' , 'Cash', 'Actual', 'Value') ;
#ELSE;   
#                             AvailableBudget = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program' ) , 'Total Year' , SubSt ( sAdditionalBudget , 1 , 4 ), 'Transfers', 'Value') 
#                                                                            -  CELLGETN( 'Initiatives Budget' , CELLGETS('Budget Transfers', sAdditionalBudget , 'Program') , 'All Accounts' , 'Actual' , SubSt ( sAdditionalBudget , 1 , 4 ) ,'Total Year','Cash');
#ENDIF;


   AvailableBudget = CELLGETN('Budget Transfers', pAdditionalBudget, 'Total budget')
                                                 -   CELLGETN( 'Financial Performance', CELLGETS('Budget Transfers',sAdditionalBudget,'Program') , SubSt (sAdditionalBudget , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;
                                                     


#EDITED ON 12-12-2019

IF(CellIsUpdateable(  sCubeTransfer , sAdditionalBudget , 'Available budget'  )=1);

CellPutN ( AvailableBudget , sCubeTransfer , sAdditionalBudget , 'Available budget' );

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
