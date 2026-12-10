601,100
602,"ND.Cube.Data.Copy.ExpensePlan.ExpenseBudget"
562,"VIEW"
586,"ND Expenses Plan"
585,"ND Expenses Plan"
564,
565,"tkAqu[>Vei2zM4=k?YV]aDTSoJc5:;1nfK1R]3Co^p_p8D>^R\M6JmUsiq<OTluMyr^]7iGG`]uLNCC8tV^L;lpdsmxQm9\4;RLvq>_XtAj=IbI<PdyxEC=QW<N=I\DSj\dsyQQk]YIV8T^^3o4kxnFRJ^rlh2eoZg5nGgyiqQmbTKjXX`=m4isqHYNJY6jB7:dgnyHl"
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
560,0
561,0
590,0
637,0
577,8
vPlan
vExpensesAccount
vOperationProgram
vmExoensesPlan
Value
NVALUE
SVALUE
VALUE_IS_STRING
578,8
2
2
2
2
2
1
2
1
579,8
1
2
3
4
5
0
0
0
580,8
0
0
0
0
0
0
0
0
581,8
0
0
0
0
0
0
0
0
582,5
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,158

#****Begin: Generated Statements***
#****End: Generated Statements****



### Constants ###
cProcess = GetProcessName();
cUser = TM1User();
cTimeStamp = TimSt( Now, '\Y' );
sRandomInt = NumberToString( INT( RAND( ) * 1000 ));
sDebugFile = GetProcessErrorFileDirectory | cProcess | '.' | cTimeStamp | '.' | sRandomInt ;
sDebug=0;
#====================================================
#
#           Define static variables to use in the process

      ##### Source Cube Details 

	SourceCubeName = 'ND Expenses Plan';      
	sSourceViewName = 'zTempView';
	sSouSubsetName = 'zTempSubset';
###### Target Cube Detail
	TargetCubeName = 'ND Expense Budget';
	TargetMeasure = 'CurrentYearAprovedValue';
	TargetMeasure1 = 'Expens Details';
	sTargetViewName = 'zTTempView';
	sTarSubsetName = 'zTTempSubset';
	sViewExtractFlag=1;

#===================================================

# Turn off Log Changes to Target Cube

CubeSetLogChanges(TargetCubeName, 0);   

#    Find the current plan measure element to read from
#
#   Get current budget year and Current Plan attribute year
   
# Get Current Plan
sCurrentPlan = CellGetS('cGeneral Settings', 'Current Plan', 'Value');

# Set Plan measure values
SourceMeasure1 = 'Plan';
SourceMeasure2 = 'Plan+1';
SourceMeasure3 = 'Plan+2';
SourceMeasure4='Expens Details';

# Get Plan Years
sYear1 = ATTRS ( 'Plan' , sCurrentPlan, 'Year' ); 
sYear2 = ATTRS ( 'Plan' , sCurrentPlan, 'Year+1' );
sYear3 = ATTRS ( 'Plan' , sCurrentPlan, 'Year+2' );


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

	If( ThisDim @= 'Plan');
		xMDX = '{['|ThisDim|'].['|sCurrentPlan|']}';
		SubsetCreatebyMDX(sSouSubsetName,xMDX);
	ElseIf ( ThisDim @= 'mExpenses Plan' );
		xMDX = '{['|ThisDim|'].['|SourceMeasure1|'], ['|ThisDim|'].['|SourceMeasure2|'],['|ThisDim|'].['|SourceMeasure3|'],['|ThisDim|'].['|SourceMeasure4|']}';
		SubsetCreatebyMDX(sSouSubsetName,xMDX);
	Else;
#    MDX retrun all leaf elements to skip consolidations          
		xMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [' | ThisDim | '] )}, 0)}';
#    Create  subset
		SubsetCreatebyMDX(sSouSubsetName,xMDX);
	EndIf;
        
		ViewSubsetAssign(SourceCubeName, sSourceViewName, TabDim( SourceCubeName, DimCount ), sSouSubsetName);

	DimCount = DimCount + 1;

End;

#======================================================
#
#     Set data source type and data source view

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
	IF(tDim@='Version');
		xMDX='{['|tDim|'].[Budget]}';
		SubsetCreatebyMDX(sTarSubsetName,xMDX);
	ELSEIF(tDim@= 'mExpenses Budget');
		xMDX='{['|tDim|'].['|TargetMeasure|'],['|tDim|'].['|TargetMeasure1|']}';
		SubsetCreatebyMDX(sTarSubsetName,xMDX);
	ELSEIF(tDim@= 'Year');
		xMDX='{['|tDim|'].['|sYear1|'],['|tDim|'].['|sYear2|'],['|tDim|'].['|sYear3|']}';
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
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,34

#****Begin: Generated Statements***
#****End: Generated Statements****

### 

#=======================-----------  Plan
IF(vmExoensesPlan@=SourceMeasure4);
	IF(CellIsUpdateable(TargetCubeName,'Budget',sYear1,vExpensesAccount,vOperationProgram,TargetMeasure1)<>0 %
	CellIsUpdateable(TargetCubeName,'Budget',sYear2,vExpensesAccount,vOperationProgram,TargetMeasure1)<>0 %
	CellIsUpdateable(TargetCubeName,'Budget',sYear3,vExpensesAccount,vOperationProgram,TargetMeasure1)<>0 );
	CellPutS(Value,TargetCubeName,'Budget',sYear1,vExpensesAccount,vOperationProgram,TargetMeasure1);
	CellPutS(Value,TargetCubeName,'Budget',sYear2,vExpensesAccount,vOperationProgram,TargetMeasure1);
	CellPutS(Value,TargetCubeName,'Budget',sYear3,vExpensesAccount,vOperationProgram,TargetMeasure1);
	ENDIF;
ENDIF;

IF(vmExoensesPlan@=SourceMeasure1);
	sYe=sYear1;
ELSEIF(vmExoensesPlan@=SourceMeasure2);	
	sYe=sYear2;
ELSEIF(vmExoensesPlan@=SourceMeasure3);
	sYe=sYear3;
ENDIF;
IF(vmExoensesPlan@<>SourceMeasure4);
	vValue=StringToNumber(Value);
	IF(CellIsUpdateable(TargetCubeName,'Budget',sYe,vExpensesAccount,vOperationProgram,TargetMeasure)<>0);
		CellPutN(vValue,TargetCubeName,'Budget',sYe,vExpensesAccount,vOperationProgram,TargetMeasure);
	ENDIF;
	

ENDIF;


575,29

#****Begin: Generated Statements***
#****End: Generated Statements****

###### Destroy the Cube View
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
