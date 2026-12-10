601,100
602,"IFS.Transfer.CalculateHeader"
562,"NULL"
586,
585,
564,
565,"xsss_=ZI]pYc1I1a_G3WVQQ?ac9cWJ]ata8xdkg<Ne5stVT_c6AZzyY>gDgWFJY8Nf>i<HzQ\z=c54teE1_V]Fe[;Z2HjS?\G77LGI6B2D^Z81CxpFxxXI[jlNN=jtz=`nHoofb15A`e17`<Y1bvtcRRKrw>_eJsh`eJQ^u`ho0NBM0L>EcK7:W0MR55`Juy3;RX>AiT"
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
572,285

#****Begin: Generated Statements***
#****End: Generated Statements****


#=================================================
#   Process Description:
#      
#       to calculate the values for transfer request header
#          Approved budget
#          Total budget
#          Available budget
#          Transfers percentage
#      for both directions ( from - to )
#
#--------------------------------------------------------------------------------------------------
#
#   Auther: Muhammad Eissa
#
#   Date: 10 August 2018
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

# Get department from header cube rather than Element attribute
sDepartment = AttrS( 'Transfer' , pTransferFrom , 'Department' );
sProgram = CellGetS ( sCubeTransfer , pTransferFrom, 'Program' );
#sDepartment = SubSt ( DimensionElementPrincipalName ( 'Operation Program' , sProgram ) , 1 , 4 );

TransferYear = CellGetS('cGeneral Settings', 'Current Year','Value');
sYear = SubSt ( pTransferFrom , 1 , 4 );

sTransferFrom = DimensionElementPrincipalName( sTansferDim , pTransferFrom );
sTransferTo = DimensionElementPrincipalName( sTansferDim , pTransferto );

ErrorCount = 0;

#===================
# Validate parameters

If ( DimIX ( sTansferDim , sTransferFrom ) = 0 % AttrS ( sTansferDim , sTransferFrom , 'Direction'  ) @<> 'From' );
  sMessage = 'Invalid transfer from element: ' | sTransferFrom ;
  AsciiOutput( sDebugFile, sMessage );
  ErrorCount = ErrorCount + 1;
EndIf;

If ( DimIX ( sTansferDim , sTransferTo) = 0 % AttrS ( sTansferDim , sTransferTo , 'Direction'  ) @<> 'To' );
   sMessage = 'Invalid transfer to element: ' | sTransferTo ;
  AsciiOutput( sDebugFile, sMessage );
  ErrorCount = ErrorCount + 1;
EndIf;

If ( ErrorCount > 0 );
  ProcessQuit;
EndIf;

#------------------------

nTransferValue = CellGetN ( sCubeTransfer , sTransferFrom , 'Transfer value' );

#------------------------------


#=================================================================
#  Calculate Transfers percentage
# Considering Expenditure budget are in 'Budget Report' Cube

sMeasure = 'Transfers percentage' ;

sExpenditureCube = 'Budget Report' ;

# Read department expenditure approved budget 
nExpenditureApprovedBudget = CellGetN ( sExpenditureCube , 'Dep - ' | sDepartment , sYear , 'All Accounts' , 'Budget' , 'Value' );

# Read total approved transfers for the department
sDimName = 'Transfer';
nApprovedTransfers = 0;

nDimSize = DIMSIZ ( sDimName );

#While ( nDimSize > 0 );  
#   sTransferElement = DimNM ( sDimName , nDimSize );
#   If ( AttrS ( sDimName , sTransferElement , 'Direction' ) @= 'From' );
#          sApproval = ATTRS ( 'Transfer' , sTransferElement , 'Status' );
#          sELDepartment = ATTRS ( sDimName , sTransferElement , 'Department' );
#          If ( sApproval @= 'Closed' & sELDepartment @= sDepartment );
#              nApprovedTransfers = nApprovedTransfers + CellGetN ( sCubeTransfer , sTransferElement , 'TransferValue' );
#          EndIf;
#   EndIf;
#   nDimSize = nDimSize - 1;
#End;

#nTotalTransfers = nApprovedTransfers + nTransferValue ;

