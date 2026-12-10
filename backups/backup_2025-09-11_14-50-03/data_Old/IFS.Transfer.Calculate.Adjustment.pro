601,100
602,"IFS.Transfer.Calculate.Adjustment"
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
pTransferAdj
561,1
2
590,1
pTransferAdj,"None"
637,1
pTransferAdj,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,134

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



sTransfersDimAdj = 'Adjustment Transfer';
sAdjCubeTransfer = 'Adjustment Budget Transfer';


#=============================================
# Testing parameter value

IF ( pTransferAdj @= 'None' );

#=============================================
# start loop on 'Transfer' dimension
# find Transfer from elements
# and test if the element is active
# before clacute it

nDimSize = DimSIZ ( sTransfersDimAdj );

While ( nDimSize > 0 );


      sElementNameAdj = DimNM ( sTransfersDimAdj , nDimSize );
   sElementDirectionAdj = AttrS ( sTransfersDimAdj , sElementNameAdj , 'Direction' );
  
   sElementProgramAdj = CellGetS ( sAdjCubeTransfer , sElementNameAdj , 'Program' );

      sElementDepartmentAdj = SubSt ( DimensionElementPrincipalName ( 'Program' , sElementProgramAdj ) , 1 , 4 );



## in case Adjustment budget 


   If ( sElementDirectionAdj @= 'ADJ' );

#    Add Department to the Element department attribute
      If ( sElementDepartmentAdj @= '' );
         sMessage =  'Make sure that element ' | sElementNameAdj | ' has program value' ;
         AsciiOutput( sDebugFile, sMessage );
      Else;
         AttrPutS ( sElementDepartmentAdj , sTransfersDimAdj , sElementNameAdj , 'Department' );
      EndIf;

      TransferStatus = ATTRS ( sTransfersDimAdj , sElementNameAdj , 'Active' );
      If ( TransferStatus @= '1' ); 
              sAdjustmentBudget = sElementNameAdj ;
             
              
              ReturnResult = Executeprocess ( 'IFS.Transfer.Calculate New Adjustment Budget' , 
                                                                   'pAdjustmentBudget' , sAdjustmentBudget );
      EndIf;
   EndIf;
  
  
  
  nDimSize = nDimSize - 1;

End;

#=========================================
#  The Else statement for testing the parameter value

ELSE;

   
     pTransferAdj = DimensionElementPrincipalName ( sTransfersDimAdj , pTransferAdj );
  
   
       If ( DimIX ( sTransfersDimAdj , pTransferAdj ) = 0 );
        sMessage = 'Invalid transfer from element - : ' | pTransferAdj ;
        AsciiOutput( sDebugFile, sMessage );
        ProcessQuit;
    EndIf;
 
      sDirectionAdj= AttrS ( sTransfersDimAdj , pTransferAdj , 'Direction' );
 

  If ( sDirectionAdj @= 'ADJ' );

      TransferStatus = ATTRS ( sTransfersDimAdj , pTransferAdj , 'Active' );
      If ( TransferStatus @= '1' ); 
              sAdjustmentBudget =pTransferAdj ;
              
              ReturnResult = Executeprocess ( 'IFS.Transfer.Calculate New Adjustment Budget' , 
                                                                   'pAdjustmentBudget' , sAdjustmentBudget );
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
