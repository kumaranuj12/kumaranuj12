601,100
602,"z_data_transfer_expense allocation_initiative expense budget_0801"
562,"VIEW"
586,"Expenses Allocation"
585,"Expenses Allocation"
564,
565,"bSaY6:X^bceG4TP?cpIE6wFS3kKuj9s5HfCmA523qmC8Yb2GNHiMjDuOD7p0y55PmoN2xtpS@eHqsJxdqKpNkNJuJbfR;j3JZvMrx`EpnCcsh?bNuzLWVeiUXYZOeo^cgZxJV<jGl0JiO4ynIu8cY<OAQu:=kCwzy4TuvN0JXGQv=[6:0NItIPDP[fw`p;TH6pummAFV"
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
5
3
1
6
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
572,14

#****Begin: Generated Statements***
#****End: Generated Statements****

vSrcCubeName = 'Expenses Allocation';

vTrgCubeName = 'Initiatives Expenses Budget';



ViewZeroOut(vTrgCubeName, 'Dep 0801');



573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,45

#****Begin: Generated Statements***
#****End: Generated Statements****

vData = CellGetN(vSrcCubeName, '0801 - 1785', vAccount, vYear,  vMonth, vVersion, vAllocationType, 'Final Value');

CellPutN(vData ,vTrgCubeName, '0801 - 1785', vAccount, vVersion, vYear, vMonth, vAllocationType );


vData = CellGetN(vSrcCubeName, '0801 - 1832', vAccount, vYear,  vMonth, vVersion, vAllocationType, 'Final Value');

CellPutN(vData ,vTrgCubeName, '0801 - 1832', vAccount, vVersion, vYear, vMonth, vAllocationType );


vData = CellGetN(vSrcCubeName, '0801 - 1851', vAccount, vYear,  vMonth, vVersion, vAllocationType, 'Final Value');

CellPutN(vData ,vTrgCubeName, '0801 - 1851', vAccount, vVersion, vYear, vMonth, vAllocationType );


vData = CellGetN(vSrcCubeName, '0801 - 1853', vAccount, vYear,  vMonth, vVersion, vAllocationType, 'Final Value');

CellPutN(vData ,vTrgCubeName, '0801 - 1853', vAccount, vVersion, vYear, vMonth, vAllocationType );


vData = CellGetN(vSrcCubeName, '0801 - 2066', vAccount, vYear,  vMonth, vVersion, vAllocationType, 'Final Value');

CellPutN(vData ,vTrgCubeName, '0801 - 2066', vAccount, vVersion, vYear, vMonth, vAllocationType );


vData = CellGetN(vSrcCubeName, '0801 - 1848', vAccount, vYear,  vMonth, vVersion, vAllocationType, 'Final Value');

CellPutN(vData ,vTrgCubeName, '0801 - 1848', vAccount, vVersion, vYear, vMonth, vAllocationType );


vData = CellGetN(vSrcCubeName, '0801 - 1847', vAccount, vYear,  vMonth, vVersion, vAllocationType, 'Final Value');

CellPutN(vData ,vTrgCubeName, '0801 - 1847', vAccount, vVersion, vYear, vMonth, vAllocationType );


vData = CellGetN(vSrcCubeName, '0801 - 1850', vAccount, vYear,  vMonth, vVersion, vAllocationType, 'Final Value');

CellPutN(vData ,vTrgCubeName, '0801 - 1850', vAccount, vVersion, vYear, vMonth, vAllocationType );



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
