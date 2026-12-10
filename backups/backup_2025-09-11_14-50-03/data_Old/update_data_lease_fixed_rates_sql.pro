601,100
602,"update_data_lease_fixed_rates_sql"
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
select 1,2,3,4,5,6,7,8,9,10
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
577,10
TenureId
EventID
EventDate
ActionStatus
EventNotes
JLLEventCategory
RentReviewRate
Collar
Cap
TenureStatus
578,10
2
2
2
2
2
2
2
2
2
2
579,10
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
580,10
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
581,10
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
582,10
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,101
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
	sSQL='SELECT [TenureID], e.[EventID], [EventDate],[ActionStatus], [EventNotes],[JLLEventCategory],[Rent Review %],[Market Collar %],[Market Cap %],[TenureStatus]
		FROM [DW_All_Clients].[OVLA].[vw_OVLA_Budget_APAC_Events] as e
		Left JOIN [DW_All_Clients].OVLA.vw_OVLA_SubUnitEvents_Market_Rents as r
		ON e.DashboardID = r.DashboardID
		AND e.TenureKey = r.SubUnitKey
		AND e.EventID = r.EventID 
		WHERE OneViewClientID = ' | sClientIDOneView |'
		and ActionStatus = ' | sActionStatus | '  and  TenureStatus = '|sTenureStatus;

		#(EventType = ' | sEventType | ' or EventType = ' | sEventType_Other | ' ) ' ;

else;
	sDashboardID =  CELLGETS(cubGlobalControl, 'Dashboard ID', 'String');
	sSQL='Select
      ten.[TenureID], ev.[EventID], ev.[EventDate], ev.[ActionStatus], ev.[EventNotes], typ.[JLLEventCategory], 0 as Rent_Review,0 as Market_Collar ,0 as Market_Cap, ten.TenureStatus
       FROM [DW_All_Clients].[OVLA].[vw_OVLA_Events] ev
	   inner join [DW_All_Clients].[OVLA].[vw_OVLA_EventTypes] typ on (ev.[EventTypeKey] = typ.[EventTypeKey] and  ev.[DashboardID] = typ.[DashboardID])
	   inner join [DW_All_Clients].[OVLA].[vw_OVLA_Tenures] ten on (ev.[TenureKey] = ten.[TenureKey] and  ev.[DashboardID] = ten.[DashboardID])
	   where 
	   ev.[ActionStatus] = ' | sActionStatus | ' and ten.TenureStatus = '|sTenureStatus|'
		and ev.[DashboardID] = ' |sDashboardID;	
        
      #  and( typ.[JLLEventCategory] = ' | sEventType | ' or  typ.[JLLEventCategory] = ' | sEventType_Other | ')
endif;

DataSourceType = 'ODBC';
DataSourceNameForServer = 'TM1RODW';
DataSourceUserName = 'TM1_Readonly';
DataSourcePassword = 'tm1readonly';
DataSourceQuery = sSQL;

IF(bDebug=1);
ASCIIOUTPUT('..\logs\System\DebugLeaseFixedRates.sql.txt', sSQL);
ENDIF;
#WITH (READUNCOMMITTED)

CUBESETLOGCHANGES('Leases Fixed Rates', 0);

CubeName = 'Leases Fixed Rates';
ViewNameSource = 'VE-' | CubeName | '-zSource' ;
ViewNameTarget =  'VE-' | CubeName | '-zLoad' ;
vCur = 'Local';
RC=0;

pTargetVersion = 'Actuals';

# delete view prior to creation
ViewDestroy (CubeName, ViewNameTarget);
SubsetDestroy ('Versions_PM', ViewNameTarget);

# Create views and subsets to Zero out
SubsetCreate ('Versions_PM', ViewNameTarget);
SubsetElementInsert ( 'Versions_PM',  ViewNameTarget, pTargetVersion, 1);

ViewCreate(CubeName, ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Versions_PM', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Event Name', 'level0');
ViewSubsetAssign (CubeName, ViewNameTarget, 'Tenure ID', 'level0');
ViewSubsetAssign (CubeName, ViewNameTarget, 'Fixed Rates Measures', 'level0');

ViewRowDimensionSet(CubeName, ViewNameTarget,  'Versions_PM', 1);
ViewRowDimensionSet (CubeName, ViewNameTarget, 'Event Name', 2);
ViewRowDimensionSet (CubeName, ViewNameTarget, 'Tenure ID', 3);
ViewRowDimensionSet(CubeName, ViewNameTarget, 'Fixed Rates Measures', 4);

# Zero out the Target values
VIEWZEROOUT(CubeName, ViewNameTarget);



 

573,3
#****Begin: Generated Statements***
#****End: Generated Statements****

574,40
#****Begin: Generated Statements***
#****End: Generated Statements****

sDebugFile_Error = cDebugFile | 'Error.Data.debug';

IF (DIMIX ('Tenure ID',TenureID)<>0);

	IF (DIMIX('Event Name',EventID)<>0);

		# Filter date string and build date for cube#
		#sEventDateMonth = SUBST(EventDate,6,2);
		#sEventDateDay = SUBST(EventDate,9,2);
		#sEventDateYear = SUBST(EventDate,1,4);
		#sEventDate = sEventDateMonth | '/' | sEventDateDay | '/' | sEventDateYear;
		seventDAte=SubSt(EventDate, 1, 10);
		sElement= EventID;
	
		CellPutS(sElement,CubeName,pTargetVersion,sElement,TenureID, 'Event Name');
		CellPutS(ActionStatus,CubeName,pTargetVersion,sElement,TenureID,'Status');
		CellPutS(sEventDate,CubeName,pTargetVersion,sElement,TenureID,'Event Date');
		CellPutS(EventNotes,CubeName,pTargetVersion,sElement,TenureID,'Event Notes');	
		CellPutS(JLLEventCategory,CubeName,pTargetVersion,sElement,TenureID,'JLLEventCategory');
		IF(ATTRS('Event Types',JLLEventCategory,'Class')@='Incremental'
		& ATTRS('Event Types',JLLEventCategory,'Portfolio Assumptions Rate')@='');
			nRate=stringtonumber(RentReviewRate)/100;
			CellPutN(nRate,CubeName,pTargetVersion,sElement,TenureID,'Rates');		
		ENDIF;
		nCollar=stringtonumber(Collar)/100;
		CellPutN(nCollar,CubeName,pTargetVersion,sElement,TenureID,'Collar');	
		nCap=stringtonumber(Cap)/100;
		CellPutN(nCap,CubeName,pTargetVersion,sElement,TenureID,'Cap');	
				
	ENDIF;

	sMessage= TenureID|' is not valid.';
	AsciiOutput( sDebugFile_Error, sMessage,'Tenure does not exist in the model.');

ENDIF;


575,19
#****Begin: Generated Statements***
#****End: Generated Statements****

CUBESETLOGCHANGES(CubeName, 1);

ViewDestroy (CubeName, ViewNameTarget);
SubsetDestroy ('Versions_PM', ViewNameTarget);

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
