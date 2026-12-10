601,100
602,"z_update_system_log_folder_cleanup"
562,"NULL"
586,
585,
564,
565,"sxNiFhJbsZb1RMIQIL]aIwQ;ngnvfRi4E=JNCduA`?`uIheq9jqdnWx>oel>mgic^pl0YVA3uUgYr=ti>es\vRk3SitHynq?K8ID63fE^J2iCNVGNQYuLj_nzZqQiw5H_ZRPPRs\[9WzZJMY;6=7Dm>xmDnQY2vfWXSTSh1TJ\MKVN3M5=Peji_Ol>SuR9AFif7o@zl9"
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
560,4
pLogDays
pErrorDays
pCSVDays
pDebug
561,4
1
1
1
1
590,4
pLogDays,7
pErrorDays,7
pCSVDays,7
pDebug,0
637,4
pLogDays,"The number of days to retain log Files"
pErrorDays,"The number of day to retain TM1 Error Logs"
pCSVDays,"The number of days to retain CSV files"
pDebug,"Debug Mode"
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,101

#****Begin: Generated Statements***
#****End: Generated Statements****


# This process will back up the Data Directory


##################################### Constants ###

cProcess = 'z_update_system_log_folder_cleanup';
cTimeStamp = TimSt( Now, '\Y\m\d\h\i\s' );
sRandomInt = NumberToString( INT( RAND( ) * 1000 ));
cDebugFile = GetProcessErrorFileDirectory | cProcess | '.' | cTimeStamp | '.' | sRandomInt ;
cLogDir = CELLGETS('Global Control', 'Log Folder', 'String');




##################################### Start Debug

If( pDebug >= 1 );

  # Set debug file name
  sDebugFile = cDebugFile | 'Prolog.debug';

  # Log start time
  AsciiOutput( sDebugFile, 'Process Started: ' | TimSt( Now, '\d-\m-\Y \h:\i:\s' ) );

  # Output parameters
  AsciiOutput( sDebugFile, 'Parameters: cLogFile:     ' | cLogDir );
  AsciiOutput( sDebugFile, '            pLogDays:     ' | NumberToString( pLogDays) );
  AsciiOutput( sDebugFile, '            pErrorDays:   ' | NumberToString( pErrorDays ) );
  AsciiOutput( sDebugFile, '            pCSVDays:     ' | NumberToString( pCSVDays ) );

EndIf;


##################################### Validate Parameters

nErrors = 0;

IF(
cLogDir @= '');
  pLogDir = GetProcessErrorFileDirectory;
ELSE;
  ## Remove leading and/or trailing spaces
  cLogDir = Trim( cLogDir );
ENDIF;

## Remove trailing \ from directory names if present
If(
SubSt( cLogDir, Long( cLogDir ), 1 ) @= '\' );
  cLogDir = SubSt( cLogDir, 1, Long( cLogDir ) - 1 );
EndIf;

# Check that target Logging Directory exists
If( pDebug >= 1 );
  AsciiOutput( sDebugFile, 'Target Directory: ' |  cLogDir );
ENDIF;

If( FileExists( cLogDir ) = 0 );
  If( pDebug >= 1 );
    nErrors = 1;
    sMessage = 'Logging directory does not exist: ' | cLogDir;
    AsciiOutput( sDebugFile, sMessage );
  EndIf;
  ProcessQuit;
EndIf;

sLogDays = NumberToString( ROUND( pLogDays ) );
sErrorDays = NumberToString( ROUND( pErrorDays ) );
sCSVDays = NumberToString( ROUND( pCSVDays ) );

###################################### Save the model to disk
ExecuteProcess( 'SaveData' );

############################### Run Process
DatasourceASCIIQuoteCharacter='';

If( pDebug >= 1 );
  ASCIIOUTPUT( sDebugFile, '' );
  ASCIIOUTPUT( sDebugFile, 'forfiles -p "'| cLogDir |'" -s -m tm1s*.log -d -' | sLogDays | ' -c "cmd /c del @path"' );
  ASCIIOUTPUT( sDebugFile, 'forfiles -p "'| cLogDir |'" -s -m tm1auditstore*.log -d -' | sLogDays | ' -c "cmd /c del @path"' );
  ASCIIOUTPUT( sDebugFile, 'forfiles -p "'| cLogDir |'" -s -m TM1ProcessError*.log -d -' | sErrorDays | ' -c "cmd /c del @path"' );
  ASCIIOUTPUT( sDebugFile, 'forfiles -p "'| cLogDir |'" -s -m *.csv -d -' | sCSVDays | ' -c "cmd /c del @path"' );
  ASCIIOUTPUT( sDebugFile, 'forfiles -p "'| cLogDir |'" -s -m *.cma -d -' | sCSVDays | ' -c "cmd /c del @path"' );
  ASCIIOUTPUT( sDebugFile, 'forfiles -p "'| cLogDir |'" -s -m *.txt -d -' | sCSVDays | ' -c "cmd /c del @path"' );
ENDIF;
If( pDebug <= 1 );
  sFileName = 'Remove Logs.bat';
  ASCIIOUTPUT( sDebugFile, 'Echo Off' );
  ASCIIOUTPUT( sFileName, 'forfiles -p "'| cLogDir |'" -s -m tm1s*.log -d -' | sLogDays | ' -c "cmd /c del @path"' );
  ASCIIOUTPUT( sFileName, 'forfiles -p "'| cLogDir |'" -s -m tm1auditstore*.log -d -' | sLogDays | ' -c "cmd /c del @path"' );
  ASCIIOUTPUT( sFileName, 'forfiles -p "'| cLogDir |'" -s -m TM1ProcessError*.log -d -' | sErrorDays | ' -c "cmd /c del @path"' );
  ASCIIOUTPUT( sFileName, 'forfiles -p "'| cLogDir |'" -s -m *.csv -d -' | sCSVDays | ' -c "cmd /c del @path"' );
  ASCIIOUTPUT( sFileName, 'forfiles -p "'| cLogDir |'" -s -m *.cma -d -' | sCSVDays | ' -c "cmd /c del @path"' );
  ASCIIOUTPUT( sFileName, 'forfiles -p "'| cLogDir |'" -s -m *.txt -d -' | sCSVDays | ' -c "cmd /c del @path"' );
ENDIF;

 
573,7

#****Begin: Generated Statements***
#****End: Generated Statements****


#****Begin: Generated Statements***
#****End: Generated Statements****
574,7

#****Begin: Generated Statements***
#****End: Generated Statements****


#****Begin: Generated Statements***
#****End: Generated Statements****
575,43

#****Begin: Generated Statements***
#****End: Generated Statements****

############################# Set debug file name
sDebugFile = cDebugFile | 'Epilog.debug';

############################# Copy Data Dir to Backup
sCommand = sFileName;

If( pDebug >= 1 );
  AsciiOutput( sDebugFile, 'Execute Command: ' | sCommand );
EndIf;

If( pDebug <= 1 );
  ExecuteCommand ( sCommand, 1 );
 ASCIIDelete( sFileName);
EndIf;


#################### Initialize Debug

If( pDebug >= 1 );

  # Log errors
  If( nErrors <> 0 );
    AsciiOutput( sDebugFile, 'Errors Occurred' );
  EndIf;

  # Log finish time
  AsciiOutput( sDebugFile, 'Process Finished: ' | TimSt( Now, '\d-\m-\Y \h:\i:\s' ) );

EndIf;


### If errors occurred terminate process with a major error status ###

If( nErrors <> 0 );
  ProcessQuit;
EndIf;


### End Epilog ###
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
917,1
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
