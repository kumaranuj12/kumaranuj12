601,100
602,"Lauren_Cube_And_Dimension_Map"
562,"SUBSET"
586,"}Cubes"
585,"}Cubes"
564,
565,"xR6zVP:dY>ZU83SsHkf<=yEba5e?^_7:ZHavbZh\=TQ1FmvY2iu?=?p_Hff4ZbrcX6;KWo1G7oIM4qEmnPBH\o?L_HtDRb\[a`]_D__JnqF6z0pbDuJb?\u7lh9<@^6>M>XR^QVlSdCTUVpz<zH7y<hgvGxi`sX\d[RI;DoVo=7fG]g;ILLQDqkgmL?N2]D`liH]rjKP"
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
571,All
569,0
592,0
599,1000
560,0
561,0
590,0
637,0
577,1
V1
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
572,5

#****Begin: Generated Statements***
#****End: Generated Statements****

vCubeName='Cube And Dimension Map';
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,28

#****Begin: Generated Statements***
#****End: Generated Statements****


i=1;

WHILE(i<15);

Val = TABDIM(v1,i);

j=NUMBERTOSTRING(i);

vDimName = 'Dim '|j;

IF(Val @= '');

Break;

ELSE;

CellPutS(Val,vCubeName,v1,vDimName);

i=i+1;

ENDIF;

END;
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
