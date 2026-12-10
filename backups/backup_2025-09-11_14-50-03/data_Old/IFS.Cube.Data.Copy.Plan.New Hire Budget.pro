601,100
602,"IFS.Cube.Data.Copy.Plan.New Hire Budget"
562,"VIEW"
586,"New Hire Plan"
585,"New Hire Plan"
564,
565,"ivcKGxijqak5Kxkj2UWdvDv;e@aU?x4W6BH<@W]NA?N`gQkxJu5nY>e4DxE8yuGI?WQgzcUOreAgdQ\yMt0oe^YOQ^f[C^Ih2sm_hViAW97ID[?k>oql6kHdA6Kxh\ZT7xMp6Oa_?=n[jTV8v087V_q>Kk3411KqYuR>CNwmGHey5Te>bIYswnu>pFO:kmelk5yn\=zx"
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
vEmployee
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
572,112

#****Begin: Generated Statements***
#****End: Generated Statements****


# Befor we start we will transfer the employees elements from Plan to budget

# Get Current Plan
  sCurrentPlan = CellGetS('cGeneral Settings', 'Current Plan', 'Value');

# Run copy employees process
   ExecuteProcess ('IFS.Dim.Element.Copy.New Employee - Budget', 'pPlan', sCurrentPlan);


# Turn off Log Changes
CubeName = 'New Hire Budget Version';
CubeSetLogChanges(CubeName, 0);


#====================================================
#
#  Define static variables to use in the process

      SourceCubeName = 'New Hire Plan';
      TargetCubeName = 'New Hire Budget Version';
      ViewName = 'zTempView';
      SubsetName = 'zTempSubset';


# Get  plan years
  sYear1 = ATTRS ( 'Plan' , sCurrentPlan, 'Year' ); 
  sYear2 = ATTRS ( 'Plan' , sCurrentPlan, 'Year+1' );
  sYear3 = ATTRS ( 'Plan' , sCurrentPlan, 'Year+2' );

#================================================================== 
#   If temp view not exists then create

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

#   if subset exists, Delete

         If(SubSetExists(ThisDim, SubsetName) <> 0 );
             SubsetDestroy(tabdim( SourceCubeName, DimCount ), SubsetName);
         EndIf;

             If ( ThisDim @= 'Plan' );
               SubsetCreate ( ThisDim , SubsetName );
               SubsetElementInsert ( ThisDim, SubsetName , sCurrentPlan, 0 );
             ElseIf ( ThisDim @= 'mNew Hire Plan' );
               SubsetCreate ( ThisDim , SubsetName );
               SubsetElementInsert ( ThisDim, SubsetName , 'Hiring Year' , 0);
               SubsetElementInsert ( ThisDim, SubsetName , 'Degree' , 0);
               SubsetElementInsert ( ThisDim, SubsetName , 'Nationality' , 0);
               SubsetElementInsert ( ThisDim, SubsetName , 'Position'  , 0);
               SubsetElementInsert ( ThisDim, SubsetName , 'Additional Basic' , 0);
               SubsetElementInsert ( ThisDim, SubsetName , 'Additional Supplementary', 0);
               SubsetElementInsert ( ThisDim, SubsetName , 'Citizens Children Allowance', 0);
               SubsetElementInsert ( ThisDim, SubsetName , 'Nature of work Allowance', 0);
               SubsetElementInsert ( ThisDim, SubsetName , 'Education level Allowance', 0);
               SubsetElementInsert ( ThisDim, SubsetName , 'Mobile Allowance' , 0);
               SubsetElementInsert ( ThisDim, SubsetName ,  'Other Allowances' , 0);
               SubsetElementInsert ( ThisDim, SubsetName , 'Pension contribution', 0);
               SubsetElementInsert ( ThisDim, SubsetName , 'Healthcare contribution' , 0);
#               SubsetElementInsert ( ThisDim, SubsetName , 'Pension contribution', 0);
             Else;

#    MDX retrun all leaf elements to skip consolidations          
               StringMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [' | ThisDim | '] )}, 0)}';

#    Create temp subset
               SubsetCreatebyMDX(SubsetName,StringMDX);
            EndIf;

#    Assign the subset to the temp view
         ViewSubsetAssign(SourceCubeName, ViewName, ThisDim , SubsetName);
         DimCount = DimCount + 1;

     End;

    ViewExtractSkipZeroesSet ( SourceCubeName , ViewName , 1);
    ViewExtractSkipCalcsSet   ( SourceCubeName , ViewName , 0);

    DatasourceCubeView = ViewName ;

