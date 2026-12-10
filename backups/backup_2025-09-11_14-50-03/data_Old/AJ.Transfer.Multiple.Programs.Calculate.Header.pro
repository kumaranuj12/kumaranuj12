601,100
602,"AJ.Transfer.Multiple.Programs.Calculate.Header"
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
560,2
pTransferFrom
pTransferTo
561,2
2
2
590,2
pTransferFrom,"2022 - 1001 - 7 From"
pTransferTo,"2022 - 1001 - 7 To"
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
572,849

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

sProgram1 = CellGetS ( sCubeTransfer , pTransferFrom, 'Program 1' );
sProgram2 = CellGetS ( sCubeTransfer , pTransferFrom, 'Program 2' );
sProgram3 = CellGetS ( sCubeTransfer , pTransferFrom, 'Program 3' );
sProgram4 = CellGetS ( sCubeTransfer , pTransferFrom, 'Program 4' );
sProgram5 = CellGetS ( sCubeTransfer , pTransferFrom, 'Program 5' );
sProgram6 = CellGetS ( sCubeTransfer , pTransferFrom, 'Program 6' );
sProgram7 = CellGetS ( sCubeTransfer , pTransferFrom, 'Program 7' );
sProgram8 = CellGetS ( sCubeTransfer , pTransferFrom, 'Program 8' );
sProgram9 = CellGetS ( sCubeTransfer , pTransferFrom, 'Program 9' );
sProgram10 = CellGetS ( sCubeTransfer , pTransferFrom, 'Program 10' );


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

nTransferValue1 = CellGetN ( sCubeTransfer , sTransferFrom , 'Transfer Value 1' );
nTransferValue2 = CellGetN ( sCubeTransfer , sTransferFrom , 'Transfer Value 2' );
nTransferValue3 = CellGetN ( sCubeTransfer , sTransferFrom , 'Transfer Value 3' );
nTransferValue4 = CellGetN ( sCubeTransfer , sTransferFrom , 'Transfer Value 4' );
nTransferValue5 = CellGetN ( sCubeTransfer , sTransferFrom , 'Transfer Value 5' );
nTransferValue6 = CellGetN ( sCubeTransfer , sTransferFrom , 'Transfer Value 6' );
nTransferValue7 = CellGetN ( sCubeTransfer , sTransferFrom , 'Transfer Value 7' );
nTransferValue8 = CellGetN ( sCubeTransfer , sTransferFrom , 'Transfer Value 8' );
nTransferValue9 = CellGetN ( sCubeTransfer , sTransferFrom , 'Transfer Value 9' );
nTransferValue10 = CellGetN ( sCubeTransfer , sTransferFrom , 'Transfer Value 10' );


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



############################################################################################
#edited by raqueen on 19010202

While ( nDimSize > 0 );  
   sTransferElement = DimNM ( sDimName , nDimSize );
   If  ( AttrS ( sDimName , sTransferElement , 'Direction' ) @= 'From'  &  SUBST(sTransferElement,1,4) @= TransferYear );
          sApproval = ATTRS ( 'Transfer' , sTransferElement , 'Status' );
          sELDepartment = ATTRS ( sDimName , sTransferElement , 'Department' );
          If ( sApproval @= 'Closed' & sELDepartment @= sDepartment  &   SUBST(sTransferElement,1,4) @=TransferYear );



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




nTotalTransfers = nApprovedTransfers + (nTransferValue1+nTransferValue2+nTransferValue3+nTransferValue4+nTransferValue5+nTransferValue6+nTransferValue7+nTransferValue8+nTransferValue9+nTransferValue10) ;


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

sProgramFrom1 = DimensionElementPrincipalName ( 'Program' , CELLGETS ( sCubeTransfer , sTransferFrom , 'Program 1' ));
sProgramTo1 = DimensionElementPrincipalName ( 'Program' , CELLGETS ( sCubeTransfer , sTransferTo , 'Program 1' ));


sProgramFrom2 = DimensionElementPrincipalName ( 'Program' , CELLGETS ( sCubeTransfer , sTransferFrom , 'Program 2' ));
sProgramTo2 = DimensionElementPrincipalName ( 'Program' , CELLGETS ( sCubeTransfer , sTransferTo , 'Program 2' ));


sProgramFrom3 = DimensionElementPrincipalName ( 'Program' , CELLGETS ( sCubeTransfer , sTransferFrom , 'Program 3' ));
sProgramTo3 = DimensionElementPrincipalName ( 'Program' , CELLGETS ( sCubeTransfer , sTransferTo , 'Program 3' ));


