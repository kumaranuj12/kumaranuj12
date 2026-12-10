601,100
602,"New.AJ.Addition.Confirm"
562,"NULL"
586,
585,
564,
565,"t6<W<cZgZt5H7iDUqPw1ak;f:5iA=4W4lQBxTiYRA=7GIFM^K9G^a6C`4o[<Hj>9swa4o9x1htjMM4VXx_6gTAcn`NXOu]oz]3waYsbF83S:SU9clbYYYzc=[oGnbu2AW?G_cjbmeU8nYz=dJ]UdgocMKdHPv9;3qjY0:TNqBQi2h2_j09b_H@;t8Z21h^@SzNzy3REK"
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
pTransfer,"2022 - 1001 - 7 ADD"
637,1
pTransfer,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,291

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

   If ( sElementDirection @= 'ADD' );
      sCreatorStatus = CellGetS ( sCubeTransfer , sElementName , 'Creator Status' );

      # Log Path entered
      AsciiOutput( sDebugFile, 'Transfer element (From) detected' );
      AsciiOutput( sDebugFile, 'Transfer element status : ' | sCreatorStatus );

######### New ###########

sStatus = ATTRS ( 'Transfer', pTransfer , 'Status' );
             
If ( sStatus @= 'New' );
                   
 Executeprocess ( 'New.AJ.Additional.Budget.Export.New' , 
                                                 'pTransfer' , pTransfer );
ENDIF;  


If ( sElementStatus @= 'New'  & sCreatorStatus @= 'رفع الطلب');

# Log action catched
AsciiOutput( sDebugFile, 'Action submit detected for status New, Confirm.New will run' );
 
sTransferFrom = sElementName ;
ReturnResult = Executeprocess ( 'New.AJ.Additional.Budget.Confirm.New' , 
                                                                   'pTransferFrom' , sTransferFrom  );
ENDIF;

####################################

########## Review ###################

sReviewStatus = CellGetS ( sCubeTransfer , sElementName , 'Review status' );

If ( sStatus @= 'Review' & sReviewStatus @= 'موافقة' );
                   
 Executeprocess ( 'New.AJ.Additional.Budget.Export.Review' , 
                                                 'pTransfer' , pTransfer );
ENDIF;


If ( sElementStatus @= 'Review' ) ;

      # Log action catched
      AsciiOutput( sDebugFile, 'Action submit detected for status Review, Confirm.Review will run' );

              sTransferFrom = sElementName ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;
              ReturnResult = Executeprocess ( 'New.AJ.Additional.Budget.Confirm.Review' , 
                                                                   'pTransferFrom' , sTransferFrom ); 

ENDIF;

############ Digital ##################

sDigitalStatus = CellGetS ( sCubeTransfer , sElementName , 'Digital approve' );

If ( sStatus @= 'Digital' & sDigitalStatus @= 'موافقة' );
                   
 Executeprocess ( 'New.AJ.Transfer.Export.Digital' , 
                                                 'pTransfer' , pTransfer );
ENDIF;

     If ( sElementStatus @= 'Digital' ) ;

      # Log action catched
      AsciiOutput( sDebugFile, 'Action submit detected for status Digital, Confirm.Digital will run' );

              sTransferFrom = sElementName ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;
              ReturnResult = Executeprocess ( 'New.AJ.Additional.Budget.Confirm.Digital' , 
                                                                   'pTransferFrom' , sTransferFrom ); 

endif;

######### Administration review #############

sCreatorExportStatus = CellGetS ( sCubeTransfer , sElementName , 'Creator Export Status' );
sReviewExportStatus = CellGetS ( sCubeTransfer , sElementName , 'Review Export Status' );
sAdminExportStatus = CellGetS ( sCubeTransfer , sElementName , 'Administration Review Export Status' );

If ( sCreatorExportStatus @= 'Yes' & sReviewExportStatus @= 'Yes' & sReviewStatus @= 'موافقة'  & sAdminExportStatus @<> 'Yes');
#& sElementStatus @= 'Administration ' 

 Executeprocess ( 'New.AJ.Additional.Budget.Export.Administration' , 
                                                 'pTransfer' , pTransfer );

ENDIF;

If ( sCreatorExportStatus @= 'Yes' & sReviewExportStatus @= 'Yes' & sReviewStatus @= 'موافقة'  & sElementStatus @= 'Administration' & sAdminExportStatus @= 'Yes');
                   
              ReturnResult = Executeprocess ( 'New.AJ.Import.Additional.Budget.Administration.Review' , 
                                                                   'pTransfer' , pTransfer); 
ENDIF;

#######################################

######### Director of Department review #############

sCreatorExportStatus = CellGetS ( sCubeTransfer , sElementName , 'Creator Export Status' );
sReviewExportStatus = CellGetS ( sCubeTransfer , sElementName , 'Review Export Status' );
sAdminImportStatus = CellGetS ( sCubeTransfer , sElementName , 'Administration Review Import Status' );
sAdminReviewStatus = CellGetS ( sCubeTransfer , sElementName , 'Administration Approval' );
sDODExportStatus = CellGetS ( sCubeTransfer , sElementName , 'Director of Department Review Export Status' );

