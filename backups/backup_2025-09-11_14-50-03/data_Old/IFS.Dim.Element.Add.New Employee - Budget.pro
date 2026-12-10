601,100
602,"IFS.Dim.Element.Add.New Employee - Budget"
562,"NULL"
586,
585,
564,
565,"cLba2[OBRL\VYPcs:iadFLEY4n;xA?S;4l?vPQQq8a>_nVDrVmu@Aw7Z\b_WB@kB8SPSE:L7KtNykO181_L\:];90mpGkVK2o>@\4cgzQLBZDMWmzw;WYJj=yA=S=u6tnL2q?\?FiTIG7RW9eT5EmF6?cr=eNJEqnCE852aPMFL5gYM:<hS]=7hD]u;IxoCYNw=wV<d<"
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
560,3
pEmployeeName
pOrg
pProgram
561,3
2
2
2
590,3
pEmployeeName,""
pOrg,""
pProgram,""
637,3
pEmployeeName,""
pOrg,""
pProgram,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,44

#****Begin: Generated Statements***
#****End: Generated Statements****

#================================================================
# This process insert new Employee in New Employee - Budget dim and allocate it under its Organization
#================================================================


dimRef='New Employee - Budget';

vOrg = DimensionElementPrincipalName(dimRef,pOrg);
#Get Program element name from alias
Program = DimensionElementPrincipalName( 'Operation Program', pProgram);

#================================================================
# 1- Insert the Employee into the dim

If ( ATTRS ( dimRef , vOrg , 'Department' ) @=  SUBST( Program , 1 , 4 ) ) ;
  If ( DIMIX ( dimRef , pEmployeeName ) = 0 & vOrg @<> '' );
      DIMENSIONELEMENTINSERTDIRECT ( dimRef , '' , pEmployeeName , 'N' );
      DIMENSIONELEMENTCOMPONENTADDDIRECT ( dimRef ,vOrg, pEmployeeName , 1 );
  Else;
     ItemReject(' Process aborted because Employee Name ' | pEmployeeName  | ' Already exists or Organization is Empty');
     Processquit;
  EndIf;
Else;
  ItemReject(' Process aborted because Organization | vOrg |  is not part of department ' | ATTRS ( dimRef , vOrg , 'Department' ));
  Processquit;
EndIf;

#======================================================================
# 2- add the newly inserted to the sparisty cube

#Get the current budget year
sCurrentYear = CellGetS('cGeneral Settings', 'Current Budget', 'Value') ;

#Go
#CellPutN(1, 'New Hire Budget Security', Program, pEmployeeName,sCurrentYear, 'Value');

#Edited by Raqueen Hendriques on 16.06.2019

CellPutN(1, 'New Hire Budget Version Security', Program, pEmployeeName,sCurrentYear,'Budget', 'Value');

573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,8

#****Begin: Generated Statements***
#****End: Generated Statements****




ExecuteProcess('IFS.Security.Elements.New Employee - Budget');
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
