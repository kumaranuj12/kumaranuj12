601,100
602,"IFS.Application.Rights.InitiativesBudget"
562,"NULL"
586,
585,
564,
565,"mua`dm<X?2rhTa\xUC0EuMVLAJ[b]sicGq\pRYZNk>Mw=geZM4BpgkURoF\bQwV3cP17B;8f\KsWN]CiZZfuWC:ehNk[o<L2>\>evUTwh9p\2w40j\7z>HIWO7AV7cXf>_lGk9IpeR>sf?9Y@``J5X[IVYhYxBmNMoFaMkbhSkF9ywkNQ>MtcA7y1IxjT?EC5y5r^cGP"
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
572,140

#****Begin: Generated Statements***
#****End: Generated Statements****



#===============================================================
#  Description:
#  Process generates rights file (ELIST) to TM1  application Operation Plan
#  "موازنة المبادرات"
#  Right as follwoing:
#  Finance_Approve Group:
#                             Submit on the consolidation element : "All Departments"
#                                     Review Depth: "All"
#                                     View Depth: "All"
#
#  Strategy_Approval Group
#                             Submit on department consolidation elements except 'Dep - 0101'
#                                     Review Depth: "All"
#                                     View Depth: "All"
#
#  Digital_Approval Group
#                             Submit on department digital consolidation elements except 'Digital - 0101'
#                                     Review Depth: "All"
#                                     View Depth: "All"
#
#  DeptNo_Review Group (Where DeptNo will be changed with department number)
#                             View on Department consolidation element ( Dep - DepNo )
#                                     View Depth: "All"
#                             Submit Goal elements (Digital or non Digital)
#                                     Review Depth: "All"
#                                     View Depth: "All"
#
#   DeptNo_Entry  Group (Where Deptno will be changed with department number)
#                             View on Department consolidation element ( Dep - DepNo )
#                                     View Depth: "All"
#                             Submit on all leaf elements
#
#
#=======================================
#  Date: 22 May, 2018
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

   sOutputFile = 'Initiatives_Budget_rights.txt';

# Construct full file path name
sFileName = sServer | '\' | sDestinationFolder | '\' | sOutputFile ;

   sDimName = 'Initiative - Budget';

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

           If  ( sElName @= 'All Departments' );
                ASCIIOUTPUT ( sFileName , sElName , 'Cognos/Finance_Approval' , 'Submit' , '--' , 'Group' , 'ALL' , 'ALL' ); 
#                ASCIIOUTPUT ( sFileName , sElName , 'Cognos/Strategy_Approval' , 'View' , '--' , 'Group' , 'ALL' , '--' ); 

           ElseIf ( SUBST( sElName , 1 , 3 ) @= 'Dep' );
                sDepNo = SUBST ( sElName , 7 , 4 );
# Assign View to department review group for Department level
                sGroupName = 'Cognos/' | sDepNo | '_Review' ;
                ASCIIOUTPUT ( sFileName , sElName , sGroupName  , 'View' , '--' , 'Group' , 'ALL' , '--' );
# Assign View to department entry group for Department level
                sGroupName = 'Cognos/' | sDepNo | '_Entry' ;
                ASCIIOUTPUT ( sFileName , sElName , sGroupName  , 'View' , '--' , 'Group' , 'ALL' , '--' );
#Assign Submit to Strategy_approval group for department level except 'Dep - 0101'
                If ( sElName @<> 'Dep - 0101' );
                      ASCIIOUTPUT ( sFileName , sElName , 'Cognos/Strategy_Approval' , 'Submit' , '--' , 'Group' , 'ALL' , 'ALL' ); 
                EndIf;
            ElseIf ( ATTRS( sDimName , sElName , 'Level' ) @= 'Strategy Goal' % 
                        ATTRS( sDimName , sElName , 'Level' ) @= 'Digital Strategy Goal' );
# Assign Submit to department review group for Goal level elements ( Digital or Non Digital)
                 sGroupName = 'Cognos/' | sDepNo | '_Review' ;
                ASCIIOUTPUT ( sFileName , sElName , sGroupName  , 'Submit' , '--' , 'Group' , 'ALL' , 'ALL' );

           ElseIf (  ATTRS( sDimName , sElName , 'Level' ) @= 'Digital Programs' );
# Assign Submit to Digital Approve group for Digital Programs level elements except 'Digital - 0101'
                 If ( sElName @<> 'Digital - 0101' );
                       sGroupName = 'Cognos/Digital_Approval' ;
                       ASCIIOUTPUT ( sFileName , sElName , sGroupName  , 'Submit' , '--' , 'Group' , 'ALL' , 'ALL' );
                 EndIf;

            ElseIf ( ELLEV ( sDimName , sElName ) = 0 );
                 sDepNo = SUBST ( sElName , 1 , 4 );
# Assign Submit to Entry group for all leaf elements
                 sGroupName = 'Cognos/' | sDepNo | '_Entry' ;
                ASCIIOUTPUT ( sFileName , sElName , sGroupName  , 'Submit' , '--' , 'Group' , '--' , '--' );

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