#nTransferPrecentage = nTotalTransfers \ nExpenditureApprovedBudget ;

############################################################################################
#edited by raqueen on 19010202

While ( nDimSize > 0 );  
   sTransferElement = DimNM ( sDimName , nDimSize );
   If  ( AttrS ( sDimName , sTransferElement , 'Direction' ) @= 'From'  &  SUBST(sTransferElement,1,4) @= TransferYear );
          sApproval = ATTRS ( 'Transfer' , sTransferElement , 'Status' );
          sELDepartment = ATTRS ( sDimName , sTransferElement , 'Department' );
          If ( sApproval @= 'Closed' & sELDepartment @= sDepartment  &   SUBST(sTransferElement,1,4) @=TransferYear );
              nApprovedTransfers = nApprovedTransfers + CellGetN ( sCubeTransfer , sTransferElement , 'TransferValue' );
          EndIf;
   EndIf;
   nDimSize = nDimSize - 1;
End;




nTotalTransfers = nApprovedTransfers + nTransferValue ;


nTransferPrecentage = nTotalTransfers \ nExpenditureApprovedBudget ;

########################################################


#EDITED  ON 12-12-2019

IF(CellIsUpdateable(sCubeTransfer , sTransferFrom , sMeasure)=1);

CellPutN ( nTransferPrecentage , sCubeTransfer , sTransferFrom , sMeasure );

ENDIF;


IF(CellIsUpdateable(sCubeTransfer , sTransferTo , sMeasure)=1);

CellPutN ( nTransferPrecentage , sCubeTransfer , sTransferTo , sMeasure );
 
ENDIF;

#=====================================================================
# Calculate Total Budget for program
# Total budget = Total transfers + current request
# Where total transfer is the final budget 
# considering other accepted requests

sProgramFrom = DimensionElementPrincipalName ( 'Program' , CELLGETS ( sCubeTransfer , sTransferFrom , 'Program' ));
sProgramTo = DimensionElementPrincipalName ( 'Program' , CELLGETS ( sCubeTransfer , sTransferTo , 'Program' ));

# Log programs
 AsciiOutput( sDebugFile, ' From Program' , sProgramFrom );
 AsciiOutput( sDebugFile, ' To Program' , sProgramTo );

If ( sProgramFrom @= sProgramTo );

    TotalTransfersFrom = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramFrom , 'Total Year' , SubSt ( sTransferFrom , 1 , 4 ), 'Transfers', 'Value') ;
    TotalTransfersTo = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramTo , 'Total Year' , SubSt ( sTransferTo , 1 , 4 ), 'Transfers', 'Value') ;

Else ;
     TotalTransfersFrom = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramFrom , 'Total Year' , SubSt ( sTransferFrom , 1 , 4 ), 'Transfers', 'Value') 
                                 -  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value' );
      TotalTransfersTo = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramTo , 'Total Year' , SubSt ( sTransferTo , 1 , 4 ), 'Transfers', 'Value') 
                                 +  CELLGETN ( sCubeTransfer , sTransferTo , 'Transfer Value' );
                                   
EndIf;


#EDITED  ON 12-12-2019

IF(CellIsUpdateable( sCubeTransfer , sTransferFrom , 'Total Budget')=1);

CellPutN ( TotalTransfersFrom , sCubeTransfer , sTransferFrom , 'Total Budget' );

ENDIF;


IF(CellIsUpdateable( sCubeTransfer , sTransferTo , 'Total Budget' )=1);

CellPutN ( TotalTransfersTo , sCubeTransfer , sTransferTo , 'Total Budget' );

ENDIF;


#============================================

#0019


#NewNodeTransfersTo = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramTo , 'Total Year' , SubSt ( sTransferTo , 1 , 4 ), '2019 - 0101 - 1 To', 'Value') 
#                                 +  CELLGETN ( sCubeTransfer , sTransferTo , 'Transfer Value' );

#CellPutN ( NewNodeTransfersTo , sCubeTransfer , '2019 - 0101 - 1 To' , 'Total Budget' );


#=============================================