sProgramFrom4 = DimensionElementPrincipalName ( 'Program' , CELLGETS ( sCubeTransfer , sTransferFrom , 'Program 4' ));
sProgramTo4 = DimensionElementPrincipalName ( 'Program' , CELLGETS ( sCubeTransfer , sTransferTo , 'Program 4' ));


sProgramFrom5 = DimensionElementPrincipalName ( 'Program' , CELLGETS ( sCubeTransfer , sTransferFrom , 'Program 5' ));
sProgramTo5 = DimensionElementPrincipalName ( 'Program' , CELLGETS ( sCubeTransfer , sTransferTo , 'Program 5' ));


sProgramFrom6 = DimensionElementPrincipalName ( 'Program' , CELLGETS ( sCubeTransfer , sTransferFrom , 'Program 6' ));
sProgramTo6 = DimensionElementPrincipalName ( 'Program' , CELLGETS ( sCubeTransfer , sTransferTo , 'Program 6' ));


sProgramFrom7 = DimensionElementPrincipalName ( 'Program' , CELLGETS ( sCubeTransfer , sTransferFrom , 'Program 7' ));
sProgramTo7 = DimensionElementPrincipalName ( 'Program' , CELLGETS ( sCubeTransfer , sTransferTo , 'Program 7' ));


sProgramFrom8 = DimensionElementPrincipalName ( 'Program' , CELLGETS ( sCubeTransfer , sTransferFrom , 'Program 8' ));
sProgramTo8 = DimensionElementPrincipalName ( 'Program' , CELLGETS ( sCubeTransfer , sTransferTo , 'Program 8' ));


sProgramFrom9 = DimensionElementPrincipalName ( 'Program' , CELLGETS ( sCubeTransfer , sTransferFrom , 'Program 9' ));
sProgramTo9 = DimensionElementPrincipalName ( 'Program' , CELLGETS ( sCubeTransfer , sTransferTo , 'Program 9' ));


sProgramFrom10 = DimensionElementPrincipalName ( 'Program' , CELLGETS ( sCubeTransfer , sTransferFrom , 'Program 10' ));
sProgramTo10 = DimensionElementPrincipalName ( 'Program' , CELLGETS ( sCubeTransfer , sTransferTo , 'Program 10' ));

# Log programs
# AsciiOutput( sDebugFile, ' From Program' , sProgramFrom1 );
 AsciiOutput( sDebugFile, ' To Program' , sProgramTo1 );

If ( sProgramFrom1 @= sProgramTo1 & sProgramFrom1 @<> '' &  sProgramTo1 @<> '' &  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 1' ) <> 0);

    TotalTransfersFrom = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramFrom1 , 'Total Year' , SubSt ( sTransferFrom , 1 , 4 ), 'Transfers', 'Value') ;
    TotalTransfersTo = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramTo1 , 'Total Year' , SubSt ( sTransferTo , 1 , 4 ), 'Transfers', 'Value') ;

ENDIF;

If ( sProgramFrom1 @<> sProgramTo1 & sProgramFrom1 @<> '' &  sProgramTo1 @<> '' &  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 1' ) <> 0);
     TotalTransfersFrom = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramFrom1 , 'Total Year' , SubSt ( sTransferFrom , 1 , 4 ), 'Transfers', 'Value') 
                                 -  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 1' );
      TotalTransfersTo = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramTo1 , 'Total Year' , SubSt ( sTransferTo , 1 , 4 ), 'Transfers', 'Value') 
                                 +  CELLGETN ( sCubeTransfer , sTransferTo , 'Transfer Value 1' );
                                   
EndIf;


#EDITED  ON 12-12-2019

IF(CellIsUpdateable( sCubeTransfer , sTransferFrom , 'Total Budget 1')=1);

CellPutN ( TotalTransfersFrom , sCubeTransfer , sTransferFrom , 'Total Budget 1' );

ENDIF;


IF(CellIsUpdateable( sCubeTransfer , sTransferTo , 'Total Budget 1' )=1);

CellPutN ( TotalTransfersTo , sCubeTransfer , sTransferTo , 'Total Budget 1' );

ENDIF;

#######

If ( sProgramFrom2 @= sProgramTo2  & sProgramFrom2 @<> '' &  sProgramTo2 @<> ''  &  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 2' ) <> 0);

    TotalTransfersFrom = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramFrom2 , 'Total Year' , SubSt ( sTransferFrom , 1 , 4 ), 'Transfers', 'Value') ;
    TotalTransfersTo = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramTo2 , 'Total Year' , SubSt ( sTransferTo , 1 , 4 ), 'Transfers', 'Value') ;

