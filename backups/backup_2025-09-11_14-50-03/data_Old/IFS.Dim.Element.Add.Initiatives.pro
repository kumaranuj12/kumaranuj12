601,100
602,"IFS.Dim.Element.Add.Initiatives"
562,"NULL"
586,
585,
564,
565,"ni>8==8MwiNXB_aJDLr@wFKk9jOnrg3WL\:1jQwjGwtBD^TSIe7qctX5<vEO?MlVh_6^FGByyr7e9:3`zGEx`e58y`<Ou0h\qlXgbxbSQ;:j4SFoDs;IWz7`yGOTz6coTl>2bGHjr08wh9kiozkKgojlT\KgRwi33taAWgYwic0riS8k@Rj\=GzhzXrDMZ=iQay64;:6"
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
pInitiativeName
pStrategicGoal
pDepartment
pDigital
561,4
2
2
2
2
590,4
pInitiativeName,""
pStrategicGoal,""
pDepartment,""
pDigital,""
637,4
pInitiativeName,""
pStrategicGoal,""
pDepartment,""
pDigital,""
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

#================================================================
# This process insert new initiative and allocate it under its parent 
#================================================================


dimRef = 'Initiative';

#===============================
# Quit process if pStrategicGoal is not goal

  If ( ATTRN ( dimRef , pStrategicGoal , 'IsGoal' ) <> 1 );
     ItemReject ( pStrategicGoal | ' is not strategic goal element' );
     ProcessQuit;
  EndIf;
 
#===============================

#===============================
# Quit process if user is not in Entry group

  #sUser = TM1User();
 
#===============================

#Get department element name from alias
sDepartment= DimensionElementPrincipalName( 'Department', pDepartment);

#Get goal element name from alias
sGoal= DimensionElementPrincipalName( dimRef, pStrategicGoal);

#Concatenate Department with Initiative name to be the new initiative name 
sInitiativeName = sDepartment | ' - ' | pInitiativeName;

#===============================
#Add it it is digital or not and validate
IF (pDigital @= 'تقني');
     sdDepartment = sDepartment | ' - Digital';
ElseIf (pDigital @='غير تقني');
     sdDepartment = sDepartment | ' - Non Digital';
ENDIF;

  If ( DIMIX ( 'Digital Department' , sdDepartment ) = 0 );
     ItemReject ( sdDepartment | ' is not digital department element' );
     ProcessQuit;
  EndIf;

#------------------------------------------------------------
#  If Element (node) is submited then 
# reject the element

 sNodeState = CellGetS ( '}SecurityOverlayGlobal_Initiatives Plan' , sdDepartment  , 'OverlayData' );
 If ( sNodeState @= '1' );
     ItemReject ( 'This is element is submited and can''t add initiative to it' );
     ProcessQuit;
  EndIf;     

#===============================

#================================================================
# 1- Insert the initiative into the initiative dim if not exist, if exist delete component relationship and then add to the new one

If ( DIMIX ( dimRef , sInitiativeName) = 0);
    DIMENSIONELEMENTINSERTDIRECT ( dimRef , '' , sInitiativeName , 'N' );
    DIMENSIONELEMENTCOMPONENTADDDIRECT ( dimRef , sGoal, sInitiativeName , 1 );
ElseIf ( DIMIX ( dimRef , sInitiativeName) <> 0 & ATTRN ( dimRef , sInitiativeName , 'IsActive' ) = 1 );
      ItemReject ( 'Initiative element already exist' );
      ProcessQuit;
Else;
    sOldGoal = ELPAR(dimRef, sInitiativeName, 1);
    DimensionElementComponentDeleteDirect(dimRef , sOldGoal, sInitiativeName);
    DIMENSIONELEMENTCOMPONENTADDDIRECT ( dimRef , sGoal, sInitiativeName , 1 );
EndIf;

#===============================
#Add it it is digital or not
IF (pDigital @= 'تقني');
     AttrPutN( 1, dimRef, sInitiativeName, 'IsDigital');
ElseIf (pDigital @='غير تقني');
     AttrPutN( 0, dimRef, sInitiativeName, 'IsDigital');
ENDIF;
#===============================

#Get the current plan
 sCurrentPlan = CellGetS('cGeneral Settings', 'Current Plan', 'Value') ;

#Remove Old Sparisty if exist
# CellPutProportionalSpread( 0 , 'Initiative Department Security', sCurrentPlan, 'All Departments', sInitiativeName, 'Value');
#Go Set the Sparisity
 CellPutN( 1, 'Initiative Department Security', sCurrentPlan, sdDepartment, sInitiativeName, 'Value');


#### Set general attributes values
#Set initiative IsNew Attribute to 1
AttrPutN(1, dimRef, sInitiativeName, 'IsNew');

# Set Initiative is Active Value to 1
AttrPutN(1, dimRef, sInitiativeName, 'IsActive');

# Set value of IsInitiative to 1
AttrPutN(1, dimRef, sInitiativeName, 'IsInitiative');

# Set Value of is Goal to 0
AttrPutN(0, dimRef, sInitiativeName, 'IsGoal');

# Set Department Code as attribute
AttrPutS(sdDepartment, dimRef, sInitiativeName, 'Department');

573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,5

#****Begin: Generated Statements***
#****End: Generated Statements****

ReturnResult = ExecuteProcess ( 'IFS.Security.Elements.Initiative' );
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
