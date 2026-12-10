601,100
602,"Utility_A&T_2.4"
562,"NULL"
586,
585,
564,
565,"sxNiFhJbsZb1RMIQIL]aIwQ;ngnvfRi4E=JNCduA`?`uIheq9jqdnWx>oel>mgic^pl0YVA3uUgYr=ti>es\vRk3SitHynq?K8ID63fE^J2iCNVGNQYuLj_nzZqQiw5H_ZRPPRs\[9WzZJMY;6=7Dm>xmDnQY2vfWXSTSh1TJ\MKVN3M5=Peji_Ol>SuR9AFif7o@zl9"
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
589,","
568,""""
570,
571,
569,0
592,0
599,1000
560,0
561,0
590,0
637,0
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,59

#****Begin: Generated Statements***
#****End: Generated Statements****

vDim = 'Calendar Months';
vDim = 'Calendar Months';
vSub = 'Level0';
vDimFiscalMonths = 'Fiscal Months';
vSubFiscalMonths = 'Level 0';
vCube='}Cubes';
vItem='Opex Work Order Cube';
vAttr2='SecurityType';

ATTRPUTS('Opex','}Cubes',vItem,'SecurityType');

AttrInsert('Fiscal Months','', 'AliasCorrigo', 'A');

### Loops for each month element in the Fiscal Month dimension 
vLoop = 1;
vMax = 12;

WHILE (vLoop <= vMax);
	element = SubSetGetElementName(vDim,vSubFiscalMonths,vLoop);

    ### Assigns month number to vMonth 
	IF (vLoop < 10);
		vMonth = '0'|NumberToString(vLoop);
	ELSE;
		vMonth = NumberToString(vLoop);
	ENDIF;
	
   ### Updates attributes for Fiscal Months Dimension
	AttrPutS('',vDimFiscalMonths,'M' | vMonth,'AliasCorrigo');

	vLoop = vLoop + 1;
END;

vLoop = 1;
vMax = 12;
WHILE (vLoop <= vMax);
	element = SubSetGetElementName(vDim,vSubFiscalMonths,vLoop);
    ### Assigns month number to vMonth 
	IF (vLoop < 10);
		vMonth = '0'|NumberToString(vLoop);
	ELSE;
		vMonth = NumberToString(vLoop);
	ENDIF;
	
    ### Gets the month name from the Calendar Month dimension.
	vAliasCorrigo = element;

    ### Updates attributes for Fiscal Months Dimension
	AttrPutS(vAliasCorrigo,vDimFiscalMonths,'M' | vMonth,'AliasCorrigo');

	vLoop = vLoop + 1;
END;

vInsertionPoint = NumberToString(DIMIX('Global Control Items','Client Name') + 1);
DimensionElementInsert('Global Control Items', vInsertionPoint, 'Client Corrigo Name','S');
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,7

#****Begin: Generated Statements***
#****End: Generated Statements****


CellPutS('Asurion', 'Global Control', 'Client Corrigo Name','String');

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
