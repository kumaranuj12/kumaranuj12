601,100
602,"IFS.Cube.Copy.Expense Plan"
562,"VIEW"
586,"Expenses Plan"
585,"Expenses Plan"
564,
565,"df^qaWOR5X_uL0[D21ylpJ12R;T7wVc1?X?IjtMCzk\5?HKmoZE_s]ZVXt6\Ri2<eawfSCZF4AQkpegNa:ipruXTq=x:^^hUA3[Kfulm5_30H`pM\c63VQZ3`Vz8gvn1@BQz;UhELy81iKfYz:WmAK@9JbwUkFVh8TcfFo=?2lgE^dZpb3BeftM08]P=oe0VdwJm2OAP"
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
577,6
vPlan
vOperationProgram
vExpensesAccount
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
582,5
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
IgnoredInputVarName=vmExoensesPlanVarType=32ColType=1165
IgnoredInputVarName=ValueVarType=32ColType=1165
603,0
572,120

#****Begin: Generated Statements***
#****End: Generated Statements****



# Turn off Log Changes

CubeName = 'Expenses Budget' ;

#OriginalLog= CubeGetLogChanges(CubeName);
CubeSetLogChanges(CubeName, 0);


#====================================================
#
#           Define static variables to use in the process

      SourceCubeName = 'Expenses Plan';
      TargetCubeName = 'Expenses Budget';
      ViewName = 'zTempView';
      SubsetName = 'zTempSubset';

      TargetMeasure = 'CurrentYearAprovedValue';

#===================================================
#   
#    Find the current plan measure element to read from
#
#   Get current budget year and Current Plan attribute year
   
# Get Current Plan
sCurrentPlan = CellGetS('cGeneral Settings', 'Current Plan', 'Value');


# Set Plan mesure values
SourceMeasure1 = 'Plan';
SourceMeasure2 = 'Plan+1';
SourceMeasure3 = 'Plan+2';

# Get Plan Years
sYear1 = ATTRS ( 'Plan' , sCurrentPlan, 'Year' ); 
sYear2 = ATTRS ( 'Plan' , sCurrentPlan, 'Year+1' );
sYear3 = ATTRS ( 'Plan' , sCurrentPlan, 'Year+2' );


#=====================================================
#
#    Create temp view by 

#   If temp view exists then delete

     If( ViewExists( SourceCubeName, ViewName) <> 0);
            ViewDestroy(SourceCubeName, ViewName);
    Endif;

#  Create temp view
           ViewCreate( SourceCubeName, ViewName) ;


#================================================================== 
#
#  Loop on source cube dimensions and create temp subsets 
#

     DimCount = 1;

#   Loop through all dimensions of the cube

     While ( TabDim( SourceCubeName, DimCount) @<> '' );
         ThisDim = TabDim( SourceCubeName, DimCount );

#   Check if subset exists

         If(SubSetExists(ThisDim, SubsetName) <> 0 );
            SubsetDestroy(tabdim( SourceCubeName, DimCount ), SubsetName);
         EndIf;

         If( ThisDim @= 'Plan');
               SubsetCreate ( ThisDim , SubsetName );
               SubsetElementInsert ( ThisDim , SubsetName , sCurrentPlan , 0 );
         ElseIf ( ThisDim @= 'mExpenses Plan' );
               SubsetCreate ( ThisDim , SubsetName );
               SubsetElementInsert ( ThisDim, SubsetName , SourceMeasure1 , 0);
               SubsetElementInsert ( ThisDim, SubsetName , SourceMeasure2 , 0);
               SubsetElementInsert ( ThisDim, SubsetName , SourceMeasure3 , 0);
               SubsetElementInsert ( ThisDim, SubsetName , 'Expens Details' , 0);
         Else;
#    MDX retrun all leaf elements to skip consolidations          
               StringMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [' | ThisDim | '] )}, 0)}';
#    Create temp subset
              SubsetCreatebyMDX(SubsetName,StringMDX);
         EndIf;
        
       ViewSubsetAssign(SourceCubeName, ViewName, TabDim( SourceCubeName, DimCount ), SubsetName);

       DimCount = DimCount + 1;

     End;

#======================================================
#
#     Set data source type and data source view

    ViewExtractSkipZeroesSet ( SourceCubeName , ViewName , 1);
    ViewExtractSkipCalcsSet   ( SourceCubeName , ViewName , 0);

    DatasourceCubeview = ViewName ;


#====================================================
# Zeroout target view:


 ReturnResult =  ExecuteProcess( 'Bedrock.Cube.Data.Clear' , 
                                                     'pCube' , TargetCubeName ,
                                                     'pView' , 'zZeroOut' , 
                                                     'pFilter' ,  'Year: ' | sYear1 | ' + ' | sYear2 | ' + ' | sYear3 | '& Version: Budget & mExpenses Budget: CurrentYearAprovedValue + Expens Details' );


573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,49

#****Begin: Generated Statements***
#****End: Generated Statements****


#================================

#   Get Plan description value from source cube
 vExpensDetails = CellGetS ( SourceCubeName, sCurrentPlan, vOperationProgram, vExpensesAccount, 'Expens Details' );



#=======================-----------  Plan


#   Get Plan value from source cube
 vPlanValue1 = CellGetN ( SourceCubeName, sCurrentPlan, vOperationProgram, vExpensesAccount, SourceMeasure1);

#   Write plan value to target cube
CellPutN ( vPlanValue1 , TargetCubeName , vOperationProgram, vExpensesAccount, sYear1, 'Budget' , TargetMeasure );
CellPutS ( vExpensDetails , TargetCubeName , vOperationProgram, vExpensesAccount, sYear1, 'Budget' ,  'Expens Details' );
 


#=======================-----------  Plan+1

#   Get Plan value from source cube
 vPlanValue2 = CellGetN ( SourceCubeName, sCurrentPlan, vOperationProgram, vExpensesAccount, SourceMeasure2);

#   Write plan value to target cube
CellPutN ( vPlanValue2 , TargetCubeName , vOperationProgram, vExpensesAccount, sYear2, 'Budget' , TargetMeasure );
CellPutS ( vExpensDetails , TargetCubeName , vOperationProgram, vExpensesAccount, sYear2, 'Budget' ,  'Expens Details' );


#=======================-----------  Plan+2


#   Get Plan value from source cube
vPlanValue3 = CellGetN ( SourceCubeName, sCurrentPlan, vOperationProgram, vExpensesAccount, SourceMeasure3);

#   Write plan value to target cube
CellPutN ( vPlanValue3 , TargetCubeName , vOperationProgram, vExpensesAccount, sYear3, 'Budget' , TargetMeasure );
CellPutS ( vExpensDetails , TargetCubeName , vOperationProgram, vExpensesAccount, sYear3, 'Budget' ,  'Expens Details' );






575,19

#****Begin: Generated Statements***
#****End: Generated Statements****

#================================
#   Cleanup temp view

  ViewDestroy(SourceCubeName, ViewName);

     DimCount = 1;
#   Loop through all dimensions of the cube
     While ( TabDim( SourceCubeName, DimCount ) @<> '');
            SubsetDestroy(tabdim( SourceCubeName, DimCount ), SubsetName);
            DimCount  = DimCount  + 1;
     End;

# Return the Log Change Value to the one Before the Process

CubeSetLogChanges(CubeName, 1);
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
