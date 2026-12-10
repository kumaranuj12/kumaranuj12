601,100
602,"Utility_UpdateDAAdminAccess"
562,"VIEW"
586,"}ClientGroups"
585,"}ClientGroups"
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
570,VE-}ClientGroups-UpdateDAAdminAccess
571,
569,0
592,0
599,1000
560,0
561,0
590,0
637,0
577,6
vClient
vGroup
vValue
NVALUE
SVALUE
VALUE_IS_STRING
578,6
2
2
2
1
2
1
579,6
1
2
3
0
0
0
580,6
0
0
0
0
0
0
581,6
0
0
0
0
0
0
582,3
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,66

#****Begin: Generated Statements***
#****End: Generated Statements****

CubeName = '}ClientGroups';
ViewNameSource = 'VE-' | CubeName | '-UpdateDAAdminAccess' ;

#  Destroy previous views and subsets for forecast Source (in case they currently exist)
ViewDestroy (CubeName, ViewNameSource);
SubsetDestroy ('}Clients', ViewNameSource);
SubsetDestroy ('}Groups', ViewNameSource);

# Create views and subsets

# Create }Clients Subset
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [}Clients] )} ) }, 0)}, ASC)}';
SubsetCreatebyMDX(ViewNameSource, sMDX);

# Create }Groups subsets
SubsetCreate ('}Groups', ViewNameSource);
vDA='CorpTM1 PlanOpexDA_ALL';
vFA='CorpTM1 PlanOpexFA_ALL';
vRO='CorpTM1 PlanOpexRO_ALL';
vAdmin='CorpTM1 Admin';

if (DIMIX('}Groups', vDA)<>0);
	SubsetElementInsert ( '}Groups',  ViewNameSource,vDA, 1);
endif;
if (DIMIX('}Groups', vFA)<>0);
	SubsetElementInsert ( '}Groups',  ViewNameSource,vFA, 1);
endif;

if (DIMIX('}Groups', vRO)<>0);
	SubsetElementInsert ( '}Groups',  ViewNameSource,vRO, 1);
endif;

if (DIMIX('}Groups', 'CorpTM1 PlanOpexRO_NAM')<>0);
	SubsetElementInsert ( '}Groups',  ViewNameSource,'CorpTM1 PlanOpexRO_NAM', 1);
endif;

if (DIMIX('}Groups', 'CorpTM1 PlanOpexRO_LATAM')<>0);
	SubsetElementInsert ( '}Groups',  ViewNameSource,'CorpTM1 PlanOpexRO_LATAM', 1);
endif;

if (DIMIX('}Groups', 'CorpTM1 PlanOpexRO_EMEA')<>0);
	SubsetElementInsert ( '}Groups',  ViewNameSource,'CorpTM1 PlanOpexRO_EMEA', 1);
endif;

if (DIMIX('}Groups', 'CorpTM1 PlanOpexRO_APAC')<>0);
	SubsetElementInsert ( '}Groups',  ViewNameSource,'CorpTM1 PlanOpexRO_APAC', 1);
endif;

if (DIMIX('}Groups', vAdmin)<>0);
	SubsetElementInsert ( '}Groups',  ViewNameSource,vAdmin, 1);
endif;

ViewCreate( CubeName, ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, '}Clients', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, '}Groups', ViewNameSource);

ViewExtractSkipCalcsSet(CubeName, ViewNameSource, 0);
ViewExtractSkipZeroesSet(CubeName, ViewNameSource, 1);

# Set new views as the datasource:
    DatasourceNameForServer = CubeName;
    DatasourceCubeView = ViewNameSource;
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,19

#****Begin: Generated Statements***
#****End: Generated Statements****

cTATEnvironment = CellGetS('Global Control','TAT Environment','String');

IF (cTATEnvironment @<> 'PRD');
	IF (SubsetElementExists('}Groups', ViewNameSource, vGroup)<>0 & vGroup @<> vAdmin);
		CellPutS('DataAdmin',CubeName,vClient,'DataAdmin');
	ELSEIF (vGroup @=vAdmin);
		CellPutS('ADMIN',CubeName,vClient,'ADMIN');
	ENDIF;
ELSE;
	IF (SubsetElementExists('}Groups', ViewNameSource, vGroup)<>0 & vGroup @<> vAdmin);
		CellPutS('',CubeName,vClient,'DataAdmin');
	ELSEIF (vGroup @=vAdmin);
		CellPutS('',CubeName,vClient,'ADMIN');
	ENDIF;
ENDIF;
575,18

#****Begin: Generated Statements***
#****End: Generated Statements****

CellPutS('ADMIN',CubeName,'Admin','ADMIN');
#CellPutS('ADMIN',CubeName,'CAMID("jll:u:4c59290deab6344ab8d5f5685616bea7")','ADMIN');
#CellPutS('ADMIN',CubeName,'CAMID("jll:u:fa88a0151393eb4d85ee1b472d2d0962")','ADMIN');
#CellPutS('ADMIN',CubeName,'CAMID("jll:u:6c4ad9322bc21247afd7fa3b4a976849")','ADMIN');

CUBESETLOGCHANGES(CubeName, 1);


IF( 1 = 1 );
#  Destroy previous views and subsets 
ViewDestroy (CubeName, ViewNameSource);
SubsetDestroy ('}Clients', ViewNameSource);
SubsetDestroy ('}Groups', ViewNameSource);
ENDIF;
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
