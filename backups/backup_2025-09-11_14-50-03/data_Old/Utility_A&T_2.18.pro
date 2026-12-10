601,100
602,"Utility_A&T_2.18"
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
572,20

#****Begin: Generated Statements***
#****End: Generated Statements****


vInsertionPoint = 'Balance Cube - Retention Number of Years';

DimensionElementInsert('Global Control Items', vInsertionPoint, 'Consolidated level planning', 'N');
DimensionElementInsert('Global Control Items', vInsertionPoint, 'Select Level of Planning', 'N');
DimensionElementInsert('Global Control Items', vInsertionPoint, 'Select Allocation', 'N');



AttrInsert('BusUnits', '', 'Allocation Element', 'S');
AttrInsert('BusUnits', '', 'Allocation Validation', 'S');
AttrInsert('BusUnits', '', 'Allocation Component', 'S');
AttrInsert('BusUnits', '', 'Allocation Company', 'S');
AttrInsert('BusUnits', '', 'Allocation', 'S');

ExecuteProcess('update_dim_business_units_3_WF_hierarchy_build');
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,23

#****Begin: Generated Statements***
#****End: Generated Statements****

vDim = '}ElementAttributes_BusUnits';
vSub = 'zDimMgmt';
vSize = SubsetGetSize(vDim, vSub);
vSubsetElement = SubsetGetElementName(vDim, vSub, vSize);
vSortNum = AttrN(vDim, vSubsetElement, 'SortAttr');
AttrPutN(vSortNum+1, vDim, 'Allocation Element', 'SortAttr');
AttrPutN(vSortNum+2, vDim, 'Allocation Validation', 'SortAttr');
AttrPutN(vSortNum+3, vDim, 'Allocation Component', 'SortAttr');
AttrPutN(vSortNum+4, vDim, 'Allocation Company', 'SortAttr');
AttrPutN(vSortNum+5, vDim, 'Allocation', 'SortAttr');

SubsetDeleteAllElements(vDim, 'Allocation');
SubsetElementInsert(vDim, 'Allocation', 'Allocation Element', 0);
SubsetElementInsert(vDim, 'Allocation', 'Allocation Validation', 0);
SubsetElementInsert(vDim, 'Allocation', 'Allocation Component', 0);
SubsetElementInsert(vDim, 'Allocation', 'Allocation Company', 0);

SubsetDeleteAllElements(vDim, 'Allocation_S3');
SubsetElementInsert(vDim, 'Allocation_S3', 'Allocation Element', 0);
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
