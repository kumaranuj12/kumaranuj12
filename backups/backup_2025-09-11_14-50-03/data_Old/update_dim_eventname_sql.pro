601,100
602,"update_dim_eventname_sql"
562,"ODBC"
586,"tm1RODW"
585,"tm1RODW"
564,"TM1_Readonly"
565,"bYlz3eyyzVKNZUatVO9CD6Oy:vmn7\[M_7yC252VFb5bJkmapdEFX9mnnt>7bolt;lu9ATH=U@oFpABpGJPIDwVy><koi23us_^FJ<ZlfEK>X<urY<JG[2L?H]7ZZvs=?CEgN[COOTmrd@9p\R\CqmNwBw5Lny<_NWmlhrghA=4LiA5meMWaCJ<pqw1k;iEsdGB6KdO\"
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
select 1,2,3,4,5
567,","
588,"."
589,","
568,""""
570,
571,
569,0
592,0
599,1000
560,2
pEmail
bDebug
561,2
2
1
590,2
pEmail,""
bDebug,1
637,2
pEmail,"Enter Email Address that should recieve the issue logs"
bDebug,"1 to generage log files"
577,5
TenureID
EventID
ACtionStatus
EventType
TenureStatus
578,5
2
2
2
2
2
579,5
1
2
3
4
5
580,5
0
0
0
0
0
581,5
0
0
0
0
0
582,5
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,75
#****Begin: Generated Statements***
#****End: Generated Statements****

#######################################Define Variables#######################################
cubGlobalControl = 'Global Control';
vServer=CELLGETS(cubGlobalControl, 'Client Server Name', 'String');
sClientIDOneView = CELLGETS(cubGlobalControl, 'Client ID OneView', 'String');
vRecNo = 1;
vdim = 'Vendor';
sProcess = getProcessName();
ViewTransfer = 'Source-' | sProcess;
vMetadataUpdate='';
bKickouts = 0;
cProcessName = GetProcessName();
cTimeStamp = TimST(Now,'\Y\m\d\h\i\s');
sRandomInt = NumbertoString( INT( RAND() * 1000));
cDebugFile  = GetProcessErrorFileDirectory|cProcessName|'.'|cTimeStamp| '.' | sRandomInt ;

####################################Define Datasource Tab#####################################
sActionStatus ='''Unactioned''';
sTenureStatus ='''Current''';
sEventType='''Rent Review (Fixed)''';
sEventType_Other='''Rent Review (Other)''';
vApac ='Yes';
if (DIMIX('Global Control Items','APAC')>0);
	vApac = CellGetS('Global Control','APAC','String');
endif;

if (vApac@='Yes');
	sSQL='SELECT [TenureID], [EventID], [ActionStatus],[EventType],[TenureStatus] FROM [DW_All_Clients].[OVLA].[vw_OVLA_Budget_APAC_Events] WHERE OneViewClientID = ' | sClientIDOneView
	| ' and ActionStatus = ' | sActionStatus |' and TenureStatus = '|sTenureStatus;

#and (EventType = ' | sEventType | ' or EventType = ' | sEventType_Other | ' ) ' ;

else;
	sDashboardID =  CELLGETS(cubGlobalControl, 'Dashboard ID', 'String');
	sSQL='Select
      ten.[TenureID], ev.[EventID], ev.[ActionStatus], typ.[JLLEventCategory], ten.[TenureStatus]
       FROM [DW_All_Clients].[OVLA].[vw_OVLA_Events] ev
	   inner join [DW_All_Clients].[OVLA].[vw_OVLA_EventTypes] typ on (ev.[EventTypeKey] = typ.[EventTypeKey] and  ev.[DashboardID] = typ.[DashboardID])
	   inner join [DW_All_Clients].[OVLA].[vw_OVLA_Tenures] ten on (ev.[TenureKey] = ten.[TenureKey] and  ev.[DashboardID] = ten.[DashboardID])
	   where 
	   ev.[ActionStatus] = ' | sActionStatus | ' and ev.[DashboardID] = ' |sDashboardID;	
endif;

DataSourceType = 'ODBC';
DataSourceNameForServer = 'TM1RODW';
DataSourceUserName = 'TM1_Readonly';
DataSourcePassword = 'tm1readonly';
DataSourceQuery = sSQL;

IF(bDebug=1);	
	ASCIIOUTPUT('..\logs\System\DebugEventName.sql.txt', sSQL);
	ASCIIOUTPUT('..\logs\System\DebugEventName.sql.Error.txt', sSQL);	
ENDIF;


########### Update EventName
cDim = 'Event Name';

DIMENSIONSORTORDER('Event Name','BYNAME','ASCENDING','BYHIERARCHY','ASCENDING');
#DimensionDeleteAllElements('Event Name');

#########
sEl_All = 'All Event Names';
#sEl_NA = 'NA';

IF(DIMIX(cDim, sEl_All)=0);
   DimensionElementInsert(cDim,'',sEl_All,'n');
EndIF;



 

573,27
#****Begin: Generated Statements***
#****End: Generated Statements****

sDebugFile = cDebugFile | 'Metadata.debug';

##########  Create Dimension
sEl = EventID;

cDimTenure = 'Tenure ID';
sElTenure = TenureID;

IF (DIMIX(cDimTenure,sElTenure)<>0);
	IF(DIMIX(cDim, sEl)=0);
# & TenureStatus@<>'Disposed');
# & ActionStatus @= 'Unactioned' & (EventType @= 'Rent Review (Fixed)' % EventType@='Rent Review (Other)'));
		DimensionElementInsert(cDim,'',sEl,'n');
		DimensionElementComponentAdd(cDim,sEl_All,sEl, 1);
		IF( bDebug >= 1);
			sMessage = 'Component: ' | EventID | ' has been added in' | cDim | ' dimension.';
			AsciiOutput( sDebugFile, sMessage);
		ENDIF;
	ENDIF;
ENDIF;




574,4
#****Begin: Generated Statements***
#****End: Generated Statements****


575,14
#****Begin: Generated Statements***
#****End: Generated Statements****

#Close Database Connection
vDataBase= 'tm1RODW';
ODBCClose(vDataBase);








576,_ParameterConstraints=e30=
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
