601,100
602,"IFS.Dim.Build.Positions"
562,"ODBC"
586,"BDG_101"
585,"BDG_101"
564,"bdg_101"
565,"o<RH;==;fxX=vt^h[p^:Wsqb<ROuPgSR6_0u_5q1kfI<ocDcQe4j8O2lVEBTMn=a_5F`w=\Tlkg`R74jN]EgFF@ewura`8m^a<e8PG3>Eee_7xU?PdTYv4xHQKO]U][J2_:_32Wc;tq\y_^oq259\P93os0ehtsmp1:uouTpEpW22@HJJX38c3>\6c;n`4qkBo9N3:6U"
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
566,5
SELECT DISTINCT CASE WHEN DEPARTMENT_NUMBER IN ('1301', '0301') 
           THEN '1601'
          ELSE DEPARTMENT_NUMBER 
END as DEPARTMENT_NUMBER, ORG_CODE, POSITION_ID, POSITION_NAME
FROM XXAG_IBM_HR_POSITION_V
567,","
588,"."
589,","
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
577,4
vDEPARTMENT_NUMBER
vORG_CODE
vPOSITION_ID
vPOSITION_NAME
578,4
2
2
2
2
579,4
1
2
3
4
580,4
0
0
0
0
581,4
0
0
0
0
582,4
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,76

#****Begin: Generated Statements***
#****End: Generated Statements****

#================================ Open ODBC Connection =========================#

# Get server type configuration

  sServerType =    CellGetS( 'cGeneral Settings', 'Server type', 'Value' );

# Check RunMode if Development 1 or Production 2 to retrive server name
   
   If ( sServerType @= 'Dev' );
       sODBCname = CellGetS( 'cDB Configuration', 'Development', 'Import', 'ODBC Name' );
       sUser = CellGetS( 'cDB Configuration', 'Development', 'Import', 'User' );
       sPassword = CellGetS( 'cDB Configuration', 'Development', 'Import', 'Password' );

   ElseIf ( sServerType @= 'Prod' );
       sODBCname = CellGetS( 'cDB Configuration', 'Production', 'Import', 'ODBC Name' );
       sUser = CellGetS( 'cDB Configuration', 'Production', 'Import', 'User' );
       sPassword = CellGetS( 'cDB Configuration', 'Production', 'Import', 'Password' );
   Else;
       ProcessQuit;
   EndIf;

DataSourceType= 'ODBC' ; 
DataSourceNameForServer = sODBCname ;
DatasourceUserName = sUser  ; 
DatasourcePassword = sPassword ;

#========================================================================================#


#===================
# Constants

cProcess = GetProcessName();
cTimeStamp = TimSt( Now, '\Y\m\d\h\i\s' );
sRandomInt = NumberToString( INT( RAND( ) * 1000 ));
sDebugFile = GetProcessErrorFileDirectory | cProcess | '.' | cTimeStamp | '.' | sRandomInt ;

#===================
# Initialization

  # Set debug file name

  # Log start time
  AsciiOutput( sDebugFile, 'Process Started: ' | TimSt( Now, '\d-\m-\Y \h:\i:\s' ) );

#====================

# This Process will build the Positions Dim
dimRef = 'Positions';

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
#                                                           'pDimension', dimRef,
#                                                           'pPrevAttr', '',
#                                                           'pAttribute', 'Name',
#                                                           'pAttributeType', 'A',
#                                                           'pDebug', 1);
#

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
#                                                           'pDimension', dimRef,
#                                                           'pPrevAttr', '',
#                                                           'pAttribute', 'Department',
#                                                           'pAttributeType', 'S',
#                                                           'pDebug', 1);
#

#returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Attr.Insert', 
#                                                           'pDimension', dimRef,
#                                                           'pPrevAttr', '',
#                                                          'pAttribute', 'Org',
#                                                           'pAttributeType', 'S',
#                                                           'pDebug', 1);
573,15

#****Begin: Generated Statements***
#****End: Generated Statements****



sChild = TRIM(vPOSITION_ID);

If ( DIMIX ( dimRef , sChild ) = 0 & sChild @<> '' );
    DIMENSIONELEMENTINSERT ( dimRef , '' , sChild , 'N' );
# Log new element added
  AsciiOutput( sDebugFile, 'New element added : ' | sChild );

EndIf;

574,23

#****Begin: Generated Statements***
#****End: Generated Statements****

# Adding Alias attribute with arabic names

sElem =  TRIM(vPOSITION_ID);
sName = TRIM(vPOSITION_ID)|' - ' |TRIM(vPOSITION_NAME);
sDep = TRIM(vDEPARTMENT_NUMBER);
sOrg = TRIM(vORG_CODE);


IF (sElem @<> '');
     ATTRPUTS (sName, dimRef, sElem, 'Name');
     ATTRPUTS (sDep, dimRef, sElem, 'Department');
     ATTRPUTS (sOrg, dimRef, sElem, 'Org');
ENDIF;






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
