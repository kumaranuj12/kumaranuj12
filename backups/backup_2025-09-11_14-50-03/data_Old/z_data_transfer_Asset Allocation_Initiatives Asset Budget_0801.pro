601,100
602,"z_data_transfer_Asset Allocation_Initiatives Asset Budget_0801"
562,"VIEW"
586,"Assets Allocation"
585,"Assets Allocation"
564,
565,"iigWXy8>daI12oM<A^7CqZj;nVSY\@\ik6dGbdY5T9Rjk[bXS7j3zcHTWX<V4I9Es\t\HphbIcyd2p^[FCifXpj=2RG56t:K7kZcepcFlv:KXi:7NQ]m6UoJhLm_V_O`ycBR^JCckgPMIJ;Ig^ue38TViEzXF];tq0SXDgWe>Uec=@gGOV=L\\7fo:F?ftO:gKvGW7m`"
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
570,Dep 0801
571,
569,0
592,0
599,1000
560,0
561,0
590,0
637,0
577,11
vVersion
vYear
vProgram
vAllocationType
vMeasure
vAccount
vMonth
Value
NVALUE
SVALUE
VALUE_IS_STRING
578,11
2
2
2
2
2
2
2
1
1
2
1
579,11
6
3
1
5
7
2
4
8
0
0
0
580,11
0
0
0
0
0
0
0
0
0
0
0
581,11
0
0
0
0
0
0
0
0
0
0
0
582,8
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=33ColType=827
603,0
572,13

#****Begin: Generated Statements***
#****End: Generated Statements****

vSrcCubeName = 'Assets Allocation';

vTrgCubeName = 'Initiatives Assets Budget';


#ViewZeroOut(vTrgCubeName, 'Program 0891');



573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,46

#****Begin: Generated Statements***
#****End: Generated Statements****


vData = CellGetN(vSrcCubeName, '0801 - 1785', vAccount, vYear,  vMonth, vAllocationType, vVersion, 'Final Value' );

CellPutN(vData, vTrgCubeName, '0801 - 1785', vAccount, vVersion,  vYear,  vMonth, vAllocationType );


vData = CellGetN(vSrcCubeName, '0801 - 1832', vAccount, vYear,  vMonth, vAllocationType, vVersion, 'Final Value' );

CellPutN(vData, vTrgCubeName, '0801 - 1832', vAccount, vVersion,  vYear,  vMonth, vAllocationType );


vData = CellGetN(vSrcCubeName, '0801 - 1851', vAccount, vYear,  vMonth, vAllocationType, vVersion, 'Final Value' );

CellPutN(vData, vTrgCubeName, '0801 - 1851', vAccount, vVersion,  vYear,  vMonth, vAllocationType );


vData = CellGetN(vSrcCubeName, '0801 - 1853', vAccount, vYear,  vMonth, vAllocationType, vVersion, 'Final Value' );

CellPutN(vData, vTrgCubeName, '0801 - 1853', vAccount, vVersion,  vYear,  vMonth, vAllocationType );


vData = CellGetN(vSrcCubeName, '0801 - 2066', vAccount, vYear,  vMonth, vAllocationType, vVersion, 'Final Value' );

CellPutN(vData, vTrgCubeName, '0801 - 2066', vAccount, vVersion,  vYear,  vMonth, vAllocationType );


vData = CellGetN(vSrcCubeName, '0801 - 1848', vAccount, vYear,  vMonth, vAllocationType, vVersion, 'Final Value' );

CellPutN(vData, vTrgCubeName, '0801 - 1848', vAccount, vVersion,  vYear,  vMonth, vAllocationType );


vData = CellGetN(vSrcCubeName, '0801 - 1847', vAccount, vYear,  vMonth, vAllocationType, vVersion, 'Final Value' );

CellPutN(vData, vTrgCubeName, '0801 - 1847', vAccount, vVersion,  vYear,  vMonth, vAllocationType );


vData = CellGetN(vSrcCubeName, '0801 - 1850', vAccount, vYear,  vMonth, vAllocationType, vVersion, 'Final Value' );

CellPutN(vData, vTrgCubeName, '0801 - 1850', vAccount, vVersion,  vYear,  vMonth, vAllocationType );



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
