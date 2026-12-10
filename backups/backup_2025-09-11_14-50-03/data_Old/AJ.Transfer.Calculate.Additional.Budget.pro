601,100
602,"AJ.Transfer.Calculate.Additional.Budget"
562,"NULL"
586,
585,
564,
565,"rYpZ1pAS:C4<D4B6xXa3IW=CJzPWXHF1hg@x;_lt8CA9zukc=ik<Jb^vHf4rn^pkyf5[edsA??Hrh6sBO53^XWZ_eCD4a\y5v=d;O?paDLs0v:=?M9<RD^ko3ZSFBgy;z<7_O3A2RlCt?fU30`o`s<FNk;Gt@zmPhx]Noh`5DahnaS9?=TO9C0;xYb6e9Q]YEE?lqe7>"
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
pAdditionalBudget,"2022 - 1001 - 4 ADD"
637,1
pAdditionalBudget,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,473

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


sProgram1 = CellGetS ( sCubeTransfer , pAdditionalBudget, 'Program 1' );
sProgram2 = CellGetS ( sCubeTransfer , pAdditionalBudget, 'Program 2' );
sProgram3 = CellGetS ( sCubeTransfer , pAdditionalBudget, 'Program 3' );
sProgram4 = CellGetS ( sCubeTransfer , pAdditionalBudget, 'Program 4' );
sProgram5 = CellGetS ( sCubeTransfer , pAdditionalBudget, 'Program 5' );
sProgram6 = CellGetS ( sCubeTransfer , pAdditionalBudget, 'Program 6' );
sProgram7 = CellGetS ( sCubeTransfer , pAdditionalBudget, 'Program 7' );
sProgram8 = CellGetS ( sCubeTransfer , pAdditionalBudget, 'Program 8' );
sProgram9 = CellGetS ( sCubeTransfer , pAdditionalBudget, 'Program 9' );
sProgram10 = CellGetS ( sCubeTransfer , pAdditionalBudget, 'Program 10' );

TransferYear = CellGetS('cGeneral Settings', 'Current Year','Value');

sYear = SubSt ( pAdditionalBudget, 1 , 4 );

sAdditionalBudget = DimensionElementPrincipalName( sTansferDim , pAdditionalBudget );


nAdditional1 = CellGetN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 1' );
nAdditional2 = CellGetN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 2' );
nAdditional3 = CellGetN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 3' );
nAdditional4 = CellGetN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 4' );
nAdditional5 = CellGetN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 5' );
nAdditional6 = CellGetN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 6' );
nAdditional7 = CellGetN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 7' );
nAdditional8 = CellGetN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 8' );
nAdditional9 = CellGetN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 9' );
nAdditional10 = CellGetN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 10' );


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


#########################################################################
While ( nDimSize > 0 );  
   sTransferElement = DimNM ( sDimName , nDimSize );
   If ( AttrS ( sDimName , sTransferElement , 'Direction' ) @= 'ADD'  &  SUBST(sTransferElement,1,4) @= TransferYear );
          sApproval = ATTRS ( 'Transfer' , sTransferElement , 'Status' );
          sElDepartment = ATTRS ( sDimName , sTransferElement , 'Department' );
          If ( sApproval @= 'Closed' & sELDepartment @= sDepartment &  SUBST(sTransferElement,1,4) @= TransferYear );


              nApprovedTransfers = nApprovedTransfers + CellGetN ( sCubeTransfer , sTransferElement , 'Transfer Value 1' )+
                                                                                      CellGetN ( sCubeTransfer , sTransferElement , 'Transfer Value 2' )+
                                                                                       CellGetN ( sCubeTransfer , sTransferElement , 'Transfer Value 3' )+
                                                                                       CellGetN ( sCubeTransfer , sTransferElement , 'Transfer Value 4' )+
                                                                                       CellGetN ( sCubeTransfer , sTransferElement , 'Transfer Value 5' )+
                                                                                       CellGetN ( sCubeTransfer , sTransferElement , 'Transfer Value 6' )+
                                                                                       CellGetN ( sCubeTransfer , sTransferElement , 'Transfer Value 7' )+
                                                                                       CellGetN ( sCubeTransfer , sTransferElement , 'Transfer Value 8' )+
                                                                                       CellGetN ( sCubeTransfer , sTransferElement , 'Transfer Value 9' )+
                                                                                       CellGetN ( sCubeTransfer , sTransferElement , 'Transfer Value 10' );
         EndIf;
  EndIf;
  nDimSize = nDimSize - 1;
