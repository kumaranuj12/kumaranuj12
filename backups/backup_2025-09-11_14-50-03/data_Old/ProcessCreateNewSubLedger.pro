601,100
602,"ProcessCreateNewSubLedger"
562,"NULL"
586,
585,
564,
565,"bYaz3eyyzVKNZUatVO9CD6Oy:vmn7\[M_7yC252VFb5bJ[aapdEFX9mnnt>7bo<s;lu9FTH=U@oFpABpGJPIDwVy><;mi23us_^FJ<ZlfEK>X<u0Y<JG[2L?H]7ZZvs=?CE7K[COOTmrd@9p\R\CqmNwBw5Lny<_NW=ohrghA=4LYC5meMWaCJ<pqw1k;iCscGB6KdO\"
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
560,2
pSL
pSLName
561,2
2
2
590,2
pSL," "
pSLName," "
637,2
pSL,"Input New SubLedger"
pSLName,"Input name"
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,111

#****Begin: Generated Statements***
#****End: Generated Statements****

#============================        NOTES     =================================================
#    Date                   Initials        Note
#    2016-06-06           John Petrovik           		Initial Build
#
#  Adds new dimension element in appropriate hierarchies
#
#==========================================================================================

#==========================================================================================

#===============================    Process statistics  ===========================================
cProcess = GETPROCESSNAME ;
sProcess = TRIM (cProcess);
WHILE ( SCAN ( ' ', sProcess )  > 0 );
    sProcess = DELET ( sProcess, SCAN ( ' ' , sProcess ) , 1 ) ;
END ;

sUser = TM1USER() ;

sNow = TIMST( NOW , '\M \D, \Y at \H \p \i min \s sec' ) ;
vNowStart = NOW ;

cubMessages = '}ElementAttributes_}Processes';

#========================================================================================

#============================= Define User Log =============================================
cubGblCube = 'Global Settings';
logPath = '..\logs\tunit\';
exportPath = '..\DataSources\Exports\';

IF ( SUBST ( logPath , LONG ( logPath ) - 1 , 1 ) @<> '\' ) ;
    logPath = logPath | '\' ;
ENDIF;

logName = TRIM ( sProcess ) | '_' | sNow | '.log' ;
errName =  TRIM ( sProcess ) | '_' | sNow | '.err' ;
logNameMeta = TRIM ( sProcess ) | '_' | sNow | '-KICKOUT.csv' ;
errNameMeta = TRIM ( sProcess ) | '_' | sNow | '-META.err' ;
logFile = logPath | logName ;
errFile = logPath | errName ;
logFileMeta = logPath | logNameMeta ;
errFileMeta = logPath | errNameMeta ;

#===================================================================================


#===============================   Process Variables  ====================================

elmSuccessMessage = 'Success' ;
elmFailureMessage = 'Failure' ;

vProcessStatusCube = 'Process Status';
vDimension = 'SubLedger';
pElement = pSL;

vFlag = 0;
vExists = 0;

vTimeStamp = TIMST(NOW, '\m-\d-\Y @ \H:\i \p PST');
vMessage = 'No Message';



###################################################Check Alias has been added
sElement = pSLName;
IF(sElement@=' ');
      vFlag = 1;
      vMessage = 'ERROR: The SubLedger Name is Blank.';
       CELLPUTS ( vMessage, cubMessages, cProcess, elmFailureMessage);
      PROCESSQUIT;
ENDIF;





#Insert new SubLedger
vDimension = 'SubLedger';
sElement = pSL;
sDimParent = 'SH1';
sDimParent2 ='AH1';
sDimParentSH1 = 'Unassigned SubLedger SH1';
sDimParentAH1 = 'Unassigned SubLedger AH1';

IF(DIMIX(vDimension, sElement ) = 0);
IF(DIMIX(vDimension, sDimParent ) > 0);
       DimensionElementInsert(vDimension, '', sElement, 'N');
       DimensionElementInsert(vDimension, '', sDimParentSH1, 'C');
       DimensionElementComponentAdd(vDimension, sDimParentSH1, sElement, 1);
       DimensionElementComponentAdd(vDimension, sDimParent, sDimParentSH1, 1);
ENDIF;
IF(DIMIX(vDimension, sDimParent2 ) > 0);
       DimensionElementInsert(vDimension, '', sDimParentAH1, 'C');
       DimensionElementComponentAdd(vDimension, sDimParentAH1, sElement, 1);
       DimensionElementComponentAdd(vDimension, sDimParent2, sDimParentAH1, 1);
ENDIF;
       vMessageSuccess = 'SUCCESS: Element ' | sElement | ' added to the ' | vDimension | ' hierarchy.  Navigate to Dimension Management Unassigned View to update';
ELSE;
      vFlag = 1;
      vMessage = 'ERROR: The "'| sElement | ' "already exists.';
      PROCESSBREAK();
ENDIF;




573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,38

#****Begin: Generated Statements***
#****End: Generated Statements****

ATTRPUTS(pSLName,'SubLedger',pSL,'Name');


vDimension = 'SubLedger';
sDimParent = 'SH1';
sDimParent2 ='AH1';
sDimParentSH1 = 'Unassigned SubLedger SH1';
sDimParentAH1 = 'Unassigned SubLedger AH1';

IF(DIMIX(vDimension, sDimParent ) > 0);
ATTRPUTS(sDimParentSH1,vDimension,pSL,sDimParent|'Parent1');
EndIf;

IF(DIMIX(vDimension, sDimParent2 ) > 0);
ATTRPUTS(sDimParentAH1,vDimension,pSL,sDimParent2|'Parent1');
EndIf;




#Update Process Status cube with messages
CELLPUTS ( vMessageSuccess , cubMessages, cProcess, elmSuccessMessage);
CELLPUTS ( vMessage, cubMessages, cProcess, elmFailureMessage);

IF(vFlag = 1);
   ProcessQuit;
ENDIF;

#Update Security
pDim='Subledger';
sSecurityUpdate = 'sProcessElementSecurity';
ExecuteProcess( sSecurityUpdate, 'pDim', pDim);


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
920,0
921,""
922,""
923,0
924,""
925,""
926,""
927,""
