601,100
602,"Lauren_Budget_Version_Transfer_New_Hire_Allocation"
562,"VIEW"
586,"New Hire Allocation Version"
585,"New Hire Allocation Version"
564,
565,"xGi8ng]^7KeiBDLq`Gzy=srWaYCbl]I^Q[]m:wWH?wb9h7cvlI96G<sF<L8cz97mJBR3xFtzeKa:EpLcHLNuJTKiY]wj=cUb>Y1FjyP;RJU8_Q:Y\3LSfODG^LMtAB=3gjForJP170O>tGj;]uktEuAii6?;aza^i;h`N:6?Y;iMVi=W>Ix7qe\D2JpOapkagn<u2aYh"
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
570,_Temp_Data_Transfer
571,
569,0
592,0
599,1000
560,2
pSourceVersion
pSuffix
561,2
2
2
590,2
pSourceVersion,""
pSuffix,""
637,2
pSourceVersion,""
pSuffix,""
577,10
vProgram
vEmployee
vMonth
vYear
vVersion
vMeasure
Value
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
1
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
VarType=33ColType=827
603,0
572,89

#****Begin: Generated Statements***
#****End: Generated Statements****


vElement = pSourceVersion | ' - ' |  pSuffix;



#### DIMENSIONS ####

vVersion = 'Version';
vOperationPrg = 'Operation Program';
vEmployee = 'New Employee - Budget';
vYear = 'Year';
vMonth = 'Month';
vPayrollMeasure = 'mNew Hire Allocation';

#DIMENSIONELEMENTINSERTDIRECT(vVersion,' ', vElement ,'N');

#### SOURCE SUBSETS ####

vSrcVersionSub = 'SrcVersion';

IF( SUBSETEXISTS ( vVersion, vSrcVersionSub ) = 1);
     Subsetdeleteallelements( vVersion, vSrcVersionSub );
Else;
     SUBSETCREATE ( vVersion, vSrcVersionSub );
ENDIF;
SUBSETELEMENTINSERT ( vVersion, vSrcVersionSub , pSourceVersion, 1 );


#vElement = pSourceVersion | ' - ' |  pSuffix;

#DIMENSIONELEMENTINSERT('Version',' ', vElement ,'N');

#### TARGET SUBSETS ####

vTrgVersionSub = 'TrgVersion';

IF( SUBSETEXISTS ( vVersion, vTrgVersionSub ) = 1);
     Subsetdeleteallelements( vVersion, vTrgVersionSub );
Else;
     SUBSETCREATE ( vVersion, vTrgVersionSub );
ENDIF;
SUBSETELEMENTINSERT ( vVersion, vTrgVersionSub , vElement , 1);


#### CUBE NAMES ####

vSrcCubeName = 'New Hire Allocation Version';
vTrgCubeName  = 'New Hire Allocation Version';

#### VIEW NAMES ####

vSrcViewName = 'SourceVersion';
vTrgViewName  = 'Target Version';

##### SOURCE VIEW ####

IF( VIEWEXISTS ( vSrcCubeName, vSrcViewName ) = 1);
     VIEWDESTROY( vSrcCubeName, vSrcViewName );
ENDIF;
    VIEWCREATE ( vSrcCubeName, vSrcViewName );


VIEWSUBSETASSIGN (  vSrcCubeName, vSrcViewName, vVersion, vSrcVersionSub  );
VIEWSUBSETASSIGN (  vSrcCubeName, vSrcViewName, vOperationPrg, 'Leaf Level'  );
VIEWSUBSETASSIGN (  vSrcCubeName, vSrcViewName, vEmployee, 'Employees'  );
VIEWSUBSETASSIGN (  vSrcCubeName, vSrcViewName, vYear, 'Default'  );
VIEWSUBSETASSIGN (  vSrcCubeName, vSrcViewName, vMonth, 'Leaf Level Months'  );
VIEWSUBSETASSIGN (  vSrcCubeName, vSrcViewName, vPayrollMeasure, 'Measures'  );


#### TARGET VIEW ####

IF( VIEWEXISTS ( vTrgCubeName, vTrgViewName ) = 1);
     VIEWDESTROY( vTrgCubeName, vTrgViewName );
ENDIF;
     VIEWCREATE ( vTrgCubeName, vTrgViewName );


VIEWSUBSETASSIGN (  vTrgCubeName, vTrgViewName, vVersion, vTrgVersionSub  );
VIEWSUBSETASSIGN (  vTrgCubeName, vTrgViewName, vOperationPrg, 'Leaf Level'  );
VIEWSUBSETASSIGN (  vTrgCubeName, vTrgViewName, vEmployee, 'Employees'  );
VIEWSUBSETASSIGN (  vTrgCubeName, vTrgViewName, vYear, 'Default'  );
VIEWSUBSETASSIGN (  vTrgCubeName, vTrgViewName, vMonth, 'Leaf Level Months'  );
VIEWSUBSETASSIGN (  vTrgCubeName, vTrgViewName, vPayrollMeasure, 'Measures'  );

573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,13

#****Begin: Generated Statements***
#****End: Generated Statements****


vData = CELLGETN (  vSrcCubeName, vProgram, vEmployee, vMonth, vYear, pSourceVersion, vMeasure );


IF ( CellIsUpdateable( vTrgCubeName, vProgram, vEmployee, vMonth, vYear, pSourceVersion | ' - ' |  pSuffix, vMeasure)  = 1);

 CELLPUTN ( vData, vTrgCubeName, vProgram, vEmployee, vMonth, vYear, pSourceVersion | ' - ' |  pSuffix, vMeasure );

ENDIF;
575,3

#****Begin: Generated Statements***
#****End: Generated Statements****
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
