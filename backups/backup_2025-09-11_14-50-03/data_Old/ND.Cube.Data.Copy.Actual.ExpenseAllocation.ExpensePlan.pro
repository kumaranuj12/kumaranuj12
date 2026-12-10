601,100
602,"ND.Cube.Data.Copy.Actual.ExpenseAllocation.ExpensePlan"
562,"VIEW"
586,"ND Expense Allocation"
585,"ND Expense Allocation"
564,
565,"r8h4cb\HKcU38RdBxKab83OWHXGo2O>\E73CZ7[9Eg8FathDY98B_juLJqzZIV:0_2RL_A1T\qU`evyUSqRuQ_?=KCVy^G9K8OliwGU;9DtjAxvI1Wr;>xirimbYgj9z:5;HVpmTrHr]pmaLTv<Rx<[N1Ow?HA[hh1wXpBykP3xss^8Z=Ay:T9UF;q`?@@z:dFrj`5\^"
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
570,zTempView
571,
569,0
592,0
599,1000
560,1
pPlan
561,1
2
590,1
pPlan,"Plan 2022"
637,1
pPlan,""
577,11
vVersion
vYear
vMonth
vAlloc_Type
vExpAcc
vProg
vMeasure
vValue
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
1
2
3
4
5
6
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
572,188

#****Begin: Generated Statements***
#****End: Generated Statements****



### Constants ###
cProcess = GetProcessName();
cUser = TM1User();
cTimeStamp = TimSt( Now, '\Y' );
sRandomInt = NumberToString( INT( RAND( ) * 1000 ));
sDebugFile = GetProcessErrorFileDirectory | cProcess | '.' | cTimeStamp | '.' | sRandomInt ;
sDebug=0;

# Get Current Plan
sCurrentPlan = CellGetS('cGeneral Settings', 'Current Plan', 'Value');


IF(DIMIX('Plan',pPlan)=0);
sDebug=sDebug+1;
	IF(sDebug<>0);
		AsciiOutPut( sDebugFile,'Parameter Plan Year :'| pPlan|' Does exist an element');
		processbreak;
	ENDIF;
ENDIF;

IF(sCurrentPlan@<>pPlan);
sDebug=sDebug+1;
	IF(sDebug<>0);
		AsciiOutPut( sDebugFile,'Parameter Plan  :'| pPlan|' Does exist match the Plan with cGeneral Settings Current Plan'| sCurrentPlan);
		processbreak;
	ENDIF;
ENDIF;
#==================== ================================
#
#           Define static variables to use in the process

      ##### Source Cube Details 

	SourceCubeName = 'ND Expense Allocation';      
	sSourceViewName = 'zTempView';
	sSouSubsetName = 'zTempSubset';
###### Target Cube Detail
	TargetCubeName = 'ND Expenses Plan';
	TargetMea1 = 'Actual Value';
	TargetMea2 = 'Actual-1';
	TargetMea3 = 'Actual-2';
	TargetMea4 = 'Actual-3';
	sTargetViewName = 'zTTempView';
	sTarSubsetName = 'zTTempSubset';
	sViewExtractFlag=1;

#===================================================
# Turn off Log Changes to Target Cube

CubeSetLogChanges(TargetCubeName, 0);   

#    Find the current plan measure element to read from
#
#   Get current budget year and Current Plan attribute year
   

# Set Plan measure values
sTotalYear = 'Total Year';
sVersion = 'Actual';
sAllocation_Type = 'Cash';
sSouM='Adjustment';

# Get Plan Years
sPlanYear =ATTRS ( 'Plan' , sCurrentPlan, 'Year' );
sActuaYr=ATTRS ( 'Plan' , sCurrentPlan, 'Year-1' ); 
sActuaYr1=ATTRS ( 'Plan' , sCurrentPlan, 'Year-1' ); 
sActuaYr2 = ATTRS ( 'Plan' , sCurrentPlan, 'Year-2' );
sActuaYr3 = ATTRS ( 'Plan' , sCurrentPlan, 'Year-3' );

