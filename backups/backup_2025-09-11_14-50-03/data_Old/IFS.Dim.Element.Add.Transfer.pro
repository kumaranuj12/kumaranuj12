601,100
602,"IFS.Dim.Element.Add.Transfer"
562,"NULL"
586,
585,
564,
565,"fjGN7ua>J5C`sCXR8c:IyRpLobbjwji9WjdxX0M>ea]=lG8\u=P]K2Z0OUVY]yNzyd;UrLZGpbvu\SPTZ=iM^Nyc^:alIqaJ][TW];P82nDLxR92s[MC]QokIMc?AB6cWT>FgN^\Z\QTT^Ygd:]`c<fMrUPXJ[1UpP9=;b[gsXR\\XCC=LBE@_hIOH9vw7w^g7gWQjDx"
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
572,194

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
#
#   Change Log
#           Eissa 28 Oct 2018
#   Details
#           Adding department number as parameter to be used in: 
#           1- Element name
#           2- Fill department attribute
#           Change naming for new elements to be like:
#           BudgetYear - pDepartment - Serial [From/To]
#---------------------------------------------------- 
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

##------------------------------------- ADD From Elment -----------------------------------------------

#Get the current budget year
    sCurrentYear = CellGetS('cGeneral Settings', 'Current Year', 'Value') ;

#Get the new element index 
    sMaxindex=NumberToString( CellGetN ( 'Transfers Summary' ,  sCurrentYear , sDepartment , 'مناقلة' , 'Count' ) + 1 ) ;

#Find Name and Alias for the new element
    sNewtransfer = sCurrentYear | ' - ' | sDepartment | ' - ' | sMaxindex | ' From '  ;
    sNewtransferAr = sCurrentYear | ' - ' | sDepartment | ' - ' | sMaxindex | ' من '  ;

 DIMENSIONELEMENTINSERTDIRECT ( dimRef , '' , sNewtransfer , 'N' );

 CellIncrementN ( 1 , 'Transfers Summary' , sCurrentYear , sDepartment , 'مناقلة' , 'Count' );

sParent ='Transfers';


DIMENSIONELEMENTCOMPONENTADDDIRECT ( dimRef , sParent , sNewtransfer , 0 );


AttrPutS ('From', dimRef, sNewtransfer, 'Direction');
AttrPutS (sNewtransferAr, dimRef, sNewtransfer, 'Name');
AttrPutS ('Transfer', dimRef, sNewtransfer, 'Type');
AttrPutS (sNewtransferAr, dimRef, sNewtransfer, 'Caption');
AttrPutS ('New', dimRef, sNewtransfer, 'Status');
AttrPutS ( '1' , dimRef , sNewtransfer , 'Active' ); 
AttrPutS ( sDepartment , dimRef , sNewtransfer , 'Department' ); 

AttrPutS ( sUser , dimRef , sNewtransfer , 'Creator' );
AttrPutS ( cTimeStamp , dimRef , sNewtransfer , 'Create Date' );

CellPutS ( 'إدخال بيانات' ,sCubeName , sNewtransfer , 'Creator Status' );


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
            ElementSecurityPut ( 'Write' ,  dimRef , sNewtransfer ,  sGroup );
         EndIf;
    EndIf;
    nDimSize = nDimSize - 1;
End;

 ElementSecurityPut ( 'Write' ,  dimRef , sNewtransfer , DimensionElementPrincipalName( sDimGroups ,  'Cognos/Finance_Approval' )); 
 ElementSecurityPut ( 'Write' ,  dimRef , sNewtransfer , DimensionElementPrincipalName( sDimGroups ,  'Cognos/' | sDepartment | '_Entry' ));  
 

##------------------------------------------ ADD To Elment -----------------------------------------------

##sMaxindexTo=NumberToString(DIMSIZ ( dimRef)+1) ;

#Find Name and Alias for the new element
     sNewtransferTo = sCurrentYear | ' - ' | sDepartment | ' - ' | sMaxindex | ' To '  ;
     sNewtransferArTo = sCurrentYear | ' - ' | sDepartment | ' - ' | sMaxindex | ' الى'  ;

# Add the new element
     DIMENSIONELEMENTINSERTDIRECT ( dimRef , '' , sNewtransferTo , 'N' );

#Add the new element to the hierarchy
sParent ='Transfers';
DIMENSIONELEMENTCOMPONENTADDDIRECT ( dimRef , sParent , sNewtransferTo , 0 );


AttrPutS ('To', dimRef, sNewtransferTo, 'Direction');
AttrPutS (sNewtransferArTo, dimRef, sNewtransferTo, 'Name');
AttrPutS ('Transfer', dimRef, sNewtransferTo, 'Type');
AttrPutS (sNewtransferArTo, dimRef, sNewtransferTo, 'Caption');
AttrPutS ('New', dimRef, sNewtransferTo, 'Status');
AttrPutS ( '1' , dimRef , sNewtransferTo , 'Active' ); 
AttrPutS ( sDepartment , dimRef , sNewtransferTo , 'Department' ); 

AttrPutS ( sUser , dimRef , sNewtransferTo , 'Creator' );
AttrPutS ( cTimeStamp , dimRef , sNewtransferTo , 'Create Date' );

####------------- Add Security to Elment --------------------------------------------------------------
# Loop on }ClientGroups and add write to any group current user is assigned to 
# except Cognos\Everyone , ADMIN , SecurityAdmin . DataAdmin
# Add security to the Entry department 
 
nDimSize = DimSiz ( '}Groups' );

While ( nDimSize > 0 );
    sGroup = DIMNM ( '}Groups' , nDimSize );
    sGroupCaption = AttrS (  '}Groups' , sGroup , '}TM1_DefaultDisplayValue' );
    If ( sGroupCaption @<> 'Cognos\Everyone' & sGroupCaption @<> 'ADMIN' & sGroupCaption @<> 'SecurityAdmin' & sGroupCaption @<> 'DataAdmin' );
         sValue =  CellGetS ( '}ClientGroups' , sUserKey , sGroup );
         If ( sValue @<> '' );
            ElementSecurityPut ( 'Write' ,  dimRef , sNewtransferTo ,  sGroup );
         EndIf;
    EndIf;
    nDimSize = nDimSize - 1;
End;

 ElementSecurityPut ( 'Write' ,  dimRef , sNewtransferTo , DimensionElementPrincipalName( sDimGroups ,  'Cognos/Finance_Approval' ));  
 ElementSecurityPut ( 'Write' ,  dimRef , sNewtransferTo , DimensionElementPrincipalName( sDimGroups ,  'Cognos/' | sDepartment | '_Entry' ));  

573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,9

#****Begin: Generated Statements***
#****End: Generated Statements****


ExecuteProcess('VIEW_COUNT_TRANSFER');


ExecuteProcess('VIEW_COUNT_ADDITIONAL');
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
