601,100
602,"IFS.GoLive.Payroll"
562,"NULL"
586,
585,
564,
565,"i1aw<Nciiac?L;tyLUW>_14omvf]xn\TxfPMni3yGm^RgdC_Q4uHCoR@;5fmGvuSoHF4ddpnVXYeoFk_LUW5PraliwGb?xFxtTnKCE[Ff7maB[ZgWjyW00y_s^ts2PepN>6n]GtNQHG4ik[R`j]Ss5fR_o3cmu]ZTqX]A[\21nIA3kN?z]tJfAE4X<1oYw>[77cBVBli"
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
570,
571,
569,0
592,0
599,1000
560,0
561,0
590,0
637,0
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,150

#****Begin: Generated Statements***
#****End: Generated Statements****


#======================================================
# Process used to zero out the cubes and load actuals before go live

sY     = '2018' ;
sYp1 = '2017' ; 
sYp2 = '2016' ;
sYp3 = '2015' ;
sPlan = 'Plan 2019';

#=====================================
# Payroll Module Plan / Budget

#======================================================
# Zero Out all HR cubes

#  CubeClearData ( 'New Hire Allocation' );
  
#  CubeClearData ( 'New Hire Budget');

#  CubeClearData ( 'New Hire Budget Security');

#  CubeClearData ( 'New Hire Plan' );

#  CubeClearData ( 'New Hire Plan Security' );

#  CubeClearData ( 'Other Payroll Allocation' );

#  CubeClearData ( 'Other Payroll Budget' );

#  CubeClearData ( 'Other Payroll Plan' );

#  CubeClearData ( 'Other Payroll Security' );

#  CubeClearData ( 'Payroll Actual' );

#  CubeClearData ( 'Payroll Allocation' );

#  CubeClearData ( 'Payroll Budget' );

#  CubeClearData ( 'Payroll Budget Version Security' );

#  CubeClearData ( 'Payroll Plan' );

#  CubeClearData ( 'Payroll Plan Security' );


#======================================================
#  Meta data update - Build Dimension

#  vResult = ExecuteProcess ( 'Bedrock.Dim.AllElements.Delete' , 
#                                               'pDimension' , 'Employee - Plan' );

  vResult = ExecuteProcess ( 'IFS.Dim.Build.Employee - Plan' );

  vResult = ExecuteProcess ( 'IFS.Dim.Build.Employee - Plan.Vacancies' );

#  vResult = ExecuteProcess ( 'Bedrock.Dim.AllElements.Delete' , 
#                                               'pDimension' , 'Employee - Budget' );

  vResult = ExecuteProcess ( 'IFS.Dim.Build.Employee - Budget' );

  vResult = ExecuteProcess ( 'IFS.Dim.Build.Employee - Budget.Vacancies' );

#  vResult = ExecuteProcess ( 'Bedrock.Dim.AllElements.Delete' , 
#                                               'pDimension' , 'New Employee - Plan' );

  vResult = ExecuteProcess ( 'IFS.Dim.Build.New Employee - Plan' );

#  vResult = ExecuteProcess ( 'Bedrock.Dim.AllElements.Delete' , 
#                                               'pDimension' , 'New Employee - Budget' );

  vResult = ExecuteProcess ( 'IFS.Dim.Build.New Employee - Budget' );

#  vResult = ExecuteProcess ( 'Bedrock.Dim.AllElements.Delete' , 
#                                               'pDimension' , 'Positions' );

  vResult = ExecuteProcess ( 'IFS.Dim.Build.Positions' );

  vResult = ExecuteProcess ( 'IFS.Dim.Delete.SubsetAll.Positions' );

  vResult = ExecuteProcess ( 'IFS.Dim.Create.Subsets.Positions' );

#===============================
# Sparisty cube load
  sCurrentYear = CELLGETS ( 'cGeneral Settings' , 'Current Year' , 'Value' );
  sCurrentBudget = CELLGETS ( 'cGeneral Settings' , 'Current Budget' , 'Value' );
  
  vResult = ExecuteProcess ( 'IFS.Cube.Sparsity.Load. Employee Plan Program' );

  vResult = ExecuteProcess ( 'IFS.Cube.Sparsity.Load.Employee Budget Program' ,
                                               'pYear' , sCurrentYear  ,
                                               'pVersion' ,'Actual' );


  vResult = ExecuteProcess ( 'IFS.Cube.Sparsity.Load.Employee Plan Program.Vacancies' );

  vResult = ExecuteProcess ( 'IFS.Cube.Sparsity.Load.Employee Budget Program.Vacancies' ,
                                               'pYear' , sCurrentBudget ,
                                               'pVersion' ,'Budget' );

#======================================================
#  Security for Metadata

  vResult = ExecuteProcess ( 'IFS.Security.Elements.Employee - Plan' );

  vResult = ExecuteProcess ( 'IFS.Security.Elements.Employee - Budget' ); 

 vResult = ExecuteProcess ( 'IFS.Security.Elements.New Employee - Plan' );

  vResult = ExecuteProcess ( 'IFS.Security.Elements.New Employee - Budget' );

  vResult = ExecuteProcess ( 'IFS.Security.Elements.Positions' );

#======================================================
# Load Actual Data

#++++++++++++++++++++++++
#  Other Payroll Allocation Cube

#  Run the process for 2018, 2017. 2016, 2015
 
#vResult =  ExecuteProcess ( 'IFS.Cube.Data.Load.Actual.Other Payroll Allocation' , 'pYear' , sY );

#vResult =  ExecuteProcess ( 'IFS.Cube.Data.Load.Actual.Other Payroll Allocation' , 'pYear' , sYp1 );

#vResult =  ExecuteProcess ( 'IFS.Cube.Data.Load.Actual.Other Payroll Allocation' , 'pYear' , sYp2 );

#vResult =  ExecuteProcess ( 'IFS.Cube.Data.Load.Actual.Other Payroll Allocation' , 'pYear' , sYp3 );

#++++++++++++++++++++++++
#  Payroll Actual Cube

# Run the process once

vResult =  ExecuteProcess ( 'IFS.Cube.Data.Load.Actual.Payroll Actual' );

#+++++++++++++++++++++++++
#  Other Payroll Budget Cube

#vResult =  ExecuteProcess ( 'IFS.Cube.Data.Copy.Actual.Other Payroll Budget' , 'pYear' , sY );

#+++++++++++++++++++++++++
#  Other Payroll Plan Cube

#vResult =  ExecuteProcess ( 'IFS.Cube.Data.Copy.Actual.Other Payroll Plan' , 'pPlan' , sPlan );
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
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
