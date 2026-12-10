601,100
602,"Lauren.Element.Security.Employee.Budget.New"
562,"NULL"
586,
585,
564,
565,"ylXrpq>G59?[3YfxOy8Bqn`@Ra[`Drfnf8VZ_h93Y0MAXnYLjLKqZ8NCuNPIPSc[]NdETwd6riFuX?d=pS[[LVt4Tvi@E6>e87aSVnSoiRdB`mQDLP:39porzJ7]W?AnVJTVKD^o@ER]`JOS@@a?miLU[56TN9HF<R2Fr;>g2p?MO2>`E>RAd0KZTEnRR^AZehYtbWo:"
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
572,67

#****Begin: Generated Statements***
#****End: Generated Statements****

#==============================
# Variable Initialization

  sTargetDimName = '2019 Employee Budget' ;
  sDimGroups = '}Groups' ;

  nTargetDimIndex = 1 ;


  nTargetDimSize = DIMSIZ ( sTargetDimName );
  nDimGroupsSize = DIMSIZ ( sDimGroups );


#==============================
#   Start Looping on Target Dimension

  WHILE ( nTargetDimSize >= nTargetDimIndex );

# Read Target Element Name and initialize Group index

      nDimGroupsIndex = 1; 
     sTargetElement = DIMNM( sTargetDimName , nTargetDimIndex );

#  Start looping on Groups Dimension

           WHILE ( nDimGroupsSize >=  nDimGroupsIndex );

# Read Group Element Name
               sGroupName = DIMNM ( sDimGroups , nDimGroupsIndex );

# Read Current Plan Element from Configuration
               sYear = CellGetS ( 'cGeneral Settings' , 'Current Budget' , 'Value' );

# Test if Group has department is equal to element department
  
              If (  DIMIX ( 'Operation Program' ,  'Dep - ' | SUBST ( sGroupName , 16 , 4 ) ) <> 0 ); 
                    If ( CellGetN ( 'Payroll Budget Version Security' , 'Dep - ' | SUBST ( sGroupName , 16 , 4 ) ,  sTargetElement , sYear , 'Budget' ,  'Value') >= 1 );
                           ElementSecurityPut ( 'Write' ,  sTargetDimName , sTargetElement , sGroupName );
                    Else;
                           ElementSecurityPut ( 'None' ,  sTargetDimName , sTargetElement , sGroupName );
                    EndIf;
              ElseIf (sTargetElement @= 'All Employees'); 
                     ElementSecurityPut ( 'Write' ,  sTargetDimName , sTargetElement , sGroupName );

              ElseIf ( ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) @= 'Cognos/Digital_Approval' ); 
                     ElementSecurityPut ( 'Read' ,  sTargetDimName , sTargetElement , sGroupName );

              ElseIf ( ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) @= 'Cognos/Finance_Approval' % 
                          ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) @= 'Cognos/HR_Approval'  ) ;
                     ElementSecurityPut ( 'Read' ,  sTargetDimName , sTargetElement , sGroupName );                    
              Else ;
                     ElementSecurityPut ( 'None' ,  sTargetDimName , sTargetElement , sGroupName );
              EndIf;

#  Increase group index
               nDimGroupsIndex = nDimGroupsIndex + 1 ; 
# End Group dimension loop
           END;
# Increase target dimension index
         nTargetDimIndex = nTargetDimIndex + 1;
# End target dimension loop
   END;

573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,7

#****Begin: Generated Statements***
#****End: Generated Statements****




576,CubeAction=1511DataAction=1503CubeLogChanges=0
930,0
638,1
804,0
1217,1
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
