601,100
602,"AJ.Transfer.Import Status.Export Data"
562,"NULL"
586,
585,
564,
565,"cHpayV7VQ3`JLGtZk_o\]Q[RywGI7]qf9oYKV;BJPMhpr9>7aMlL45W7TZa37=scuTOo9wjGl[TN?BdF65D\VIi_Zup;q5A3_ZFB@nhdlh^d4xg^^>4x7HNjl`WJ2PNA72NAE1cBWAspR4RcQ:YINsqj0[h2qc6wAN]=wg5INGf;xmqDyL2vk2YJsxaifx>gFelZx25g"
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
pTransfer,"2022 - 1001 - 53 From"
637,1
pTransfer,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,93

#****Begin: Generated Statements***
#****End: Generated Statements****

EXECUTEPROCESS ('AJ.Cube.Import.Transfer.Status');
EXECUTEPROCESS ('AJ.Cube.Import.Additional.Budget.Status');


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


     ENDIF;  
 
 
  
              #====== Export Transfer ======#
              sStatus = ATTRS ( 'Transfer', pTransfer , 'Status' );
              If ( sStatus @= 'Closed' );
                    Executeprocess ( 'IFS.Transfer.Export' , 
                                                 'pTransfer' , pTransfer );
              EndIf;   

## in case addititonal budget 




              #====== Export Transfer ======#
              sStatus = ATTRS ( 'Transfer', pTransfer , 'Status' );
              If ( sStatus @= 'Closed' );
                    Executeprocess ( 'IFS.Transfer.Export' , 
                                                 'pTransfer' , pTransfer );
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
