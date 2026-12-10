601,100
602,"IFS.Cube.Data.Copy.Actual.Expenses Plan"
562,"VIEW"
586,"Expenses Allocation"
585,"Expenses Allocation"
564,
565,"k3IU6TW>WykarS6sc1cVmSf6^DJZL99hzqurr19`xL6@bCTpO9a5]y\F4`^TTvh]uZqUzv00N\ByaZYV[cirJBH`qZPwjpa5@bMp1^PCGa3mmMnJXsrZmLl1SKHj3crWfR`sd<QMI4AwWls7;sdfrkEihkv\tO>=GtDSa_PS^_5<Ydl@9VHbwwh60LPKd=PDx3L^[va<"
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
572,105

#****Begin: Generated Statements***
#****End: Generated Statements****


#====================================================
#
#           Define static variables to use in the process

      SourceCubeName = 'Expenses Allocation';
      TargetCubeName = 'Expenses Plan';
       ViewName = 'zTempView';
      SubsetName = 'zTempSubset';

#===============================
# Turn Logging off

     CubeSetLogChanges(TargetCubeName, 0);


#================================================================== 
#
#  Loop on source cube dimensions and create temp subsets 
#

#   If temp view not exists then create

      If( ViewExists( SourceCubeName, ViewName) <> 0);
            ViewDestroy(SourceCubeName, ViewName);
      EndIf;

#  Create temp view
           ViewCreate( SourceCubeName, ViewName) ;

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

#=====================================================

    ViewExtractSkipZeroesSet ( SourceCubeName , ViewName , 1);
    ViewExtractSkipCalcsSet   ( SourceCubeName , ViewName , 0);

    DatasourceCubeView = ViewName ;

#=============================
#  Prepare source year as text element

 sYear = ATTRS( 'Plan' , pPlan , 'Year');

 nYear = StringToNumberEx ( sYear , '' , '' );
 nPreYear1 = nYear - 1;
 nPreYear2 = nYear - 2;
 nPreYear3 = nYear - 3; 

 sPreYear1 = NumberToString( nPreYear1 );
 sPreYear2 = NumberToString( nPreYear2 );
 sPreYear3 = NumberToString( nPreYear3 );
#===============================

#====================================================
# Zeroout target view:

 ReturnResult =  ExecuteProcess( 'Bedrock.Cube.Data.Clear' , 
                                                     'pCube' , 'Expenses Plan' ,
                                                     'pView' , 'zZeroOut' , 
                                                     'pFilter' , 'Plan: ' | pPlan | '& mExpenses Plan: Actual Value + Actual-1 + Actual-2 + Actual-3');
                                                     



573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,32

#****Begin: Generated Statements***
#****End: Generated Statements****


#================================
#   Get values from source cube

 nYearValue    = CellGetN(SourceCubeName, vProgram, vAccount , sYear, 'Total Year' , 'Actual',  'Cash', 'Adjustment');

#===========
# Calculate estimated value of the full year to current year
# Calculate average value for the month and multiby by 12
# Number of months will be found in Control cube

 sMonth = CellGetS( 'cGeneral Settings', 'Last Actual Month' , 'Value' );
 nMonth = ATTRN ('Month' ,  DimensionElementPrincipalName( 'Month' , sMonth ) , 'MonthNumber' );

 nEstimatedYearValue = ( nYearValue \ nMonth ) * 12 ;

 nPreYearValue1 = CellGetN(SourceCubeName, vProgram, vAccount, sPreYear1 , 'Total Year' , 'Actual', 'Cash', 'Adjustment');
 nPreYearValue2 = CellGetN(SourceCubeName, vProgram, vAccount, sPreYear2 , 'Total Year' , 'Actual', 'Cash', 'Adjustment');
 nPreYearValue3 = CellGetN(SourceCubeName, vProgram, vAccount, sPreYear3 , 'Total Year' , 'Actual', 'Cash', 'Adjustment');

 #===============================
#   Write Actual value to target cube

CellPutN (  nEstimatedYearValue ,TargetCubeName , pPlan , vProgram, vAccount , 'Actual Value' );
CellPutN (  nPreYearValue1  ,TargetCubeName , pPlan , vProgram, vAccount , 'Actual-1' );
CellPutN (  nPreYearValue2  ,TargetCubeName , pPlan , vProgram, vAccount , 'Actual-2' );
CellPutN (  nPreYearValue3  ,TargetCubeName , pPlan , vProgram, vAccount , 'Actual-3' );

575,23

#****Begin: Generated Statements***
#****End: Generated Statements****


#===============================
# Turn Logging on

     CubeSetLogChanges ( TargetCubeName, 1 );

#================================
#   Cleanup temp view

  ViewDestroy(SourceCubeName, ViewName);

     DimCount = 1;
#===   Loop through all dimensions of the cube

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
