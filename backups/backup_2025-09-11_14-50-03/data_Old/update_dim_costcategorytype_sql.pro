601,100
602,"update_dim_costcategorytype_sql"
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
577,1
COstCategoryType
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
572,63

#****Begin: Generated Statements***
#****End: Generated Statements****


#######################################Define Variables#######################################
cubGlobalControl = 'Global Control';
vServer=CELLGETS(cubGlobalControl, 'Client Server Name', 'String');
sClientID = CELLGETS(cubGlobalControl, 'Client ID OneView', 'String');
vRecNo = 1;
vdim = 'Cost Category Type';
sProcess = getProcessName();
ViewTransfer = 'Source-' | sProcess;
vMetadataUpdate='';
bKickouts = 0;

####################################Define Datasource Tab#####################################
vApac ='Yes';
if (DIMIX('Global Control Items','APAC')>0);
	vApac = CellGetS('Global Control','APAC','String');
endif;

if (vApac@='Yes');
	sSQL='SELECT DISTINCT CostCategoryType FROM [DW_All_Clients].[OVLA].[vw_OVLA_Budget_APAC_CostScheduleFinancial] WHERE OneViewCLientID = '|sClientID;
else;
	sDashboardID =  CELLGETS(cubGlobalControl, 'Dashboard ID', 'String');
	sSQL='SELECT DISTINCT CostCategoryName FROM [DW_All_Clients].[OVLA].[vw_OVLA_CostTypes]  where [DashboardID] = '|sDashboardID;	
endif;


DataSourceType = 'ODBC';
DataSourceNameForServer = 'TM1RODW';
DataSourceUserName = 'TM1_Readonly';
DataSourcePassword = 'tm1readonly';
DataSourceQuery = sSQL;

IF(bDebug=1);
	ASCIIOUTPUT('..\logs\System\DebugCostCategoryType.sql.txt', sSQL);
ENDIF;

 
####################################Add Attributes#####################################
cDim = 'Cost Category Type';
sAttr = 'Name';

ATTRINSERT(cDim,'',sAttr,'S');

####################################Update Dim#####################################
DIMENSIONSORTORDER(cDim,'BYNAME','ASCENDING','BYHIERARCHY','ASCENDING');
DimensionDeleteAllElements(cDim);

####################################Add unique elements#####################################
sP1 = 'All Cost CategoryType';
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
sEl =CostCategoryType;

IF(DIMIX(cDim, sEl)=0);
   DimensionElementInsert(cDim,'',sEl,'n');
   DimensionElementComponentAdd(cDim,sP1,sEl, 1);
EndIF;






574,12

#****Begin: Generated Statements***
#****End: Generated Statements****


####################################Add Attributes#####################################
sAttr = 'Name';
sAttrv =  CostCategoryType;
sEl =CostCategoryType;

ATTRPUTS(sAttrv,cDim,sEl,sAttr);

575,16

#****Begin: Generated Statements***
#****End: Generated Statements****


#Close Database Connection
vDataBase= 'tm1RODW';
ODBCClose(vDataBase);








576,CubeAction=1511DataAction=1503CubeLogChanges=0_ParameterConstraints=e30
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
