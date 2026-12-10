601,100
602,"IFS.Cube.Copy.Assets Plan"
562,"VIEW"
586,"Assets Plan"
585,"Assets Plan"
564,
565,"uYbjFDNx1WI3]\Vbcj`=Qaf1@SOhf\I3n8PG>ue8;mUxo0:onces>PXCvgUsGrXPDkyvPL1EBSL2pYY3o5hwDmNvhHUh[i6z=`nbkHMwf:JPSaF<kdbHj1WZ?8MaGPP]rOvGtk[l[Wg\u4P=W\QDauHv_4kx4_7M1zk06ZoSJsp3ID3<Pu97ECT^a\b]NsvwizJ^DiI0"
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
577,8
vPlan
vProgram
vAccount
vMeasure
Value
NVALUE
SVALUE
VALUE_IS_STRING
578,8
2
2
2
2
2
1
2
1
579,8
1
2
3
4
5
0
0
0
580,8
0
0
0
0
0
0
0
0
581,8
0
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
VarType=32ColType=827
603,0
572,125

#****Begin: Generated Statements***
#****End: Generated Statements****





#====================================================
#
#           Define static variables to use in the process

      SourceCubeName = 'Assets Plan';
      TargetCubeName = 'Assets Budget';
      ViewName = 'zTempView';
      SubsetName = 'zTempSubset';



#=========================== 
#
#   Turn off Log Changes

CubeSetLogChanges(TargetCubeName, 0);



#================================================================== 
#
#  Loop on source cube dimensions and create temp subsets 
#

     DimCount = 1;

#   Loop through all dimensions of the cube

     While ( TabDim( SourceCubeName, DimCount) @<> '' );
         ThisDim = TabDim( SourceCubeName, DimCount );

#   Check if subset exists drop it
         If ( SubSetExists(ThisDim, SubsetName) <> 0 );
             SubsetDestroy(tabdim( SourceCubeName, DimCount ), SubsetName);
         EndIf;


         If ( ThisDim @= 'mAssets Plan' );
               SubsetCreate ( ThisDim , SubsetName );
               SubsetElementInsert ( ThisDim, SubsetName , 'Reason', 0);
               SubsetElementInsert ( ThisDim, SubsetName , 'Asset Description and reason' , 0);
               SubsetElementInsert ( ThisDim, SubsetName , 'Purchase Date' , 0);
               SubsetElementInsert ( ThisDim, SubsetName , 'Qty' , 0);
               SubsetElementInsert ( ThisDim, SubsetName , 'Unit Price' , 0);
               SubsetElementInsert ( ThisDim, SubsetName , 'Total Price' , 0);
         Else;
#    MDX retrun all leaf elements to skip consolidations
          
               StringMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [' | ThisDim | '] )}, 0)}';

#    Create temp subset
                SubsetCreatebyMDX(SubsetName,StringMDX);
         EndIf;

         DimCount = DimCount + 1;

     End;
#=====================================================
#
#    Create temp view by 

#   If temp view exists the delete

      If( ViewExists( SourceCubeName, ViewName) <>  0);
            ViewDestroy(SourceCubeName, ViewName);        
      Endif;

#  Create temp view
            ViewCreate( SourceCubeName, ViewName) ;

  DimCount  = 1;

#  Loop through all dimensions of the cube

    While ( TabDim( SourceCubeName, DimCount ) @<> '');
       ViewSubsetAssign(SourceCubeName, ViewName, TabDim( SourceCubeName, DimCount ), SubsetName);
       DimCount  = DimCount  + 1;
    End;
    
    ViewExtractSkipZeroesSet ( SourceCubeName, ViewName, 1);
#======================================================
#
#     Set data source type and data source view

    ViewExtractSkipZeroesSet ( SourceCubeName , ViewName , 1);
    ViewExtractSkipCalcsSet   ( SourceCubeName , ViewName , 0);

    DatasourceCubeView = ViewName ;

#====================================================
# Zeroout target view:


# Get Current Plan
sCurrentPlan = CellGetS('cGeneral Settings', 'Current Plan', 'Value');

# Get Plan Years
sYear1 = ATTRS ( 'Plan' , sCurrentPlan, 'Year' ); 
sYear2 = ATTRS ( 'Plan' , sCurrentPlan, 'Year+1' );
sYear3 = ATTRS ( 'Plan' , sCurrentPlan, 'Year+2' );


 ReturnResult =  ExecuteProcess( 'Bedrock.Cube.Data.Clear' , 
                                                     'pCube' , TargetCubeName ,
                                                     'pView' , 'zZeroOut' , 
                                                     'pFilter' , 'Year: ' | sYear1 | ' + ' | sYear2 | ' + ' | sYear3 | ' &Version: Budget & mAssets Budget: Requirement Type + Asset Description and reason 
                                                                    + Purchase Month + Quantity + Unit Price + Plan' );










573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,30

#****Begin: Generated Statements***
#****End: Generated Statements****


IF( vPlan @= sYear1 % vPlan @= sYear2 % vPlan @= sYear3);

#================================
#   Get Plan value from source cube

vReason = CellGetS ( SourceCubeName,  vPlan, vProgram, vAccount, 'Reason' );
 vDescription = CellGetS ( SourceCubeName,  vPlan, vProgram, vAccount, 'Asset Description and reason' );
 vPurchaseDate = CellGetS ( SourceCubeName,  vPlan, vProgram, vAccount, 'Purchase Date' );
 vQty = CellGetN ( SourceCubeName,  vPlan, vProgram, vAccount, 'Qty' );
 vUnitPrice = CellGetN ( SourceCubeName,  vPlan, vProgram, vAccount, 'Unit Price' );
 vPlanValue = CellGetN ( SourceCubeName,  vPlan, vProgram, vAccount, 'Total Price' );


 #===============================
#   Writeplan value to target cube

CellPutS ( vReason , TargetCubeName , vProgram, vAccount,   vPlan, 'Budget' , 'Requirement Type' );
CellPutS ( vDescription , TargetCubeName , vProgram, vAccount,   vPlan, 'Budget' , 'Asset Description and reason' );
CellPutS ( vPurchaseDate , TargetCubeName , vProgram, vAccount,   vPlan, 'Budget' , 'Purchase Month' );
CellPutN ( vQty , TargetCubeName , vProgram, vAccount,   vPlan, 'Budget' , 'Quantity' );
CellPutN ( vUnitPrice , TargetCubeName , vProgram, vAccount,   vPlan, 'Budget' , 'Unit Price' );
CellPutN ( vPlanValue , TargetCubeName , vProgram, vAccount,   vPlan, 'Budget' , 'Plan' );


ENDIF;
575,20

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
