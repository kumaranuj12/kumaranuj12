601,100
602,"Security_AddGroups"
562,"ODBC"
586,"ASATATDB"
585,"ASATATDB"
564,"ibmcloudintegration"
565,"bYmz3eyyzVKNZUatVO9CD6Oy:vmn7\[M_7yC252VFb5bJkbapdEFX9mnn417bo|u;luiMTH=U@oFpABpGJPIDwVy><kdi23us_^FJ<ZlfEK>X<e3Q<JG[2L?H]7ZZvs=?CEG@[COOTmrd@9p\R\CqmNwBw5Lny<_NWMjhrghA=4L9@5meMWaCJ<pqw1k;9A3aGB6KdO\"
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
566,1
exec sp_TM1_GetRoles 'TM1'
567,","
588,"."
589,","
568,""""
570,
571,
569,0
592,0
599,1000
560,1
bDebug
561,1
1
590,1
bDebug,1
637,1
bDebug,""
577,12
vRoleID
vRole
vRoleType
vTeamID
vCreationDate
vLastModifiedDate
vRoleDN
vTeamName
vCreatedBy
vSpecialUse
vLegacyRole
vCorpRoleDN
578,12
1
2
2
1
2
2
2
2
2
2
1
2
579,12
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
580,12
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
581,12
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
582,12
VarType=33ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=33ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=33ColType=827
VarType=32ColType=827
603,0
572,24

#****Begin: Generated Statements***
#****End: Generated Statements****

#######################################Define Variables#######################################
vClientName = CellGetS('Global Control', 'Security Group TAT', 'String');

if (vClientName@='');
	vClientName = 'CorpTM1 PlanOpex';
endif;
sSQL = 'exec sp_TM1_GetRoles ''%'|vClientName|'%''';


DataSourceType = 'ODBC';
DataSourceNameForServer = 'ASATATDB';
DataSourceUserName = 'ibmcloudintegration';
DataSourcePassword = '1bmc10ud@J11';
DataSourceQuery = sSQL;

IF(bDebug=1);
	ASCIIOUTPUT('..\logs\System\Security_AddGroups.prolog.txt', vClientName, sSQL);
ENDIF;

AddGroup('CAMID("::Everyone")');
573,11

#****Begin: Generated Statements***
#****End: Generated Statements****

AddGroup(vRole);

IF(bDebug=1);
	ASCIIOUTPUT('..\logs\System\Security_AddGroups.metadata.txt', vRole);
ENDIF;


574,5

#****Begin: Generated Statements***
#****End: Generated Statements****

ATTRPUTS (vRole, '}Groups', vRole, '}TM1_DefaultDisplayValue');
575,10

#****Begin: Generated Statements***
#****End: Generated Statements****


if (DIMIX('}Groups','Cognos\Everyone')=0);
	ATTRPUTS ('Cognos\Everyone', '}Groups', 'CAMID("::Everyone")', '}TM1_DefaultDisplayValue');
endif;
ODBCClose(DataSourceNameForServer );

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
