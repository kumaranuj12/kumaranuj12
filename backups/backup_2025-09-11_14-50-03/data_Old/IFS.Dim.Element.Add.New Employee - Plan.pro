601,100
602,"IFS.Dim.Element.Add.New Employee - Plan"
562,"NULL"
586,
585,
564,
565,"j6<sSaaD\9a_zNc`>3qF13Sto95:<J]gka5@Rrz1waVm[fYm29\Q]5b9L\iFpiUtVzZ27E`yv`Cr_HFYij\xcEGjJXna<nsHydcG2;=IxSc8n\cbAUDamyyg@B6uM2AjM]=UMgL]u7KeKK?Yr^_h_F0ux=bNaX5LH;D]y@bcU>fuTmwiP4p@[BF;[aLcOOF2_n1O2^ea"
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
572,40

#****Begin: Generated Statements***
#****End: Generated Statements****

#================================================================
# This process insert new Employee to New Employee Plan dim and allocate it under it parent Organization
#================================================================


dimRef='New Employee - Plan';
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


#Get the current plan
sCurrentPlan = CellGetS('cGeneral Settings', 'Current Plan', 'Value') ;

#Go
CellPutN(1, 'New Hire Plan Security', sCurrentPlan, Program, pEmployeeName, 'Value');

573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,7

#****Begin: Generated Statements***
#****End: Generated Statements****



ExecuteProcess('IFS.Security.Elements.New Employee - Plan');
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