End;

nTotalTransfers = nApprovedTransfers + (nAdditional1+nAdditional2+nAdditional3+nAdditional4+nAdditional5+nAdditional6+nAdditional7+nAdditional8+nAdditional9+nAdditional10 );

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

IF( CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 1' ) @<>'' & CELLGETN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 1' )<> 0);

TotalAdditionalBudget = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 1' ) , 'Total Year' , SubSt ( sAdditionalBudget , 1 , 4 ), 'Transfers', 'Value') 
                                 +  CELLGETN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 1' );
ENDIF;
#EDITED ON 12-12-2019

IF(CellIsUpdateable(   sCubeTransfer , sAdditionalBudget , 'Total Budget 1'  )=1);

CellPutN ( TotalAdditionalBudget , sCubeTransfer , sAdditionalBudget , 'Total Budget 1' );

ENDIF;

###

IF( CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 2' ) @<>'' & CELLGETN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 2' )<> 0);

TotalAdditionalBudget = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 2' ) , 'Total Year' , SubSt ( sAdditionalBudget , 1 , 4 ), 'Transfers', 'Value') 
                                 +  CELLGETN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 2' );
ENDIF;
#EDITED ON 12-12-2019

IF(CellIsUpdateable(   sCubeTransfer , sAdditionalBudget , 'Total Budget 2'  )=1);

CellPutN ( TotalAdditionalBudget , sCubeTransfer , sAdditionalBudget , 'Total Budget 2' );

ENDIF;

###
IF( CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 3' ) @<>'' & CELLGETN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 3' )<> 0);

TotalAdditionalBudget = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 3' ) , 'Total Year' , SubSt ( sAdditionalBudget , 1 , 4 ), 'Transfers', 'Value') 
                                 +  CELLGETN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 3' );
ENDIF;
#EDITED ON 12-12-2019

IF(CellIsUpdateable(   sCubeTransfer , sAdditionalBudget , 'Total Budget 3'  )=1);

CellPutN ( TotalAdditionalBudget , sCubeTransfer , sAdditionalBudget , 'Total Budget 3' );

ENDIF;

###
IF( CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 4' ) @<>'' & CELLGETN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 4' )<> 0);

TotalAdditionalBudget = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 4' ) , 'Total Year' , SubSt ( sAdditionalBudget , 1 , 4 ), 'Transfers', 'Value') 
                                 +  CELLGETN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 4' );
ENDIF;
#EDITED ON 12-12-2019

IF(CellIsUpdateable(   sCubeTransfer , sAdditionalBudget , 'Total Budget 4'  )=1);

CellPutN ( TotalAdditionalBudget , sCubeTransfer , sAdditionalBudget , 'Total Budget 4' );

ENDIF;

###
IF( CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 5' ) @<>'' & CELLGETN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 5' )<> 0);

TotalAdditionalBudget = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 5' ) , 'Total Year' , SubSt ( sAdditionalBudget , 1 , 4 ), 'Transfers', 'Value') 
                                 +  CELLGETN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 5' );
ENDIF;
#EDITED ON 12-12-2019

IF(CellIsUpdateable(   sCubeTransfer , sAdditionalBudget , 'Total Budget 5'  )=1);

CellPutN ( TotalAdditionalBudget , sCubeTransfer , sAdditionalBudget , 'Total Budget 5' );

ENDIF;

###
IF( CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 6' ) @<>'' & CELLGETN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 6' )<> 0);

TotalAdditionalBudget = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 6' ) , 'Total Year' , SubSt ( sAdditionalBudget , 1 , 4 ), 'Transfers', 'Value') 
                                 +  CELLGETN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 6' );
ENDIF;
#EDITED ON 12-12-2019

IF(CellIsUpdateable(   sCubeTransfer , sAdditionalBudget , 'Total Budget 6'  )=1);

CellPutN ( TotalAdditionalBudget , sCubeTransfer , sAdditionalBudget , 'Total Budget 6' );

ENDIF;

###
IF( CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 7' ) @<>'' & CELLGETN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 7' )<> 0);

TotalAdditionalBudget = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 7' ) , 'Total Year' , SubSt ( sAdditionalBudget , 1 , 4 ), 'Transfers', 'Value') 
                                 +  CELLGETN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 7' );
ENDIF;
#EDITED ON 12-12-2019

IF(CellIsUpdateable(   sCubeTransfer , sAdditionalBudget , 'Total Budget 7'  )=1);

