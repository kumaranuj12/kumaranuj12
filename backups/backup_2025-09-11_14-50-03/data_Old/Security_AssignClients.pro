601,100
602,"Security_AssignClients"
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
select 1,2,3,4,5,6,7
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
577,7
vUser
vRoleID
vRole
vUserName
vMail
vDisplayName
vUserPrincipalName
578,7
1
1
2
2
2
2
2
579,7
1
2
3
4
5
6
7
580,7
0
0
0
0
0
0
0
581,7
0
0
0
0
0
0
0
582,7
VarType=33ColType=827
VarType=33ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,78

#****Begin: Generated Statements***
#****End: Generated Statements****

#######################################Define Variables#######################################
vClientName = CellGetS('Global Control', 'Security Group TAT', 'String');
cCubeName = '}ClientGroups';
vViewZeroOut = 'VZO-'|GetProcessName();
cDimClient = '}Clients';
cDimGroup ='}Groups';

if (vClientName@='');
	vClientName = 'CorpTM1 PlanOpex';
endif;

sSQL = 'exec sp_TM1_GetUsers ''%'|vClientName|'%''';

DataSourceType = 'ODBC';
DataSourceNameForServer = 'ASATATDB';
DataSourceUserName = 'ibmcloudintegration';
DataSourcePassword = '1bmc10ud@J11';
DataSourceQuery = sSQL;

IF(bDebug=1);
	ASCIIOUTPUT('..\logs\System\Security_AssignClients.prolog.txt', vClientName, sSQL);
ENDIF;

#ViewZeroout Region

#Client Subset
sMDX = '
{EXCEPT ( 
	{TM1FILTERBYPATTERN( {TM1SUBSETALL( [}Clients] )}, "CAMID(*")}
	,
	{TM1FILTERBYPATTERN( {TM1SUBSETALL( [}Clients] )}, "*LDAP*")}
	)}
';
if (SubsetExists(cDimClient, vViewZeroOut)=0);
	SubsetCreate(cDimClient,vViewZeroOut);
endif;
SubsetMDXSet(cDimClient, vViewZeroOut, sMDX);
SubsetMDXSet(cDimClient, vViewZeroOut, '');

#Group Subset
sMDX = '
{TM1SORT( { EXCEPT( {TM1SUBSETALL( [}Groups] )}, { [}Groups].[ADMIN], [}Groups].[SecurityAdmin], [}Groups].[DataAdmin],[}Groups].[OperationsAdmin] }) }, ASC)}
';
if (SubsetExists(cDimGroup, vViewZeroOut)=0);
	SubsetCreate(cDimGroup,vViewZeroOut);
endif;
SubsetMDXSet(cDimGroup, vViewZeroOut, sMDX);
SubsetMDXSet(cDimGroup, vViewZeroOut, '');


if (ViewExists(cCubeName, vViewZeroOut)=0);
	ViewCreate( cCubeName, vViewZeroOut);
endif;
ViewSubsetAssign (cCubeName, vViewZeroOut, cDimClient, vViewZeroOut);
ViewSubsetAssign (cCubeName, vViewZeroOut, cDimGroup, vViewZeroOut);

ViewZeroOut(cCubeName, vViewZeroOut);

vMail = 'cyb.paadmin1$@am.jll.com';
vClientFullName = ' CAMID("pans:u:'|vMail|'")';
AddClient(vClientFullName);

vMail = 'cyb.paadmin2$@am.jll.com';
vClientFullName = ' CAMID("pans:u:'|vMail|'")';
AddClient(vClientFullName);

vMail = 'cyb.paadmin3$@am.jll.com';
vClientFullName = ' CAMID("pans:u:'|vMail|'")';
AddClient(vClientFullName);

IF(DIMIX('}Element_Attributes_'|cDimClient,'Mail')=0);
	AttrInsert( '}Clients', 'Name', 'Mail', 'A');
ENDIF;

573,25

#****Begin: Generated Statements***
#****End: Generated Statements****


