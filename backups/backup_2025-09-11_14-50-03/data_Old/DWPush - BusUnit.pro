601,100
602,"DWPush - BusUnit"
562,"VIEW"
586,"}ElementAttributes_BusUnits"
585,"}ElementAttributes_BusUnits"
564,
565,"jrSZD6;XYpaod]cgPQ5g7h=SKgm?\y=R5P@T607:8J28huZqKk=oUJjGIww6zl7X58TsCN2a:xh=6;ghC=uhmqDo7mILZvzUbg\T=Nr?5^89Y2Pl]_MqNvcko?LmMn`NdErDzd@`?>>H4=bEumB>ina;Vo9S\27DQX]D\N^8Dzzp_\ZFWh1c13b=jJL1s4fh9K9nS8Fw"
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
589,","
568,""""
570,VE-}ElementAttributes_BusUnits-DW
571,
569,0
592,0
599,1000
560,1
pDim
561,1
2
590,1
pDim,"BusUnits"
637,1
pDim,"Input Dimension Name"
577,6
Dim
Attributes
vValue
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
572,64

#****Begin: Generated Statements***
#****End: Generated Statements****

vClientID=CellGetS('Global Control','Client Server Name','String');

sSQLDel = '  Delete from [DW_TM1_Budget].ssdi.BusUnitAttr where ClientID=''' |vClientID|''' ';
ODBCOPEN('BudgetWB','TM1_readonly','tm1readonly');
ODBCOutput('BudgetWB',sSQLDel); 


CubeName ='}ElementAttributes_'|pDim;
ViewNameTransfer =  'VE-' | CubeName | '-DW' ;
vUseHeader= 'yes' ;
vDim='}ElementAttributes_'|pDim;

DATASOURCEASCIIQUOTECHARACTER = '';


#  Destroy previous views and subsets for forecast transfer (in case they currently exist)
ViewDestroy (CubeName, ViewNameTransfer);
SubsetDestroy (pDim, ViewNameTransfer);
SubsetDestroy (vDim, ViewNameTransfer);


# Create views and subsets for Export
#Create BusUnits
#Create BusUnits
cPlanningLevel='No';
if (DIMIX('Global Control Items','Consolidated Level Planning')>0);
  cPlanningLevel=CellGetS('Global Control','Consolidated Level Planning','String');
endif;

if (cPlanningLevel@='Yes');
  sMDX = '{EXCEPT ({TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [BusUnits] )}, 0)}, ASC)},
          {FILTER( {TM1SUBSETALL( [BusUnits] )}, [BusUnits].[Allocation] = "Y")})}';
else;
    sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [BusUnits] )}, 0)}, ASC)}';
endif;       

SubsetCreatebyMDX( ViewNameTransfer, sMDX);

#sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( ['| pDim |'] )} ) }, 0)}, ASC)}';
#SubsetCreatebyMDX( ViewNameTransfer, sMDX);

#Create }ElementAttributes_BusUnits
SubsetCreate (vDim, ViewNameTransfer);
SubsetElementInsert ( vDim,  ViewNameTransfer, 'CodeName' , 1);

ViewCreate( CubeName, ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer,pDim, ViewNameTransfer);
ViewSubsetAssign (CubeName, ViewNameTransfer,vDim, ViewNameTransfer);

ViewColumnDimensionSet(CubeName, ViewNameTransfer,vDim,1);
ViewRowDimensionSet(CubeName, ViewNameTransfer, pDim, 1);


ViewExtractSkipCalcsSet(CubeName, ViewNameTransfer, 1);
ViewExtractSkipZeroesSet(CubeName, ViewNameTransfer, 1);

# Set new views as the datasource:
    DatasourceNameForServer = CubeName;
    DatasourceCubeView = ViewNameTransfer;

573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,57

#****Begin: Generated Statements***
#****End: Generated Statements****


vCubeName ='}ElementAttributes_'|pDim;
vBUID=Dim;
vLastUpdated=TODAY(1);


sSQLVar = 'Insert into DW_TM1_Budget.ssdi.BusUnitAttr (ClientID,BUID,LastUpdated,';
sSQLData = '( ''' |vClientID| ''',''' |vBUID|''',''' |vLastUpdated|''',';

i=1;
sSize=DIMSIZ(vCubeName);
While(i<=sSize);
sEle=DIMNM(vCubeName,i);
IF(sEle@='Name' % sEle@='NameCode' % sEle@='DisplayName' % sEle@='DisplayNameCustom' % sEle@='Country' % sEle@='Currency' % 
sEle@='CreationDate' % sEle@='CodeName' % sEle@='Company' % sEle@='SquareFeet' % sEle@='FacStatus' % sEle@='FacType' % sEle@='FacMgr' % sEle@='FacSrMgr' % 
sEle@='FacRegMgr' % sEle@='SH1Parent1' % sEle@='SH1Parent2' % sEle@='SH1Parent3' % sEle@='SH1Parent4' % sEle@='SH1Parent5' % sEle@='HierarchyStatus' % 
sEle@='AH1Parent1' % sEle@='AH1Parent2' % sEle@='AH1Parent3' % sEle@='AH1Parent4' % sEle@='AH1Parent5' % sEle@='AH2Parent1' % sEle@='AH2Parent2' % 
sEle@='AH2Parent3' % sEle@='AH2Parent4' % sEle@='AH2Parent5' % sEle@='AH3Parent1' % sEle@='AH3Parent2' % sEle@='AH3Parent3' % sEle@='AH3Parent4' % 
sEle@='AH3Parent5' % sEle@='AH4Parent1' % sEle@='AH4Parent2' % sEle@='AH4Parent3' % sEle@='AH4Parent4' % sEle@='AH4Parent5' % sEle@='AH5Parent1' % 
sEle@='AH5Parent2' % sEle@='AH5Parent3' % sEle@='AH5Parent4' % sEle@='AH5Parent5' % sEle@='AH6Parent1' % sEle@='AH6Parent2' % sEle@='AH6Parent3' % 
sEle@='AH6Parent4' % sEle@='AH6Parent5' % sEle@='AH7Parent1' % sEle@='AH7Parent2' % sEle@='AH7Parent3' % sEle@='AH7Parent4' % sEle@='AH7Parent5' % 
sEle@='AH8Parent1' % sEle@='AH8Parent2' % sEle@='AH8Parent3' % sEle@='AH8Parent4' % sEle@='AH8Parent5' % sEle@='AH9Parent1' % sEle@='AH9Parent2' % 
sEle@='AH9Parent3' % sEle@='AH9Parent4' % sEle@='AH9Parent5' % sEle@='AH10Parent1' % sEle@='AH10Parent2' % sEle@='AH10Parent3' % sEle@='AH10Parent4' % 
sEle@='AH10Parent5' % sEle@='ClientNumberandDescription' % sEle@='PropIDNumberName' % sEle@='PropIDNumberNameDisplay' % sEle@='CodeAddress' % 
sEle@='AddressCode' % sEle@='BUType' % sEle@='DID' % sEle@='Division' % sEle@='Post' % sEle@='PostFlag'% sEle@='TM1E1');
sValue=CellGetS (vCubeName, Dim, sEle );
sData = '';
nCounter = Long(sValue);
While(nCounter > 0);
sCharacter = SubSt(sValue, nCounter, 1);
If ( sCharacter @= '''' );
sCharacter = '''''';
EndIf;
sData = sCharacter | sData;
nCounter = nCounter - 1;
End;
IF(i=sSize);
sSQLVar = sSQLVar | sEle | ')';
sSQLData = sSQLData | ''''|sData|'''' | ')';
ELSE;
sSQLVar = sSQLVar | sEle | ',';
sSQLData = sSQLData | ''''|sData|'''' | ',';
ENDIF;
ENDIF;
i=i+1;
END;

sSQLFinal = sSQLVar | 'Values' | sSQLData;
#ASCIIOUTPUT('SqlFinal.txt',sSQLFinal);

ODBCOutput('BudgetWB',sSQLFinal); 


575,15

#****Begin: Generated Statements***
#****End: Generated Statements****

ODBCClose('BudgetWB');

ViewNameTransfer =  'VE-' | CubeName | '-DW' ;

#  Destroy previous views and subsets for forecast transfer
ViewDestroy (CubeName, ViewNameTransfer);
SubsetDestroy (pDim, ViewNameTransfer);
SubsetDestroy (vDim, ViewNameTransfer);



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
