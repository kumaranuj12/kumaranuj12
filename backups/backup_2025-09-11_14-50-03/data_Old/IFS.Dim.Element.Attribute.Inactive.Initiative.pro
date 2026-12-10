601,100
602,"IFS.Dim.Element.Attribute.Inactive.Initiative"
562,"NULL"
586,
585,
564,
565,"ouJ?Sg_\uixwt`]a;Ci<?U2uuzFbUy5DGxOP6QCG=I93Od4vB1FZ3e=:gL23^Ip2[Av>IxJ@eW5a4?GJbP<`:luzD;14lt`2S7Ory3;n3YZ9PeHlTPz;6O4TENc;0JTx@jRg9zY4U7nWK`<QzFPS6?Ww8<m7C@5Znev3X\^GajnMaNaY9=w[@jUY<T9WaNw>5ezQji0O"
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
560,1
pInitiativeName
561,1
2
590,1
pInitiativeName,""
637,1
pInitiativeName,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,60

#****Begin: Generated Statements***
#****End: Generated Statements****

#================================================================
# This process deactivate an initiative
#================================================================


dimRef='Initiative';

# Get Element
sInitiative = DimensionElementPrincipalName( dimRef, pInitiativeName);


# Get Department Number
sDepartment = SUBST( ATTRS( 'Initiative',sInitiative,'Department' ) , 1 , 4 );

#Get Digital
IsDigital = ATTRN ( 'Initiative' , sInitiative , 'IsDigital' );

# Generate Digital Department element
IF ( IsDigital = 1 );
     sdDepartment = sDepartment | ' - Digital';
ElseIf ( IsDigital = 0 );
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
     ItemReject ( sdDepartment  | ' element is submited and can''t remove initiative from it' );
     ProcessQuit;
  EndIf;     

# Get Plan
sCurrentPlan = CellGetS('cGeneral Settings', 'Current Plan', 'Value') ;

#Set Active to 0
AttrPutN( 0, dimRef, sInitiative, 'IsActive' );


# Set Sparcity to 0
CellPutN ( 0, 'Initiative Department Security', sCurrentPlan, sdDepartment , sInitiative , 'Value' );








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
1217,0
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
