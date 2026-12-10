601,100
602,"update_dim_business_units_post_sql"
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
566,18
SELECT
[Details: Property Details: E1 BU] as 'E1BU'
,[Details: Property Details: In Country BU] as 'AlternateE1BU'
,[Details: Property Details: Property ID] as 'PropertyID'
,[Details: Property Summary: Property Name] as 'PropertyName'
,[Details: Property Details: Occupied/Vacant] as 'OccupiedVacant'
,[Details: Property Details: Leased/Owned] as 'LeasedOwned'
,[Details: Property Details: Campus] as 'Campus'
,[Details: Property Summary: City] as 'City'
,[Details: Property Details: Post] as 'Post'
,[Details: Property Summary: Country] as 'Country'
,[Details: Property Details: FM Hub] as 'FMHub'
,[Details: Property Details: Property Type] as 'PropertyType'
,[Details: Property Details: Property SubType] as 'PropertySubType'
,[Details: Property Details: Property Size] as 'PropertySize'
,[Details: Property Details: Property Status] as 'PropertyStatus'
FROM [CDW_DFAT].[ssdv].[vw_OneView_Client_Property_Custom] with (readuncommitted)
WHERE [Details: Property Details: E1 BU] is not null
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
577,15
E1BU
AlternateE1BU
PropertyID
PropertyName
OccupiedVacant
LeasedOwned
Campus
City
vPost
Country
FMHub
PropertyType
PropertySubType
PropertySize
PropertyStatus
578,15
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
1
2
579,15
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
580,15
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
581,15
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
582,15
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
VarType=33ColType=827
VarType=32ColType=827
603,0
572,44

#****Begin: Generated Statements***
#****End: Generated Statements****


#######################################Define Variables#######################################
vDim='Post';

####################################Define Datasource Tab#####################################
IF (1=0);
sSQL =  'Select
 [Details: Property Details: E1 BU]
,[Details: Property Details: In Country BU]
,[Details: Property Details: Property ID]
,[Details: Property Summary: Property Name]
,[Details: Property Details: Occupied/Vacant]
,[Details: Property Details: Leased/Owned]
,[Details: Property Details: Campus]
,[Details: Property Summary: City]
,[Details: Property Details: Post]
,[Details: Property Summary: Country]
,[Details: Property Details: FM Hub]
,[Details: Property Details: Property Type]
,[Details: Property Details: Property SubType]
,[Details: Property Details: Property Size]
,[Details: Property Details: Property Status]
FROM [CDW_DFAT].[ssdv].[vw_OneView_Client_Property_Custom] with (readuncommitted)
WHERE ([Details: Property Details: E1 BU] is not null) AND ([Details: Property Details: Property Status] = "active")';
EndIf;

DataSourceType = 'ODBC';
DataSourceNameForServer = 'TM1RODW';
DataSourceUserName = 'TM1_Readonly';
DataSourcePassword = 'tm1readonly';
DataSourceQuery = sSQL;


IF(bDebug=1);
ASCIIOUTPUT('..\logs\System\PHDebugCustomAPAC.sql.txt', sSQL);
ENDIF;



DIMENSIONSORTORDER('Post','','','BYINPUT','ASCENDING');
573,26

#****Begin: Generated Statements***
#****End: Generated Statements****



IF( DIMIX(vDim,vPost)=0);
    sParent = 'SH1';
    DIMENSIONELEMENTINSERT(vDim,'',vPost,'n');
    DIMENSIONELEMENTINSERT(vDim,'',sParent,'c');
    DIMENSIONELEMENTCOMPONENTADD(vDim,sParent,vPost,1);
EndIf;














574,7

#****Begin: Generated Statements***
#****End: Generated Statements****




575,14

#****Begin: Generated Statements***
#****End: Generated Statements****

#Close Database Connection
vDataBase= 'tm1RODW';
ODBCClose(vDataBase);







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
