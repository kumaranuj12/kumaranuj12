601,100
602,"05092019"
562,"NULL"
586,
585,
564,
565,"j2_U5FYDt\ayfJ4PfhSY_zS:TLr4PH42`Fsq>GAq69_z[pftjV47q^FwvF\[Lfu7>J5xkI=b\B?9AWgDm]L>Bjk@oXFb@<KXZhIyZ9R7O:VlDVQ]>UxSg=nbc99t<kwDJVxntuW]gGclH>]F^Ud=BMU2bq_]nM^thXk<c0ASBB;WsFndv[sg@Xn7?HPdnL_e72F@DtMo"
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
572,63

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

#=============================================
# start loop on 'Transfer' dimension
# find Transfer from elements
# and test if the element is active
# before clacute it

   sElementDirection = AttrS ( sTransferDim , '2019 - 0801 - 17 ADD' , 'Direction' );
   sElementProgram = CellGetS ( sCubeTransfer , '2019 - 0801 - 17 ADD' , 'Program' );
   sElementDepartment = SubSt ( DimensionElementPrincipalName ( 'Program' , sElementProgram ) , 1 , 4 );

AsciiOutput( sDebugFile,  sElementDepartment );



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
