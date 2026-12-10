601,100
602,"AJ.Transfer.Multiple.Programs.Calculate"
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
pTransfer
561,1
2
590,1
pTransfer,"None"
637,1
pTransfer,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,309

#****Begin: Generated Statements***
#****End: Generated Statements****

#=================================================
#   Eissa
#   Date: 27 Nov 2018
#   Change:
#   
#   Parameter "pTransfer" added with defualt value "None"
#   If parameter value is default process will run as is
#   If parameter has valid transfer element it will run for the passed element only
#=================================================
#   Process Description:
#      
#      to find transfer elements and additional budget  need to be calculated and call
#      process 'IFS.Transfer.CalculateHeader' && 'IFS.Transfer.Calculate Additional Budget'
#
#--------------------------------------------------------------------------------------------------
#
#   Auther: Muhammad Eissa && Ahmed reda
#
#   Date: 12 August 2018
#
#=================================================


SetChoreVerboseMessages(1);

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


sTransferDim = 'Transfer';
sCubeTransfer = 'Budget Transfers';

#=============================================
# Testing parameter value

IF ( pTransfer @= 'None' );

#=============================================
# start loop on 'Transfer' dimension
# find Transfer from elements
# and test if the element is active
# before clacute it

nDimSize = DimSIZ ( sTransferDim );

While ( nDimSize > 0 );

   sElementName = DimNM ( sTransferDim , nDimSize );
   sElementDirection = AttrS ( sTransferDim , sElementName , 'Direction' );
sElementProgram1 = CellGetS ( sCubeTransfer , sElementName , 'Program 1' );
sElementProgram2 = CellGetS ( sCubeTransfer , sElementName , 'Program 2' );
sElementProgram3 = CellGetS ( sCubeTransfer , sElementName , 'Program 3' );
sElementProgram4 = CellGetS ( sCubeTransfer , sElementName , 'Program 4' );
sElementProgram5 = CellGetS ( sCubeTransfer , sElementName , 'Program 5' );
sElementProgram6 = CellGetS ( sCubeTransfer , sElementName , 'Program 6' );
sElementProgram7 = CellGetS ( sCubeTransfer , sElementName , 'Program 7' );
sElementProgram8 = CellGetS ( sCubeTransfer , sElementName , 'Program 8' );
sElementProgram9 = CellGetS ( sCubeTransfer , sElementName , 'Program 9' );
sElementProgram10 = CellGetS ( sCubeTransfer , sElementName , 'Program 10' );



     sElementDepartment1 = SubSt ( DimensionElementPrincipalName ( 'Program' , sElementProgram1 ) , 1 , 4 );
     sElementDepartment2 = SubSt ( DimensionElementPrincipalName ( 'Program' , sElementProgram2 ) , 1 , 4 );
     sElementDepartment3 = SubSt ( DimensionElementPrincipalName ( 'Program' , sElementProgram3 ) , 1 , 4 );
     sElementDepartment4 = SubSt ( DimensionElementPrincipalName ( 'Program' , sElementProgram4 ) , 1 , 4 );
     sElementDepartment5 = SubSt ( DimensionElementPrincipalName ( 'Program' , sElementProgram5 ) , 1 , 4 );
     sElementDepartment6 = SubSt ( DimensionElementPrincipalName ( 'Program' , sElementProgram6 ) , 1 , 4 );
     sElementDepartment7 = SubSt ( DimensionElementPrincipalName ( 'Program' , sElementProgram7 ) , 1 , 4 );
     sElementDepartment8 = SubSt ( DimensionElementPrincipalName ( 'Program' , sElementProgram8 ) , 1 , 4 );
     sElementDepartment9 = SubSt ( DimensionElementPrincipalName ( 'Program' , sElementProgram9 ) , 1 , 4 );
     sElementDepartment10 = SubSt ( DimensionElementPrincipalName ( 'Program' , sElementProgram10 ) , 1 , 4 );

## in case transfer (From )


   If ( sElementDirection @= 'From' );

