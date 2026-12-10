601,100
602,"AJ.Transfer.Confirm.Export.To.Old.Table"
562,"NULL"
586,
585,
564,
565,"cM3aqOj4MBHQL`X>^2P@zxhnpBi:YRy4TCrV3G[zxJ@]U>ZgKMx>cnzem[ur1q7aZU>N<<`:k=4=xfKuSzJ@SJywu\tBEQcd31Zig^4CN6kIQ:q:[GD8YhOdh@=bZc21CUZJ[P2N>D_17x>G:xhuA1mFM>wo<rDST:mwpTKqj`k5w]FjY8H6DEQEa>HLTJ7rwA\NPw5z"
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
pTransfer,"2022 - 1001 - 6 ADD"
637,1
pTransfer,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,80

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

sStatus = ATTRS ( 'Transfer', pTransfer , 'Status' );

   If ( sElementDirection @= 'From' &   sStatus @= 'Closed' );

                    Executeprocess ( 'IFS.Transfer.Export' , 
                                                 'pTransfer' , pTransfer );
  
   EndIf;


## in case addititonal budget 

sStatus = ATTRS ( 'Transfer', pTransfer , 'Status' );


  If ( sElementDirection @= 'ADD' & sStatus @= 'Closed' );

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