#====================================================================
# Calculate Avaible budget
# By program
# Available budget = Total transfers - Actual

#IF (  ATTRS ( 'Program' , sProgramFrom , 'Program Type' ) @= 'عملية تشغيلية' );
#                             AvailableBudgetFrom = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramFrom , 'Total Year' , SubSt ( sTransferFrom , 1 , 4 ), 'Transfers', 'Value') 
#                                                                             -   CELLGETN( 'Budget Total', sProgramFrom , SubSt ( sTransferFrom , 1 , 4 ),'Total Year','All Accounts' , 'Cash', 'Actual', 'Value') ;
#ELSE;   
#                             AvailableBudgetFrom = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramFrom , 'Total Year' , SubSt ( sTransferFrom , 1 , 4 ), 'Transfers', 'Value') 
#                                                                            -  CELLGETN( 'Initiatives Budget' , sProgramFrom , 'All Accounts' , 'Actual' , SubSt ( sTransferFrom , 1 , 4 ) ,'Total Year','Cash');
#ENDIF;





#IF (  ATTRS ( 'Program' , sProgramTo , 'Program Type' ) @= 'عملية تشغيلية' );
#                             AvailableBudgetTo = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramTo , 'Total Year' , SubSt ( sTransferTo , 1 , 4 ), 'Transfers', 'Value') 
#                                                                             -   CELLGETN( 'Budget Total', sProgramTo , SubSt ( sTransferTo , 1 , 4 ),'Total Year','All Accounts' , 'Cash', 'Actual', 'Value') ;
#ELSE;   
#                             AvailableBudgetTo= CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramTo , 'Total Year' , SubSt ( sTransferTo , 1 , 4 ), 'Transfers', 'Value') 
#                                                                            -  CELLGETN( 'Initiatives Budget' , sProgramTo , 'All Accounts' , 'Actual' , SubSt ( sTransferTo , 1 , 4 ) ,'Total Year','Cash');
#ENDIF;



    AvailableBudgetFrom = CELLGETN('Budget Transfers', pTransferFrom, 'Total budget')
                                              -   CELLGETN( 'Financial Performance', sProgramFrom , SubSt ( sTransferFrom , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;


   AvailableBudgetTo= CELLGETN('Budget Transfers', pTransferTo, 'Total budget')
                                            -   CELLGETN( 'Financial Performance', sProgramTo , SubSt ( sTransferTo  , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;



#EDITED ON 12-12-2019

IF(CellIsUpdateable(  sCubeTransfer , sTransferFrom , 'Available budget'  )=1);

CellPutN ( AvailableBudgetFrom , sCubeTransfer , sTransferFrom , 'Available budget' );

ENDIF;


IF(CellIsUpdateable(  sCubeTransfer , sTransferTo , 'Available budget'  )=1);

CellPutN ( AvailableBudgetTo , sCubeTransfer , sTransferTo , 'Available budget' );

ENDIF;


#=============================================================
# 0101 - 0019 Issue


#IF (  ATTRS ( 'Program' , sProgramTo , 'Program Type' ) @= 'عملية تشغيلية' );
#                             AvailableBudgetToNewNode = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramTo , 'Total Year' , SubSt ( sTransferTo , 1 , 4 ), '2019 - 0101 - 1 To', 'Value') 
#                                                                             -   CELLGETN( 'Budget Total', sProgramTo , SubSt ( sTransferTo , 1 , 4 ),'Total Year','All Accounts' , 'Cash', 'Actual', 'Value') ;
#ELSE;   
#                             AvailableBudgetToNewNode= CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramTo , 'Total Year' , SubSt ( sTransferTo , 1 , 4 ), '2019 - 0101 - 1 To', 'Value') 
#                                                                            -  CELLGETN( 'Initiatives Budget' , sProgramTo , 'All Accounts' , 'Actual' , SubSt ( sTransferTo , 1 , 4 ) ,'Total Year','Cash');
#ENDIF;

#CellPutN ( AvailableBudgetToNewNode , sCubeTransfer , '2019 - 0101 - 1 To' , 'Available budget' );




#==============================================================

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
