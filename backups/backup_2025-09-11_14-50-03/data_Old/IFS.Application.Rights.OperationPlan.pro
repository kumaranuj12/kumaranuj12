601,100
602,"IFS.Application.Rights.OperationPlan"
562,"NULL"
586,
585,
564,
565,"uGh:UJ3HpMEH8QD^2S=P`aNXy>ir[KG0]f[6EFWAMHYjsnx1N;3av=KP:y]XUGu=ZA?GBI8Siz<7ka[rb0oOJ;3SL:ShXTP_F3w]]XgxhwLJdS[FASQdnTTTpfIk[E;8LWVp3ckG8YiGHm7pzrrkWEXQNdCG7d>v99<zSnPI4=a7gRhiR3EPGL\QzAtf]R?FLt3BQwy1"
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
572,136

#****Begin: Generated Statements***
#****End: Generated Statements****



#===============================================================
#  Description:
#  Process generates rights file (ELIST) to TM1  application Operation Plan
#  "خطة العمليات التشغيلية"
#  Right as follwoing:
#  Finance_Approve Group:
#                             Submit on the consolidation element : "All Departments"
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
#                             Edit on all leaf elements
#
#   Digital_Approve Group:
#                             Submit (Digital - Department) elements only except 'Digital - 0101'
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

   sOutputFile = 'Operation_Plan_rights.txt';

# Construct full file path name
sFileName = sServer | '\' | sDestinationFolder | '\' | sOutputFile ;

   sDimName = 'Operation Program';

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

           If ( SUBST( sElName , 1 , 3 ) @= 'Dep' );
                sDepNo = SUBST ( sElName , 7 , 4 );
# Assign View to department review group for Department level
                sGroupName = 'Cognos/' | sDepNo | '_Review' ;
                ASCIIOUTPUT ( sFileName , sElName , sGroupName  , 'View' , '--' , 'Group' , 'ALL' , '--' );
# Assign View to department entry group for Department level
                sGroupName = 'Cognos/' | sDepNo | '_Entry' ;
                ASCIIOUTPUT ( sFileName , sElName , sGroupName  , 'View' , '--' , 'Group' , 'ALL' , '--' );

            ElseIf ( ATTRS( sDimName , sElName , 'Level' ) @= 'Strategy Goal' % 
                        ATTRS( sDimName , sElName , 'Level' ) @= 'Digital Strategy Goal' );
# Assign Submit to group for Goal level elements ( Digital or Non Digital)
                 sGroupName = 'Cognos/' | sDepNo | '_Review' ;
                ASCIIOUTPUT ( sFileName , sElName , sGroupName  , 'Submit' , '--' , 'Group' , 'ALL' , 'ALL' );

           ElseIf (  ATTRS( sDimName , sElName , 'Level' ) @= 'Digital Programs' & sElName @<> 'Digital - 0101');
# Assign Submit to Digital Approve group for Digital Programs level elements
                  sGroupName = 'Cognos/Digital_Approval' ;
                 ASCIIOUTPUT ( sFileName , sElName , sGroupName  , 'Submit' , '--' , 'Group' , 'ALL' , 'ALL' );

            ElseIf  ( sElName @= 'All Departments' );
                ASCIIOUTPUT ( sFileName , sElName , 'Cognos/Finance_Approval' , 'Submit' , '--' , 'Group' , 'ALL' , 'ALL' ); 


            ElseIf ( ELLEV ( sDimName , sElName ) = 0 );
                 sDepNo = SUBST ( sElName , 1 , 4 );
# Assign Edit and Submit to Entry group for all leaf elements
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
