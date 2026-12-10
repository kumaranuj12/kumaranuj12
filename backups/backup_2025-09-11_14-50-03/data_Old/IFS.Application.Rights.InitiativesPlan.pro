601,100
602,"IFS.Application.Rights.InitiativesPlan"
562,"NULL"
586,
585,
564,
565,"zTkM^OVRAS1P3_x:@ci>Xp?TF4a\LPqs>sBoN7:luYeW_b:EVR\oPSi:cg>x7ns8oA5dpB6xB@:sV90b7F=0v5ZC9Q95e7;Cy5ZCk<nu_3ES`iu>?3JFK[hd7Jt]kvrgpJOw2aMNder7rJg6\s?cuJ:kbB<cuL2G;istd=TIL>GTduCki6gbTI^eTcDqu=>7fh1]C0z0"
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
560,0
561,0
590,0
637,0
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,142

#****Begin: Generated Statements***
#****End: Generated Statements****



#===============================================================
#  Description:
#  Process generates rights file (ELIST) to TM1  application Initiatives Plan
#  "خطة المبادرات"
#  Right as follwoing:
#  Finance_Approve Group:
#                             Submit on the consolidation element : "All Departments"
#                                     Review Depth: "All"
#                                     View Depth: "All"
#
#  Strategy_Approve Group:
#                             Submit on the consolidation element : "Executive Council"
#                                     Review Depth: "All"
#                                     View Depth: "All"
#
#  Digital_Approve Group:
#                             Submit on the consolidation element : "Digital Approve"
#                                     Review Depth: "All"
#                                     View Depth: "All"
#
#  DeptNo_Review Group (Where DeptNo will be changed with department number)
#                             Submit on Department consolidation element ( DepNo )
#                                     Submit Depth: "All"
#                             Submit Digit Department cosolidation elements (DepNo - Review Digital)
#                                     Review Depth: "All"
#                                     View Depth: "All"
#
#   DeptNo_Entry  Group (Where Deptno will be changed with department number)
#                             Submit on leaf digital element ( DepNo - Digital )
#                                     Review Depth: "All"
#                                     View Depth: "All"
#                             Submit on all leaf non digital elements ( DepNo - Non Digital )
#                                     Review Depth: "All"
#                                     View Depth: "All"
#
#=======================================
#  Date: 06 May, 2018
#
#  Auther:
#             Muhammad Eissa
#
#===============================================================




#================================
# Initialize variables

# Check RunMode if Development 1 or Production 2 to retrive server name

sRunMode = CellGetS ( 'cGeneral Settings' , 'Server Type' , 'Value' );
  
   If ( sRunMode @= 'Dev' );
       sServer = CellGetS( 'cGeneral Settings', 'Development Server', 'Value');
   ElseIf ( sRunMode @= 'Prod' );
       sServer = CellGetS( 'cGeneral Settings', 'Production Server', 'Value');
   Else;
       ProcessQuit;
   EndIf;

# Get source file path from control cube

   sDestinationFolder = CellGetS( 'cGeneral Settings', 'Export files', 'Value');

    sOutputFile = 'Initiatives_ Plan_rights.txt';

# Construct full file path name
sFileName = sServer | '\' | sDestinationFolder | '\' | sOutputFile ;

   sDimName = 'Digital Department';

   nDimIndex = 1;
   nDimSize = DIMSIZ ( sDimName );

#================================
# Initialize TI variables

   DatasourceASCIIDelimiter=Char(9);
   DatasourceASCIIQuoteCharacter='';

#================================
# Write rights file header line

   ASCIIOUTPUT ( sFileName , 'EListItemName' , 'CamObjectName' , 'EListItemUserRights' , 'CamNamespaceName' , 'CamObjectType' , 'ViewDepth' , 'ViewDepth' ); 

#================================
#  Loop on dimension elements
#  and write the rights for each element

     WHILE ( nDimSize >= nDimIndex );

           sElName = DIMNM ( sDimName , nDimIndex );

           If ( sElName @= 'All Departments' );
# Assign submit to Finanace_Approval
               ASCIIOUTPUT ( sFileName , sElName , 'Cognos/Finance_Approval' , 'Submit' , '--' , 'Group' , 'ALL' , 'ALL' ); 

           ElseIf ( sElName @= 'Executive Council' );
# Assign submit to Startegy_Approval
               ASCIIOUTPUT ( sFileName , sElName , 'Cognos/Strategy_Approval' , 'Submit' , '--' , 'Group' , 'ALL' , 'ALL' ); 

           ElseIf ( sElName @= 'Digital Approve' );
# Assign submit to Digital_Approval
                 ASCIIOUTPUT ( sFileName , sElName , 'Cognos/Digital_Approval' , 'Submit' , '--' , 'Group' , 'ALL' , 'ALL' );

           ElseIf( ATTRS ( sDimName , sElName , 'Level' ) @= 'Department' );
# Assign Submit to department review group for Department level
                sGroupName = 'Cognos/' | sElName  | '_Review' ;
                ASCIIOUTPUT ( sFileName , sElName , sGroupName  , 'Submit' , '--' , 'Group' , 'ALL' , 'ALL' );

            ElseIf ( ATTRS( sDimName , sElName , 'Level' ) @= 'Department Digital' );
# Assign Submit to group for digital department level elements
                  sDepNo = SUBST ( sElName , 1 , 4 );
                 sGroupName = 'Cognos/' | sDepNo | '_Review' ;
                ASCIIOUTPUT ( sFileName , sElName , sGroupName  , 'Submit' , '--' , 'Group' , 'ALL' , 'ALL' );

           ElseIf (  ELLEV ( sDimName , sElName ) = 0 );
# Assign Submit to Digital Approve group for Digital Programs level elements
                  sDepNo = SUBST ( sElName , 1 , 4 );
                  sGroupName = 'Cognos/' | sDepNo | '_Entry' ;
                 ASCIIOUTPUT ( sFileName , sElName , sGroupName  , 'Submit' , '--' , 'Group' , 'ALL' , 'ALL' );

            EndIf;

            nDimIndex = nDimIndex + 1;

       END;
 

                



  
   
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