IF(DIMIX('}Groups',vRole)<>0);

	vLowMail = Lower(vUserPrincipalName);
	vWmail = Lower(vMail);

	IF ( (SCAN ( '@',  vLowMail) > 0) & (SCAN ( '@',  vWmail) > 0));
		vUserP = SUBST ( vLowMail, 1, SCAN ( '@', vLowMail )-1 );
		vUmail = SUBST ( vWmail, 1, SCAN ( '@', vWmail )-1 );
		vClientFullName = ' CAMID("pans:u:'|vLowMail|'")';
		vCmail=' CAMID("pans:u:'|vWmail|'")';

		IF(vUserP@<>vUmail & DimensionElementExists( '}Clients', vCmail)=1);
			DeleteClient(vCmail);
		ENDIF;
		IF((DimensionElementExists( '}Clients', vClientFullName)=0 & vUserP@<>vUmail) % (vUserP@=vUmail) );
			AddClient(vClientFullName);

		ENDIF;
	ENDIF;
ENDIF;
574,28

#****Begin: Generated Statements***
#****End: Generated Statements****

IF(DIMIX('}Groups',vRole)<>0);

		vLowMail = Lower(vUserPrincipalName);

		vClientFullName = ' CAMID("pans:u:'|vLowMail|'")';
		vAlias = 'Planning Analytics/'|vDisplayName;

		vLowAssignedMail=Lower(vMail);
		vClientMailName=' CAMID("pans:u:'|vLowAssignedMail|'")';	
		AttrPutS (vClientMailName, '}Clients', vClientFullName , 'Mail');
		AssignClientToGroup(vClientFullName, vRole);
	

	IF(DIMIX('}Clients',vAlias)=0);
		AttrPutS (vAlias, '}Clients', vClientFullName , '}TM1_DefaultDisplayValue');
		AttrPutS (vDisplayName, '}Clients', vClientFullName , 'Name');
	ENDIF;

	IF(bDebug=1);		
		ASCIIOUTPUT('..\logs\System\Security_AssignClients.data.txt', vClientFullName, vAlias, vRole,vUserPrincipalName,vMail);
	ENDIF;

ENDIF;

575,35

#****Begin: Generated Statements***
#****End: Generated Statements****


ODBCClose(DataSourceNameForServer );
ViewDestroy (cCubeName, vViewZeroOut);
SubsetDestroy (cDimClient, vViewZeroOut);
SubsetDestroy (cDimGroup, vViewZeroOut);


vMail = 'cyb.paadmin1$@am.jll.com';
vDisplayName = 'CYB PAAdmin1$';
vClientFullName = ' CAMID("pans:u:'|vMail|'")';
vAlias = 'Planning Analytics/'|vDisplayName;
AttrPutS (vAlias, '}Clients', vClientFullName , '}TM1_DefaultDisplayValue');
AssignClientToGroup(vClientFullName, 'ADMIN');
AttrPutS (vDisplayName, '}Clients', vClientFullName , 'Name');

vMail = 'cyb.paadmin2$@am.jll.com';
vDisplayName = 'CYB PAAdmin2$';
vClientFullName = ' CAMID("pans:u:'|vMail|'")';
vAlias = 'Planning Analytics/'|vDisplayName;
AttrPutS (vAlias, '}Clients', vClientFullName , '}TM1_DefaultDisplayValue');
AssignClientToGroup(vClientFullName, 'ADMIN');
AttrPutS (vDisplayName, '}Clients', vClientFullName , 'Name');

vMail = 'cyb.paadmin3$@am.jll.com';
vDisplayName = 'CYB PAAdmin3$';
vClientFullName = ' CAMID("pans:u:'|vMail|'")';
vAlias = 'Planning Analytics/'|vDisplayName;
AttrPutS (vAlias, '}Clients', vClientFullName , '}TM1_DefaultDisplayValue');
AssignClientToGroup(vClientFullName, 'ADMIN');
AttrPutS (vDisplayName, '}Clients', vClientFullName , 'Name');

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
