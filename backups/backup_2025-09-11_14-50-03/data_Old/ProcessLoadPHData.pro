601,100
602,"ProcessLoadPHData"
562,"ODBC"
586,"TM1RODW"
585,"TM1RODW"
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
Select 1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27
567,","
588,"."
589,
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
pEmail,"TM1admin@am.jll.com"
bDebug,1
637,2
pEmail,"Enter Email Address that should recieve the issue logs"
bDebug,"1 to generage log files"
577,27
OneViewClientID
ClientName
PropertyID
Campus
LeasedOwned
PropertyType
Status
City
Country
PropertyName
StateProvidence
OccupiedVacant
PropertySubType
PropertySize
MDM_ID
MDM_TID
ID
E1_COMPANY
E1BU
OVC_ID
OVCP_ID
AB_NUM
CREATEBY
CREATEDT
UPDATEBY
UPDATEDT
SRC
578,27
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
2
2
2
2
2
2
2
579,27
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
17
18
19
20
21
22
23
24
25
26
27
580,27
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
581,27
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
582,27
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
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,50

#****Begin: Generated Statements***
#****End: Generated Statements****

#######################################Define Variables#######################################
vDim='BusUnits';

####################################Define Datasource Tab#####################################
sSQL =  'SELECT 
      [DW_All_Clients].[PRPTY].[vw_PropertyHub_All].[OneViewClientID]
      ,[DW_All_Clients].[PRPTY].[vw_PropertyHub_All].[txtClientName] as ClientName
      ,[DW_All_Clients].[PRPTY].[vw_PropertyHub_All].[Client Property Code] as PropertyID
      ,[DW_All_Clients].[PRPTY].[vw_PropertyHub_All].[Campus]
      ,[DW_All_Clients].[PRPTY].[vw_PropertyHub_All].[Leased/Owned] as LeasedOwned
      ,[DW_All_Clients].[PRPTY].[vw_PropertyHub_All].[Property Type] as PropertyType
      ,[DW_All_Clients].[PRPTY].[vw_PropertyHub_All].[Status]
      ,[DW_All_Clients].[PRPTY].[vw_PropertyHub_All].[City]
      ,[DW_All_Clients].[PRPTY].[vw_PropertyHub_All].[Country]
      ,[DW_All_Clients].[PRPTY].[vw_PropertyHub_All].[Property Name] as PropertyName
      ,[DW_All_Clients].[PRPTY].[vw_PropertyHub_All].[State/Province] as StateProvidence
      ,[DW_All_Clients].[PRPTY].[vw_PropertyHub_All].[Occupied Vacant] as OccupiedVacant
      ,[DW_All_Clients].[PRPTY].[vw_PropertyHub_All].[Property SubType] as PropertySubType
      ,[DW_All_Clients].[PRPTY].[vw_PropertyHub_All].[Property Size] as PropertySize
      ,[DW_All_Clients].[PRPTY].[vw_PropertyHub_All].[MDM_ID]
      ,[DW_All_Clients].[PRPTY].[vw_PropertyHub_All].[MDM_TID]
      ,[DW_All_Clients].[Spend].[vw_Spend_MDMHub] .[ID]
      ,[DW_All_Clients].[Spend].[vw_Spend_MDMHub] .[E1_COMPANY]
      ,[DW_All_Clients].[Spend].[vw_Spend_MDMHub] .[BU_PROJ_ID]
      ,[DW_All_Clients].[Spend].[vw_Spend_MDMHub] .[OVC_ID]
      ,[DW_All_Clients].[Spend].[vw_Spend_MDMHub] .[OVCP_ID]
      ,[DW_All_Clients].[Spend].[vw_Spend_MDMHub] .[AB_NUM]
      ,[DW_All_Clients].[Spend].[vw_Spend_MDMHub] .[CREATEBY]
      ,[DW_All_Clients].[Spend].[vw_Spend_MDMHub] .[CREATEDT]
      ,[DW_All_Clients].[Spend].[vw_Spend_MDMHub] .[UPDATEBY]
      ,[DW_All_Clients].[Spend].[vw_Spend_MDMHub] .[UPDATEDT]
      ,[DW_All_Clients].[Spend].[vw_Spend_MDMHub] .[SRC]
 FROM [DW_All_Clients].[PRPTY].[vw_PropertyHub_All] with (readuncommitted)
 INNER JOIN [DW_All_Clients].[Spend].[vw_Spend_MDMHub] with (readuncommitted)
 ON [DW_All_Clients].[PRPTY].[vw_PropertyHub_All].[MDM_TID] = [DW_All_Clients].[Spend].[vw_Spend_MDMHub].[MDM_ID]';


DataSourceType = 'ODBC';
DataSourceNameForServer = 'TM1RODW';
DataSourceUserName = 'TM1_Readonly';
DataSourcePassword = 'tm1readonly';
DataSourceQuery = sSQL;

IF(bDebug=1);
ASCIIOUTPUT('..\logs\System\PHDebug.txt',sSQL);
ENDIF;
573,17

#****Begin: Generated Statements***
#****End: Generated Statements****














574,24

#****Begin: Generated Statements***
#****End: Generated Statements****

###Trim BusUnits CM22818
E1BU = TRIM(E1BU);

IF(DIMIX(vDim, E1BU)=0);
ITEMSKIP;
ENDIF;

###Load Property Hub Attributes to BU Dimension
ATTRPUTS(PropertyID,vDim,E1BU,'Property ID');
ATTRPUTS(PropertyName,vDim,E1BU,'Property Name');
ATTRPUTS(OccupiedVacant,vDim,E1BU,'OccupiedOrVacant');
ATTRPUTS(LeasedOwned,vDim,E1BU,'LeasedOrOwned');
ATTRPUTS(Campus,vDim,E1BU,'Campus');
ATTRPUTS(City,vDim,E1BU,'City');
ATTRPUTS(StateProvidence,vDim,E1BU,'State Providence');
ATTRPUTS(PropertyType,vDim,E1BU,'Property Type');
ATTRPUTS(PropertySubType,vDim,E1BU,'Property Sub Type');
ATTRPUTS(PropertySize,vDim,E1BU,'Property Size');
ATTRPUTS(Status,vDim,E1BU,'Property Status');

575,17

#****Begin: Generated Statements***
#****End: Generated Statements****


#####################################Cleanup Views & Subsets####################################################
#ViewDestroy (vCubeName, ViewTransfer);
#SubsetDestroy ('Versions_PM', ViewTransfer);


#####################################Messages displayed in Emails##################################################
#Set Email Address
#Execute Email Process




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