#    Add Department to the Element department attribute
      If ( sElementDepartment1 @= '' );
         sMessage =  'Make sure that element ' | sElementName | ' has program value' ;
         AsciiOutput( sDebugFile, sMessage );
      Else;
         AttrPutS ( sElementDepartment1 , sTransferDim , sElementName , 'Department' );
      EndIf;

      If ( sElementDepartment2 @= '' );
         sMessage =  'Make sure that element ' | sElementName | ' has program value' ;
         AsciiOutput( sDebugFile, sMessage );
      Else;
         AttrPutS ( sElementDepartment2 , sTransferDim , sElementName , 'Department' );
      EndIf;

      If ( sElementDepartment3 @= '' );
         sMessage =  'Make sure that element ' | sElementName | ' has program value' ;
         AsciiOutput( sDebugFile, sMessage );
      Else;
         AttrPutS ( sElementDepartment3 , sTransferDim , sElementName , 'Department' );
      EndIf;

      If ( sElementDepartment4 @= '' );
         sMessage =  'Make sure that element ' | sElementName | ' has program value' ;
         AsciiOutput( sDebugFile, sMessage );
      Else;
         AttrPutS ( sElementDepartment4 , sTransferDim , sElementName , 'Department' );
      EndIf;

      If ( sElementDepartment5 @= '' );
         sMessage =  'Make sure that element ' | sElementName | ' has program value' ;
         AsciiOutput( sDebugFile, sMessage );
      Else;
         AttrPutS ( sElementDepartment5 , sTransferDim , sElementName , 'Department' );
      EndIf;

      If ( sElementDepartment6 @= '' );
         sMessage =  'Make sure that element ' | sElementName | ' has program value' ;
         AsciiOutput( sDebugFile, sMessage );
      Else;
         AttrPutS ( sElementDepartment6 , sTransferDim , sElementName , 'Department' );
      EndIf;

      If ( sElementDepartment7 @= '' );
         sMessage =  'Make sure that element ' | sElementName | ' has program value' ;
         AsciiOutput( sDebugFile, sMessage );
      Else;
         AttrPutS ( sElementDepartment7 , sTransferDim , sElementName , 'Department' );
      EndIf;

      If ( sElementDepartment8 @= '' );
         sMessage =  'Make sure that element ' | sElementName | ' has program value' ;
         AsciiOutput( sDebugFile, sMessage );
      Else;
         AttrPutS ( sElementDepartment8 , sTransferDim , sElementName , 'Department' );
      EndIf;

      If ( sElementDepartment9 @= '' );
         sMessage =  'Make sure that element ' | sElementName | ' has program value' ;
         AsciiOutput( sDebugFile, sMessage );
      Else;
         AttrPutS ( sElementDepartment9 , sTransferDim , sElementName , 'Department' );
      EndIf;

      If ( sElementDepartment10 @= '' );
         sMessage =  'Make sure that element ' | sElementName | ' has program value' ;
         AsciiOutput( sDebugFile, sMessage );
      Else;
         AttrPutS ( sElementDepartment10 , sTransferDim , sElementName , 'Department' );
      EndIf;

      TransferStatus = ATTRS ( sTransferDim , sElementName , 'Active' );
      If ( TransferStatus @= '1' ); 
              sTransferFrom = sElementName ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;
              
              ReturnResult = Executeprocess ( 'AJ.Transfer.Multiple.Programs.Calculate.Header' , 
                                                                   'pTransferFrom' , sTransferFrom ,
                                                                   'pTransferTo' , sTransferTo );
      EndIf;
   EndIf;


## in case Additional budget 


   If ( sElementDirection @= 'ADD' );

