601,100
602,"IFS.Transfer.Confirm"
562,"NULL"
586,
585,
564,
565,"l>A\g^PM_I52aQI\eP6p5HzV8eJ>rLCKd>EJk]^]F8gPt0\U]mf9g:Nt@>;4I1a]y>Gfy3z[oeFXdUYfDgmS2of8xt[lSk`qqYRVcDDi0vPtf>Zio?x\<BXK4N]151Mi[]Juy0hS@rDq:j9\Nq0rMMQ6WOHK7iEnJQMv1Sw9h0lWO>EQ5<hVM<3i`YO@c@007AGu:f=b"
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
pTransfer,""
637,1
pTransfer,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,186

#****Begin: Generated Statements***
#****End: Generated Statements****


#================================================================
#  Process Description:
#                    process loop on transfer dimension elements and find 
#                    'transfer from' elements and additional budget elment  and test the element status 
#                    then call proper confirmation process according to the status    (New ,review ,Digital ,Finance )            
#------------------------------------------------------------------
#
# Auther: Muhammad Eissa && Ahmed reda
#
# Date: 12  August 2018
#
#================================================================

#===================
# Constants

cProcess = GetProcessName();
cTimeStamp = TimSt( Now, '\Y\m\d\h\i\s' );
sRandomInt = NumberToString( INT( RAND( ) * 1000 ));
cDebugFile = GetProcessErrorFileDirectory | cProcess | '.' | cTimeStamp | '.' | sRandomInt ;

#===================
# Initialization

sCubeTransfer = 'Budget Transfers';

sTansferDim = 'Transfer';
sYearDim = 'Year';
sDepartmentDim = 'Department';


  # Set debug file name
  sDebugFile = cDebugFile | 'Prolog.debug';

  # Log start time
  AsciiOutput( sDebugFile, 'Process Started: ' | TimSt( Now, '\d-\m-\Y \h:\i:\s' ) );

ErrorCount = 0;


   sElementName = DimensionElementPrincipalName ( sTansferDim , pTransfer );
   sElementDirection = AttrS ( sTansferDim , sElementName , 'Direction' );
   sElementStatus = Attrs ( sTansferDim , sElementName , 'Status' );
   sElementDepartment = Attrs ( sTansferDim , sElementName , 'Department' );

  # Log Variables
  AsciiOutput( sDebugFile, 'Current Element: ' | sElementName  );
  AsciiOutput( sDebugFile, 'Element Direction: ' | sElementDirection );
  AsciiOutput( sDebugFile, 'ElementStatus : ' | sElementStatus );
  AsciiOutput( sDebugFile, 'ElementDepartment: ' | sElementDepartment  );

## in case Transfer  

   If ( sElementDirection @= 'From' );
      sCreatorStatus = CellGetS ( sCubeTransfer , sElementName , 'Creator Status' );

      # Log Path entered
      AsciiOutput( sDebugFile, 'Transfer element (From) detected' );
      AsciiOutput( sDebugFile, 'Transfer element status : ' | sCreatorStatus );

      If ( sElementStatus @= 'New'  & sCreatorStatus @= 'رفع الطلب');

      # Log action catched
      AsciiOutput( sDebugFile, 'Action submit detected for status New, Confirm.New will run' );
 
              sTransferFrom = sElementName ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;
              ReturnResult = Executeprocess ( 'IFS.Transfer.Confirm.New' , 
                                                                   'pTransferFrom' , sTransferFrom ,
                                                                   'pTransferTo' , sTransferTo);
      ElseIf ( sElementStatus @= 'Review' ) ;

      # Log action catched
      AsciiOutput( sDebugFile, 'Action submit detected for status Review, Confirm.Review will run' );

              sTransferFrom = sElementName ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;
              ReturnResult = Executeprocess ( 'IFS.Transfer.Confirm.Review' , 
                                                                   'pTransferFrom' , sTransferFrom ,
                                                                   'pTransferTo' , sTransferTo);          
      ElseIf ( sElementStatus @= 'Digital' ) ;

      # Log action catched
      AsciiOutput( sDebugFile, 'Action submit detected for status Digital, Confirm.Digital will run' );

              sTransferFrom = sElementName ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;
              ReturnResult = Executeprocess ( 'IFS.Transfer.Confirm.Digital' , 
                                                                   'pTransferFrom' , sTransferFrom ,
                                                                   'pTransferTo' , sTransferTo);    
      ElseIf ( sElementStatus @= 'Review of budget government management' ) ;

      # Log action catched
      AsciiOutput( sDebugFile, 'Action submit detected for status Digital, Confirm.Digital will run' );

              sTransferFrom = sElementName ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;
              ReturnResult = Executeprocess ( 'IFS.Transfer.Confirm.Government.Budget.Department' , 
                                                                   'pTransferFrom' , sTransferFrom ,
                                                                   'pTransferTo' , sTransferTo);        
      ElseIf ( sElementStatus @= 'Finance' ) ;

      # Log action catched
      AsciiOutput( sDebugFile, 'Action submit detected for status Finance, Confirm.Finance will run' );

              sTransferFrom = sElementName ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;
              ReturnResult = Executeprocess ( 'IFS.Transfer.Confirm.Finance' , 
                                                                   'pTransferFrom' , sTransferFrom ,
                                                                   'pTransferTo' , sTransferTo);   
         
      EndIf;
   EndIf;

              #====== Export Transfer ======#
              sStatus = ATTRS ( 'Transfer', pTransfer , 'Status' );
              If ( sStatus @= 'Closed' );
