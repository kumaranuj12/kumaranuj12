601,100
602,"IFS.Transfer.Calculate"
562,"NULL"
586,
585,
564,
565,"y>[bMx>3263b3G<Uu_>V>kxE8aCN]4HlJw1LA_59d6K83pN1KLupqpN>m[uzhBwxX=Opl<NPjVw@Hi=T:u<CnF<Ak;X`Ok[KD^K?Quiy6PFuKeiWhwpujoS_\mSw06kr3227Vr<m^LaqBSV]9J^FkT>h6OHSA6w7y^NX`2orEw=BTm1Xs<jk]t;MCAR`W6:oMJk:kUHY"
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
589,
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
572,163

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
   sElementProgram = CellGetS ( sCubeTransfer , sElementName , 'Program' );
#   sElementDepartment = SubSt ( DimensionElementPrincipalName ( 'Operation Program' , sElementProgram ) , 1 , 4 );
     sElementDepartment = SubSt ( DimensionElementPrincipalName ( 'Program' , sElementProgram ) , 1 , 4 );

## in case transfer (From )


   If ( sElementDirection @= 'From' );

#    Add Department to the Element department attribute
      If ( sElementDepartment @= '' );
         sMessage =  'Make sure that element ' | sElementName | ' has program value' ;
         AsciiOutput( sDebugFile, sMessage );
      Else;
         AttrPutS ( sElementDepartment , sTransferDim , sElementName , 'Department' );
      EndIf;

      TransferStatus = ATTRS ( sTransferDim , sElementName , 'Active' );
      If ( TransferStatus @= '1' ); 
              sTransferFrom = sElementName ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;
              
              ReturnResult = Executeprocess ( 'IFS.Transfer.CalculateHeader' , 
                                                                   'pTransferFrom' , sTransferFrom ,
                                                                   'pTransferTo' , sTransferTo );
      EndIf;
   EndIf;


## in case Additional budget 


   If ( sElementDirection @= 'ADD' );

#    Add Department to the Element department attribute
      If ( sElementDepartment @= '' );
         sMessage =  'Make sure that element ' | sElementName | ' has program value' ;
         AsciiOutput( sDebugFile, sMessage );
      Else;
         AttrPutS ( sElementDepartment , sTransferDim , sElementName , 'Department' );
      EndIf;

      TransferStatus = ATTRS ( sTransferDim , sElementName , 'Active' );
      If ( TransferStatus @= '1' ); 
              sAdditionalBudget = sElementName ;
             
              
              ReturnResult = Executeprocess ( 'IFS.Transfer.Calculate Additional Budget' , 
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
              
              ReturnResult = Executeprocess ( 'IFS.Transfer.CalculateHeader' , 
                                                                   'pTransferFrom' , sTransferFrom ,
                                                                   'pTransferTo' , sTransferTo );
      EndIf;
   EndIf;


   If ( sDirection @= 'ADD' );

      TransferStatus = ATTRS ( sTransferDim , pTransfer , 'Active' );
      If ( TransferStatus @= '1' ); 
              sAdditionalBudget =pTransfer ;
              
              ReturnResult = Executeprocess ( 'IFS.Transfer.Calculate Additional Budget' , 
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
