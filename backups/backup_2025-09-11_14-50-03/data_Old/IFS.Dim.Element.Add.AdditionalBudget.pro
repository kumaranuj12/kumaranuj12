601,100
602,"IFS.Dim.Element.Add.AdditionalBudget"
562,"NULL"
586,
585,
564,
565,"g0JBkbYai_I]aQ?V2H@Ai9QPZT6ufKF?o:u1w?rCl5g>XFBKrY@Y]6e5YS@wRMYRnL186U5xWz[tzkrGFM2blLKHg0k`7X\s24;3vL<YZHuUPk2o?qeg@Z@FZ@=e45y2gw6F[[d9?quaSPPc?UVTMfcSP`AYJK?@SMyx^fpt\<EeR]l:YSASB;iTW4=tMG?WEgB?nPnW"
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
572,154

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

  dimRef = 'Transfer';

  sDimGroups = '}Groups' ;

sCubeName = 'Budget Transfers' ;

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

##------------------------------------- ADD aditional budget Elment -----------------------------------------------

#Get Time stamp
    cTimeStamp = TimSt( Now, '\Y\m\d\h\i\s' );

#Get current user
    sUserKey = TM1User();
    sUserDisplay = AttrS ( '}Clients' , sUserKey , '}TM1_DefaultDisplayValue' );
    sUser = SUBST ( sUserDisplay , 6 , LONG ( sUserDisplay ) - 5 );

#Get the current budget year
   sCurrentYear = CellGetS('cGeneral Settings', 'Current Year', 'Value') ;

#Get index for the new element
   sMaxindexADD = NumberToString( CELLGETN ( 'Transfers Summary' , sCurrentYear , sDepartment , 'إعتماد إضافي' , 'Count' ) + 1) ;

#Find Name and alias to the element
   sNewtransferADD= sCurrentYear | ' - ' | sDepartment | ' - ' | sMaxindexADD | ' ADD '  ;
   sNewtransferArADD = sCurrentYear | ' - ' | sDepartment | ' - ' | sMaxindexADD | ' اضافه '  ;

#Add element to the dimension
   DIMENSIONELEMENTINSERTDIRECT ( dimRef , '' , sNewtransferADD , 'N' );

# Update Additional budget count for the selected department and year
    CellIncrementN ( 1 , 'Transfers Summary' , sCurrentYear , sDepartment , 'إعتماد إضافي' , 'Count' );

#Add to the hierarchy
   sParent ='Transfers';
   DIMENSIONELEMENTCOMPONENTADDDIRECT ( dimRef , sParent , sNewtransferADD , 0 );




AttrPutS ('ADD', dimRef, sNewtransferADD, 'Direction');
AttrPutS (sNewtransferArADD, dimRef, sNewtransferADD, 'Name');
AttrPutS ('Additional budget', dimRef, sNewtransferADD, 'Type');
AttrPutS (sNewtransferArADD, dimRef, sNewtransferADD, 'Caption');
AttrPutS ('New', dimRef, sNewtransferADD, 'Status');
AttrPutS ( '1' , dimRef , sNewtransferADD , 'Active' ); 
AttrPutS ( sDepartment , dimRef , sNewtransferADD , 'Department' ); 

AttrPutS ( sUser , dimRef , sNewtransferADD , 'Creator' );
AttrPutS ( cTimeStamp , dimRef , sNewtransferADD , 'Create Date' );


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
            ElementSecurityPut ( 'Write' ,  dimRef , sNewtransferADD ,  sGroup );
         EndIf;
    EndIf;
    nDimSize = nDimSize - 1;
End;

 ElementSecurityPut ( 'Write' ,  dimRef , sNewtransferADD , DimensionElementPrincipalName( sDimGroups ,  'Cognos/Finance_Approval' ));  
 ElementSecurityPut ( 'Write' ,  dimRef , sNewtransferADD , DimensionElementPrincipalName( sDimGroups ,  'Cognos/' | sDepartment | '_Entry' ));  
 
CellPutS ( 'إدخال بيانات' ,sCubeName , sNewtransferADD , 'Creator Status' );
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