asciioutput('AnujEle.txt',sActuaYr,sActuaYr1,sActuaYr2,sActuaYr3);
#=====================================================
#
#    Create Source Cube view by 

#   If temp view exists then delete

     If( ViewExists( SourceCubeName, sSourceViewName) <> 0);
            ViewDestroy(SourceCubeName, sSourceViewName);
    Endif;

#  Create temp view
           ViewCreate( SourceCubeName, sSourceViewName) ;


#================================================================== 
#
#  Loop on source cube dimensions and create temp subsets 
#

     DimCount = 1;

#   Loop through all dimensions of the cube

     While ( TabDim( SourceCubeName, DimCount) @<> '' );
         ThisDim = TabDim( SourceCubeName, DimCount );

#   Check if subset exists

         If(SubSetExists(ThisDim, sSouSubsetName) <> 0 );
            SubsetDestroy(tabdim( SourceCubeName, DimCount ), sSouSubsetName);
         EndIf;

	If( ThisDim @= 'Version');
		xMDX = '{['|ThisDim|'].['|sVersion|']}';
		SubsetCreatebyMDX(sSouSubsetName,xMDX);
	ElseIf ( ThisDim @= 'Year' );
		xMDX = '{['|ThisDim|'].['|sActuaYr|'],['|ThisDim|'].['|sActuaYr1|'],['|ThisDim|'].['|sActuaYr2|'],['|ThisDim|'].['|sActuaYr3|']}';
		SubsetCreatebyMDX(sSouSubsetName,xMDX);
	ElseIf ( ThisDim @= 'Month' );
		xMDX = '{['|ThisDim|'].['|sTotalYear|']}';
		SubsetCreatebyMDX(sSouSubsetName,xMDX);
	ElseIf ( ThisDim @='AllocationType' );
			xMDX = '{['|ThisDim|'].['|sAllocation_Type|']}';
		SubsetCreatebyMDX(sSouSubsetName,xMDX);
	ElseIf (ThisDim@= 'mExpenses Allocation');
		xMDX = '{['|ThisDim|'].['|sSouM|']}';
		SubsetCreatebyMDX(sSouSubsetName,xMDX);	

	Else;
         
		xMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [' | ThisDim | '] )}, 0)}';

		SubsetCreatebyMDX(sSouSubsetName,xMDX);
	EndIf;
        
		ViewSubsetAssign(SourceCubeName, sSourceViewName, TabDim( SourceCubeName, DimCount ), sSouSubsetName);

	DimCount = DimCount + 1;

End;

#======================================================
#
#     Set data source type and data source view
	ViewSuppressZeroesSet(SourceCubeName , sSourceViewName , 1);
	ViewExtractSkipZeroesSet ( SourceCubeName , sSourceViewName , 1);
	ViewExtractSkipCalcsSet   ( SourceCubeName , sSourceViewName , 0);

	DatasourceCubeview = sSourceViewName ;
	DatasourceNameForServer=SourceCubeName;

#====================================================
# Zeroout target view:


#    Create Source Cube view by 

#   If temp view exists then delete

	If( ViewExists( TargetCubeName, sTargetViewName) <> 0);
		ViewDestroy(TargetCubeName, sTargetViewName);
	Endif;

#  Create view
	ViewCreate( TargetCubeName, sTargetViewName) ;

 DimCount = 1;
#   Loop through all dimensions of the cube

     While ( TabDim( TargetCubeName, DimCount) @<> '' );
         tDim = TabDim( TargetCubeName, DimCount );
	IF(SubSetExists(tDim, sTarSubsetName) <> 0 );
		SubsetDestroy(tDim, sTarSubsetName);
	ENDIF;
	IF(tDim@='mExpenses Plan');
		xMDX='{['|tDim|'].['|TargetMea1|'],['|tDim|'].['|TargetMea2|'],['|tDim|'].['|TargetMea3|'],['|tDim|'].['|TargetMea4|']}';
		SubsetCreatebyMDX(sTarSubsetName,xMDX);
	ELSEIF(tDim@='Plan');
		xMDX='{['|tDim|'].['|pPlan|']}';
		SubsetCreatebyMDX(sTarSubsetName,xMDX);
	ELSE;	
		xMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [' | tDim | '] )}, 0)}';
		SubsetCreatebyMDX(sTarSubsetName,xMDX);		
	ENDIF;
