601,100
602,"ProcessDimensionAddDimensionElement"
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
560,8
pUser
pValidationFlag
pElement
pElementAlias
pElementParent
pDimension
pNumericValidation
pElementParentAH
561,8
2
2
2
2
2
2
1
2
590,8
pUser,""
pValidationFlag,"TRUE"
pElement,""
pElementAlias,""
pElementParent,""
pDimension,""
pNumericValidation,0
pElementParentAH,""
637,8
pUser,"User Name?"
pValidationFlag,"Validation Flag?"
pElement,"Element Name"
pElementAlias,"Element Alias"
pElementParent,"Element Parent"
pDimension,"Dimension"
pNumericValidation,"Number of digits"
pElementParentAH,"Element Parent AH"
577,0
578,0
579,0
580,0
581,0
582,0
931,1

603,0
572,168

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
vDimension = pDimension;

vFlag = 0;
vExists = 0;

vTimeStamp = TIMST(NOW, '\m-\d-\Y @ \H:\i \p PST');
vMessage = 'No Message';

DIMENSIONSORTORDER(vDimension, 'ByName','Ascending','ByHierarchy','Ascending');

pElementParent = DIMENSIONELEMENTPRINCIPALNAME(vDimension, pElementParent);
pElementParentAH = DIMENSIONELEMENTPRINCIPALNAME(vDimension, pElementParentAH);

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
IF(vFlag = 0);
   IF(DIMIX(vDimension, pElement) <> 0 & vDimension @<> 'GL_Accounts');
      vFlag = 1;
      vMessage = 'ERROR: The "'| pElement | ' "already exists.';
      PROCESSBREAK();
      IF(pValidationFlag @= 'FALSE' & pElementAlias @<> '0');
           # Update Description attribute in dimension
           DIMENSIONELEMENTCOMPONENTADD(vDimension, pElementParent, pElement, 1);
           IF(pElementParentAH @<>'' & pElementParentAH @<>'0');
               DIMENSIONELEMENTCOMPONENTADD(vDimension, pElementParentAH, pElement, 1);
           ENDIF;
           ATTRPUTS(DIMENSIONELEMENTPRINCIPALNAME(vDimension, pElement) | ' - ' | pElementAlias,vDimension,pElement,'Name');
           IF(vDimension @= 'BusUnits' & ATTRS(vDimension, pElement, 'HierarchyStatus') @= 'yes');
              DIMENSIONELEMENTCOMPONENTADD('BusUnits_PM', pElementParent, pElement, 1);
              IF(pElementParentAH @<>'' & pElementParentAH @<>'0');
                  DIMENSIONELEMENTCOMPONENTADD('BusUnits_PM', pElementParentAH, pElement, 1);
              ENDIF;
              ATTRPUTS(DIMENSIONELEMENTPRINCIPALNAME(vDimension, pElement)  | ' - ' | pElementAlias,'BusUnits_PM',pElement,'Name');
           ENDIF;
           vMessage = 'SUCCESS: The element "'| pElement | ' " is added to all hierarchies.';
       ENDIF;

   ENDIF;
ENDIF;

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

IF(pDimension @= 'Currency' & LONG(pElement)<>3);
   IF(vFlag = 0);
      vFlag = 1;
      vMessage = 'ERROR: New Currency Code length should be 3 characters.';
   ENDIF;
ENDIF;

#Add Element
IF(vFlag = 0);
   IF(pValidationFlag @= 'TRUE');
      vMessageSuccess = 'SUCCESS: Validation successful.  Click Complete New '| pDimension |' to add the new ' |pElement |' '| pDimension | '.';
   ELSE;
       vMessageSuccess = 'SUCCESS: Element ' | pElement | ' added to the ' | pDimension | ' hierarchy.' ;
      #To Dimension
      DIMENSIONELEMENTINSERT(pDimension, '', pElement, 'N');
      DIMENSIONELEMENTCOMPONENTADD(vDimension, pElementParent, pElement, 1);
      IF(pElementParentAH @<>'' & pElementParentAH @<>'0');
           DIMENSIONELEMENTCOMPONENTADD(vDimension, pElementParentAH, pElement, 1);
      ENDIF;
      IF(vDimension @= 'BusUnits');
         DIMENSIONELEMENTINSERT('BusUnits_PM', '', pElement, 'N');
         DIMENSIONELEMENTCOMPONENTADD('BusUnits_PM', pElementParent, pElement, 1);
         IF(pElementParentAH @<>'' & pElementParentAH @<>'0');
              DIMENSIONELEMENTCOMPONENTADD('BusUnits_PM', pElementParentAH, pElement, 1);
         ENDIF;
      ENDIF;
      IF(vDimension @= 'Currency');
          DIMENSIONELEMENTINSERT('CurrencyFrom', '', pElement, 'N');
          DIMENSIONELEMENTCOMPONENTADD('CurrencyFrom', 'All Currency', pElement, 1);
      ENDIF;
   ENDIF;
ENDIF;


573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,27

#****Begin: Generated Statements***
#****End: Generated Statements****

#Update Process Status cube with messages
CELLPUTS ( vMessageSuccess , cubMessages, cProcess, elmSuccessMessage);
CELLPUTS ( vMessage, cubMessages, cProcess, elmFailureMessage);

IF(vFlag = 1);
   ProcessQuit;
ELSE;
   ATTRPUTS(pElementAlias,vDimension,pElement,'Name');
ENDIF;

#Update Hierarrchy Attributes
IF(ELLEV(pDimension, pElement) = 0);
     EXECUTEPROCESS('ProcessUpdate Hierarchy Attributes', 'pDimName', vDimension, 'pElement', pElement); 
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