ENDIF;

If ( sProgramFrom2 @<> sProgramTo2  & sProgramFrom2 @<> '' &  sProgramTo2 @<> ''  &  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 2' ) <> 0);
     TotalTransfersFrom = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramFrom2 , 'Total Year' , SubSt ( sTransferFrom , 1 , 4 ), 'Transfers', 'Value') 
                                 -  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 2' );
      TotalTransfersTo = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramTo2 , 'Total Year' , SubSt ( sTransferTo , 1 , 4 ), 'Transfers', 'Value') 
                                 +  CELLGETN ( sCubeTransfer , sTransferTo , 'Transfer Value 2' );
                                   
EndIf;


#EDITED  ON 12-12-2019

IF(CellIsUpdateable( sCubeTransfer , sTransferFrom , 'Total Budget 2')=1);

CellPutN ( TotalTransfersFrom , sCubeTransfer , sTransferFrom , 'Total Budget 2' );

ENDIF;


IF(CellIsUpdateable( sCubeTransfer , sTransferTo , 'Total Budget 2' )=1);

CellPutN ( TotalTransfersTo , sCubeTransfer , sTransferTo , 'Total Budget 2' );

ENDIF;

########

If ( sProgramFrom3 @= sProgramTo3  & sProgramFrom3 @<> '' &  sProgramTo3 @<> '' &  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 3' ) <> 0 );

    TotalTransfersFrom = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramFrom3 , 'Total Year' , SubSt ( sTransferFrom , 1 , 4 ), 'Transfers', 'Value') ;
    TotalTransfersTo = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramTo3 , 'Total Year' , SubSt ( sTransferTo , 1 , 4 ), 'Transfers', 'Value') ;

ENDIF;

If ( sProgramFrom3 @<> sProgramTo3  & sProgramFrom3 @<> '' &  sProgramTo3 @<> '' &  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 3' ) <> 0 );

     TotalTransfersFrom = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramFrom3 , 'Total Year' , SubSt ( sTransferFrom , 1 , 4 ), 'Transfers', 'Value') 
                                 -  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 3' );
      TotalTransfersTo = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramTo3 , 'Total Year' , SubSt ( sTransferTo , 1 , 4 ), 'Transfers', 'Value') 
                                 +  CELLGETN ( sCubeTransfer , sTransferTo , 'Transfer Value 3' );
                                   
EndIf;


#EDITED  ON 12-12-2019

IF(CellIsUpdateable( sCubeTransfer , sTransferFrom , 'Total Budget 3')=1);

CellPutN ( TotalTransfersFrom , sCubeTransfer , sTransferFrom , 'Total Budget 3' );

ENDIF;


IF(CellIsUpdateable( sCubeTransfer , sTransferTo , 'Total Budget 3' )=1);

CellPutN ( TotalTransfersTo , sCubeTransfer , sTransferTo , 'Total Budget 3' );

ENDIF;

#####

If ( sProgramFrom4 @= sProgramTo4  & sProgramFrom4 @<> '' &  sProgramTo4 @<> '' &  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 4' ) <> 0 );

    TotalTransfersFrom = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramFrom4 , 'Total Year' , SubSt ( sTransferFrom , 1 , 4 ), 'Transfers', 'Value') ;
    TotalTransfersTo = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramTo4 , 'Total Year' , SubSt ( sTransferTo , 1 , 4 ), 'Transfers', 'Value') ;

ENDIF;

If ( sProgramFrom4 @<> sProgramTo4  & sProgramFrom4 @<> '' &  sProgramTo4 @<> '' &  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 4' ) <> 0 );
     TotalTransfersFrom = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramFrom4 , 'Total Year' , SubSt ( sTransferFrom , 1 , 4 ), 'Transfers', 'Value') 
                                 -  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 4' );
      TotalTransfersTo = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramTo4 , 'Total Year' , SubSt ( sTransferTo , 1 , 4 ), 'Transfers', 'Value') 
                                 +  CELLGETN ( sCubeTransfer , sTransferTo , 'Transfer Value 4' );
                                   
EndIf;


#EDITED  ON 12-12-2019

IF(CellIsUpdateable( sCubeTransfer , sTransferFrom , 'Total Budget 4')=1);

