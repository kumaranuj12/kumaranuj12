601,100
602,"ND.Cube.Data.Copy.Actual.ExpenseAllocation.ExpenseBudget"
562,"VIEW"
586,"ND Expense Allocation"
585,"ND Expense Allocation"
564,
565,"esKdxaW?:^RQ2sHHzMk\_Oxs[mUUOJz^:4sat=qYYQ2ia17Qhk^v^48[UZObzd9DA:m_odAvgMvhF8t:vC2i6uhWbx5hja4y5E<rDuGQy7hF_dGaXLPrwnPRd;F9GmgLk`u:3YA8dMQnc55XakdKaegA2pH2y6ErVu4<6\_Ogh^=BM?^;^lFCS1Hdg]7RE@@=]<M\ctn"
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
570,Default
571,
569,0
592,0
599,1000
560,1
pYear
561,1
2
590,1
pYear,"2020"
637,1
pYear,"Actual year source"
577,11
vProgram
vPeriod
vYear
vAccount
vVersion
vAllocation
vMeasure
Value
NVALUE
SVALUE
VALUE_IS_STRING
578,11
2
2
2
2
2
2
2
1
1
2
1
579,11
6
3
2
5
1
4
7
8
0
0
0
580,11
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
581,11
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
582,8
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=33ColType=827
603,0
572,209

#****Begin: Generated Statements***
#****End: Generated Statements****


##############
####### Update on - 21-06-2023
######## Modify By - Anuj Kumar
############### The pupose of this process tarsfer the Expense allocation data for Expense Budget to Actual Value


### Constants ###
cProcess = GetProcessName();
cUser = TM1User();
cTimeStamp = TimSt( Now, '\Y' );
sRandomInt = NumberToString( INT( RAND( ) * 1000 ));
sDebugFile = GetProcessErrorFileDirectory | cProcess | '.' | cTimeStamp | '.' | sRandomInt ;
sDebug=0;

  # Log start time
  AsciiOutput( sDebugFile, 'Process Started: ' | TimSt( Now, '\d-\m-\Y \h:\i:\s' ) );
  AsciiOutput( sDebugFile, 'TM1 User:        ' | cUser );
  AsciiOutput( sDebugFile, '' );

# Turn off Log Changes
	sSourceCubeName = 'ND Expense Allocation';
	sTargetCubeName = 'ND Expense Budget';
  	#OriginalLog= CubeGetLogChanges(CubeName);
  CubeSetLogChanges(sTargetCubeName, 0);

#====================================================
#
#           Define static variables to use in the process
	sPyear=pYear;
	
	sSourceViewName= 'zStempView';
	sSourceSubsetName = 'zSSubset';
	sTargetViewName = 'zTtempView';
	sTargetSubsetName = 'zTSubset';
	sTargetMea='Actual Value';
	sTargetMea1='Actual-1';
	sTargetMea2='Actual-2';
	sTargetMea3='Actual-3';
		
	sBudgetYear = CellGetS('cGeneral Settings', 'Current Budget', 'Value');
	
sPYr=0;
sBudVaYear='';
IF(sPyear@='');
sDebug=sDebug+1;
		IF( sDebug>=1);
			AsciiOutput( sDebugFile,'Paremeter pYear :' ,sPyear);
			processBreak;
		ENDIF;
ENDIF;
#=====================================================
#########Validate for Budget Year and pYear
IF(sPyear@<>'');
	IF(stringToNumber(sPyear)>stringToNumber(cTimeStamp) );
		sDebug=sDebug+1;
		IF( sDebug>=1);
			AsciiOutput( sDebugFile,'Paremeter  Year Enter :' ,sPyear);
			AsciiOutput( sDebugFile,'Paremeter Current Year :' ,cTimeStamp);
			AsciiOutput( sDebugFile,'Budget Year :' ,sBudgetYear);
			processBreak;
		ENDIF;
	ELSE;
		sPYr=StringToNumber(sPyear)+1;
		sBudVaYear=NumberToString(sPYr);
		CellPutS(sBudVaYear,'cGeneral Settings', 'Current Budget', 'Value');
		sBudgetYear = CellGetS('cGeneral Settings', 'Current Budget', 'Value');
	ENDIF;	
	