ViewSubsetAssign(TargetCubeName, sTargetViewName,tDim, sTarSubsetName);

DimCount=DimCount+1;
END;
ViewExtractSkipZeroesSet (TargetCubeName, sTargetViewName, sViewExtractFlag);
VIEWZEROOUT(TargetCubeName,sTargetViewName);
nValue=0;

573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,45

#****Begin: Generated Statements***
#****End: Generated Statements****


#================================
#   Get values from source cube

######## Actual Last Month for Current YearTargetMea1 = 'Actual Value';
########Actual For Current Year TargetMea2 = 'Actual-1';
########Actual For Last YearTargetMea3 = 'Actual-2';
########Actual For previous to Previous yearTargetMea4 = 'Actual-3';

nValue=vValue;
IF(nValue<>0);
	IF(vYear@=sActuaYr );
		sMonth = CellGetS( 'cGeneral Settings', 'Last Actual Month' , 'Value' );
		nMonth = ATTRN ('Month' ,  DimensionElementPrincipalName( 'Month' , sMonth ) , 'MonthNumber' );
		nEstimatedYearValue = ( nValue \ nMonth )*12 ;

		IF(CellIsUpdateable(TargetCubeName , sCurrentPlan , vExpAcc, vProg , TargetMea1)=1);
			CellPutN (nEstimatedYearValue ,TargetCubeName , sCurrentPlan , vExpAcc, vProg , TargetMea1 );

		ENDIF;
	ENDIF;

	IF(vYear@=sActuaYr1);
		IF(CellIsUpdateable(TargetCubeName , sCurrentPlan , vExpAcc, vProg , TargetMea2)=1);
			CellPutN ( nValue,TargetCubeName , sCurrentPlan , vExpAcc, vProg , TargetMea2);
		ENDIF;
	ENDIF;
	IF(vYear@=sActuaYr2);
		IF(CellIsUpdateable(TargetCubeName , sCurrentPlan , vExpAcc, vProg , TargetMea3)=1);
			CellPutN ( nValue,TargetCubeName , sCurrentPlan , vExpAcc, vProg , TargetMea3);

		ENDIF;
	ENDIF;
	IF(vYear@=sActuaYr3);
		IF(CellIsUpdateable(TargetCubeName , sCurrentPlan , vExpAcc, vProg , TargetMea4)=1);
			CellPutN ( nValue,TargetCubeName , sCurrentPlan , vExpAcc, vProg , TargetMea4);

		ENDIF;

	ENDIF;
ENDIF;
575,29

#****Begin: Generated Statements***
#****End: Generated Statements****

###### Destroy the Cube View
IF(sDebug=0);
	ViewDestroy(SourceCubeName, sSourceViewName);

#######Destroy the Subset  create for view	
	DimCount = 1;
	sSouDim=CubeDimensionCountGet(SourceCubeName);
	While (DimCount<=sSouDim);
		ssDim=TabDim( SourceCubeName, DimCount );
		SubsetDestroy(ssDim,sSouSubsetName);
		DimCount  = DimCount  + 1;
	End;

	ViewDestroy(TargetCubeName, sTargetViewName);

#######Destroy the Subset  create for view	
	DimCount = 1;
	sTarDim=CubeDimensionCountGet(TargetCubeName);
	While (DimCount<=sTarDim);
		sTtDim=TabDim( TargetCubeName, DimCount );
		SubsetDestroy(sTtDim,sTarSubsetName);
		DimCount  = DimCount  + 1;
	End;
ENDIF;
CubeSetLogChanges(TargetCubeName, 1);
576,CubeAction=1511DataAction=1503CubeLogChanges=0
930,0
638,1
804,0
1217,0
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