If ( sCreatorExportStatus @= 'Yes' & sReviewExportStatus @= 'Yes' & sAdminImportStatus @= 'Yes' & sAdminReviewStatus @= 'موافقة' & sDODExportStatus @<> 'Yes');

#sElementStatus @= 'Director of Department' & 
                   
 Executeprocess ( 'New.AJ.Additional.Budget.Export.Director.Of.Department' , 
                                                 'pTransfer' , pTransfer );
ENDIF;

If ( sCreatorExportStatus @= 'Yes' & sReviewExportStatus @= 'Yes' & sAdminImportStatus @= 'Yes' & sElementStatus @= 'Director of Department' & sDODExportStatus @= 'Yes');
                   
 Executeprocess ( 'New.AJ.Import.Additional.Budget.Director.Of.Department.Review' , 
                                                 'pTransfer' , pTransfer );
ENDIF;

#######################################


############### Government Budget Department #################

sGBDStatus = CellGetS ( sCubeTransfer , sElementName , 'Government budget department approval' );
sGBDExportStatus = CellGetS ( sCubeTransfer , sElementName , 'Government budget department Review Export Status' );

If ( sStatus @= 'Government Budget Department' & sGBDStatus @= 'تحويل الطلب إلى مدير إدارة الموازنات الحكومية' & sGBDExportStatus@<> 'Yes' );
                   
 Executeprocess ( 'New.AJ.Additional.Budget.Export.Government.Budget.Department' , 
                                                 'pTransfer' , pTransfer );
ENDIF;


##############################Director of GBD###############################################
sDGBDExportStatus = CellGetS ( sCubeTransfer , sElementName , 'Director of government budgets department Export Status' );


If ( sStatus @= 'Government Budget Department' & sGBDStatus @= 'تحويل الطلب إلى مدير إدارة الموازنات الحكومية' & sDGBDExportStatus@<> 'Yes' );
                   
 Executeprocess ( 'New.AJ.Additional.Budget.Export.Director.Government.Budget.Department' , 
                                                 'pTransfer' , pTransfer );
ENDIF;




#################################################################################


If ( sStatus @= 'Government Budget Department'  & sGBDExportStatus@= 'Yes'  ) ;

      # Log action catched
      AsciiOutput( sDebugFile, 'Action submit detected for status Review, Confirm.Review will run' );

              sTransferFrom = sElementName ;
              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;
              ReturnResult = Executeprocess ( 'New.AJ.Additional.Budget.Confirm.Government.Budget.Department' , 
                                                                   'pTransferFrom' , sTransferFrom); 

ENDIF;

################################################################


############### DIrector Government Budget Department #################

sDGBDStatus = CellGetS ( sCubeTransfer , sElementName , 'Director of government budgets department' );
sDGBDExportStatus = CellGetS ( sCubeTransfer , sElementName , 'Director of government budgets department Export Status' );

#If ( sStatus @= 'Director of Government Budget Department' & sDGBDStatus @= 'رفع التوصية' & sDGBDExportStatus@<> 'Yes' );
                   
# Executeprocess ( 'New.AJ.Additional.Budget.Export.Director.Government.Budget.Department' , 
 #                                                'pTransfer' , pTransfer );
#ENDIF;


If ( sStatus @= 'Director of Government Budget Department' & sDGBDExportStatus@= 'Yes' ) ;

      # Log action catched
#      AsciiOutput( sDebugFile, 'Action submit detected for status Review, Confirm.Review will run' );

#              sTransferFrom = sElementName ;
#              sTransferTo = SubST ( sTransferFrom , 1 , Long ( sTransferFrom ) - 4 ) | 'To' ;
 #             ReturnResult = Executeprocess ( 'New.AJ.Additional.Budget.Confirm.Director.Government.Budget.Department' , 
 #                                                                  'pTransferFrom' , sTransferFrom ); 

 Executeprocess ( 'New.AJ.Import.Additional.Budget.Director.Of.Government.Budget.Department.Review' , 
                                                 'pTransfer' , pTransfer );


ENDIF;

################################################################


######### General DIrector #############
sGDStatus = CellGetS ( sCubeTransfer , sElementName , 'Director of government budgets department' );
sGBDExportStatus = CellGetS ( sCubeTransfer , sElementName , 'Government budget department Review Export Status' );
sDGBDExportStatus = CellGetS ( sCubeTransfer , sElementName , 'Director of government budgets department Export Status' );
sGDExportStatus = CellGetS ( sCubeTransfer , sElementName , 'General Director Export Status' );
sGDImportStatus =  CellGetS ( sCubeTransfer , sElementName , 'General Director Import Status' );

If (  sDGBDStatus @= 'موافقة' & sDGBDExportStatus@= 'Yes'  & sGDExportStatus  @<> 'Yes');

#sStatus @= 'General Director' &
                   
 Executeprocess ( 'New.AJ.Additional.Budget.Export.General.Director' , 
                                                 'pTransfer' , pTransfer );
ENDIF;

If ( sStatus @= 'General Director' & sGDExportStatus  @= 'Yes' & sGDImportStatus @<> 'Yes' );
                   
 Executeprocess ( 'New.AJ.Import.Additional.Budget.General.Director.Review' , 
                                                 'pTransfer' , pTransfer );
ENDIF;

#######################################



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
