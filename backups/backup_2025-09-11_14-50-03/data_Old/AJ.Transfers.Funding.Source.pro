601,100
602,"AJ.Transfers.Funding.Source"
562,"SUBSET"
586,"Transfer"
585,"Transfer"
564,
565,"cYFa;;j>;XpKlFH>mK2O[Wfd;ApL_=SgoMKHEXG719a9YOczmf=J2BDGOG44PNgs5`TP<GtB0gabh4C0LrOiZX2ex_PCWgGE?>9yKY]mXW9p<xVG;A6BT:2`MRVLBNBUhAaU?AcL^QApsD^E43?qQLo:8:X2qabtBSrHg;FDPvCaROcQiE7DD>Pze;`AyCbxNwhq=[_:"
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
571,Additions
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
582,1
VarType=32ColType=827
603,0
572,7

#****Begin: Generated Statements***
#****End: Generated Statements****



vDim = 'Transfer';
573,28

#****Begin: Generated Statements***
#****End: Generated Statements****



IF( SUBST(vTransfer, 1, 4) @= '2019' );

   DimensionElementComponentAdd(vDim, '2019 Funding Source Additions',vTransfer, 1);

ELSEIF( SUBST(vTransfer, 1, 4) @= '2020' );

   DimensionElementComponentAdd(vDim, '2020 Funding Source Additions',vTransfer, 1);


ELSEIF( SUBST(vTransfer, 1, 4) @= '2021' );

   DimensionElementComponentAdd(vDim, '2021 Funding Source Additions',vTransfer, 1);

ELSEIF( SUBST(vTransfer, 1, 4) @= '2022'  );

   DimensionElementComponentAdd(vDim, '2022 Funding Source Additions',vTransfer, 1);

ELSEIF( SUBST(vTransfer, 1, 4) @= '2023'  );

   DimensionElementComponentAdd(vDim, '2023 Funding Source Additions',vTransfer, 1);

ENDIF;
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