CellPutN ( TotalAdditionalBudget , sCubeTransfer , sAdditionalBudget , 'Total Budget 7' );

ENDIF;

###
IF( CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 8' ) @<>'' & CELLGETN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 8' )<> 0);

TotalAdditionalBudget = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 8' ) , 'Total Year' , SubSt ( sAdditionalBudget , 1 , 4 ), 'Transfers', 'Value') 
                                 +  CELLGETN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 8' );
ENDIF;
#EDITED ON 12-12-2019

IF(CellIsUpdateable(   sCubeTransfer , sAdditionalBudget , 'Total Budget 8'  )=1);

CellPutN ( TotalAdditionalBudget , sCubeTransfer , sAdditionalBudget , 'Total Budget 8' );

ENDIF;

###
IF( CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 9' ) @<>'' & CELLGETN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 9' )<> 0);

TotalAdditionalBudget = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 9' ) , 'Total Year' , SubSt ( sAdditionalBudget , 1 , 4 ), 'Transfers', 'Value') 
                                 +  CELLGETN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 9' );
ENDIF;
#EDITED ON 12-12-2019

IF(CellIsUpdateable(   sCubeTransfer , sAdditionalBudget , 'Total Budget 9'  )=1);

CellPutN ( TotalAdditionalBudget , sCubeTransfer , sAdditionalBudget , 'Total Budget 9' );

ENDIF;

###
IF( CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 10' ) @<>'' & CELLGETN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 10' )<> 0);

TotalAdditionalBudget = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 10' ) , 'Total Year' , SubSt ( sAdditionalBudget , 1 , 4 ), 'Transfers', 'Value') 
                                 +  CELLGETN ( sCubeTransfer , sAdditionalBudget , 'Transfer Value 10' );
ENDIF;

#EDITED ON 12-12-2019

IF(CellIsUpdateable(   sCubeTransfer , sAdditionalBudget , 'Total Budget 10'  )=1);

CellPutN ( TotalAdditionalBudget , sCubeTransfer , sAdditionalBudget , 'Total Budget 10' );

ENDIF;




#=================================================================================
# Calculate Avaible budget
# By program
# Available budget = Total transfers - Actual


