601,100
602,"ProcessCreateNewCompany"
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
560,6
pCo
pCoName
pCur
pCoMapping
pCoMappingReq
pLedger
561,6
2
2
2
2
2
2
590,6
pCo," "
pCoName," "
pCur,""
pCoMapping," "
pCoMappingReq,"no"
pLedger,""
637,6
pCo,"Input New Company"
pCoName,"Input name"
pCur,"Input currency symbol"
pCoMapping,"Input co map value or leave blank if the same"
pCoMappingReq,"Input Yes if map required"
pLedger,"Input Ledger Information"
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,157

#****Begin: Generated Statements***
#****End: Generated Statements****

#============================        NOTES     =================================================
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
vDimension = 'Company';
pElement = pCo;

vFlag = 0;
vExists = 0;

vTimeStamp = TIMST(NOW, '\m-\d-\Y @ \H:\i \p PST');
vMessage = 'No Message';


###################################################Check Alias has been added
sElement = pCoName;
IF(sElement@=' ');
      vFlag = 1;
      vMessage = 'ERROR: The Company Name is Blank.';
       CELLPUTS ( vMessage, cubMessages, cProcess, elmFailureMessage);
      PROCESSQUIT;
ENDIF;

###################################################Check Currency has been added
sElement = pCur;
IF(sElement@=' ');
      vFlag = 1;
      vMessage = 'ERROR: The Company Currency is Blank.';
       CELLPUTS ( vMessage, cubMessages, cProcess, elmFailureMessage);
      PROCESSQUIT;
ENDIF;



###################################################Check Ledger has been added
sElement = pLedger;
IF(sElement@=' ');
      vFlag = 1;
      vMessage = 'ERROR: The Company Ledger is Blank.';
       CELLPUTS ( vMessage, cubMessages, cProcess, elmFailureMessage);
      PROCESSQUIT;
ENDIF;



pNumericValidation = 5;
IF(LONG(pElement) <> pNumericValidation % CODE(pElement,1) < 48 % CODE(pElement,1) > 57 % CODE(pElement,2) < 48 % CODE(pElement,2) > 57 % CODE(pElement,3) < 48 % CODE(pElement,3) > 57
    % CODE(pElement,4) < 48 % CODE(pElement,4) > 57 % CODE(pElement,5) < 48 % CODE(pElement,5) > 57 );
   IF(vFlag = 0);
     vFlag = 1;
      vMessage = 'ERROR: ' |vDimension |' code must be a 5 digit numeric value.';
      PROCESSBREAK();
   ENDIF;
ENDIF;

#Insert new Company
sDimName = 'Company' ;
sElement = pCo;
sDimParent = 'All Companies';
IF(DIMIX(sDimName, sElement ) = 0);
       DimensionElementInsert(sDimName, '', sElement, 'N');
       DimensionElementComponentAdd(sDimName, sDimParent, sElement, 1);
       vMessageSuccess = 'SUCCESS: Element ' | sElement | ' added to the TM1 ' | vDimension | ' list.  Navigate to Input Exchange Rate view to manage currency. ' ;

ELSE;
      vFlag = 1;
      vMessage = 'ERROR: The "'| sElement | ' "already exists.';
      PROCESSBREAK();
ENDIF;

#Insert new Company in Company Map
sDimName = 'CompanyMap' ;
sElement = pCo;
IF(DIMIX(sDimName, sElement ) = 0 & pCoMappingReq @= 'Yes');
  DimensionElementInsert(sDimName, '', sElement, 'N');
ENDIF;



#Insert new currency
sDimName = 'Currency' ;
sDimParent = 'All Currency' ;
sElement = pCur;
IF(DIMIX(sDimName, sElement ) = 0);
  DimensionElementInsert(sDimName, '', sElement, 'N');
  DimensionElementComponentAdd(sDimName, sDimParent, sElement, 1);
ENDIF;

#Insert new currencyTo
sDimName = 'Currency To' ;
sDimParent = 'All Currency' ;
sElement = pCur;
IF(DIMIX(sDimName, sElement ) = 0);
  DimensionElementInsert(sDimName, '', sElement, 'N');
  DimensionElementComponentAdd(sDimName, sDimParent, sElement, 1);
ENDIF;

#Insert new currencyFrom
sDimName = 'Currency From' ;
sDimParent = 'All Currency' ;
sElement = pCur;
IF(DIMIX(sDimName, sElement ) = 0);
  DimensionElementInsert(sDimName, '', sElement, 'N');
  DimensionElementComponentAdd(sDimName, sDimParent, sElement, 1);
ENDIF;

573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,34

#****Begin: Generated Statements***
#****End: Generated Statements****

ATTRPUTS(pCoName,'Company',pCo,'Name');
ATTRPUTS(pCur,'Company',pCo,'Currency');
ATTRPUTS(pLedger,'Company',pCo,'Ledger');

 


################################Update for Currency Name

cCurName = CellGetS('}ElementAttributes_Currency_Codes',pCur, 'Name');

ATTRPUTS(cCurName,'Currency',pCur,'Name');
ATTRPUTS(cCurName,'Currency To',pCur,'Name');
ATTRPUTS(cCurName,'Currency From',pCur,'Name');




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
920,0
921,""
922,""
923,0
924,""
925,""
926,""
927,""