CellPutN ( TotalTransfersFrom , sCubeTransfer , sTransferFrom , 'Total Budget 4' );

ENDIF;


IF(CellIsUpdateable( sCubeTransfer , sTransferTo , 'Total Budget 4' )=1);

CellPutN ( TotalTransfersTo , sCubeTransfer , sTransferTo , 'Total Budget 4' );

ENDIF;

#####

If ( sProgramFrom5 @= sProgramTo5  & sProgramFrom5 @<> '' &  sProgramTo5 @<> '' &  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 5' ) <> 0);

    TotalTransfersFrom = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramFrom5 , 'Total Year' , SubSt ( sTransferFrom , 1 , 4 ), 'Transfers', 'Value') ;
    TotalTransfersTo = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramTo5 , 'Total Year' , SubSt ( sTransferTo , 1 , 4 ), 'Transfers', 'Value') ;

ENDIF;

If ( sProgramFrom5 @<> sProgramTo5  & sProgramFrom5 @<> '' &  sProgramTo5 @<> '' &  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 5' ) <> 0);
     TotalTransfersFrom = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramFrom5 , 'Total Year' , SubSt ( sTransferFrom , 1 , 4 ), 'Transfers', 'Value') 
                                 -  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 5' );
      TotalTransfersTo = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramTo5 , 'Total Year' , SubSt ( sTransferTo , 1 , 4 ), 'Transfers', 'Value') 
                                 +  CELLGETN ( sCubeTransfer , sTransferTo , 'Transfer Value 5' );
                                   
EndIf;


#EDITED  ON 12-12-2019

IF(CellIsUpdateable( sCubeTransfer , sTransferFrom , 'Total Budget 5')=1);

CellPutN ( TotalTransfersFrom , sCubeTransfer , sTransferFrom , 'Total Budget 5' );

ENDIF;


IF(CellIsUpdateable( sCubeTransfer , sTransferTo , 'Total Budget 5' )=1);

CellPutN ( TotalTransfersTo , sCubeTransfer , sTransferTo , 'Total Budget 5' );

ENDIF;

######

If ( sProgramFrom6 @= sProgramTo6  & sProgramFrom6 @<> '' &  sProgramTo6 @<> '' &  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 6' ) <> 0 );

    TotalTransfersFrom = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramFrom6 , 'Total Year' , SubSt ( sTransferFrom , 1 , 4 ), 'Transfers', 'Value') ;
    TotalTransfersTo = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramTo6 , 'Total Year' , SubSt ( sTransferTo , 1 , 4 ), 'Transfers', 'Value') ;

ENDIF;

If ( sProgramFrom6 @<> sProgramTo6  & sProgramFrom6 @<> '' &  sProgramTo6 @<> '' &  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 6' ) <> 0 );
     TotalTransfersFrom = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramFrom6 , 'Total Year' , SubSt ( sTransferFrom , 1 , 4 ), 'Transfers', 'Value') 
                                 -  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 6' );
      TotalTransfersTo = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramTo6 , 'Total Year' , SubSt ( sTransferTo , 1 , 4 ), 'Transfers', 'Value') 
                                 +  CELLGETN ( sCubeTransfer , sTransferTo , 'Transfer Value 6' );
                                   
EndIf;


#EDITED  ON 12-12-2019

IF(CellIsUpdateable( sCubeTransfer , sTransferFrom , 'Total Budget 6')=1);

CellPutN ( TotalTransfersFrom , sCubeTransfer , sTransferFrom , 'Total Budget 6' );

ENDIF;


IF(CellIsUpdateable( sCubeTransfer , sTransferTo , 'Total Budget 6' )=1);

CellPutN ( TotalTransfersTo , sCubeTransfer , sTransferTo , 'Total Budget 6' );

ENDIF;

####

If ( sProgramFrom7 @= sProgramTo7  & sProgramFrom7 @<> '' &  sProgramTo7 @<> '' &  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 7' ) <> 0 );

    TotalTransfersFrom = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramFrom7 , 'Total Year' , SubSt ( sTransferFrom , 1 , 4 ), 'Transfers', 'Value') ;
    TotalTransfersTo = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramTo7 , 'Total Year' , SubSt ( sTransferTo , 1 , 4 ), 'Transfers', 'Value') ;

ENDIF;

