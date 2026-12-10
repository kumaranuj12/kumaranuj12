601,100
602,"Lauren.Dim.Build.Electronic.Library.Transfers"
562,"SUBSET"
586,"Transfer"
585,"Transfer"
564,
565,"aaUiYbW;Oq]uwg:y7M7K90\wIjL3:q4yl0z@P<^?w7mVn1?<Oy9YSW88e3F9PH5c3ag^CSj2Jd@QC`v8hW\Bi:2[>Junn3P=;0wz@fBr>cOOuzOJbJjPGhrxM^5BZfp=Kkt?yvtqTCGheR@gC<HX1?=s5:mBDG^8gbFms]wq:88[7>qb^?Aoi6KvxyQK`Fpf\moP3EGe"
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
571,2020 From Transfer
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
VarName=vConsolidatedElementVarType=33ColType=827VarFormula=vConsolidatedElement=vYear| ' -'|vDepartment| ' - '|'Transfers';:VarFormulaDestination=BOTH
603,0
572,9

#****Begin: Generated Statements***
#****End: Generated Statements****



vSrcDim = 'Transfer';

vTrgDim = 'h_Electronic_Library';
573,28

#****Begin: Generated Statements***
vDepartment=Subst(vTransfer,7,5);
vYear=Subst(vTransfer,1,4);
vConsolidatedElement=vYear| ' -'|vDepartment| ' - '|'Transfers';
#****End: Generated Statements****


#IF (ATTRS (vSrcDim, vTransfer, 'Status' ) @= 'Closed' & ATTRS (vSrcDim, vTransfer, 'Direction' ) @= 'From' );

#14122020
IF ((ATTRS (vSrcDim, vTransfer, 'Status' ) @= 'Closed' % ATTRS (vSrcDim, vTransfer, 'Status' ) @= 'Rejected' ) & ATTRS (vSrcDim, vTransfer, 'Direction' ) @= 'From' );

  DimensionElementInsert(vTrgDim, '', vTransfer,'N');

 DimensionElementComponentAdd(vTrgDim, vConsolidatedElement,vTransfer, 1);
ENDIF;









 

574,7

#****Begin: Generated Statements***
vDepartment=Subst(vTransfer,7,5);
vYear=Subst(vTransfer,1,4);
vConsolidatedElement=vYear| ' -'|vDepartment| ' - '|'Transfers';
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