#    Add Department to the Element department attribute
      If ( sElementDepartment1 @= '' );
         sMessage =  'Make sure that element ' | sElementName | ' has program value' ;
         AsciiOutput( sDebugFile, sMessage );
      Else;
         AttrPutS ( sElementDepartment1 , sTransferDim , sElementName , 'Department' );
      EndIf;

      If ( sElementDepartment2 @= '' );
         sMessage =  'Make sure that element ' | sElementName | ' has program value' ;
         AsciiOutput( sDebugFile, sMessage );
      Else;
         AttrPutS ( sElementDepartment2 , sTransferDim , sElementName , 'Department' );
      EndIf;

      If ( sElementDepartment3 @= '' );
         sMessage =  'Make sure that element ' | sElementName | ' has program value' ;
         AsciiOutput( sDebugFile, sMessage );
      Else;
         AttrPutS ( sElementDepartment3 , sTransferDim , sElementName , 'Department' );
      EndIf;

      If ( sElementDepartment4 @= '' );
         sMessage =  'Make sure that element ' | sElementName | ' has program value' ;
         AsciiOutput( sDebugFile, sMessage );
      Else;
         AttrPutS ( sElementDepartment4 , sTransferDim , sElementName , 'Department' );
      EndIf;

      If ( sElementDepartment5 @= '' );
         sMessage =  'Make sure that element ' | sElementName | ' has program value' ;
         AsciiOutput( sDebugFile, sMessage );
      Else;
         AttrPutS ( sElementDepartment5 , sTransferDim , sElementName , 'Department' );
      EndIf;

      If ( sElementDepartment6 @= '' );
         sMessage =  'Make sure that element ' | sElementName | ' has program value' ;
         AsciiOutput( sDebugFile, sMessage );
      Else;
         AttrPutS ( sElementDepartment6 , sTransferDim , sElementName , 'Department' );
      EndIf;

      If ( sElementDepartment7 @= '' );
         sMessage =  'Make sure that element ' | sElementName | ' has program value' ;
         AsciiOutput( sDebugFile, sMessage );
      Else;
         AttrPutS ( sElementDepartment7 , sTransferDim , sElementName , 'Department' );
      EndIf;

      If ( sElementDepartment8 @= '' );
         sMessage =  'Make sure that element ' | sElementName | ' has program value' ;
         AsciiOutput( sDebugFile, sMessage );
      Else;
         AttrPutS ( sElementDepartment8 , sTransferDim , sElementName , 'Department' );
      EndIf;

      If ( sElementDepartment9 @= '' );
         sMessage =  'Make sure that element ' | sElementName | ' has program value' ;
         AsciiOutput( sDebugFile, sMessage );
      Else;
         AttrPutS ( sElementDepartment9 , sTransferDim , sElementName , 'Department' );
      EndIf;

      If ( sElementDepartment10 @= '' );
         sMessage =  'Make sure that element ' | sElementName | ' has program value' ;
         AsciiOutput( sDebugFile, sMessage );
      Else;
         AttrPutS ( sElementDepartment10 , sTransferDim , sElementName , 'Department' );
      EndIf;

      TransferStatus = ATTRS ( sTransferDim , sElementName , 'Active' );
      If ( TransferStatus @= '1' ); 
              sAdditionalBudget = sElementName ;
             
              
              ReturnResult = Executeprocess ( 'AJ.Transfer.Calculate.Additional.Budget' , 
                                                                   'pAdditionalBudget' , sAdditionalBudget );
      EndIf;
   EndIf;
  
  
  nDimSize = nDimSize - 1;

End;

#=========================================
#  The Else statement for testing the parameter value

ELSE;

    pTransfer = DimensionElementPrincipalName ( sTransferDim , pTransfer );

    If ( DimIX ( sTransferDim , pTransfer ) = 0 );
        sMessage = 'Invalid transfer from element: ' | sTransferFrom ;
        AsciiOutput( sDebugFile, sMessage );
        ProcessQuit;
    EndIf;

     sDirection = AttrS ( sTransferDim , pTransfer , 'Direction' );

   If ( sDirection @= 'From' );

      TransferStatus = ATTRS ( sTransferDim , pTransfer , 'Active' );
      If ( TransferStatus @= '1' ); 
              sTransferFrom = pTransfer ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;
              
              ReturnResult = Executeprocess ( 'AJ.Transfer.Multiple.Programs.Calculate.Header' , 
                                                                   'pTransferFrom' , sTransferFrom ,
                                                                   'pTransferTo' , sTransferTo );
      EndIf;
   EndIf;


   If ( sDirection @= 'ADD' );

      TransferStatus = ATTRS ( sTransferDim , pTransfer , 'Active' );
      If ( TransferStatus @= '1' ); 
              sAdditionalBudget =pTransfer ;
              
              ReturnResult = Executeprocess ( 'AJ.Transfer.Calculate.Additional.Budget' , 
                                                                   'pAdditionalBudget' , sAdditionalBudget );
      EndIf;
   EndIf;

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
