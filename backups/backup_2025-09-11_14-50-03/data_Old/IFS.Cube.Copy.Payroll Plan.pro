601,100
602,"IFS.Cube.Copy.Payroll Plan"
562,"VIEW"
586,"Payroll Plan"
585,"Payroll Plan"
564,
565,"b4aiHe\qZm[bn8807aCzZu64T`Ix=VcX:TZlJpVxBIud:gV0u`Fl3C7ypd1?Z=r9_N7m6AOTg@;N[X4K6n5cK9YQnDDA2s3RY9SsYWuJISMmdSmFnk_ari2Iw<znFa8wL6Xj1cdFB`W^9FudOs?l3YD8:wkUsi;N32cBUE;avQkN>F4yQUBtLm3]dRMUw;lV\mmdoK`g"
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
vOperationProgram
vEmployeeBudget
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
IgnoredInputVarName=ValueVarType=33ColType=1165
603,0
572,120

#****Begin: Generated Statements***
#****End: Generated Statements****


# Turn off Log Changes
TargetCubeName = 'Payroll Budget';
CubeSetLogChanges(TargetCubeName, 0);


#====================================================
#
#           Define static variables to use in the process

      SourceCubeName = 'Payroll Plan';
      TargetCubeName = 'Payroll Budget';
      ViewName = 'zTempView';
      SubsetName = 'zTempSubset';

      TargetMeasure1 = 'Performance Assesment';
      SourceMeasure1 = 'Performance Assesment';

      TargetMeasure2 = 'ID renewal and Other';
      SourceMeasure2 = 'Annual Work or renewal of stays';

      TargetMeasure3 = 'Number of month';
      SourceMeasure3 = 'Number of month';

      TargetMeasure4 = 'Healthcare contribution';
      SourceMeasure4 = 'Government contribution to annual health insurance';





#=====================================================
#   
#    Find the current plan measure element to read from
#

# Get Current Plan
sCurrentPlan = CellGetS('cGeneral Settings', 'Current Plan', 'Value');

# Get Plan Years
sYear1 = ATTRS ( 'Plan' , sCurrentPlan, 'Year' ); 
sYear2 = ATTRS ( 'Plan' , sCurrentPlan, 'Year+1' );
sYear3 = ATTRS ( 'Plan' , sCurrentPlan, 'Year+2' );


#=====================================================
#
#    Create temp view by 

#   If temp view exists the delete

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

#   Check if subset exists

         If(SubSetExists(ThisDim, SubsetName) <> 0 );
            SubsetDestroy( tabdim( SourceCubeName, DimCount ), SubsetName );
         EndIf;

             If( ThisDim @= 'Plan');
               SubsetCreate ( ThisDim , SubsetName );
               SubsetElementInsert ( ThisDim , SubsetName , sCurrentPlan , 0 );
             ElseIf ( ThisDim @= 'mPayroll Plan' );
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
                                                     'pFilter' ,  'Year: ' | sYear1 | ' + ' | sYear2 | ' + ' | sYear3 | ' & Version: Budget & mPayroll Budget: ' | TargetMeasure1 | ' + ' | TargetMeasure2 | ' + ' | TargetMeasure3 | ' + ' | TargetMeasure4   );
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,72

#****Begin: Generated Statements***
#****End: Generated Statements****


#================================
#   Get Plan value from source cube


#IsCitizen
IsCitizen = ATTRS('Employee - Plan',vEmployeeBudget,'Nationality');

vPlanValue1 = CellGetS ( SourceCubeName,  sCurrentPlan , vOperationProgram, vEmployeeBudget, SourceMeasure1);
vPlanValue2 = CellGetN ( SourceCubeName,  sCurrentPlan , vOperationProgram , vEmployeeBudget , SourceMeasure2);
vPlanValue3 = CellGetN ( SourceCubeName,  sCurrentPlan , vOperationProgram , vEmployeeBudget , SourceMeasure3);
vPlanValue4 = CellGetN ( SourceCubeName,  sCurrentPlan , vOperationProgram , vEmployeeBudget , SourceMeasure4);





#   Write plan value to target cube

#=======================-----------  year1
IF(CellGetN('Payroll Budget Version Security', vOperationProgram, vEmployeeBudget , sYear1 , 'Budget' , 'Value')>0);
CellPutS ( vPlanValue1 , TargetCubeName , 'Budget' ,  sYear1 , vOperationProgram , vEmployeeBudget , TargetMeasure1 );

IF(IsCitizen @<>  'مواطن');
CellPutN ( vPlanValue2 , TargetCubeName , 'Budget' ,  sYear1 , vOperationProgram , vEmployeeBudget , TargetMeasure2 );
EndIf;

CellPutN ( vPlanValue3 , TargetCubeName , 'Budget' ,  sYear1 , vOperationProgram , vEmployeeBudget , TargetMeasure3 );
EndIf;

IF(CellGetN('Payroll Budget Version Security', vOperationProgram, vEmployeeBudget , sYear1 , 'Budget' , 'Value')>0);
CellPutN ( vPlanValue4 , TargetCubeName , 'Budget' ,  sYear1 , vOperationProgram , vEmployeeBudget , TargetMeasure4 );
EndIf;

#=======================-----------  year2

IF(CellGetN('Payroll Budget Version Security', vOperationProgram, vEmployeeBudget , sYear1 , 'Budget', 'Value')>0);
CellPutS ( vPlanValue1 , TargetCubeName , 'Budget' ,  sYear2 , vOperationProgram , vEmployeeBudget , TargetMeasure1 );

IF(IsCitizen @<>  'مواطن');
CellPutN ( vPlanValue2 , TargetCubeName , 'Budget' ,  sYear2 , vOperationProgram , vEmployeeBudget , TargetMeasure2 );
EndIf;

CellPutN ( vPlanValue3 , TargetCubeName , 'Budget' ,  sYear2 , vOperationProgram , vEmployeeBudget , TargetMeasure3 );
EndIf;

IF(CellGetN('Payroll Budget Version Security', vOperationProgram, vEmployeeBudget , sYear1 , 'Budget' , 'Value')>0);
CellPutN ( vPlanValue4 , TargetCubeName , 'Budget' ,  sYear2 , vOperationProgram , vEmployeeBudget , TargetMeasure4 );
EndIf;


#=======================-----------  year3

IF(CellGetN('Payroll Budget Version Security', vOperationProgram, vEmployeeBudget , sYear1 , 'Budget' , 'Value')>0);
CellPutS ( vPlanValue1 , TargetCubeName , 'Budget' ,  sYear3 , vOperationProgram , vEmployeeBudget , TargetMeasure1 );

IF(IsCitizen @<>  'مواطن');
CellPutN ( vPlanValue2 , TargetCubeName , 'Budget' ,  sYear3 , vOperationProgram , vEmployeeBudget , TargetMeasure2 );
EndIf;

CellPutN ( vPlanValue3 , TargetCubeName , 'Budget' ,  sYear3 , vOperationProgram , vEmployeeBudget , TargetMeasure3 );
EndIf;

IF(CellGetN('Payroll Budget Version Security', vOperationProgram, vEmployeeBudget , sYear1 , 'Budget' , 'Value')>0);
CellPutN ( vPlanValue4 , TargetCubeName , 'Budget' ,  sYear3 , vOperationProgram , vEmployeeBudget , TargetMeasure4 );
EndIf;

 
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
