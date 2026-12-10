601,100
602,"IFS.Cube.Data.Load.PayrollBudget.All"
562,"NULL"
586,
585,
564,
565,"o1rbJSAgx6Zomx?a7c\FK>?=OMe_EhhLr@GSo\DFKi=0zJ4_c@yLt4;Y[g>u`P<GliGu<ETY@C9Vd76pLu9F7hoaTtjG2N8nDIHZmkK`wzPKDEh>]>pLSoS;pU=12vV1j9utDpgqNx3u_q]`;TWa=sxEvLn`iK9t:cCK3j;o>MpD6uPkbROgd_R1U3A4UnrY5XqnWThu"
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
572,68

#****Begin: Generated Statements***
#****End: Generated Statements****



#=====================================
# Payroll Module Budget

#======================================================
#  Meta data update - Build Dimension

  vResult = ExecuteProcess ( 'IFS.Dim.Build.Employee - Budget' );

  vResult = ExecuteProcess ( 'IFS.Dim.Build.Employee - Budget.Vacancies' );

  vResult = ExecuteProcess ( 'IFS.Dim.Build.New Employee - Budget' );

  vResult = ExecuteProcess ( 'IFS.Dim.Build.Positions' );

  vResult = ExecuteProcess ( 'IFS.Dim.Delete.SubsetAll.Positions' );

  vResult = ExecuteProcess ( 'IFS.Dim.Create.Subsets.Positions' );

#===============================
# Sparisty cube load

  sCurrentYear = CELLGETS ( 'cGeneral Settings' , 'Current Year' , 'Value' );
  sCurrentBudget = CELLGETS ( 'cGeneral Settings' , 'Current Budget' , 'Value' );
  
  vResult = ExecuteProcess ( 'IFS.Cube.Sparsity.Load.Employee Budget Program' ,
                                               'pYear' ,sCurrentBudget ,
                                               'pVersion' ,'Budget' );

  vResult = ExecuteProcess ( 'IFS.Cube.Sparsity.Load.Employee Budget Program' ,
                                               'pYear' , sCurrentYear  ,
                                               'pVersion' ,'Actual' );


  vResult = ExecuteProcess ( 'IFS.Cube.Sparsity.Load.Employee Budget Program.Vacancies' ,
                                               'pYear' , sCurrentBudget ,
                                               'pVersion' ,'Budget' );

  vResult = ExecuteProcess ( 'IFS.Cube.Sparsity.Load.Employee Budget Program.Vacancies' ,
                                               'pYear' , sCurrentYear ,
                                               'pVersion' ,'Actual' );

#======================================================
#  Security for Metadata


  vResult = ExecuteProcess ( 'IFS.Security.Elements.Employee - Budget' ); 

  vResult = ExecuteProcess ( 'IFS.Security.Elements.New Employee - Budget' );

  vResult = ExecuteProcess ( 'IFS.Security.Elements.Positions' );

#======================================================
# Load Actual Data

#++++++++++++++++++++++++
#  Payroll Actual Cube

# Run the process once

vResult =  ExecuteProcess ( 'IFS.Cube.Data.Load.Actual.Payroll Actual' );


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
