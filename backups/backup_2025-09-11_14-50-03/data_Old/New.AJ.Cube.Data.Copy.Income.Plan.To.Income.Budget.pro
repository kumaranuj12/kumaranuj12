601,100
602,"New.AJ.Cube.Data.Copy.Income.Plan.To.Income.Budget"
562,"VIEW"
586,"New Income Plan"
585,"New Income Plan"
564,
565,"y<ZXUfKUZUS13]vJHbe5WKuXnaZsm>Vy6UZJfYcyWrYE77_d`xJ650mG=8\TA]8Md<Xw6TWYk6[:h32R_nZpNCS]C:G>@tsjScDg;EUfT\1^K4;p5G3k?>\rXEwi>A<7\hG3foW3eIui1Hfk7Pj`lG[0aq4bMCt7qMZHTGsEfsIP:T84ZT>Bsdm:=j<uK]9=bChCXtIx"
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
570,Data Transfer New Income Plan to New Income Budget
571,
569,0
592,0
599,1000
560,0
561,0
590,0
637,0
577,7
vPlan
vActivity
vProgram
vMeasure
NVALUE
SVALUE
VALUE_IS_STRING
578,7
2
2
2
2
1
2
1
579,7
1
2
3
4
0
0
0
580,7
0
0
0
0
0
0
0
581,7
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
IgnoredInputVarName=ValueVarType=33ColType=1165
603,0
572,113

#****Begin: Generated Statements***
#****End: Generated Statements****


# Turn off Log Changes
CubeName = 'New Income Budget';

#OriginalLog= CubeGetLogChanges(CubeName);
CubeSetLogChanges(CubeName, 0);


#====================================================
#
#           Define static variables to use in the process

      SourceCubeName = 'New Income Plan';
      TargetCubeName = 'New Income Budget';
      ViewName = 'zTempView';
      SubsetName = 'zTempSubset';

      TargetMeasure = 'Plan Value';

#===== ==============================================
#   
#    Find the current plan measure element to read from
#
   
# Get Current Plan
sCurrentPlan = CellGetS('cGeneral Settings', 'Current Plan', 'Value');

# Get Plan Years
sYear1 = ATTRS ( 'Plan' , sCurrentPlan, 'Year' ); 
sYear2 = ATTRS ( 'Plan' , sCurrentPlan, 'Year+1' );
sYear3 = ATTRS ( 'Plan' , sCurrentPlan, 'Year+2' );

# Set Plan measure values
SourceMeasure1 = 'Plan+1 Value';
SourceMeasure2 = 'Plan+2 Value';
SourceMeasure3 = 'Plan+3 Value';


#=====================================================
#
#    Create temp view by 

#   If temp view exists the delete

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

#    if subset exists, delete

         If(SubSetExists(ThisDim, SubsetName) <> 0 );
            SubsetDestroy(tabdim( SourceCubeName, DimCount ), SubsetName);             
         EndIf;

         If( ThisDim @= 'Plan');
               SubsetCreate ( ThisDim , SubsetName );
               SubsetElementInsert ( ThisDim , SubsetName , sCurrentPlan , 0 );
         ElseIf ( ThisDim @= 'mIncome Plan' );
               SubsetCreate ( ThisDim , SubsetName );
               SubsetElementInsert ( ThisDim, SubsetName , SourceMeasure1 , 0);
               SubsetElementInsert ( ThisDim, SubsetName , SourceMeasure2 , 0);
               SubsetElementInsert ( ThisDim, SubsetName , SourceMeasure3 , 0);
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
                                                     'pFilter' , 'Year: ' | sYear1 | ' + ' | sYear2 | ' + ' | sYear3 | ' & Version: Budget & mIncome Budget: Plan Value' );
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,34

#****Begin: Generated Statements***
#****End: Generated Statements****



#=======================-----------  Plan

#   Get Plan value from source cube
vPlanValue1 = CellGetN ( SourceCubeName, sCurrentPlan, vActivity, vProgram, SourceMeasure1);

#   Write plan value to target cube
CellPutN ( vPlanValue1, TargetCubeName , vProgram, vActivity, sYear1, 'Budget' , TargetMeasure );

#=======================-----------  Plan+1

#   Get Plan value from source cube
vPlanValue2 = CellGetN ( SourceCubeName, sCurrentPlan, vActivity, vProgram, SourceMeasure2);

#   Write plan value to target cube
CellPutN ( vPlanValue2, TargetCubeName , vProgram, vActivity, sYear2, 'Budget' , TargetMeasure );

#=======================-----------  Plan+2

#   Get Plan value from source cube
vPlanValue3 = CellGetN ( SourceCubeName, sCurrentPlan, vActivity, vProgram, SourceMeasure3);

#   Write plan value to target cube
CellPutN ( vPlanValue3, TargetCubeName , vProgram, vActivity, sYear3, 'Budget' , TargetMeasure );





575,20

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

CubeSetLogChanges(CubeName,1);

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
