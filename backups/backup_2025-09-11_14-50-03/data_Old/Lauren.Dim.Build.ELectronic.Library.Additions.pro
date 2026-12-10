601,100
602,"Lauren.Dim.Build.ELectronic.Library.Additions"
562,"SUBSET"
586,"Transfer"
585,"Transfer"
564,
565,"pH348e@pn]vZ0]rYaQ=fatCBXTX:fnHISnbfA`e3\q:ydQMTD`ZRG:mb7et7e6`DRys?>5_fOw3ws_]t^;XnD6xZ<_Tt@=u0jH6LxM98q9^A1ivz^_t6jZvlqECyQscWu]Xdw4r99iHV3?zxUTP>X[gJ;yd03=iB6Iaae?Our^Kk>A<wQfvZg19H3VK>X7Vcu[2LJKm4"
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
571,2020 Additional Budget - Electronic Library
569,0
592,0
599,1000
560,0
561,0
590,0
637,0
577,1
vTransfer
578,1
2
579,1
1
580,1
0
581,1
0
582,4
VarType=32ColType=827
VarName=vDepartmentVarType=32ColType=827VarFormula=vDepartment=Subst(vTransfer,7,5);:VarFormulaDestination=BOTH
VarName=vYearVarType=32ColType=827VarFormula=vYear=Subst(vTransfer,1,4);:VarFormulaDestination=BOTH
VarName=vConsolidatedElementVarType=32ColType=827VarFormula=vConsolidatedElement=vYear| ' -'|vDepartment| ' - '|'Addition';:VarFormulaDestination=BOTH
603,0
572,9

#****Begin: Generated Statements***
#****End: Generated Statements****



vSrcDim = 'Transfer';

vTrgDim = 'h_Electronic_Library';
573,19

#****Begin: Generated Statements***
vDepartment=Subst(vTransfer,7,5);
vYear=Subst(vTransfer,1,4);
vConsolidatedElement=vYear| ' -'|vDepartment| ' - '|'Addition';
#****End: Generated Statements****



#IF (ATTRS (vSrcDim, vTransfer, 'Status' ) @= 'Closed' & ATTRS (vSrcDim, vTransfer, 'Direction' ) @= 'ADD' );
#14122020
IF ((ATTRS (vSrcDim, vTransfer, 'Status' ) @= 'Closed' % ATTRS (vSrcDim, vTransfer, 'Status' ) @= 'Rejected') & ATTRS (vSrcDim, vTransfer, 'Direction' ) @= 'ADD' );



  DimensionElementInsert(vTrgDim, '', vTransfer,'N');
 DimensionElementComponentAdd(vTrgDim, vConsolidatedElement,vTransfer, 1);
ENDIF;

574,7

#****Begin: Generated Statements***
vDepartment=Subst(vTransfer,7,5);
vYear=Subst(vTransfer,1,4);
vConsolidatedElement=vYear| ' -'|vDepartment| ' - '|'Addition';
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