ENDIF;

sAttrY1= ATTRS('Year',sBudgetYear,'Year-1');
sAttrY2= ATTRS('Year',sBudgetYear,'Year-2');
sAttrY3= ATTRS('Year',sBudgetYear,'Year-3');

#    Create temp view 

#   If temp view not exists then create

      If( ViewExists( sSourceCubeName,sSourceViewName) <> 0);
            ViewDestroy(sSourceCubeName,sSourceViewName);
      EndIf;

#  Create temp view
           ViewCreate( sSourceCubeName,sSourceViewName) ;

#================================================================== 
#
#  Loop on source cube dimensions and create temp subsets 
#

     DimCount = 1;
#   Loop through all dimensions of the cube

     While ( TabDim( sSourceCubeName, DimCount) @<> '' );
	ThisDim = TabDim( sSourceCubeName, DimCount );

#    if subset exists, Delete

	If(SubSetExists(ThisDim, sSourceSubsetName) <> 0 );
		SubsetDestroy(ThisDim, sSourceSubsetName);
	EndIf;        

	If( ThisDim @= 'Month');
	xMDX='{['|ThisDim|'].[Total Year]}';
		SubsetCreatebyMDX( sSourceSubsetName, xMDX);
	ELSEIf ( ThisDim @= 'Version' );
		xMDX='{['|ThisDim|'].[Actual]}';
		SubsetCreatebyMDX( sSourceSubsetName, xMDX);
	ElseIf ( ThisDim @= 'Year' );
		xMDX='{['|ThisDim|'].['|sAttrY1|'],['|ThisDim|'].['|sAttrY2|'],['|ThisDim|'].['|sAttrY3|']}';
		SubsetCreatebyMDX( sSourceSubsetName, xMDX);
	ElseIf ( ThisDim @= 'AllocationType' );
		xMDX='{['|ThisDim|'].[Cash]}';
		SubsetCreatebyMDX( sSourceSubsetName, xMDX);
	ElseIf ( ThisDim @= 'mExpenses Allocation' );
		xMDX='{['|ThisDim|'].[Adjustment]}';
		SubsetCreatebyMDX( sSourceSubsetName, xMDX);
			
	Else;
#    MDX retrun all leaf elements to skip consolidations          
		xMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [' | ThisDim | '] )}, 0)}';
#    Create temp subset
		SubsetCreatebyMDX( sSourceSubsetName, xMDX);
	EndIf;

#    Assign the subset to the temp view
	 ViewSubsetAssign(sSourceCubeName,sSourceViewName,ThisDim, sSourceSubsetName);
	ViewRowDimensionSet(sSourceCubeName,sSourceViewName,ThisDim,DimCount);
         DimCount = DimCount + 1;

     End;
ViewSuppressZeroesSet(sSourceCubeName, sSourceViewName, 1);
ViewExtractSkipRuleValuesSet (sSourceCubeName, sSourceViewName, 0);
ViewExtractSkipCalcsSet (sSourceCubeName, sSourceViewName, 0);
### DataSource Cube View
DatasourceNameForServer=sSourceCubeName;
DatasourceCubeView = sSourceViewName ;

#====================================================
# Zeroout target view:
#================================================================== 
#=====================================================

#    Create Target temp view 

#   If Target temp view not exists then create

      If( ViewExists( sTargetCubeName,sTargetViewName) <> 0);
            ViewDestroy(sTargetCubeName,sTargetViewName);
      EndIf;

#  Create temp view
           ViewCreate( sTargetCubeName,sTargetViewName) ;
#

#  Loop on source cube dimensions and create temp subsets 
#

     DimCount = 1;
#   Loop through all dimensions of the cube

     While ( TabDim( sTargetCubeName, DimCount) @<> '' );
	sTDim = TabDim( sTargetCubeName, DimCount );

