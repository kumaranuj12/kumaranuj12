601,100
602,"update_dim_tenure_2_hierarchy_build"
562,"VIEW"
586,"}ElementAttributes_BusUnits"
585,"}ElementAttributes_BusUnits"
564,
565,"bYaz3eyyzVKNZUatVO9CD6Oy:vmn7\[M_7yC252VFb5bJ[aapdEFX9mnnt>7bo<s;lu9FTH=U@oFpABpGJPIDwVy><;mi23us_^FJ<ZlfEK>X<u0Y<JG[2L?H]7ZZvs=?CE7K[COOTmrd@9p\R\CqmNwBw5Lny<_NW=ohrghA=4LYC5meMWaCJ<pqw1k;iCscGB6KdO\"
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
566,0
567,","
588,"."
589,
568,""""
570,All
571,
569,0
592,0
599,1000
560,3
pHierarchy
pEmailFile
pSendTo
561,3
2
2
2
590,3
pHierarchy,""
pEmailFile,"Yes"
pSendTo,"tm1admin@am.jll.com"
637,3
pHierarchy,"Enter a Hierarchy Top Node: SH1, AH1-AH10"
pEmailFile,"Send email regarding workflow subset build"
pSendTo,"Send to"
577,6
TenureID
V2
Value
NVALUE
SVALUE
VALUE_IS_STRING
578,6
2
2
2
1
2
1
579,6
1
2
3
0
0
0
580,6
0
0
0
0
0
0
581,6
0
0
0
0
0
0
582,3
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,123

#****Begin: Generated Statements***
#****End: Generated Statements****


cClientName = CELLGETS( 'Global Control', 'Client Name' , 'String' );
cDimName = 'Tenure ID';
cTnode = UPPER(pHierarchy);
cControlCube = '}ElementAttributes_';
cCubeName = '}ElementAttributes_Tenure ID';
cDimName2 = '}ElementAttributes_Tenure ID';
cProcessName = GetProcessName( );
cViewNameTransfer =  'VE-'  | cProcessName | '-Get' ;
cExport = CELLGETS( 'Global Control', 'Export Folder' , 'String' );
cImport = CELLGETS( 'Global Control', 'Import Folder' , 'String' );
cMetadataFileName = 'TenureHierarchy.csv';
cDataFileName = 'TenuredNames.csv';
cMetadataPath = cExport | cMetadataFileName;
cDataPath = cExport | cDataFileName;
cViewNameTransfer  =   'VE-'  | cProcessName | '-Get' ;


####################################Ascii outputs - are these needed
vHeaderInsert1 ='yes';
vHeaderInsert2 ='yes';

##############################################################Add Top Node Parent

IF(DIMIX(cDimName, cTnode)=0);
	DimensionElementInsert(cDimName,' ', cTnode ,'c');
ENDIF;


#######Create Consolidation for NA
 DIMENSIONELEMENTCOMPONENTADD(cDimName,cTnode,'NA',1);    

############################################################Delete  Consolidations

eCnt = DIMSIZ( cDimName );
x = eCnt;

WHILE( x >=1);
	ElName = DIMNM( cDimName , x );
	IF( DTYPE ( cDimName, ElName) @='C' & ELISANC( cDimName , cTnode  , ElName) = 1);
		DimensionElementDelete(cDimName, ElName); 
	ENDIF;

	 x=x-1;
END;



#########################################Delete View Subsets if they Exists


IF(ViewExists(cCubeName, cViewNameTransfer) = 1);
	ViewDestroy(cCubeName, cViewNameTransfer);
EndIf;


IF(SubsetExists(cDimName, cViewNameTransfer) = 1);
	SubsetDestroy(cDimName, cViewNameTransfer);
EndIf;

IF(SubsetExists(cDimName2, cViewNameTransfer) = 1);
	SubsetDestroy(cDimName2, cViewNameTransfer);
EndIf;

################################################# Create Dimension Attribute Subset

############Tenure Unit Dimension

#Create Tenure
 sMDX = '{ EXCEPT( {TM1FILTERBYLEVEL( {TM1SORT( {TM1SUBSETALL( ['| cDimName |'] )}, ASC)}, 0)}, { ['| cDimName |'].[NA] }) }';
 SubsetCreatebyMDX( cViewNameTransfer, sMDX);


############Business Units Attribute

SUBSETCREATE(cDimName2,cViewNameTransfer);

IF( DIMIX(cDimName2,pHierarchy|'Parent1') > 0 );
	SubsetElementInsert(cDimName2, cViewNameTransfer, cTnode|'Parent1',1);
EndIF;

IF( DIMIX(cDimName2,pHierarchy|'Parent2') > 0 );
	SubsetElementInsert(cDimName2, cViewNameTransfer, cTnode|'Parent2',1);
EndIF;

IF( DIMIX(cDimName2,pHierarchy|'Parent3') > 0 );
	SubsetElementInsert(cDimName2, cViewNameTransfer, cTnode|'Parent3',1);
EndIF;

IF( DIMIX(cDimName2,pHierarchy|'Parent4') > 0 );
	SubsetElementInsert(cDimName2, cViewNameTransfer, cTnode|'Parent4',1);
EndIF;





#############################################Create and assign View

ViewCreate(cCubeName, cViewNameTransfer);

ViewSubsetAssign (cCubeName, cViewNameTransfer, cDimName, cViewNameTransfer);
ViewSubsetAssign (cCubeName, cViewNameTransfer, cDimName2, cViewNameTransfer);
ViewRowDimensionSet (cCubeName, cViewNameTransfer, cDimName, 1);
ViewColumnDimensionSet (cCubeName, cViewNameTransfer, cDimName2,1);

ViewExtractSkipCalcsSet(cCubeName, cViewNameTransfer, 0);
ViewExtractSkipZeroesSet(cCubeName, cViewNameTransfer, 0);

#Set dimension sort order
DIMENSIONSORTORDER(cDimName,'ByName','ASCENDING','ByHierarchy','ASCENDING');


###################DEFINE LOCAL VARIABLES
DatasourceNameForServer = cCubeName;
DatasourceNameForClient = cCubeName;
DataSourceType = 'VIEW';
DatasourceCubeview= cViewNameTransfer;

573,104

#****Begin: Generated Statements***
#****End: Generated Statements****

########################Metadata Constants Existing Code 1/4/17
vElement = TenureID;
vEnd = 'Unassigned Tenure '|cTnode;
vUAP = 'Unassigned Tenure '|cTnode;


IF( DIMIX(cDimName2,pHierarchy|'Parent1') > 0 );
        vP1 = ATTRS(cDimName,vElement,cTnode|'Parent1');
EndIf;
IF( DIMIX(cDimName2,pHierarchy|'Parent2') > 0 );
        vP2 = ATTRS(cDimName,vElement,cTnode|'Parent2');
EndIf;

IF( DIMIX(cDimName2,pHierarchy|'Parent3') > 0 );
        vP3 = ATTRS(cDimName,vElement,cTnode|'Parent3');
EndIf;

IF( DIMIX(cDimName2,pHierarchy|'Parent4') > 0 );
        vP4 = ATTRS(cDimName,vElement,cTnode|'Parent4');
EndIf;



###########################Create Hierarchy Existing Code 1/4/17

# no parent1
IF( vP1 @= '' );
	#ATTRPUTS('Yes', cDimName, vElement, 'HierarchyStatus');
	DIMENSIONELEMENTINSERT(cDimName,'',vUAP,'c');
	DIMENSIONELEMENTCOMPONENTADD(cDimName,vUAP,vElement,1.000000);
	DIMENSIONELEMENTCOMPONENTADD(cDimName,cTnode,vUAP,1.000000);

ELSEIF( vP1 @<> vP2 & vP2 @<> vP3 &  vP3 @<> vP4  &  vP2 @<> '' & vP3 @<> '' & vP4 @<> ''   );

	DIMENSIONELEMENTINSERT(cDimName,'',vP1,'c');
	DIMENSIONELEMENTINSERT(cDimName,'',vP2,'c');
	DIMENSIONELEMENTINSERT(cDimName,'',vP3,'c');
	DIMENSIONELEMENTINSERT(cDimName,'',vP4,'c');

	DIMENSIONELEMENTCOMPONENTADD(cDimName,vP1,vElement,1.000000);
	DIMENSIONELEMENTCOMPONENTADD(cDimName,vP2,vP1,1.000000);
	DIMENSIONELEMENTCOMPONENTADD(cDimName,vP3,vP2,1.000000);
	DIMENSIONELEMENTCOMPONENTADD(cDimName,vP4,vP3,1.000000);
	DIMENSIONELEMENTCOMPONENTADD(cDimName,cTnode,vP4,1.000000);


ELSEIF( vP1 @= vP2 & vP2 @<> vP3 &  vP3 @<> vP4  &   vP2 @<> '' & vP3 @<> '' & vP4 @<> '' );
	DIMENSIONELEMENTINSERT(cDimName,'',vP1,'c');
	DIMENSIONELEMENTINSERT(cDimName,'',vP3,'c');
	DIMENSIONELEMENTINSERT(cDimName,'',vP4,'c');
	DIMENSIONELEMENTCOMPONENTADD(cDimName,vP1,vElement,1.000000);
	DIMENSIONELEMENTCOMPONENTADD(cDimName,vP3,vP1,1.000000);
	DIMENSIONELEMENTCOMPONENTADD(cDimName,vP4,vP3,1.000000);
	DIMENSIONELEMENTCOMPONENTADD(cDimName,cTnode,vP4,1.000000);


ELSEIF( vP1 @<> vP2 & vP2 @<> vP3 &  vP2 @<> '' & vP3 @<> ''  & vP4 @= '' );
	DIMENSIONELEMENTINSERT(cDimName,'',vP1,'c');
	DIMENSIONELEMENTINSERT(cDimName,'',vP2,'c');
	DIMENSIONELEMENTINSERT(cDimName,'',vP3,'c');
	DIMENSIONELEMENTCOMPONENTADD(cDimName,vP1,vElement,1.000000);
	DIMENSIONELEMENTCOMPONENTADD(cDimName,vP2,vP1,1.000000);
	DIMENSIONELEMENTCOMPONENTADD(cDimName,vP3,vP2,1.000000);
	DIMENSIONELEMENTCOMPONENTADD(cDimName,cTnode,vP3,1.000000);

ELSEIF( vP1 @<> vP2 & vP2 @<> vP3 &  vP2 @<> '' & vP3 @= ''  & vP4 @= ''  );
	DIMENSIONELEMENTINSERT(cDimName,'',vP1,'c');
	DIMENSIONELEMENTINSERT(cDimName,'',vP2,'c');
	DIMENSIONELEMENTCOMPONENTADD(cDimName,vP1,vElement,1.000000);
	DIMENSIONELEMENTCOMPONENTADD(cDimName,vP2,vP1,1.000000);
	DIMENSIONELEMENTCOMPONENTADD(cDimName,cTnode,vP2,1.000000);

ELSEIF( vP1 @<> vP2 & vP2 @= '' & vP3 @= ''  & vP4 @= '' );
	DIMENSIONELEMENTINSERT(cDimName,'',vP1,'c');
	DIMENSIONELEMENTCOMPONENTADD(cDimName,vP1,vElement,1.000000);
	DIMENSIONELEMENTCOMPONENTADD(cDimName,cTnode,vP1,1.000000);

ELSE;

	DIMENSIONELEMENTINSERT(cDimName,'',vUAP,'c');
	#ATTRPUTS('Yes', cDimName, vElement, 'HierarchyStatus');
	DIMENSIONELEMENTCOMPONENTADD(cDimName,vUAP,vElement,1.000000);
	DIMENSIONELEMENTCOMPONENTADD(cDimName,cTnode,vUAP,1.000000);
ENDIF;




###########################ASCII Output Existing Code  1/4/17

IF(1=1);
IF(vHeaderInsert1 @='yes');
	ASCIIOutput(cMetadataPath, 'DimID', 'P1',  'P2', 'P3', 'P4', 'TopNode');
	vHeaderInsert1 = 'no';    
ENDIF;
	ASCIIOutput(cMetadataPath,vElement, vP1, vP2, vP3, vP4, cTnode);
ENDIF;



574,6

#****Begin: Generated Statements***
#****End: Generated Statements****



575,38

#****Begin: Generated Statements***
#****End: Generated Statements****

###############################email file....
IF( cTnode@= 'AH1');
IF( Lower( pEmailFile) @='yes'  ) ;
    vProcess = 'ProcessEmail TenurePM Update' ;
    ExecuteProcess(vProcess,'pSendTo', pSendTo );
ENDIF;
ENDIF;


#######Add code in for "NA" child
#IF(BusUnits@='NA');
#DIMENSIONELEMENTINSERT(cDimName,'','Global','c');
#DIMENSIONELEMENTCOMPONENTADD(cDimName,'Global','NA',1.000000);
#ATTRPUTS('Global Account',cDimName, 'NA','Name');
#EndIf;



##########Clean up View and Subset new code##########################

 ViewDestroy(cCubeName, cViewNameTransfer  );

i = 1;
#loop through all dimensions of the cube
WHILE (TABDIM(cCubeName,i) @<> '');
	SubsetDestroy(tabdim(cCubeName,i), cViewNameTransfer );
	i = i + 1;
end;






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