If ( sProgramFrom7 @<> sProgramTo7  & sProgramFrom7 @<> '' &  sProgramTo7 @<> '' &  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 7' ) <> 0 );
     TotalTransfersFrom = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramFrom7 , 'Total Year' , SubSt ( sTransferFrom , 1 , 4 ), 'Transfers', 'Value') 
                                 -  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 7' );
      TotalTransfersTo = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramTo7 , 'Total Year' , SubSt ( sTransferTo , 1 , 4 ), 'Transfers', 'Value') 
                                 +  CELLGETN ( sCubeTransfer , sTransferTo , 'Transfer Value 7' );
                                   
EndIf;


#EDITED  ON 12-12-2019

IF(CellIsUpdateable( sCubeTransfer , sTransferFrom , 'Total Budget 7')=1);

CellPutN ( TotalTransfersFrom , sCubeTransfer , sTransferFrom , 'Total Budget 7' );

ENDIF;


IF(CellIsUpdateable( sCubeTransfer , sTransferTo , 'Total Budget 7' )=1);

CellPutN ( TotalTransfersTo , sCubeTransfer , sTransferTo , 'Total Budget 7' );

ENDIF;

#####

If ( sProgramFrom8 @= sProgramTo8  & sProgramFrom8 @<> '' &  sProgramTo8 @<> '' &  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 8' ) <> 0 );

    TotalTransfersFrom = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramFrom8 , 'Total Year' , SubSt ( sTransferFrom , 1 , 4 ), 'Transfers', 'Value') ;
    TotalTransfersTo = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramTo8 , 'Total Year' , SubSt ( sTransferTo , 1 , 4 ), 'Transfers', 'Value') ;

ENDIF;

If ( sProgramFrom8 @<> sProgramTo8  & sProgramFrom8 @<> '' &  sProgramTo8 @<> '' &  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 8' ) <> 0 );
     TotalTransfersFrom = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramFrom8 , 'Total Year' , SubSt ( sTransferFrom , 1 , 4 ), 'Transfers', 'Value') 
                                 -  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 8' );
      TotalTransfersTo = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramTo8 , 'Total Year' , SubSt ( sTransferTo , 1 , 4 ), 'Transfers', 'Value') 
                                 +  CELLGETN ( sCubeTransfer , sTransferTo , 'Transfer Value 8' );
                                   
EndIf;


#EDITED  ON 12-12-2019

IF(CellIsUpdateable( sCubeTransfer , sTransferFrom , 'Total Budget 8')=1);

CellPutN ( TotalTransfersFrom , sCubeTransfer , sTransferFrom , 'Total Budget 8' );

ENDIF;


IF(CellIsUpdateable( sCubeTransfer , sTransferTo , 'Total Budget 8' )=1);

CellPutN ( TotalTransfersTo , sCubeTransfer , sTransferTo , 'Total Budget 8' );

ENDIF;

####

If ( sProgramFrom9 @= sProgramTo9  & sProgramFrom9 @<> '' &  sProgramTo9 @<> '' &  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 9' ) <> 0);

    TotalTransfersFrom = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramFrom9 , 'Total Year' , SubSt ( sTransferFrom , 1 , 4 ), 'Transfers', 'Value') ;
    TotalTransfersTo = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramTo9 , 'Total Year' , SubSt ( sTransferTo , 1 , 4 ), 'Transfers', 'Value') ;

ENDIF;

If ( sProgramFrom9 @<> sProgramTo9  & sProgramFrom9 @<> '' &  sProgramTo9 @<> '' &  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 9' ) <> 0);
     TotalTransfersFrom = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramFrom9 , 'Total Year' , SubSt ( sTransferFrom , 1 , 4 ), 'Transfers', 'Value') 
                                 -  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 9' );
      TotalTransfersTo = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramTo9 , 'Total Year' , SubSt ( sTransferTo , 1 , 4 ), 'Transfers', 'Value') 
                                 +  CELLGETN ( sCubeTransfer , sTransferTo , 'Transfer Value 9' );
                                   
EndIf;


#EDITED  ON 12-12-2019

IF(CellIsUpdateable( sCubeTransfer , sTransferFrom , 'Total Budget 9')=1);

CellPutN ( TotalTransfersFrom , sCubeTransfer , sTransferFrom , 'Total Budget 9' );

ENDIF;


IF(CellIsUpdateable( sCubeTransfer , sTransferTo , 'Total Budget 9' )=1);

CellPutN ( TotalTransfersTo , sCubeTransfer , sTransferTo , 'Total Budget 9' );

ENDIF;

####

