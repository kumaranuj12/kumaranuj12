601,100
602,"update_dim_tenure_sql_event_table"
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
select 1,2,3
567,","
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
577,3
TenureID
EventTypeKey
JLLEventCategory
578,3
2
2
2
579,3
1
2
3
580,3
0
0
0
581,3
0
0
0
582,3
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,57
#****Begin: Generated Statements***
#****End: Generated Statements****




#######################################Define Variables#######################################
cubGlobalControl = 'Global Control';
vServer=CELLGETS(cubGlobalControl, 'Client Server Name', 'String');
sClientID = CELLGETS(cubGlobalControl, 'Client ID OneView', 'String');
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
vApac ='Yes';
if (DIMIX('Global Control Items','APAC')>0);
	vApac = CellGetS('Global Control','APAC','String');
endif;

if (vApac@='Yes');
	sSQL='SELECT [TenureID],[EventTypeKey],[JLLEventCategory]  FROM [DW_All_Clients].[OVLA].[vw_OVLA_Budget_APAC_Events] WHERE OneViewCLientID  '|sClientID;
else;
	sDashboardID =  CELLGETS(cubGlobalControl, 'Dashboard ID', 'String');
	sSQL='Select
      ten.[TenureID], ev.[EventTypeKey], typ.[JLLEventCategory]
       FROM [DW_All_Clients].[OVLA].[vw_OVLA_Events] ev
	   inner join [DW_All_Clients].[OVLA].[vw_OVLA_EventTypes] typ on (ev.[EventTypeKey] = typ.[EventTypeKey] and  ev.[DashboardID] = typ.[DashboardID])
	   inner join [DW_All_Clients].[OVLA].[vw_OVLA_Tenures] ten on (ev.[TenureKey] = ten.[TenureKey] and  ev.[DashboardID] = ten.[DashboardID])
	   where ev.[DashboardID] = '|sDashboardID;	
endif;

DataSourceType = 'ODBC';
DataSourceNameForServer = 'TM1RODW';
DataSourceUserName = 'TM1_Readonly';
DataSourcePassword = 'tm1readonly';
DataSourceQuery = sSQL;


 








 
573,3
#****Begin: Generated Statements***
#****End: Generated Statements****

574,15
#****Begin: Generated Statements***
#****End: Generated Statements****


TenureID = TenureID;
##############Add Attributes
cDim = 'Tenure ID';
sEl =TenureID;

IF(DIMIX(cDIm, sEl)<>0 & DIMIX('Event Type', JLLEventCategory)<>0);
	ATTRPUTS(EventTypeKey,cDim,sEl,'EventTypeKey');
	ATTRPUTS(JLLEventCategory,cDim,sEl,'EventType');
	
ENDIF;

575,10
#****Begin: Generated Statements***
#****End: Generated Statements****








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
