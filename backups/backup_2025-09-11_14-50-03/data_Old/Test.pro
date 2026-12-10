601,100
602,"Test"
562,"NULL"
586,
585,
564,
565,"y<ZXUfKUZUS13]vJHbe5WKuXnaZsm>Vy6UZJfYcyWrYE77_d`xJ650mG=8\TA]8Md<Xw6TWYk6[:h32R_nZpNCS]C:G>@tsjScDg;EUfT\1^K4;p5G3k?>\rXEwi>A<7\hG3foW3eIui1Hfk7Pj`lG[0aq4bMCt7qMZHTGsEfsIP:T84ZT>Bsdm:=j<uK]9=bChCXtIx"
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
560,2
pTransferFrom
pTransferTo
561,2
2
2
590,2
pTransferFrom,""
pTransferTo,""
637,2
pTransferFrom,""
pTransferTo,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,74

#****Begin: Generated Statements***
#****End: Generated Statements****

#===================
# Constants

cProcess = GetProcessName();
cTimeStamp = TimSt( Now, '\Y\m\d\h\i\s' );
sRandomInt = NumberToString( INT( RAND( ) * 1000 ));
sDebugFile = GetProcessErrorFileDirectory | cProcess | '.' | cTimeStamp | '.' | sRandomInt ;



#========== Test pTransferFrom status =======#





#===========Validate Transfer Data======#


#===========Global Variables=#

  

#========== Open ODBC Connection =========#

# Check Run Mode if Development or Production to retrive database connectio details
       
   sRunMode = CellGets ( 'cGeneral Settings' , 'Server Type' , 'Value' );
   If ( sRunMode @= 'Dev' );
       sODBCname = CellGetS( 'cDB Configuration', 'Development', 'Export to approval table', 'ODBC Name' );
       sUser = CellGetS( 'cDB Configuration', 'Development', 'Export to approval table', 'User' );
       sPassword = CellGetS( 'cDB Configuration', 'Development', 'Export to approval table', 'Password' );
       sTableName = CellGetS( 'cDB Configuration', 'Development', 'Export to approval table', 'Table Name' );

   ElseIf ( sRunMode @= 'Prod' );
       sODBCname = CellGetS( 'cDB Configuration', 'Production', 'Export to approval table', 'ODBC Name' );
       sUser = CellGetS( 'cDB Configuration', 'Production', 'Export to approval table', 'User' );
       sPassword = CellGetS( 'cDB Configuration', 'Production', 'Export to approval table', 'Password' );
       sTableName = CellGetS( 'cDB Configuration', 'Development', 'Export to approval table', 'Table Name' );

   Else;
        AsciiOutput( sDebugFile, 'No server type found' );
       ProcessQuit;
   EndIf;

SetODBCUnicodeInterface=1;
ODBCOpen( sODBCname , sUser , sPassword);






ODBCOutput( sODBCname , 
                                            Expand( '
                                                      INSERT INTO 
                                            %sTableName% ( DESCRIPTION) 
                                                               SELECT  N''مروان احمد عبدالله العلي'' FROM DUAL  ;
                                                       ' ) 
                       );










573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,7

#****Begin: Generated Statements***
#****End: Generated Statements****

ODBCOutput( sODBCname , 'commit;' );

ODBCClose(sODBCname);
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
