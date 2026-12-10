601,100
602,"ProcessDimensionRealignDimensionElement"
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
560,7
pValidationFlag
pElement
pOldParent
pNewParent
pDimension
pTopParent
pIndex
561,7
2
2
2
2
2
2
1
590,7
pValidationFlag,"FALSE"
pElement,"0000000000"
pOldParent,"Parent"
pNewParent,"ParemtBusUnits"
pDimension,"BusUnits"
pTopParent,"SH1"
pIndex,1
637,7
pValidationFlag,"Validation Flag?"
pElement,"Element Name"
pOldParent,"Element Old Parent"
pNewParent,"Element NewElement Old Parent Parent"
pDimension,"Dimension"
pTopParent,""
pIndex,""
577,0
578,0
579,0
580,0
581,0
582,0
931,1

603,0
572,145

#****Begin: Generated Statements***
#****End: Generated Statements****

#============================        NOTES     =================================================
#    Date                   Initials        Note
#    2014-06-09           John Petrovik           		Initial Build
#    2017-05-16 Chris Malone  Changes to process
#
#  Realign element in appropriate hierarchies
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

vFlag = 0;
vExists = 0;

vTimeStamp = TIMST(NOW, '\m-\d-\Y @ \H:\i \p PST');
vMessage = 'No Message';

pElement = DIMENSIONELEMENTPRINCIPALNAME(vDimension, pElement);
pOldParent = DIMENSIONELEMENTPRINCIPALNAME(vDimension, pOldParent);
pNewParent = DIMENSIONELEMENTPRINCIPALNAME(vDimension, pNewParent);


#Check that the fields have been entered and valid
IF(pElement @= '');
   IF(vFlag = 0);
      vFlag = 1;
      vMessage = 'ERROR: '| pDimension | ' not entered.';
   ENDIF;
ENDIF;

#Check if Element is leaf
#IF(vFlag = 0);
#   IF(ELCOMPN(vDimension, pElement) <> 0);
#      vFlag = 1;
#      vMessage = 'ERROR: The "'| pElement | ' "is not leaf.';
#   ENDIF;
#ENDIF;

#Check if Element has multiple parents
#IF(vFlag = 0);
#   IF(ELPARN(vDimension, pElement) > 1);
#      vFlag = 1;
#      vMessage = 'ERROR: The "'| pElement | ' "has multiple parents.';
#   ENDIF;
#ENDIF;


#Check if Parent is leaf
IF(vFlag = 0);
   IF(DTYPE(vDimension, pOldParent) @<> 'C' );
      vFlag = 1;
      vMessage = 'ERROR: The parent element "'| pOldParent | ' "is invalid.';
   ENDIF;
ENDIF;

IF(vFlag = 0);
   IF(DTYPE(vDimension, pNewParent) @<> 'C' );
      vFlag = 1;
      vMessage = 'ERROR: The parent element "'| pNewParent | ' "is invalid.';
   ENDIF;
ENDIF;
ASCIIOUTPUT('..\\logs\System\Debug.txt',vDimension, pElement,  pOldParent, pNewParent, DTYPE(vDimension, pOldParent), DTYPE(vDimension, pNewParent)  );

#Realign Element
IF(vFlag = 0);
 IF(pValidationFlag @= 'TRUE');
      vMessageSuccess = 'SUCCESS: Validation OK.  Click Complete Realignment.';
 ELSE;
      vMessageSuccess = 'SUCCESS: Element ' | pElement | ' realigned in the ' | pDimension | ' hierarchy.' ;
   #IF(vDimension @= 'BusUnits' % vDimension @= 'GLAccount');
   IF(vDimension @<> ' ');
       IF(((ELISANC(vDimension, pTopParent,  pOldParent) = 1 %  pOldParent@=pTopParent) & (ELISANC(vDimension, pTopParent,  pNewParent) = 1 %  pNewParent@=pTopParent)));

         DIMENSIONELEMENTCOMPONENTDELETE(vDimension, pOldParent, pElement);
         DIMENSIONELEMENTCOMPONENTADD(vDimension, pNewParent, pElement, 1);
       ELSE;
        vFlag = 1;
        vMessage = 'ERROR: The new parent element "'| pNewParent | ' "not in the same hierarchy as the old one.';
      ENDIF;       
#   ELSEIF(vDimension @= 'GL_Accounts');
#       IF(((ELISANC(vDimension, pTopParent,  pOldParent) = 1 %  pOldParent@=pTopParent)  & (ELISANC(vDimension, pTopParent,  pNewParent) = 1 %  pNewParent@=pTopParent)));
#         DIMENSIONELEMENTCOMPONENTDELETE(vDimension, pOldParent, pElement);
#         DIMENSIONELEMENTCOMPONENTADD(vDimension, pNewParent, pElement, 1);
#      ELSE;
#         vFlag = 1;
#         vMessage = 'ERROR: The new parent element "'| pNewParent | ' "not in the same hierarchy as the old one.';
#     ENDIF;   
#   ELSE;
#         DIMENSIONELEMENTCOMPONENTDELETE(vDimension, pOldParent, pElement);
#         DIMENSIONELEMENTCOMPONENTADD(vDimension, pNewParent, pElement, 1);
  ENDIF;
ENDIF;
ENDIF;


573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,43

#****Begin: Generated Statements***
#****End: Generated Statements****

#Update Process Status cube with messages
CELLPUTS ( vMessageSuccess , cubMessages, cProcess, elmSuccessMessage);
CELLPUTS ( vMessage, cubMessages, cProcess, elmFailureMessage);

IF(vFlag = 1);
   ProcessQuit;
ENDIF;

#############Delete Parents without Children
EXECUTEPROCESS('ProcessDimensionParentCleanUp', 'pDimension', vDimension,'pTopParent',pTopParent);


#Update Hierarrchy Attributes
IF(ELLEV(pDimension, pElement) = 0);
     EXECUTEPROCESS('ProcessUpdate Hierarchy Attributes', 'pDimName', vDimension, 'pElement', pElement,'pTopParent',pTopParent,'pIndex',pIndex); 
ENDIF;

#############Business Units AH1 Hierarchy Email

sTopParent = DIMENSIONELEMENTPRINCIPALNAME(vDimension, pTopParent);
IF(vDimension@='BusUnits' & sTopParent@='AH1');
#cSendTo = 'ChrisA.Malone@am.jll.com';
vProcess = 'ProcessDimensionEmail' ;
vProcess1 = 'update_dim_business_units_3_WF_hierarchy_build';
ExecuteProcess(vProcess);
ExecuteProcess(vProcess1);  

EndIf;

#Update Security
sSecurityUpadate = 'sProcessSecurityUpdate';
ExecuteProcess(sSecurityUpadate);

# Refresh Security
vSecurity_Refresh = 'SecurityRefresh';
EXECUTEPROCESS(vSecurity_Refresh);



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
