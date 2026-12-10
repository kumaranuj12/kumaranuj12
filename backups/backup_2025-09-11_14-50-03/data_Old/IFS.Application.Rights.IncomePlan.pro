601,100
602,"IFS.Application.Rights.IncomePlan"
562,"NULL"
586,
585,
564,
565,"boa@ETW4[OSjh>_H`I4QkNz^<1;u<<rdzAoj<JRmuGVji3W[jzF[=obKdQFBwrM9q7h\RmH88LnkLsOeAZeGrJ;;CamP[;aVLZqtQ<aiIOc9:le4toXyNwovs^>nL`T=;iQ3Yl6vgj5H[S_LcKO@GhLb`Y;0U]A1[6[Dv0fYiM=ly<9^_rA2Vu2TUkLRtk@]QNIx\HJL"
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
572,120

#****Begin: Generated Statements***
#****End: Generated Statements****



#===============================================================
#  Description:
#  Process generates rights file (ELIST) to TM1  application Income Plan
#  "خطة الإيرادات"
#  Right as follwoing:
#  Finance_Approve Group:
#                             Submit on the consolidation element : "All Departments"
#                             Review Depth: "All"
#                             View Depth: "All"
#
#  DeptNo_Review Group (Where DeptNo will be changed with dertment number)
#                             Submit on the consolidation element : "Dept - DeptNo"
#                                          Review Depth: "All"
#                                          View Depth: "All"
#                           
#
#   DeptNo_Entry  Group (Where Deptno will be changed with dertment number)
#                             Submit on all leaf elements
#
#   1001_Income  Group 
#                             View on all 1001 elements
#
#
#=======================================
#  Date: 05 May, 2018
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

   sOutputFile = 'Income_Plan_rights.txt';

   sFileName = sServer | '\' | sDestinationFolder | '\' | sOutputFile ;

   sDimName = 'Income Program';

   nDimIndex = 1;
   nDimSize = DIMSIZ ( sDimName );

#================================
# Initialize TI variables

   DatasourceASCIIDelimiter=Char(9);
   DatasourceASCIIQuoteCharacter='';
#   SetOutputCharacterSet( sFileName, CharacterSet );

#================================
# Write rights file header line

   ASCIIOUTPUT ( sFileName , 'EListItemName' , 'CamObjectName' , 'EListItemUserRights' , 'CamNamespaceName' , 'CamObjectType' , 'ViewDepth' , 'ReviewDepth' ); 

#================================
#  Loop on dimension elements
#  and write the rights for each element

     WHILE ( nDimSize >= nDimIndex );

           sElName = DIMNM ( sDimName , nDimIndex );

           If ( sElName @= 'All Departments' );
                ASCIIOUTPUT ( sFileName , sElName , 'Cognos/Finance_Approval' , 'Submit' , '--' , 'Group' , 'ALL' , 'ALL' ); 
                ASCIIOUTPUT ( sFileName , sElName , 'Cognos/Finance_Income_Read' , 'View' , '--' , 'Group' , 'ALL' , '--' ); 


           ElseIf ( SUBST( sElName , 1 , 3 ) @= 'Dep' );
                   sDepNo = SUBST ( sElName , 7 , 4 );
                If ( sDepNo @= '1001' );
                   sGroupName = 'Cognos/1001_Income' ;
                   ASCIIOUTPUT ( sFileName , sElName , sGroupName  , 'View' , '--' , 'Group' , 'ALL' , '--' );
                EndIf;
                   sGroupName = 'Cognos/' | sDepNo | '_Review' ;
                   ASCIIOUTPUT ( sFileName , sElName , sGroupName  , 'Submit' , '--' , 'Group' , 'ALL' , 'ALL' );

            ElseIf ( ELLEV ( sDimName , sElName ) = 0 );
                sDepNo = SUBST ( sElName , 1 , 4 );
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