IF( CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 1' ) @<>'' );

   AvailableBudget1 = CELLGETN('Budget Transfers', pAdditionalBudget, 'Total Budget 1')
                                                 -   CELLGETN( 'Financial Performance', CELLGETS('Budget Transfers',sAdditionalBudget,'Program 1') , SubSt (sAdditionalBudget , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;
                                                     
ENDIF;

#EDITED ON 12-12-2019

IF(CellIsUpdateable(  sCubeTransfer , sAdditionalBudget , 'Available Budget 1'  )=1);

CellPutN (  AvailableBudget1 , sCubeTransfer , sAdditionalBudget , 'Available Budget 1' );

ENDIF;

###
IF( CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 2' ) @<>'' );

   AvailableBudget2 = CELLGETN('Budget Transfers', pAdditionalBudget, 'Total Budget 2')
                                                 -   CELLGETN( 'Financial Performance', CELLGETS('Budget Transfers',sAdditionalBudget,'Program 2') , SubSt (sAdditionalBudget , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;
                                                     
ENDIF;

#EDITED ON 12-12-2019

IF(CellIsUpdateable(  sCubeTransfer , sAdditionalBudget , 'Available Budget 2'  )=1);

CellPutN (  AvailableBudget2 , sCubeTransfer , sAdditionalBudget , 'Available Budget 2' );

ENDIF;


###
IF( CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 3' ) @<>'' );

   AvailableBudget3 = CELLGETN('Budget Transfers', pAdditionalBudget, 'Total Budget 3')
                                                 -   CELLGETN( 'Financial Performance', CELLGETS('Budget Transfers',sAdditionalBudget,'Program 3') , SubSt (sAdditionalBudget , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;
                                                     
ENDIF;

#EDITED ON 12-12-2019

IF(CellIsUpdateable(  sCubeTransfer , sAdditionalBudget , 'Available Budget 3'  )=1);

CellPutN (  AvailableBudget3 , sCubeTransfer , sAdditionalBudget , 'Available Budget 3' );

ENDIF;

###
IF( CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 4' ) @<>'' );

   AvailableBudget4 = CELLGETN('Budget Transfers', pAdditionalBudget, 'Total Budget 4')
                                                 -   CELLGETN( 'Financial Performance', CELLGETS('Budget Transfers',sAdditionalBudget,'Program 4') , SubSt (sAdditionalBudget , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;
                                                     
ENDIF;

#EDITED ON 12-12-2019

IF(CellIsUpdateable(  sCubeTransfer , sAdditionalBudget , 'Available Budget 4'  )=1);

CellPutN (  AvailableBudget4 , sCubeTransfer , sAdditionalBudget , 'Available Budget 4' );

ENDIF;


###
IF( CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 5' ) @<>'' );

   AvailableBudget5 = CELLGETN('Budget Transfers', pAdditionalBudget, 'Total Budget 5')
                                                 -   CELLGETN( 'Financial Performance', CELLGETS('Budget Transfers',sAdditionalBudget,'Program 5') , SubSt (sAdditionalBudget , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;
                                                     
ENDIF;

#EDITED ON 12-12-2019

IF(CellIsUpdateable(  sCubeTransfer , sAdditionalBudget , 'Available Budget 5'  )=1);

CellPutN (  AvailableBudget5 , sCubeTransfer , sAdditionalBudget , 'Available Budget 5' );

ENDIF;

###
IF( CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 6' ) @<>'' );

   AvailableBudget6 = CELLGETN('Budget Transfers', pAdditionalBudget, 'Total Budget 6')
                                                 -   CELLGETN( 'Financial Performance', CELLGETS('Budget Transfers',sAdditionalBudget,'Program 6') , SubSt (sAdditionalBudget , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;
                                                     
ENDIF;

#EDITED ON 12-12-2019

IF(CellIsUpdateable(  sCubeTransfer , sAdditionalBudget , 'Available Budget 6'  )=1);

CellPutN (  AvailableBudget6 , sCubeTransfer , sAdditionalBudget , 'Available Budget 6' );

ENDIF;


###
IF( CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 7' ) @<>'' );

   AvailableBudget7 = CELLGETN('Budget Transfers', pAdditionalBudget, 'Total Budget 7')
                                                 -   CELLGETN( 'Financial Performance', CELLGETS('Budget Transfers',sAdditionalBudget,'Program 7') , SubSt (sAdditionalBudget , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;
                                                     
ENDIF;

#EDITED ON 12-12-2019

IF(CellIsUpdateable(  sCubeTransfer , sAdditionalBudget , 'Available Budget 7'  )=1);

CellPutN (  AvailableBudget7 , sCubeTransfer , sAdditionalBudget , 'Available Budget 7' );

ENDIF;

###
IF( CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 8' ) @<>'' );

   AvailableBudget8 = CELLGETN('Budget Transfers', pAdditionalBudget, 'Total Budget 8')
                                                 -   CELLGETN( 'Financial Performance', CELLGETS('Budget Transfers',sAdditionalBudget,'Program 8') , SubSt (sAdditionalBudget , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;
                                                     
ENDIF;

#EDITED ON 12-12-2019

IF(CellIsUpdateable(  sCubeTransfer , sAdditionalBudget , 'Available Budget 8'  )=1);

CellPutN (  AvailableBudget8 , sCubeTransfer , sAdditionalBudget , 'Available Budget 8' );

ENDIF;

###
IF( CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 9' ) @<>'' );

   AvailableBudget9 = CELLGETN('Budget Transfers', pAdditionalBudget, 'Total Budget 9')
                                                 -   CELLGETN( 'Financial Performance', CELLGETS('Budget Transfers',sAdditionalBudget,'Program 9') , SubSt (sAdditionalBudget , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;
                                                     
ENDIF;

#EDITED ON 12-12-2019

IF(CellIsUpdateable(  sCubeTransfer , sAdditionalBudget , 'Available Budget 9'  )=1);

CellPutN (  AvailableBudget9 , sCubeTransfer , sAdditionalBudget , 'Available Budget 9' );

ENDIF;

###
IF( CELLGETS ( sCubeTransfer , sAdditionalBudget , 'Program 10' ) @<>'' );

   AvailableBudget10 = CELLGETN('Budget Transfers', pAdditionalBudget, 'Total Budget 10')
                                                 -   CELLGETN( 'Financial Performance', CELLGETS('Budget Transfers',sAdditionalBudget,'Program 10') , SubSt (sAdditionalBudget , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;
                                                     
ENDIF;

#EDITED ON 12-12-2019

IF(CellIsUpdateable(  sCubeTransfer , sAdditionalBudget , 'Available Budget 10'  )=1);

CellPutN (  AvailableBudget10 , sCubeTransfer , sAdditionalBudget , 'Available Budget 10' );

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
