601,100
602,"update_dim_eventtype_sql"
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
SELECT 1 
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
577,1
EventType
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
572,70
#****Begin: Generated Statements***
#****End: Generated Statements****


#######################################Define Variables#######################################
cubGlobalControl = 'Global Control';
vServer=CELLGETS(cubGlobalControl, 'Client Server Name', 'String');
sClientID = CELLGETS(cubGlobalControl, 'Client ID OneView', 'String');
vRecNo = 1;
vdim = 'Event Type';
sProcess = getProcessName();
ViewTransfer = 'Source-' | sProcess;
vMetadataUpdate='';
bKickouts = 0;
vApac ='Yes';
if (DIMIX('Global Control Items','APAC')>0);
	vApac = CellGetS('Global Control','APAC','String');
endif;

if (vApac@='Yes');
	sSQL='SELECT DISTINCT JLLEventCategory FROM [DW_All_Clients].[OVLA].[vw_OVLA_Budget_APAC_Events] WHERE OneViewCLientID = '|sClientID;

#and (EventType = ' | sEventType | ' or EventType = ' | sEventType_Other | ' ) ' ;

else;
	sDashboardID =  CELLGETS(cubGlobalControl, 'Dashboard ID', 'String');
	sSQL='Select
     	typ.[JLLEventCategory]
       FROM [DW_All_Clients].[OVLA].[vw_OVLA_Events] ev
	   inner join [DW_All_Clients].[OVLA].[vw_OVLA_EventTypes] typ on (ev.[EventTypeKey] = typ.[EventTypeKey] and  ev.[DashboardID] = typ.[DashboardID])
	   inner join [DW_All_Clients].[OVLA].[vw_OVLA_Tenures] ten on (ev.[TenureKey] = ten.[TenureKey] and  ev.[DashboardID] = ten.[DashboardID])
	   where  ev.[DashboardID] = ' |sDashboardID;	
endif;

####################################Define Datasource Tab#####################################




DataSourceType = 'ODBC';
DataSourceNameForServer = 'TM1RODW';
DataSourceUserName = 'TM1_Readonly';
DataSourcePassword = 'tm1readonly';
DataSourceQuery = sSQL;


####################################Add Attributes#####################################
cDim = 'Event Type';
sAttr = 'Name';

ATTRINSERT(cDim,'',sAttr,'S');

####################################Update Dim#####################################
DIMENSIONSORTORDER(cDim,'BYNAME','ASCENDING','BYHIERARCHY','ASCENDING');

## no dimension element delete applies as dimension can be updated manually (add element through dim mgmt)
#DimensionDeleteAllElements(cDim);

####################################Add unique elements#####################################
sP1 = 'All Event Type';
IF( DIMIX(cDim, sP1)=0);
    DIMENSIONELEMENTINSERT(cDim,'',sP1,'c');
EndIf;

sEl='All';
IF(DIMIX(cDim, sEl)=0);
   DimensionElementInsert(cDim,'',sEl,'n');
   DimensionElementComponentAdd(cDim,sP1,sEl, 0);
EndIF;

573,18
#****Begin: Generated Statements***
#****End: Generated Statements****


####################################Update Dim#####################################
sEl =EventType;

IF(DIMIX(cDim, sEl)=0 & EventType@<>''); 
#& SCAN('Rent Review', EventType)<>0);
   DimensionElementInsert(cDim,'',sEl,'n');
   DimensionElementComponentAdd(cDim,sP1,sEl, 1);
EndIF;






574,15
#****Begin: Generated Statements***
#****End: Generated Statements****


####################################Add Attributes#####################################

sAttr = 'Name';
sAttrv =  EventType;
sEl =EventType;

IF(DIMIX(cDim, sEl)=1 & EventType@<>'');
# & SCAN('Rent Review', EventType)<>0);
	ATTRPUTS(sAttrv,cDim,sEl,sAttr);
ENDIF;

575,12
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
