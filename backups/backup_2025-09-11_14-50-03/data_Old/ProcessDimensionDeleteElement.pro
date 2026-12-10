601,100
602,"ProcessDimensionDeleteElement"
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
560,4
pElement
pDimension
pAllElement
pAllElementAH
561,4
2
2
2
2
590,4
pElement,"Parent Name"
pDimension,"BusUnitsAH1"
pAllElement,"SH1"
pAllElementAH,""
637,4
pElement,"Element Name"
pDimension,"Dimension"
pAllElement,"All Element"
pAllElementAH,""
577,0
578,0
579,0
580,0
581,0
582,0
931,1

603,0
572,106

#****Begin: Generated Statements***
#****End: Generated Statements****

#============================        NOTES     =================================================
#    Date                   Initials        Note
#    2016-06-08           John Petrovik           		Initial Build
#
#  Moves element in Deleted node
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
vDimension = pDimension;
vDeletedElement = 'Deleted';

vFlag = 0;
vExists = 0;

vTimeStamp = TIMST(NOW, '\m-\d-\Y @ \H:\i \p PST');
vMessage = 'No Message';

pElement = DIMENSIONELEMENTPRINCIPALNAME(vDimension, pElement);

#Check if Deleted element exists and add it to All if not
IF(DIMIX(vDimension, vDeletedElement) = 0);
    DIMENSIONELEMENTINSERT(vDimension, '', vDeletedElement, 'C');
    DIMENSIONELEMENTCOMPONENTADD(vDimension, pAllElement, vDeletedElement, 0);
    DIMENSIONELEMENTCOMPONENTADD(vDimension, pAllElementAH, vDeletedElement, 0);
ENDIF;

#Check that the fields have been entered and valid
IF(pElement @= '');
   IF(vFlag = 0);
      vFlag = 1;
      vMessage = 'ERROR: '| pDimension | ' not entered.';
   ENDIF;
ENDIF;

#Check if Parent is leaf
vChildrenNo = ELCOMPN(vDimension, pElement);
IF(vFlag = 0);
   IF(vChildrenNo > 0 );
      vFlag = 1;
      vMessage = 'ERROR: The element  "'| pElement | ' " has valid children. Cannot be deleted.';
   ENDIF;
ENDIF;

#Realign Element
vParentsNo = ELPARN(vDimension, pElement);
IF(vFlag = 0);
           vMessageSuccess = 'SUCCESS: Element ' | pElement | ' removed from the ' | pDimension | ' hierarchy.' ;
           vParent1 = ELPAR(vDimension, pElement, 1);
            DIMENSIONELEMENTCOMPONENTDELETE(vDimension, vParent1 , pElement);

 #           ASCIIOUTPUT('..\\logs\System\Debug.txt', vParent1, vParent2);

    #Add it to Deleted parent
    DIMENSIONELEMENTCOMPONENTADD(vDimension, vDeletedElement, pElement, 1);
ENDIF;


573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,14

#****Begin: Generated Statements***
#****End: Generated Statements****

#Update Process Status cube with messages
CELLPUTS ( vMessageSuccess , cubMessages, cProcess, elmSuccessMessage);
CELLPUTS ( vMessage, cubMessages, cProcess, elmFailureMessage);

IF(vFlag = 1);
   ProcessQuit;
ENDIF;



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
