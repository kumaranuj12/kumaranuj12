601,100
602,"IFS.Dim.Element.Copy.New Employee - Budget"
562,"VIEW"
586,"New Hire Plan"
585,"New Hire Plan"
564,
565,"hIs]\g`<aD0QONhRCvPfWZsAKnE9ZqRJvGTH6Ys1oMWEQibOgdV\udX[VW_3>_i_WZ^?0R_dH0xOzbvZT@chQ6HaXD]nDvo6pq20j`k7v_4OCQd6;9?<4wCuLX^zK8g=6z?EqF7Btwv:k\\ml?9QTVG]7CgQtNlV[W5zSxv7xwduU[_2;>UD;vwx6oAhlVj1?SoBTS8Y"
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
567,"	"
588,"."
589,","
568,""""
570,zTemp
571,
569,1
592,0
599,1000
560,1
pPlan
561,1
2
590,1
pPlan,"Plan 2019"
637,1
pPlan,""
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
IgnoredInputVarName=vHiringYearVarType=32ColType=1165
IgnoredInputVarName=ValueVarType=32ColType=1165
603,0
572,78

#****Begin: Generated Statements***
#****End: Generated Statements****



#===============

# Turn off Log Changes

CubeName = 'New Hire Budget Version Security' ;
#OriginalLog= CubeGetLogChanges(CubeName);
CubeSetLogChanges(CubeName, 0);


#====================================================
SourceCubeName = 'New Hire Plan';
#====================================================
#
#Define static variables to use in the process
 
     ViewName = 'zTempView';
      SubsetName = 'zTempSubset';


#  Create temp view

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

#   if subset exists, Delete

         If(SubSetExists(ThisDim, SubsetName) <> 0 );
             SubsetDestroy(tabdim( SourceCubeName, DimCount ), SubsetName);
         EndIf;

             If ( ThisDim @= 'Plan' );
               SubsetCreate ( ThisDim , SubsetName );
               SubsetElementInsert ( ThisDim, SubsetName , pPlan , 0 );
             ElseIf ( ThisDim @= 'mOther Payroll Allocation' );
               SubsetCreate ( ThisDim , SubsetName );
               SubsetElementInsert ( ThisDim, SubsetName , 'Hiring Year' , 0);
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
573,5

#****Begin: Generated Statements***
#****End: Generated Statements****


574,55

#****Begin: Generated Statements***
#****End: Generated Statements****


#==========================Add elemtns from Plan to Budget====================================================

dimRef='New Employee - Budget';


#================================================================
# 1- Insert the Employee into the dim

If ( DIMIX (  dimRef, vEmployee ) = 0 );
       returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Element.Create', 
                                                           'pDimension', dimRef,
                                                           'pElement', vEmployee,
                                                           'pElementType', 'N',
                                                           'pDebug', 0);


											   
#================================================================
# 2- add the newly inserted element under its parent														   

#Get Element parent from the source dim
       sGoal = ELPAR('New Employee - Plan', vEmployee, 1);

#Add employee to its parent		   
       returnResult = EXECUTEPROCESS( 'Bedrock.Dim.Element.Component.Add', 
                                                           'pDimension', dimRef,
                                                           'pParent', sGoal,
                                                           'pElement', vEmployee ,
                                                           'pWeight', 1 ,
                                                           'pDebug', 0);

#======================================================================
# 3- add the newly inserted to the spricity cube

#Get department element name from alias
#Program= DimensionElementPrincipalName( 'Operation Program', vProgram);


#Get the current plan
#sCurrentYear = CellGetS('cGeneral Settings', 'Current Budget', 'Value') ;

    sYear = CellGetS('New Hire Plan', vPlan, vProgram, vEmployee, 'Hiring Year');

    If ( sYear @<> '' );
          CellPutN(1, CubeName, vProgram, vEmployee, sYear, 'Budget' , 'Value');
    EndIf;

EndIf;

 
575,22

#****Begin: Generated Statements***
#****End: Generated Statements****


#=================================
# Return the Log Change Value to the one Before the Process

CubeSetLogChanges(CubeName, 1);


#=================================
#   Cleanup temp view

     ViewDestroy(SourceCubeName, ViewName);

     DimCount = 1;
#Loop through all dimensions of the cube
     While ( TabDim( SourceCubeName, DimCount ) @<> '');
           SubsetDestroy(tabdim( SourceCubeName, DimCount ), SubsetName);
            DimCount  = DimCount  + 1;
     End;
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