#====================================================
# Zeroout target view:

 ReturnResult =  ExecuteProcess( 'Bedrock.Cube.Data.Clear' , 
                                                     'pCube' , TargetCubeName ,
                                                     'pView' , 'zZeroOut' , 
                                                     'pFilter' , 'Year: ' | sYear1 | ' + ' | sYear2 | ' + ' | sYear3
                                                     | ' & mNew Hire Budget: Degree + Nationality + Position + Additional Basic + Additional Supplementary + Citizens Children Allowance
                                                     + Nature of work Allowance + Education level Allowance + Mobile Allowance + Other Allowances +  Healthcare contribution
                                                     + ID renewal and Other ' | ' & Version: Budget ' );

573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,55

#****Begin: Generated Statements***
#****End: Generated Statements****


#================================
# This Process copy all the non-calculation elements from new employee hires plan to budget





#Get Year
vYear = CellGetS(SourceCubeName, vPlan, vProgram, vEmployee, 'Hiring Year');
# Get Plan Values 
vDegree = CellGetS(SourceCubeName, vPlan, vProgram, vEmployee, 'Degree' );
vNationality = CellGetS(SourceCubeName, vPlan, vProgram, vEmployee, 'Nationality' );
vPosition = CellGetS(SourceCubeName, vPlan, vProgram, vEmployee, 'Position' );
vAddtionalBasic = CellGetN(SourceCubeName, vPlan, vProgram, vEmployee, 'Additional Basic' );
vAdditionalSupp = CellGetN(SourceCubeName, vPlan, vProgram, vEmployee, 'Additional Supplementary' );
vCitzAllow = CellGetN(SourceCubeName, vPlan, vProgram, vEmployee, 'Citizens Children Allowance' );
vNatWorkAllow = CellGetN(SourceCubeName, vPlan, vProgram, vEmployee, 'Nature of work Allowance' );
vEduAllow = CellGetN(SourceCubeName, vPlan, vProgram, vEmployee, 'Education level Allowance' );
vMobileAllow = CellGetN(SourceCubeName, vPlan, vProgram, vEmployee, 'Mobile Allowance' );
vOtherAllow = CellGetN(SourceCubeName, vPlan, vProgram, vEmployee, 'Other Allowances' );
vPensionAllow = CellGetN(SourceCubeName, vPlan, vProgram, vEmployee, 'Pension contribution' );
vHealthAllow = CellGetN(SourceCubeName, vPlan, vProgram, vEmployee, 'Healthcare contribution' );
vIDRenewAllow = CellGetN(SourceCubeName, vPlan, vProgram, vEmployee, 'ID renewal and Other' );

 #===============================
#   Write Plan value in Budget cube for the corresponding year


IF(CellGetN('New Hire Budget Version Security',vProgram,vEmployee,vYear, 'Budget' , 'Value')=1);
If ( vYear @<> '' );
        CellPutS(vDegree, TargetCubeName, vProgram, vEmployee, vYear, 'Budget' , 'Degree');
        CellPutS(vNationality, TargetCubeName, vProgram, vEmployee, vYear, 'Budget' , 'Nationality');
        CellPutS(vPosition, TargetCubeName, vProgram, vEmployee, vYear, 'Budget' , 'Position');
        CellPutN(vAddtionalBasic, TargetCubeName, vProgram, vEmployee, vYear, 'Budget' , 'Additional Basic');
        CellPutN(vAdditionalSupp, TargetCubeName, vProgram, vEmployee, vYear, 'Budget' , 'Additional Supplementary');
        CellPutN(vNatWorkAllow, TargetCubeName, vProgram, vEmployee, vYear, 'Budget' , 'Nature of work Allowance');
        CellPutN(vEduAllow, TargetCubeName, vProgram, vEmployee, vYear, 'Budget' , 'Education level Allowance');
        CellPutN(vMobileAllow, TargetCubeName, vProgram, vEmployee, vYear, 'Budget' , 'Mobile Allowance');
        CellPutN(vOtherAllow, TargetCubeName, vProgram, vEmployee, vYear, 'Budget' , 'Other Allowances');
        CellPutN(vHealthAllow, TargetCubeName, vProgram, vEmployee, vYear, 'Budget' , 'Healthcare contribution');
        If ( vNationality @= 'وافد' );
           CellPutN(vIDRenewAllow, TargetCubeName, vProgram, vEmployee, vYear, 'Budget' , 'ID renewal and Other');
        Else;
           CellPutN(vCitzAllow, TargetCubeName, vProgram, vEmployee, vYear, 'Budget' , 'Citizens Children Allowance');
           CellPutN(vPensionAllow, TargetCubeName, vProgram, vEmployee, vYear, 'Budget' , 'Pension contribution');
        EndIf;
EndIf;
EndIf;


575,21

#****Begin: Generated Statements***
#****End: Generated Statements****

#================================
#   Cleanup temp view


  ViewDestroy(SourceCubeName, ViewName);

     DimCount = 1;
  #Loop through all dimensions of the cube
     While ( TabDim( SourceCubeName, DimCount ) @<> '');
            SubsetDestroy(tabdim( SourceCubeName, DimCount ), SubsetName);
            DimCount  = DimCount  + 1;
     End;

#================================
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