#                    Executeprocess ( 'IFS.Transfer.Export' , 
#                                                 'pTransfer' , pTransfer );

                    Executeprocess ( 'AJ.Transfer.Multiple.Programs.Export' , 
                                                 'pTransfer' , pTransfer );

              EndIf;   



## in case addititonal budget 




  If ( sElementDirection @= 'ADD' );
      sCreatorStatus = CellGetS ( sCubeTransfer , sElementName , 'Creator Status' );
      If ( sElementStatus @= 'New'  & sCreatorStatus @= 'رفع الطلب'); 
              sAdditionalBudget = sElementName ;
              ReturnResult = Executeprocess ( 'IFS.Transfer.Confirm Additional Budget.New' , 
                                                                    'pAdditionalBudget' , sAdditionalBudget);

      ElseIf ( sElementStatus @= 'Review' ) ;
               sAdditionalBudget = sElementName ;
              ReturnResult = Executeprocess ( 'IFS.Transfer.Confirm Additional Budget.Review' , 
                                                                   'pAdditionalBudget' , sAdditionalBudget);   
       
      ElseIf ( sElementStatus @= 'Digital' ) ;
               sAdditionalBudget  = sElementName ;
              ReturnResult = Executeprocess ( 'IFS.Transfer.Confirm Additional Budget.Digital' , 
                                                                 'pAdditionalBudget' , sAdditionalBudget);    

      ElseIf ( sElementStatus @= 'Review of budget government management' ) ;
               sAdditionalBudget  = sElementName ;
              ReturnResult = Executeprocess ( 'IFS.Transfer.Confirm Additional Budget.Government.Budget.Department' , 
                                                                 'pAdditionalBudget' , sAdditionalBudget);    
      
      ElseIf ( sElementStatus @= 'Finance' ) ;
             sAdditionalBudget  = sElementName ;
              ReturnResult = Executeprocess ( 'IFS.Transfer.Confirm Additional Budget.Finance' , 
                                                                 'pAdditionalBudget' , sAdditionalBudget);     
       
      EndIf;
   EndIf;
  
#              #====== Export Transfer ======#
#              sStatus = ATTRS ( 'Transfer', pTransfer , 'Status' );
#              If ( sStatus @= 'Closed' );
#                    Executeprocess ( 'IFS.Transfer.Export' , 
#                                                 'pTransfer' , pTransfer );


              #====== Export Transfer ======#
              sStatus = ATTRS ( 'Transfer', pTransfer , 'Status' );
              If ( sStatus @= 'Closed' );
                    Executeprocess ( 'IFS.Transfer.Export' , 
                                                 'pTransfer' , pTransfer );

#                    Executeprocess ( 'AJ.Transfer.Multiple.Programs.Export' , 
#                                                 'pTransfer' , pTransfer );

          ENDIF;  


573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,3

#****Begin: Generated Statements***
#****End: Generated Statements****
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