#    if subset exists, Destroy

	If(SubSetExists(sTDim, sTargetSubsetName) <> 0 );
		SubsetDestroy(sTDim, sTargetSubsetName);
	EndIf;        

	If( sTDim @= 'Year');
	xMDX='{['|sTDim|'].['|sBudgetYear|']}';
		SubsetCreatebyMDX( sTargetSubsetName, xMDX);
	ElseIf ( sTDim @= 'Version' );
		xMDX='{['|sTDim|'].[Budget]}';
		SubsetCreatebyMDX( sTargetSubsetName, xMDX);
	ElseIf ( sTDim @= 'mExpenses Budget' );
	xMDX='{['|sTDim|'].['|sTargetMea|'],['|sTDim|'].['|sTargetMea1|'],['|sTDim|'].['|sTargetMea2|'],['|sTDim|'].['|sTargetMea3|']}';
		SubsetCreatebyMDX( sTargetSubsetName, xMDX);
	Else;
#    MDX retrun all leaf elements to skip consolidations          
		xMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [' | sTDim | '] )}, 0)}';
#    Create temp subset
		SubsetCreatebyMDX( sTargetSubsetName, xMDX);
	EndIf;

#    Assign the subset to the temp view
	 ViewSubsetAssign(sTargetCubeName,sTargetViewName,sTDim, sTargetSubsetName);
	ViewRowDimensionSet(sTargetCubeName,sTargetViewName,sTDim,DimCount);
	DimCount = DimCount + 1;
     End;
ViewSuppressZeroesSet(sTargetCubeName,sTargetViewName,1);
VIEWZEROOUT(sTargetCubeName,sTargetViewName);











573,5

#****Begin: Generated Statements***
#****End: Generated Statements****


574,37

#****Begin: Generated Statements***
#****End: Generated Statements****

#================================
#   Get Actual value from source cube
#NBudgetYear=StringtoNumber(sBudgetYear) -1;

IF(vYear@=sAttrY1);
IF(CellIsUpdateable(sTargetCubeName,'Budget',sBudgetYear,vAccount,vProgram, sTargetMea)=1);
		CellPutN ( Value ,sTargetCubeName,'Budget',sBudgetYear,vAccount,vProgram, sTargetMea );
	
ENDIF;
ENDIF;
IF(vYear@=sAttrY1);
IF(CellIsUpdateable(sTargetCubeName,'Budget',sBudgetYear,vAccount,vProgram, sTargetMea1 )=1);
		CellPutN ( Value ,sTargetCubeName,'Budget',sBudgetYear,vAccount,vProgram, sTargetMea1 );
	
ENDIF;
ENDIF;

IF(vYear@=sAttrY2);
IF(CellIsUpdateable(sTargetCubeName,'Budget',sBudgetYear,vAccount,vProgram, sTargetMea2)=1);
		CellPutN ( Value ,sTargetCubeName,'Budget',sBudgetYear,vAccount,vProgram, sTargetMea2);
	
ENDIF;
ENDIF;

IF(vYear@=sAttrY3);
IF(CellIsUpdateable(sTargetCubeName,'Budget',sBudgetYear,vAccount,vProgram, sTargetMea3 )=1);
		CellPutN ( Value ,sTargetCubeName,'Budget',sBudgetYear,vAccount,vProgram, sTargetMea3 );
	
ENDIF;
ENDIF;



575,32

#****Begin: Generated Statements***
#****End: Generated Statements****

#================================
#   Cleanup temp view for Source Cube
#IF(sDebug=0);
#ViewDestroy(sSourceCubeName, sSourceViewName);

#	DimCount = 1;
  #######Loop through all dimensions of the cube
#While ( TabDim( sSourceCubeName, DimCount ) @<> '' );
#	SubsetDestroy(tabdim( sSourceCubeName, DimCount ), sSourceSubsetName);
#	DimCount  = DimCount  + 1;
#	End;
#   Cleanup temp view for Target Cube

#   Cleanup temp view for Target Cube
#ViewDestroy(sTargetCubeName,sTargetViewName);
#	DimCount = 1;
  ###Loop through all dimensions of the cube
#While ( TabDim( sTargetCubeName, DimCount ) @<> '' );
#	SubsetDestroy(tabdim( sTargetCubeName, DimCount ), sTargetSubsetName);
#	DimCount  = DimCount  + 1;
#End;

#================================
# Return the Log Change Value to the one Before the Process
#ENDIF;
CubeSetLogChanges(sTargetCubeName, 1);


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
