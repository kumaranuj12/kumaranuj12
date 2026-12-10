601,100
602,"IFS.Cube.Data.Copy.Actual.Other Payroll Plan"
562,"VIEW"
586,"Other Payroll Allocation"
585,"Other Payroll Allocation"
564,
565,"vNqc?0mNUe]9aoimtVLpBIax7<7okGh<QGbZr=syWLCyV>EHC7Pfo<`8NidS08iu6KrdCckh<Bo4U:S?eQw`RVC]Ap1U8SZA1zuvKN;hm>isUJ=2MmEI03s8`2e:2IQ1s3<NqPCm]Wf;9Rv4:zjtO3Dn9w_:UK1h9WdOH`:Sn_pKVXez;^fkR=z6t[NVzgea0leNSVg<"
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
577,10
vProgram
vAccount
vYear
vMonth
vVersion
vAllocation
vMeasure
NVALUE
SVALUE
VALUE_IS_STRING
578,10
2
2
2
2
2
2
2
1
2
1
579,10
1
2
3
4
5
6
7
0
0
0
580,10
0
0
0
0
0
0
0
0
0
0
581,10
0
0
0
0
0
0
0
0
0
0
582,7
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,111

#****Begin: Generated Statements***
#****End: Generated Statements****




# Turn off Log Changes
CubeName = 'Other Payroll Plan';

#OriginalLog= CubeGetLogChanges(CubeName );
CubeSetLogChanges(CubeName, 0);


#====================================================
#
#           Define static variables to use in the process

      SourceCubeName = 'Other Payroll Allocation';
      TargetCubeName = 'Other Payroll Plan';
       ViewName = 'zTempView';
      SubsetName = 'zTempSubset';

#===============================

#=============================
#  Prepare source year as text element

 sYear = ATTRS( 'Plan' , pPlan , 'Year-1');


 nYear = StringToNumberEx ( sYear , '' , '' );

 nPreYear1 = nYear - 1;
 nPreYear2 = nYear - 2;
 nPreYear3 = nYear - 3; 

 sPreYear1 = NumberToString( nPreYear1 );
 sPreYear2 = NumberToString( nPreYear2 );
 sPreYear3 = NumberToString( nPreYear3 );

#================================================================== 
#
#  Loop on source cube dimensions and create temp subsets 
#

#   If temp view not exists then create

If( ViewExists( SourceCubeName, ViewName) = 0);
#  Create temp view
           ViewCreate( SourceCubeName, ViewName) ;

     DimCount = 1;

#   Loop through all dimensions of the cube

     While ( TabDim( SourceCubeName, DimCount) @<> '' );
         ThisDim = TabDim( SourceCubeName, DimCount );

#   Check if subset exists

       If(SubSetExists(ThisDim, SubsetName) = 0 );

             If( ThisDim @= 'Month');
               SubsetCreate ( ThisDim , SubsetName );
               SubsetElementInsert ( ThisDim , SubsetName , 'Total Year' , 0 );
             ElseIf( ThisDim @= 'Year' );
               SubsetCreate ( ThisDim , SubsetName );
               SubsetElementInsert ( ThisDim , SubsetName , sYear , 0 );
               SubsetElementInsert ( ThisDim , SubsetName , sPreYear1 , 0 );
               SubsetElementInsert ( ThisDim , SubsetName , sPreYear2 , 0 );
               SubsetElementInsert ( ThisDim , SubsetName , sPreYear3 , 0 );
             ElseIf ( ThisDim @= 'Version' );
               SubsetCreate ( ThisDim , SubsetName );
               SubsetElementInsert ( ThisDim, SubsetName , 'Actual' , 0 );
             ElseIf ( ThisDim @= 'AllocationType' );
               SubsetCreate ( ThisDim , SubsetName );
               SubsetElementInsert ( ThisDim, SubsetName , 'Cash' , 0 );
             ElseIf ( ThisDim @= 'mOther Payroll Allocation' );
               SubsetCreate ( ThisDim , SubsetName );
               SubsetElementInsert ( ThisDim, SubsetName , 'Adjustment' , 0);
             Else;
#    MDX retrun all leaf elements to skip consolidations          
               StringMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [' | ThisDim | '] )}, 0)}';
#    Create temp subset
                SubsetCreatebyMDX( SubsetName, StringMDX);
            EndIf;
        EndIf;

#    Assign the subset to the temp view
         ViewSubsetAssign(SourceCubeName, ViewName, TabDim( SourceCubeName, DimCount ), SubsetName);
         DimCount = DimCount + 1;

     End;

EndIf;
#=====================================================
#
#     Set data source type and data source view

    ViewExtractSkipZeroesSet ( SourceCubeName , ViewName , 1);
    ViewExtractSkipCalcsSet   ( SourceCubeName , ViewName , 0);

    DatasourceCubeview = ViewName ;

#=======================================================
#Clear All data inside target Data set (Actual -> Actual-3)

ExecuteProcess( 'Bedrock.Cube.Data.Clear',   'pCube' , CubeName, 'pView' , 'TempViewZero' , 'pFilter' , 'Plan: '  | pPlan |  ' & mOther Payroll Plan : Actual Value + Actual-1 + Actual-2 + Actual-3');


573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,39

#****Begin: Generated Statements***
#****End: Generated Statements****



#================================
#   Get values from source cube

If(  vYear @=  sYear);

 sMonth = CellGetS( 'cGeneral Settings', 'Last Actual Month' , 'Value' );
 nMonth = ATTRN ('Month' ,  DimensionElementPrincipalName( 'Month' , sMonth ) , 'MonthNumber' );

nYearValue    = CellGetN(SourceCubeName,  vProgram, vAccount, sYear , 'Total Year', 'Actual' , 'Cash' , 'Adjustment' );
nEstimatedYearValue = (  nYearValue \ nMonth ) * 12 ;
CellPutN (  nEstimatedYearValue ,TargetCubeName , pPlan , vProgram, vAccount , 'Actual Value' );

elseif  (vYear @= sPreYear1);

 nPreYearValue1 = CellGetN(SourceCubeName,  vProgram, vAccount, sYear , 'Total Year', 'Actual' , 'Cash' , 'Adjustment' );
CellPutN (  nPreYearValue1  ,TargetCubeName , pPlan , vProgram, vAccount , 'Actual-1' );



elseif (  vYear @= sPreYear2);

 nPreYearValue2 = CellGetN(SourceCubeName,  vProgram, vAccount, sYear , 'Total Year', 'Actual' , 'Cash' , 'Adjustment' );
CellPutN (  nPreYearValue2  ,TargetCubeName , pPlan , vProgram, vAccount , 'Actual-2' );



elseif ( vYear @= sPreYear3 );

 nPreYearValue3 = CellGetN(SourceCubeName,  vProgram, vAccount, sYear , 'Total Year', 'Actual' , 'Cash' , 'Adjustment' );
CellPutN (  nPreYearValue3  ,TargetCubeName , pPlan , vProgram, vAccount , 'Actual-3' );

endif;

575,24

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
