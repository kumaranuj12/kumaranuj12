601,100
602,"ProcessLoadPHData.Custom.APAC"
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
566,10
Select [OneViewClientPropertyID] as 'OVCPID', [Details: Property Details: E1 BU],
[Details: Property Details: E1 BU] as 'Alternate BU',
[Details: Property Summary: Property Name],
[Details: Property Details: Occupied/Vacant],[Details: Property Details: Leased/Owned],
[Details: Property Details: Campus],[Details: Property Summary: City],
[Details: Property Summary: Country],
[Details: Property Details: Property Type],[Details: Property Details: Property SubType],
[Details: Property Details: Property Size],[Details: Property Details: Property Status]
FROM [CDW_Government_Property_NSW].[ssdv].[vw_OneView_Client_Property_Custom] 
with (readuncommitted)WHERE ([Details: Property Details: E1 BU] is not null)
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
pEmail,"tm1admin@am.jll.com"
bDebug,1
637,2
pEmail,"Enter Email Address that should recieve the issue logs"
bDebug,"1 to generage log files"
577,13
OVCPID
E1BU
AlternateE1BU
PropertyName
OccupiedVacant
LeasedOwned
Campus
City
Country
PropertyType
PropertySubType
PropertySize
PropertyStatus
578,13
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
579,13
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
580,13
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
581,13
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
582,13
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
572,86

#****Begin: Generated Statements***
#****End: Generated Statements****

#######################################Define Variables#######################################
vDim='BusUnits';

####################################Define Datasource Tab#####################################

#sSQL =  'Select
#[Details: Property Details: E1 BU]
#,[Details: Property Details: In Country BU]
#,[Details: Property Details: Property ID]
#,[Details: Property Summary: Property Name]
#,[Details: Property Details: Occupied/Vacant]
#,[Details: Property Details: Leased/Owned]
#,[Details: Property Details: Campus]
#,[Details: Property Summary: City]
#,[Details: Property Details: Post]
#,[Details: Property Summary: Country]
#,[Details: Property Details: FM Hub]
#,[Details: Property Details: Property Type]
#,[Details: Property Details: Property SubType]
#,[Details: Property Details: Property Size]
#,[Details: Property Details: Property Status]#
#FROM [CDW_DFAT].[ssdv].[vw_OneView_Client_Property_Custom] with (readuncommitted)
#WHERE ([Details: Property Details: E1 BU] is not null)';


#DataSourceType = 'ODBC';
#DataSourceNameForServer = 'TM1RODW';
#DataSourceUserName = 'TM1_Readonly';
#DataSourcePassword = 'tm1readonly';
#DataSourceQuery = sSQL;

#IF(bDebug=1);
#ASCIIOUTPUT('..\logs\System\PHDebugCustomAPAC.sql.txt', sSQL);
#ENDIF;

cDimName='BusUnits';

####Code below is turned off because it clears out the sort order attribute values assigned - this was only need for the initial setup#########
########Newly Added attributes Detail Cube
  #ATTRDELETE(cDimName,'AlternateE1BU');
  #ATTRDELETE(cDimName,'PropertyID');
  #ATTRDELETE(cDimName,'PropertyName');
  #ATTRDELETE(cDimName,'LeasedOrOwned');
  #ATTRDELETE(cDimName,'OccupiedOrVacant');
  #ATTRDELETE(cDimName,'PropertySubType');
  #ATTRDELETE(cDimName,'PropertyType');
  #ATTRDELETE(cDimName,'PropertyStatus');
  #ATTRDELETE(cDimName,'PropertySize');
  #ATTRDELETE(cDimName,'Campus');
  #ATTRDELETE(cDimName,'City');
  #ATTRDELETE(cDimName,'Post');
  #ATTRDELETE(cDimName,'Country');
  #ATTRDELETE(cDimName,'FMHub');
  #ATTRDELETE(cDimName,'SH1Parent1');
 #ATTRDELETE(cDimName,'SH1Parent2');
  #ATTRDELETE(cDimName,'AH1Parent1');
  #ATTRDELETE(cDimName,'AH1Parent2');


 ########Newly Added attributes Detail Cube
   #ATTRINSERT(cDimName,'','AlternateE1BU','S');
   #ATTRINSERT(cDimName,'','PropertyID','S');
   #ATTRINSERT(cDimName,'','PropertyName','S');
   #ATTRINSERT(cDimName,'','LeasedOrOwned','S');
   #ATTRINSERT(cDimName,'','OccupiedOrVacant','S');
   #ATTRINSERT(cDimName,'','PropertySubType','S');
   #ATTRINSERT(cDimName,'','PropertyType','S');
   #ATTRINSERT(cDimName,'','PropertyStatus','S');
   #ATTRINSERT(cDimName,'','PropertySize','S');
   #ATTRINSERT(cDimName,'','Campus','S');
   #ATTRINSERT(cDimName,'','City','S');
   #ATTRINSERT(cDimName,'','Post','S');
   #ATTRINSERT(cDimName,'','Country','S');
   #ATTRINSERT(cDimName,'','FM Hub','S');
  #ATTRINSERT(cDimName,'','SH1Parent1','S');
   #ATTRINSERT(cDimName,'','SH1Parent2','S');
   #ATTRINSERT(cDimName,'','AH1Parent1','S');
   #ATTRINSERT(cDimName,'','AH1Parent2','S');




573,17

#****Begin: Generated Statements***
#****End: Generated Statements****














574,45

#****Begin: Generated Statements***
#****End: Generated Statements****

IF(DIMIX('OVCProperty', OVCPID)=0);
	Itemskip;
ENDIF;

E1BU = AttrS('OVCProperty', OVCPID, 'BusUnits');

IF(DIMIX(vDim, E1BU)=0);
	ITEMSKIP;
ENDIF;

###Load Property Hub Attributes to BU Dimension
ATTRPUTS(AlternateE1BU,vDim,E1BU,'Alternate E1 BU');
#ATTRPUTS(PropertyID,vDim,E1BU,'Property ID');
ATTRPUTS(PropertyName,vDim,E1BU,'Property Name');
ATTRPUTS(PropertyName,vDim,E1BU,'Name');
ATTRPUTS(OccupiedVacant,vDim,E1BU,'OccupiedOrVacant');
ATTRPUTS(LeasedOwned,vDim,E1BU,'LeasedOrOwned');
ATTRPUTS(Campus,vDim,E1BU,'Campus');
ATTRPUTS(City,vDim,E1BU,'City');
#ATTRPUTS(Post,vDim,E1BU,'Post');
ATTRPUTS(Country,vDim,E1BU,'Country');
#ATTRPUTS(FMHub,vDim,E1BU,'FM Hub');
ATTRPUTS(PropertyType,vDim,E1BU,'Property Type');
ATTRPUTS(PropertySubType,vDim,E1BU,'Property Sub Type');
ATTRPUTS(PropertySize,vDim,E1BU,'Property Size');
ATTRPUTS(PropertyStatus,vDim,E1BU,'Property Status');



# Post and FMHub are not present in PNSW

#Create SH1 & AH1 Hierarchy
#vPost=Post|' - Post';
#vFMHub=FMHub|' - Hub';

#ATTRPUTS(vPost,vDim,E1BU,'SH1Parent1');
#ATTRPUTS(vFMHub,vDim,E1BU,'SH1Parent2');

#Create AH1 Hierarchy
#ATTRPUTS(vPost|' Approval',vDim,E1BU,'AH1Parent1');
#ATTRPUTS(vFMHub|' Approval',vDim,E1BU,'AH1Parent2');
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
