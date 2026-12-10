601,100
602,"Lauren.Cube.Data.Copy.Actual-1.Expenses Budget"
562,"VIEW"
586,"Expenses Allocation"
585,"Expenses Allocation"
564,
565,"jv5WZq3pMIaWqehJ[>8W5D4u4lhNj6QKv[I@Lb>`5u5e356[^iCZW43`uFT]7?r9Nmzp:_0On>B`1^ZLn^0Ao3M>sncPj_<8n6R?M\f?rzrLmKA1K0w\G_kvfB=^A0z@Vue=nKO]ckiY=b]BTAZoUl0\43adJsEwX:pGf[wqot`44p6CkZ;BMiNp5c2N0i@SS<lSjv@h"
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
pYear
561,1
2
590,1
pYear,"2020"
637,1
pYear,"Actual year source"
577,9
vProgram
vAccount
vYear
vMonth
vVersion
vAllocationType
NVALUE
SVALUE
VALUE_IS_STRING
578,9
2
2
2
2
2
2
1
2
1
579,9
1
2
3
4
5
6
0
0
0
580,9
0
0
0
0
0
0
0
0
0
581,9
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
IgnoredInputVarName=vMesureVarType=32ColType=1165
IgnoredInputVarName=ValueVarType=33ColType=1165
603,0
572,102

#****Begin: Generated Statements***
#****End: Generated Statements****



# Turn off Log Changes

  CubeName = 'Expenses Budget';

  #OriginalLog= CubeGetLogChanges(CubeName);
  CubeSetLogChanges(CubeName, 0);


#====================================================
#
#           Define static variables to use in the process

      SourceCubeName = 'Expenses Allocation';
      TargetCubeName = 'Expenses Budget';
      ViewName = 'zTempView';
      SubsetName = 'zTempSubset';

      TargetMeasure = 'Actual Value';

      sBudgetYear = CellGetS('cGeneral Settings', 'Current Budget', 'Value');

#=====================================================
#
#    Create temp view 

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

#    if subset exists, Delete

       If(SubSetExists(ThisDim, SubsetName) <> 0 );
               SubsetDestroy(tabdim( SourceCubeName, DimCount ), SubsetName);
       EndIf;        

             If( ThisDim @= 'Month');
               SubsetCreate ( ThisDim , SubsetName );
               SubsetElementInsert ( ThisDim , SubsetName , 'Total Year' , 0 );
             ElseIf ( ThisDim @= 'Version' );
               SubsetCreate ( ThisDim , SubsetName );
               SubsetElementInsert ( ThisDim, SubsetName , 'Actual' , 0 );
             ElseIf ( ThisDim @= 'Year' );
               SubsetCreate ( ThisDim , SubsetName );
               SubsetElementInsert ( ThisDim, SubsetName , pYear , 0 );
             ElseIf ( ThisDim @= 'AllocationType' );
               SubsetCreate ( ThisDim , SubsetName );
               SubsetElementInsert ( ThisDim, SubsetName , 'Cash' , 0 );
             ElseIf ( ThisDim @= 'mExpenses Allocation' );
               SubsetCreate ( ThisDim , SubsetName );
               SubsetElementInsert ( ThisDim, SubsetName , 'Adjustment' , 0);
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

    ViewExtractSkipZeroesSet ( SourceCubeName , ViewName , 1);
    ViewExtractSkipCalcsSet   ( SourceCubeName , ViewName , 0);

    DatasourceCubeView = ViewName ;

#====================================================
# Zeroout target view:

# ReturnResult =  ExecuteProcess( 'Bedrock.Cube.Data.Clear' , 
 #                                                    'pCube' , 'Expenses Budget' ,
  #                                                   'pView' , 'zZeroOut' , 
   #                                                  'pFilter' , 'Year: ' | sBudgetYear | ' & Version: Budget & mExpenses Budget: Actual Value');



573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,19

#****Begin: Generated Statements***
#****End: Generated Statements****


#================================
#   Get Actual value from source cube

 vActualValue = CellGetN( SourceCubeName , vProgram , vAccount , pYear , 'Total Year' , 'Actual', 'Cash', 'Adjustment' );


#===============================
#   Write Actual value to target cube

 CellPutN ( vActualValue , TargetCubeName, vProgram , vAccount , sBudgetYear , 'Budget' , 'Actual-1' );




575,20

#****Begin: Generated Statements***
#****End: Generated Statements****

#================================
#   Cleanup temp view

  ViewDestroy(SourceCubeName, ViewName);

     DimCount = 1;
  #Loop through all dimensions of the cube
     While ( TabDim( SourceCubeName, DimCount ) @<> '' );
            SubsetDestroy(tabdim( SourceCubeName, DimCount ), SubsetName);
            DimCount  = DimCount  + 1;
     End;

#================================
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