If ( sProgramFrom10 @= sProgramTo10  & sProgramFrom10 @<> '' &  sProgramTo10 @<> '' &  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 10' ) <> 0 );

    TotalTransfersFrom = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramFrom10 , 'Total Year' , SubSt ( sTransferFrom , 1 , 4 ), 'Transfers', 'Value') ;
    TotalTransfersTo = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramTo10 , 'Total Year' , SubSt ( sTransferTo , 1 , 4 ), 'Transfers', 'Value') ;

ENDIF;


If ( sProgramFrom10 @<> sProgramTo10  & sProgramFrom10 @<> '' &  sProgramTo10 @<> '' &  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 10' ) <> 0 );
     TotalTransfersFrom = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramFrom10 , 'Total Year' , SubSt ( sTransferFrom , 1 , 4 ), 'Transfers', 'Value') 
                                 -  CELLGETN ( sCubeTransfer , sTransferFrom , 'Transfer Value 10' );
      TotalTransfersTo = CELLGETN ( 'Budget Transfer Details Accrual' , 'ALL Accounts' , sProgramTo10 , 'Total Year' , SubSt ( sTransferTo , 1 , 4 ), 'Transfers', 'Value') 
                                 +  CELLGETN ( sCubeTransfer , sTransferTo , 'Transfer Value 10' );
                                   
EndIf;


#EDITED  ON 12-12-2019

IF(CellIsUpdateable( sCubeTransfer , sTransferFrom , 'Total Budget 10')=1);

CellPutN ( TotalTransfersFrom , sCubeTransfer , sTransferFrom , 'Total Budget 10' );

ENDIF;


IF(CellIsUpdateable( sCubeTransfer , sTransferTo , 'Total Budget 10' )=1);

CellPutN ( TotalTransfersTo , sCubeTransfer , sTransferTo , 'Total Budget 10' );

ENDIF;


#============================================



#=============================================

#====================================================================
# Calculate Avaible budget
# By program
# Available budget = Total transfers - Actual








