601,100
602,"IFS.Cube.Copy.Other Payroll Plan"
562,"VIEW"
586,"Other Payroll Plan"
585,"Other Payroll Plan"
564,
565,"y=Dtg=sw^@snD:hKe@wKu>M=Qa\EijVP@YUBv7kPi?a0OdKXiU35GonuNZ\\lSg;e6b:nC[sh1mYd2qatetX3JFNHPw0m3L<d0AabFMhB_93Q:;JTjOln=4d:CMY4FpN[\Jxt2Ya;_\3DY?Q5[f?KFpytoBLVTt2W^wE@dxkwkn1fYYQir0VYIwy>Xxq2@Fwf:^@tM_r"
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
IgnoredInputVarName=V4VarType=32ColType=1165
IgnoredInputVarName=ValueVarType=32ColType=1165
603,0
572,121

#****Begin: Generated Statements***
#****End: Generated Statements****



# Turn off Log Changes

CubeName = 'Other Payroll Budget' ;

#OriginalLog= CubeGetLogChanges(CubeName);
CubeSetLogChanges(CubeName, 0);


#====================================================
#
#           Define static variables to use in the process

      SourceCubeName = 'Other Payroll Plan';
      TargetCubeName = 'Other Payroll Budget';
      ViewName = 'zTempView';
      SubsetName = 'zTempSubset';

      TargetMeasure = 'PlanApprovedValue';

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
SourceMeasure4 = 'Comment';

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
         ElseIf ( ThisDim @= 'mOther Payroll Plan' );
               SubsetCreate ( ThisDim , SubsetName );
               SubsetElementInsert ( ThisDim, SubsetName , SourceMeasure1 , 0);
               SubsetElementInsert ( ThisDim, SubsetName , SourceMeasure2 , 0);
               SubsetElementInsert ( ThisDim, SubsetName , SourceMeasure3 , 0);
               SubsetElementInsert ( ThisDim, SubsetName , SourceMeasure4 , 0);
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
                                                     'pFilter' ,  'Year: ' | sYear1 | ' + ' | sYear2 | ' + ' | sYear3 | '& Version: Budget & mOther Payroll Budget: Value + Details' );


573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,38

#****Begin: Generated Statements***
#****End: Generated Statements****


#   Get Plan description value from source cube
 vDetails = CellGetS ( SourceCubeName, sCurrentPlan, vProgram, vAccount, SourceMeasure4 );


#=======================-----------  Plan

#   Get Plan value from source cube
 vPlanValue1 = CellGetN ( SourceCubeName, sCurrentPlan, vProgram, vAccount, SourceMeasure1);

#   Write plan value to target cube
CellPutN ( vPlanValue1 , TargetCubeName , vProgram, vAccount, sYear1, 'Budget' , TargetMeasure );
CellPutS ( vDetails , TargetCubeName , vProgram, vAccount, sYear1, 'Budget' ,  'Details');

#=======================-----------  Plan+1

#   Get Plan value from source cube
 vPlanValue2 = CellGetN ( SourceCubeName, sCurrentPlan, vProgram, vAccount, SourceMeasure2);

#   Write plan value to target cube
CellPutN ( vPlanValue2 , TargetCubeName , vProgram, vAccount, sYear2, 'Budget' , TargetMeasure );
CellPutS ( vDetails , TargetCubeName , vProgram, vAccount, sYear2, 'Budget' ,  'Details');

#=======================-----------  Plan+2

#   Get Plan value from source cube
 vPlanValue3 = CellGetN ( SourceCubeName, sCurrentPlan, vProgram, vAccount, SourceMeasure3);

#   Write plan value to target cube
CellPutN ( vPlanValue3 , TargetCubeName , vProgram, vAccount, sYear3, 'Budget' , TargetMeasure );
CellPutS ( vDetails , TargetCubeName , vProgram, vAccount, sYear3, 'Budget' ,  'Details');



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
