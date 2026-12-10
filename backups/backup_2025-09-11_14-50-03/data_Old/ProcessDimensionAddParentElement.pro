601,100
602,"ProcessDimensionAddParentElement"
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
pElementAlias
pElementParent
pDimension
pNumericValidation
pTopParent
561,7
2
2
2
2
2
1
2
590,7
pValidationFlag,""
pElement,""
pElementAlias,""
pElementParent,""
pDimension,""
pNumericValidation,0
pTopParent,""
637,7
pValidationFlag,"Validation Flag?"
pElement,"Element Name"
pElementAlias,"Element Alias"
pElementParent,"Element Parent"
pDimension,"Dimension"
pNumericValidation,"Number of digits"
pTopParent,""
577,0
578,0
579,0
580,0
581,0
582,0
931,1

603,0
572,144

#****Begin: Generated Statements***
#****End: Generated Statements****

#============================        NOTES     =================================================
#    Date                   Initials        Note
#    2016-06-07            John Petrovik           		Initial Build
#
#  Adds new parent element in appropriate hierarchies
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

DIMENSIONSORTORDER(vDimension, 'ByName','Ascending','ByHierarchy','Ascending');

pElementParent = DIMENSIONELEMENTPRINCIPALNAME(vDimension, pElementParent);

pTopParentPrinciple = DIMENSIONELEMENTPRINCIPALNAME(vDimension, pTopParent);

#Check that the fields have been entered and valid
IF(pElement @= '');
   IF(vFlag = 0);
      vFlag = 1;
      vMessage = 'ERROR: '| pDimension | ' not entered.';
   ENDIF;
ENDIF;

IF (pNumericValidation <> 0);
IF(LONG(pElement) <> pNumericValidation % CODE(pElement,1) < 48 % CODE(pElement,1) > 57 % CODE(pElement,2) < 48 % CODE(pElement,2) > 57 % CODE(pElement,3) < 48 % CODE(pElement,3) > 57
    % CODE(pElement,4) < 48 % CODE(pElement,4) > 57 );
   IF(vFlag = 0);
      vFlag = 1;
      vMessage = 'ERROR: ' |pDimension |' code must be a ' | NUMBERTOSTRING(pNumericValidation) |' digit numeric value.';
   ENDIF;
ENDIF;
ENDIF;

#Check that Element does not exist

      IF(DIMIX(vDimension, pElement) > 1);
         vFlag = 1;
         vMessage = 'ERROR: "'| pElement | ' "already exists.';
    ENDIF;


#Check that Parent is Level 1
#IF(vDimension @= 'BusUnits' & vFlag = 0 & ELLEV(vDimension, pElementParent) <> 2);
#         vFlag = 1;
#         vMessage = 'ERROR: The new parent "'| pElement | ' "can be added only on Level 1.';
#ENDIF;

IF(pElementAlias @= '');
   IF(vFlag = 0);
      vFlag = 1;
      vMessage = 'ERROR: '| pDimension | ' Alias not entered.';
   ENDIF;
ENDIF;

vDimension = pDimension;
vElementParent = pElementParent;
IF(pElementParent @= '' % pElementParent @= '0');
  vElementParent = DIMNM(vDimension, 1);
ENDIF;

IF(ELLEV(pDimension, vElementParent) = 0 & SUBST(vElementParent,1,3)@<>'All');
   IF(vFlag = 0);
      vFlag = 1;
      vMessage = 'ERROR: Invalid Parent selection.';
   ENDIF;
ENDIF;

#Add Element
IF(vFlag = 0);
IF(vDimension @= 'BusUnits');
   IF(pValidationFlag @= 'TRUE');
      vMessageSuccess = 'SUCCESS: Validation successful.  Click Complete New Parent '| pDimension |' to add the new ' |pElement |' '| pDimension | '.';
   ELSE;
      vMessageSuccess = 'SUCCESS: Parent element ' | pElement | ' added to the ' | pDimension | ' hierarchy.' ;
      #To Dimension
#       ASCIIOUTPUT('..\\logs\System\Debug.txt', vDimension, 'SH1', pElement,pElementParent, NUMBERTOSTRING(ELISANC(vDimension, 'SH1', pElementParent)));

      IF(ELISANC(vDimension, pTopParentPrinciple, pElementParent) = 1 %  pElementParent@=pTopParentPrinciple);
         DIMENSIONELEMENTINSERT(vDimension, '', pElement, 'C');
         DIMENSIONELEMENTCOMPONENTADD(vDimension, pElementParent, pElement, 1);
      ENDIF;
   ENDIF;
ELSE;
         vMessageSuccess = 'SUCCESS: Parent element ' | pElement | ' added to the ' | pDimension | ' hierarchy.' ;
         DIMENSIONELEMENTINSERT(pDimension, '', pElement, 'C');
         DIMENSIONELEMENTCOMPONENTADD(vDimension, pElementParent, pElement, 1);
ENDIF;
ENDIF;
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,33

#****Begin: Generated Statements***
#****End: Generated Statements****

#Update Process Status cube with messages
CELLPUTS ( vMessageSuccess , cubMessages, cProcess, elmSuccessMessage);
CELLPUTS ( vMessage, cubMessages, cProcess, elmFailureMessage);

#ASCIIOUTPUT('..\\logs\System\Debug.txt', vDimension,vMessageSuccess, vMessage, numbertostring(vFlag));

IF(vFlag = 1);
   ProcessQuit;
ENDIF;

IF(vFlag = 0 & pValidationFlag @= 'FALSE' & DIMIX(vDimension, pElement) <> 0 & pElementAlias @<> '0');
IF(vDimension @= 'BusUnits');
   # Add Description attribute in dimension
   IF(ELISANC(vDimension, pTopParentPrinciple, pElementParent) = 1);
      ATTRPUTS(pElement ,vDimension, pElement ,'Name');
   ENDIF;
      ATTRPUTS('Yes' ,vDimension, pElement ,'HierarchyStatus');
ENDIF;
  

ENDIF;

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
920,50000
921,""
922,""
923,0
924,""
925,""
926,""
927,""
