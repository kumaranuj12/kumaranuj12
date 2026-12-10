601,100
602,"IFS.Cube.Copy.Investments Plan"
562,"VIEW"
586,"Investments Plan"
585,"Investments Plan"
564,
565,"u;uQ^Pw1_t]q@VP`@m6lFal2Ryj\8wrBy4P^LE<8qF3s_TswgZMFxJZC3kiKOnvppkuc8Cw9NfCszaVT<US`4\hl:JKDcnn6vY668R;WaDfLP9<Buz1At>qgvSxHQ9;q?@iD[=c:3H8^nfxpDI<TQ24]M7PUOtNyjjTd5hVU@tjQ\GuD0M\xQSYUlhx5HYeC]QyV8M6h"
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
vProgram
vAccount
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
IgnoredInputVarName=vMeasureVarType=32ColType=1165
IgnoredInputVarName=ValueVarType=32ColType=1165
603,0
572,113

#****Begin: Generated Statements***
#****End: Generated Statements****



# Turn off Log Changes
CubeName = 'Investments Budget';

#OriginalLog= CubeGetLogChanges(CubeName);
CubeSetLogChanges(CubeName, 0);


#====================================================
#
#           Define static variables to use in the process

      SourceCubeName = 'Investments Plan';
      TargetCubeName = 'Investments Budget';
      ViewName = 'zTempView';
      SubsetName = 'zTempSubset';

      TargetMeasure = 'CurrentYearApprovedValue';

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
SourceMeasure1 = 'Plan';
SourceMeasure2 = 'Plan+1';
SourceMeasure3 = 'Plan+2';


#=====================================================
#
#    Create temp view by 

#   If temp view exists then delete

      If( ViewExists( SourceCubeName, ViewName) <> 0);
           ViewDestroy(SourceCubeName, ViewName);
      EndIf;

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

#   if subset exists, delete
       If(SubSetExists(ThisDim, SubsetName) <> 0 );
            SubsetDestroy(tabdim( SourceCubeName, DimCount ), SubsetName);
       EndIf;

             If( ThisDim @= 'Plan');
               SubsetCreate ( ThisDim , SubsetName );
               SubsetElementInsert ( ThisDim , SubsetName , sCurrentPlan , 0 );
             ElseIf ( ThisDim @= 'mInvestments Plan' );
               SubsetCreate ( ThisDim , SubsetName );
               SubsetElementInsert ( ThisDim, SubsetName , SourceMeasure1 , 0);
               SubsetElementInsert ( ThisDim, SubsetName , SourceMeasure2 , 0);
               SubsetElementInsert ( ThisDim, SubsetName , SourceMeasure3 , 0);
               SubsetElementInsert ( ThisDim, SubsetName , 'Description', 0);
             Else;
#    MDX retrun all leaf elements to skip consolidations          
               StringMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [' | ThisDim | '] )}, 0)}';
#    Create temp subset
                SubsetCreatebyMDX( SubsetName, StringMDX);
            EndIf;

#    Assign the subset to the temp view
         ViewSubsetAssign(SourceCubeName, ViewName, TabDim( SourceCubeName, DimCount ), SubsetName);
         DimCount = DimCount + 1;

     End;


#=====================================================

    ViewExtractSkipZeroesSet ( SourceCubeName , ViewName , 1);
    ViewExtractSkipCalcsSet   ( SourceCubeName , ViewName , 0);

    DatasourceCubeView = ViewName ;


#====================================================
# Zeroout target view:

 ReturnResult =  ExecuteProcess( 'Bedrock.Cube.Data.Clear' , 
                                                     'pCube' , TargetCubeName ,
                                                     'pView' , 'zZeroOut' , 
                                                     'pFilter' ,'Year: ' | sYear1 | ' + ' | sYear2 | ' + ' | sYear3 | '& Version: Budget & mInvestments Budget: CurrentYearApprovedValue + Comment' );


573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,36

#****Begin: Generated Statements***
#****End: Generated Statements****


#   Get Desc Plan value from source cube
vDescription = CellGetS ( SourceCubeName, sCurrentPlan, vProgram, vAccount, 'Description' );
 
#=======================-----------  Plan

#   Get Plan value from source cube
vPlanValue1 = CellGetN ( SourceCubeName, sCurrentPlan, vProgram, vAccount, SourceMeasure1);

#   Write plan value to target cube
CellPutN ( vPlanValue1 , TargetCubeName , vProgram, vAccount, sYear1, 'Budget' , TargetMeasure );
CellPutS ( vDescription , TargetCubeName , vProgram, vAccount, sYear1, 'Budget' , 'Comment' );

#=======================-----------  Plan+1

#   Get Plan value from source cube
vPlanValue2 = CellGetN ( SourceCubeName, sCurrentPlan, vProgram, vAccount, SourceMeasure2);

#   Write plan value to target cube
CellPutN ( vPlanValue2 , TargetCubeName , vProgram, vAccount, sYear2, 'Budget' , TargetMeasure );
CellPutS ( vDescription , TargetCubeName , vProgram, vAccount, sYear2, 'Budget' , 'Comment' );

#=======================-----------  Plan+2

#   Get Plan value from source cube
vPlanValue3 = CellGetN ( SourceCubeName, sCurrentPlan, vProgram, vAccount, SourceMeasure3);

#   Write plan value to target cube
CellPutN ( vPlanValue3 , TargetCubeName , vProgram, vAccount, sYear3, 'Budget' , TargetMeasure );
CellPutS ( vDescription , TargetCubeName , vProgram, vAccount, sYear3, 'Budget' , 'Comment' );

 
575,21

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