If (  sProgramFrom1 @<> '' &  sProgramTo1 @<> '' );

    AvailableBudgetFrom1 = CELLGETN('Budget Transfers', pTransferFrom, 'Total Budget 1')
                                              -   CELLGETN( 'Financial Performance', sProgramFrom1 , SubSt ( sTransferFrom , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;


   AvailableBudgetTo1= CELLGETN('Budget Transfers', pTransferTo, 'Total Budget 1')
                                            -   CELLGETN( 'Financial Performance', sProgramTo1 , SubSt ( sTransferTo  , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;

ENDIF;



#EDITED ON 12-12-2019

IF(CellIsUpdateable(  sCubeTransfer , sTransferFrom , 'Available Budget 1'  )=1);

CellPutN ( AvailableBudgetFrom1 , sCubeTransfer , sTransferFrom , 'Available Budget 1' );

ENDIF;


IF(CellIsUpdateable(  sCubeTransfer , sTransferTo , 'Available Budget 1'  )=1);

CellPutN ( AvailableBudgetTo1 , sCubeTransfer , sTransferTo , 'Available Budget 1' );

ENDIF;

#####
If (  sProgramFrom2 @<> '' &  sProgramTo2 @<> '' );
    AvailableBudgetFrom2 = CELLGETN('Budget Transfers', pTransferFrom, 'Total Budget 2')
                                              -   CELLGETN( 'Financial Performance', sProgramFrom2 , SubSt ( sTransferFrom , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;


   AvailableBudgetTo2= CELLGETN('Budget Transfers', pTransferTo, 'Total Budget 2')
                                            -   CELLGETN( 'Financial Performance', sProgramTo2 , SubSt ( sTransferTo  , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;

ENDIF;

#EDITED ON 12-12-2019

IF(CellIsUpdateable(  sCubeTransfer , sTransferFrom , 'Available Budget 2'  )=1);

CellPutN ( AvailableBudgetFrom2 , sCubeTransfer , sTransferFrom , 'Available Budget 2' );

ENDIF;


IF(CellIsUpdateable(  sCubeTransfer , sTransferTo , 'Available Budget 2'  )=1);

CellPutN ( AvailableBudgetTo2 , sCubeTransfer , sTransferTo , 'Available Budget 2' );

ENDIF;

####

If (  sProgramFrom3 @<> '' &  sProgramTo3 @<> '' );

    AvailableBudgetFrom3 = CELLGETN('Budget Transfers', pTransferFrom, 'Total Budget 3')
                                              -   CELLGETN( 'Financial Performance', sProgramFrom3 , SubSt ( sTransferFrom , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;


   AvailableBudgetTo3= CELLGETN('Budget Transfers', pTransferTo, 'Total Budget 3')
                                            -   CELLGETN( 'Financial Performance', sProgramTo3 , SubSt ( sTransferTo  , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;


ENDIF;
#EDITED ON 12-12-2019

IF(CellIsUpdateable(  sCubeTransfer , sTransferFrom , 'Available Budget 3'  )=1);

CellPutN ( AvailableBudgetFrom3 , sCubeTransfer , sTransferFrom , 'Available Budget 3' );

ENDIF;


IF(CellIsUpdateable(  sCubeTransfer , sTransferTo , 'Available Budget 3'  )=1);

CellPutN ( AvailableBudgetTo3 , sCubeTransfer , sTransferTo , 'Available Budget 3' );

ENDIF;

####
If (  sProgramFrom4 @<> '' &  sProgramTo4 @<> '' );

    AvailableBudgetFrom4 = CELLGETN('Budget Transfers', pTransferFrom, 'Total Budget 4')
                                              -   CELLGETN( 'Financial Performance', sProgramFrom4 , SubSt ( sTransferFrom , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;


   AvailableBudgetTo4= CELLGETN('Budget Transfers', pTransferTo, 'Total Budget 4')
                                            -   CELLGETN( 'Financial Performance', sProgramTo4 , SubSt ( sTransferTo  , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;

ENDIF;

#EDITED ON 12-12-2019

IF(CellIsUpdateable(  sCubeTransfer , sTransferFrom , 'Available Budget 4'  )=1);

CellPutN ( AvailableBudgetFrom4 , sCubeTransfer , sTransferFrom , 'Available Budget 4' );

ENDIF;


IF(CellIsUpdateable(  sCubeTransfer , sTransferTo , 'Available Budget 4'  )=1);

CellPutN ( AvailableBudgetTo4 , sCubeTransfer , sTransferTo , 'Available Budget 4' );

ENDIF;

###

If (  sProgramFrom5 @<> '' &  sProgramTo5 @<> '' );

    AvailableBudgetFrom5 = CELLGETN('Budget Transfers', pTransferFrom, 'Total Budget 5')
                                              -   CELLGETN( 'Financial Performance', sProgramFrom5 , SubSt ( sTransferFrom , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;


   AvailableBudgetTo5= CELLGETN('Budget Transfers', pTransferTo, 'Total Budget 5')
                                            -   CELLGETN( 'Financial Performance', sProgramTo5 , SubSt ( sTransferTo  , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;

ENDIF;

#EDITED ON 12-12-2019

IF(CellIsUpdateable(  sCubeTransfer , sTransferFrom , 'Available Budget 5'  )=1);

CellPutN ( AvailableBudgetFrom5 , sCubeTransfer , sTransferFrom , 'Available Budget 5' );

ENDIF;


IF(CellIsUpdateable(  sCubeTransfer , sTransferTo , 'Available Budget 5'  )=1);

CellPutN ( AvailableBudgetTo5 , sCubeTransfer , sTransferTo , 'Available Budget 5' );

ENDIF;

######

If (  sProgramFrom6 @<> '' &  sProgramTo6 @<> '' );
    AvailableBudgetFrom6 = CELLGETN('Budget Transfers', pTransferFrom, 'Total Budget 6')
                                              -   CELLGETN( 'Financial Performance', sProgramFrom6 , SubSt ( sTransferFrom , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;


   AvailableBudgetTo6= CELLGETN('Budget Transfers', pTransferTo, 'Total Budget 6')
                                            -   CELLGETN( 'Financial Performance', sProgramTo6 , SubSt ( sTransferTo  , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;


ENDIF;
#EDITED ON 12-12-2019

IF(CellIsUpdateable(  sCubeTransfer , sTransferFrom , 'Available Budget 6'  )=1);

CellPutN ( AvailableBudgetFrom6 , sCubeTransfer , sTransferFrom , 'Available Budget 6' );

ENDIF;


IF(CellIsUpdateable(  sCubeTransfer , sTransferTo , 'Available Budget 6'  )=1);

CellPutN ( AvailableBudgetTo6 , sCubeTransfer , sTransferTo , 'Available Budget 6' );

ENDIF;

####
If (  sProgramFrom7 @<> '' &  sProgramTo7 @<> '' );
    AvailableBudgetFrom7 = CELLGETN('Budget Transfers', pTransferFrom, 'Total Budget 7')
                                              -   CELLGETN( 'Financial Performance', sProgramFrom7 , SubSt ( sTransferFrom , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;


   AvailableBudgetTo7= CELLGETN('Budget Transfers', pTransferTo, 'Total Budget 7')
                                            -   CELLGETN( 'Financial Performance', sProgramTo7 , SubSt ( sTransferTo  , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;

ENDIF;

#EDITED ON 12-12-2019



IF(CellIsUpdateable(  sCubeTransfer , sTransferFrom , 'Available Budget 7'  )=1);

CellPutN ( AvailableBudgetFrom7 , sCubeTransfer , sTransferFrom , 'Available Budget 7' );

ENDIF;


IF(CellIsUpdateable(  sCubeTransfer , sTransferTo , 'Available Budget 7'  )=1);

CellPutN ( AvailableBudgetTo7 , sCubeTransfer , sTransferTo , 'Available Budget 7' );

ENDIF;

####
If (  sProgramFrom8 @<> '' &  sProgramTo8 @<> '' );
    AvailableBudgetFrom8 = CELLGETN('Budget Transfers', pTransferFrom, 'Total Budget 8')
                                              -   CELLGETN( 'Financial Performance', sProgramFrom8 , SubSt ( sTransferFrom , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;


   AvailableBudgetTo8= CELLGETN('Budget Transfers', pTransferTo, 'Total Budget 8')
                                            -   CELLGETN( 'Financial Performance', sProgramTo8 , SubSt ( sTransferTo  , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;

ENDIF;

#EDITED ON 12-12-2019

IF(CellIsUpdateable(  sCubeTransfer , sTransferFrom , 'Available Budget 8'  )=1);

CellPutN ( AvailableBudgetFrom8 , sCubeTransfer , sTransferFrom , 'Available Budget 8' );

ENDIF;


IF(CellIsUpdateable(  sCubeTransfer , sTransferTo , 'Available Budget 8'  )=1);

CellPutN ( AvailableBudgetTo8 , sCubeTransfer , sTransferTo , 'Available Budget 8' );

ENDIF;

####
If (  sProgramFrom9 @<> '' &  sProgramTo9 @<> '' );
    AvailableBudgetFrom9 = CELLGETN('Budget Transfers', pTransferFrom, 'Total Budget 9')
                                              -   CELLGETN( 'Financial Performance', sProgramFrom9 , SubSt ( sTransferFrom , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;


   AvailableBudgetTo9= CELLGETN('Budget Transfers', pTransferTo, 'Total Budget 9')
                                            -   CELLGETN( 'Financial Performance', sProgramTo9 , SubSt ( sTransferTo  , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;

ENDIF;

#EDITED ON 12-12-2019

IF(CellIsUpdateable(  sCubeTransfer , sTransferFrom , 'Available Budget 9'  )=1);

CellPutN ( AvailableBudgetFrom9 , sCubeTransfer , sTransferFrom , 'Available Budget 9' );

ENDIF;


IF(CellIsUpdateable(  sCubeTransfer , sTransferTo , 'Available Budget 9'  )=1);

CellPutN ( AvailableBudgetTo9 , sCubeTransfer , sTransferTo , 'Available Budget 9' );

ENDIF;


####
If (  sProgramFrom10 @<> '' &  sProgramTo10 @<> '' );

    AvailableBudgetFrom10 = CELLGETN('Budget Transfers', pTransferFrom, 'Total Budget 10')
                                              -   CELLGETN( 'Financial Performance', sProgramFrom10 , SubSt ( sTransferFrom , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;


   AvailableBudgetTo10= CELLGETN('Budget Transfers', pTransferTo, 'Total Budget 10')
                                            -   CELLGETN( 'Financial Performance', sProgramTo10 , SubSt ( sTransferTo  , 1 , 4 ), 'Expenditure', 'Full Year', 'Actual Value') ;

ENDIF;

#EDITED ON 12-12-2019

IF(CellIsUpdateable(  sCubeTransfer , sTransferFrom , 'Available Budget 10'  )=1);

CellPutN ( AvailableBudgetFrom10 , sCubeTransfer , sTransferFrom , 'Available Budget 10' );

ENDIF;


IF(CellIsUpdateable(  sCubeTransfer , sTransferTo , 'Available Budget 10'  )=1);

CellPutN ( AvailableBudgetTo10 , sCubeTransfer , sTransferTo , 'Available Budget 10' );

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
