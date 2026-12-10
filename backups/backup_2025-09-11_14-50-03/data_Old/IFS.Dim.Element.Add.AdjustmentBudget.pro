601,100
602,"IFS.Dim.Element.Add.AdjustmentBudget"
562,"NULL"
586,
585,
564,
565,"vSQl7Xt\OLrLSne^h?AZ7Tam`NlMm4Sm6T<l0DV^O]e6pY8[87WI0aDE;w;e:abp\1GB29nr\Y\2lmaR20Cz\<xT;Hl^H\L9KTunu6QQrI8uduBja`lb]x9HcG^WgYAw3Dew=\M;J46qeZCRl_NLNNDOlf_SlQZ6x=cWBE0B]L6QK_E^`jFee8Zr`M9PfItkMFAF[^7k"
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
pDepartment
561,1
2
590,1
pDepartment,""
637,1
pDepartment,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,156

#****Begin: Generated Statements***
#****End: Generated Statements****


#=================================================
#   Process Description:
#      
#       to Insert new transfer  elemet ( transfer or additional budget )
#       and assign security to elment  group
#
#--------------------------------------------------------------------------------------------------
#
#   Auther: Ahmed reda
#
#   Date: 11 August 2018
#
#=================================================
#
#  Change log
#           Eissa 19 Nov 2018
#  Details
#           Manipulate new attributes : "Creator" and "Create Date"
#
#--------------------------------------------------------------------------------
#   Change Log
#           Eissa 28 Oct 2018
#   Details
#           Adding department number as parameter to be used in: 
#           1- Element name
#           2- Fill department attribute
#           Change naming for new elements to be like:
#           BudgetYear - pDepartment - Serial [ADD]
#--------------------------------------------------------------------------------
#   Change Log
#           Eissa 15 Aug 2018
#   Details
#           Split the process into two processes this is the one
#           will add only transfer elements and the other
#           IFS.Dim.Element.Add.AdditionalBudget
#           only add additional budget elements
#
#           Also security assigment changed to all non built-in groups,
#           Add 'write' security to the groups which the user who run the process is assigned to
#           in addition to 'Finance_Approval' group.
#
#           Target is to be general usage process with no parameters 
#            so it will be used from workspace.
#
#=================================================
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

  dimRef = 'Adjustment Transfer';

  sDimGroups = '}Groups' ;

sCubeName = 'Adjustment Budget Transfer' ;

  #Get current user
     sUserKey = TM1User();
     sUserDisplay = AttrS ( '}Clients' , sUserKey , '}TM1_DefaultDisplayValue' );
     sUser = SUBST ( sUserDisplay , 6 , LONG ( sUserDisplay ) - 5 );

#------------------------------------------------------------
# Validate parameters

   If ( DIMIX ( 'Department' , pDepartment ) = 0 ) ;
        sMessage =  'Make sure that you selected correct department name: ' | pDepartment ;      
        AsciiOutput( sDebugFile, sMessage );
        ProcessQuit;
   EndIf;

sDepartment = DimensionElementPrincipalName( 'Department' , pDepartment);

##------------------------------------- ADJ adjustmentl budget Elment -----------------------------------------------

#Get Time stamp
    cTimeStamp = TimSt( Now, '\Y\m\d\h\i\s' );

#Get current user
    sUserKey = TM1User();
    sUserDisplay = AttrS ( '}Clients' , sUserKey , '}TM1_DefaultDisplayValue' );
    sUser = SUBST ( sUserDisplay , 6 , LONG ( sUserDisplay ) - 5 );

#Get the current budget year
   sCurrentYear = CellGetS('cGeneral Settings', 'Current Year', 'Value') ;

#Get index for the new element
   sMaxindexADJ = NumberToString( CELLGETN ( 'Transfers Summary' , sCurrentYear , sDepartment , 'تعديل الميزانية' , 'Count' ) + 1) ;

#Find Name and alias to the element
   sNewtransferADJ= sCurrentYear | ' - ' | sDepartment | ' - ' | sMaxindexADJ | ' ADJ '  ;
   sNewtransferArADJ = sCurrentYear | ' - ' | sDepartment | ' - ' | sMaxindexADJ | ' تعديل '  ;

#Add element to the dimension
   DIMENSIONELEMENTINSERTDIRECT ( dimRef , '' , sNewtransferADJ , 'N' );

# Update Additional budget count for the selected department and year
    CellIncrementN ( 1 , 'Transfers Summary' , sCurrentYear , sDepartment , 'تعديل الميزانية', 'Count' );

#Add to the hierarchy
   sParent ='Adjustment Transfers';
   DIMENSIONELEMENTCOMPONENTADDDIRECT ( dimRef , sParent , sNewtransferADJ , 0 );

# Add element to Alternate hierarchy for 2020 Adjustment
   sParentADJ = '2021 Adjustment';
   DIMENSIONELEMENTCOMPONENTADDDIRECT ( dimRef ,sParentADJ , sNewtransferADJ , 0 );


AttrPutS ('ADJ', dimRef, sNewtransferADJ, 'Direction');
AttrPutS (sNewtransferArADJ, dimRef, sNewtransferADJ, 'Name');
AttrPutS ('Adjustment budget', dimRef, sNewtransferADJ, 'Type');
AttrPutS (sNewtransferArADJ, dimRef, sNewtransferADJ, 'Caption');
AttrPutS ('New', dimRef, sNewtransferADJ, 'Status');
AttrPutS ( '1' , dimRef , sNewtransferADJ , 'Active' ); 
AttrPutS ( sDepartment , dimRef , sNewtransferADJ , 'Department' ); 

AttrPutS ( sUser , dimRef , sNewtransferADJ , 'Creator' );
AttrPutS ( cTimeStamp , dimRef , sNewtransferADJ , 'Create Date' );


####------------- Add Security to Elment --------------------------------------------------------------
# Loop on }ClientGroups and add write to any group current user is assigned to 
# except Cognos\Everyone , ADMIN , SecurityAdmin . DataAdmin

 
nDimSize = DimSiz ( '}Groups' );

While ( nDimSize > 0 );
    sGroup = DIMNM ( '}Groups' , nDimSize );
    sGroupCaption = AttrS (  '}Groups' , sGroup , '}TM1_DefaultDisplayValue' );
    If ( sGroupCaption @<> 'Cognos\Everyone' & sGroupCaption @<> 'ADMIN' & sGroupCaption @<> 'SecurityAdmin' & sGroupCaption @<> 'DataAdmin' );
         sValue =  CellGetS ( '}ClientGroups' , sUserKey , sGroup );
         If ( sValue @<> '' );
            ElementSecurityPut ( 'Write' ,  dimRef , sNewtransferADJ ,  sGroup );
         EndIf;
    EndIf;
    nDimSize = nDimSize - 1;
End;

 ElementSecurityPut ( 'Write' ,  dimRef , sNewtransferADJ , DimensionElementPrincipalName( sDimGroups ,  'Cognos/Finance_Approval' ));  
 #ElementSecurityPut ( 'Write' ,  dimRef , sNewtransferADJ , DimensionElementPrincipalName( sDimGroups ,  'Cognos/' | sDepartment | '_Entry' ));  
 
CellPutS ( 'إدخال بيانات' ,sCubeName , sNewtransferADJ , 'Creator Status' );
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
