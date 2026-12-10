601,100
602,"z.DATA.LOAD.Legislation_Information"
562,"CHARACTERDELIMITED"
586,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\DATA_LOAD_LEGISLATION.txt"
585,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\DATA_LOAD_LEGISLATION.txt"
564,
565,"wID^7J174L1sa[oRRfP]71paZJ<0H9x4S6Q1JG0;@QlruIweEB]s0TNVn5_T1dxyupNGdw14g2;q:`l8crq:tbx]wnHrZ:[pgyRl@0I5:kQuC^xb6[3gfkF1^vetcNIkc^Kx<3];3[XDXB;Un<9>qA;=OrS?YmfJVB=5uqBArViqrNFe>xt>GctQV`0dMzQBdLsN2k9K"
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
567,"	"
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
577,16
V1
V2
V3
V4
V5
V6
V7
V8
V9
V10
V11
V12
V13
V14
V15
V16
578,16
2
2
2
2
2
2
1
1
1
2
2
2
2
2
2
2
579,16
1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
16
580,16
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
0
0
0
0
0
581,16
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
0
0
0
0
0
582,16
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=33ColType=827
VarType=33ColType=827
VarType=33ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,29

#****Begin: Generated Statements***
#****End: Generated Statements****

vCubeName ='Legislation_Information';

CubeSetLogChanges(vCubeName, 0);




vViewName = 'Temp';
vDepartment = 'Department_LI';
vActivity ='Activity_LI
';
vLegislationReference ='Legislation refrence';
vMeasure ='m_LegislationInformation';

      If( ViewExists(vCubeName, vViewName) <> 0);
            ViewDestroy(vCubeName, vViewName);
      EndIf;

#  Create temp view
           ViewCreate(vCubeName, vViewName) ;

VIEWSUBSETASSIGN(vCubeName,vViewName,vDepartment,'Department Legislation Information');
VIEWSUBSETASSIGN(vCubeName,vViewName,'Activity_LI','Leaf Level Activity');
VIEWSUBSETASSIGN(vCubeName,vViewName,vLegislationReference,'Legislation Reference');
VIEWSUBSETASSIGN(vCubeName,vViewName,vMeasure,'Legislation Measures');

573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,23

#****Begin: Generated Statements***
#****End: Generated Statements****


#CELLPUTS(V5,vCubeName,V1,V2 | '-' | V4,V3,'Legislation Item Name');

CELLPUTS(V3,vCubeName,V1,V2,V3,'Legislation refrence');

CELLPUTS(V4,vCubeName,V1,V2,V3,'LAW_ITEM_NO');
CELLPUTS(V5,vCubeName,V1,V2,V3,'Legislation Item Name');
CELLPUTS(V6,vCubeName,V1,V2,V3,'Fixed / Variable');
CELLPUTN(V7,vCubeName,V1,V2,V3,'Fees In Legislation');
CELLPUTN(V8,vCubeName,V1,V2,V3,'Min Value');
CELLPUTN(V9,vCubeName,V1,V2,V3,'Max Value');
CELLPUTS(V10,vCubeName,V1,V2,V3,'Legislation Number_LI');
CELLPUTS(V11,vCubeName,V1,V2,V3,'Legislation Year_LI');
CELLPUTS(V12,vCubeName,V1,V2,V3,'Legislation Signatue Date_LI');
CELLPUTS(V13,vCubeName,V1,V2,V3,'Legislation Start Date');
CELLPUTS(V14,vCubeName,V1,V2,V3,'Legislation End Date');
CELLPUTS(V15,vCubeName,V1,V2,V3,'Notes On Legislation');


575,5

#****Begin: Generated Statements***
#****End: Generated Statements****

CubeSetLogChanges (vCubeName , 1);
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
920,0
921,""
922,""
923,0
924,""
925,""
926,""
927,""
