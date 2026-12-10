601,100
602,"IFS.Dim.Element.Add.Indirect Account"
562,"NULL"
586,
585,
564,
565,"zS1?z?^joPX^smF651lLyViRdAaj81<i7VET>G`fcInySTgR05aTF6Lx[avWEOp;F=AjdG]JIc:?49ict9PBH]Cfb`s3Gi^oH142S3h]h7FsXy87vRl[hjJ`Lr74ia@4UyvjMRfByxO;k<q9T=ci>oSLOsaHWmrsFR1x\kbZRkE;^Irc2ggLJMIl419:e1A[wDs0j=kX"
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
572,65

#****Begin: Generated Statements***
#****End: Generated Statements****

#================================================================
# This process insert new initiative and allocate it under it parent initiative
#================================================================


dimRef='Initiative';


#================================================================
# 1- Insert the initiative into the initiative dim

returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Element.Create', 
                                                           'pDimension', dimRef,
                                                           'pElement', pInitiativeName,
                                                           'pElementType', 'N',
                                                           'pDebug', 0);





														   
#================================================================
# 2- add the newly inserted element under its parent														   

#Get goal element name from alias
Goal= DimensionElementPrincipalName( dimRef, pStrategicGoal);
												   
returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Element.Component.Add', 
                                                           'pDimension', dimRef,
                                                           'pParent', Goal,
                                                           'pElement', pInitiativeName ,
                                                           'pWeight', 1 ,
                                                           'pDebug', 0);




#================================================================
# 3- add the newly inserted to the spricity cube


#Get department element name from alias
Department= DimensionElementPrincipalName( 'Department', pDepartment);

#Add it it is digital or not
IF (pDigital @= 'تقني');
     Department = Department | ' - Digital';
ElseIf (pDigital @='غير تقني');
     Department = Department | ' - Non Digital';
ENDIF;

#Get the current plan
sCurrentPlan = CellGetS('cGeneral Settings', 'Current Plan', 'Value') ;

#Go
CellPutN(1, 'Initiative Department Security', sCurrentPlan, Department, pInitiativeName, 'Value');


#Set initiative IsNew Attribute to 1
AttrPutN(1, dimRef, pInitiativeName, 'IsNew');
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,3

#****Begin: Generated Statements***
#****End: Generated Statements****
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
