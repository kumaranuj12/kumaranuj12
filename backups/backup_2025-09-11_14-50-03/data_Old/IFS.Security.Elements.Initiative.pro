601,100
602,"IFS.Security.Elements.Initiative"
562,"NULL"
586,
585,
564,
565,"hPq7HiIqat88tWkQN4LmEWcL8DZ692Os`>;p41eo249`j08Y0:4T3KCpJGd32[_CE4XF[a9IMHcsGV`]QX6sbs=lu0Xt2p9:_X9QsrU_AH2EKK:>4@gFh_[2uXr`M>3YaD[v45QOK4Z_hXg]TGUso]ZPr13Hr96_kN7@;wx>68cR2:ackTtS1y9gn1k13Bi0s?0_nJO_"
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
572,114

#****Begin: Generated Statements***
#****End: Generated Statements****

#===============================
# Variable Initialization

  sTargetDimName = 'Initiative' ;
  sDimGroups = '}Groups' ;

  nTargetDimIndex = 1 ;


  nTargetDimSize = DIMSIZ ( sTargetDimName );
  nDimGroupsSize = DIMSIZ ( sDimGroups );


#===============================
#   Start Looping on Target Dimension

  WHILE ( nTargetDimSize >= nTargetDimIndex );

# Read Target Element Name and initialize Group index

      nDimGroupsIndex = 1; 
     sTargetElement = DIMNM( sTargetDimName , nTargetDimIndex );

#  Start looping on Groups Dimension

           WHILE ( nDimGroupsSize >=  nDimGroupsIndex );

# Read Group Element Name

               sGroupName = DIMNM ( sDimGroups , nDimGroupsIndex );

              If ( sTargetElement @= 'All Initiatives' );

                     If ( SUBST ( ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) , 13 , 2 ) @= 'HR' % sGroupName @= 'HR_Approval'   );
                           ElementSecurityPut ( 'None' ,  sTargetDimName , sTargetElement , sGroupName );
                     Else;                     
                           ElementSecurityPut ( 'Read' ,  sTargetDimName , sTargetElement , sGroupName );
                     EndIf;

                     ElseIf ( ATTRN ( sTargetDimName , sTargetElement , 'IsGoal' ) = 1 );

                   sDepNo = ATTRS ( sTargetDimName , sTargetElement , 'Department' );

                     If ( ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) @= 'Cognos/Strategy_Approval'  %
                          ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) @= 'Cognos/Finance_Approval' % 
                          ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) @= 'Cognos/enquiry' % 
                          ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) @= 'Cognos/Digital_Approval' );
                           ElementSecurityPut ( 'Read' ,  sTargetDimName , sTargetElement , sGroupName );

                     ElseIf ( ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) @= 'Cognos/HR_Approval' );
                           ElementSecurityPut ( 'None' ,  sTargetDimName , sTargetElement , sGroupName );

                     ElseIf ( SUBST ( ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) , 13 , 2 ) @= 'HR' %  
                                 SUBST ( ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) , 13 , 8 ) @= 'Strategy' );
                           ElementSecurityPut ( 'None' ,  sTargetDimName , sTargetElement , sGroupName );

                     ElseIf ( SUBST ( ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) , 8 , 4 ) @= sDepNo & 
                                 ( SUBST ( ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) , 13 , 5 ) @= 'Entry'  % 
                                   SUBST ( ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) , 13 , 6 ) @= 'Review' ) );
                           ElementSecurityPut ( 'Read' ,  sTargetDimName , sTargetElement , sGroupName );

                     Else;

                           ElementSecurityPut ( 'None' ,  sTargetDimName , sTargetElement , sGroupName );

                     EndIf;

              ElseIf ( ELLEV ( sTargetDimName , sTargetElement ) = 0 );

                     If (   SUBST ( ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) , 8 , 4 ) @= SUBST ( ATTRS ( sTargetDimName , sTargetElement , 'Department' ) , 1, 4 ) &
                          ( SUBST ( ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) , 13 , 5 ) @= 'Entry'  % 
                            SUBST ( ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) , 13 , 6 ) @= 'Review'  ) 
                        );
                           ElementSecurityPut ( 'Write' ,  sTargetDimName , sTargetElement , sGroupName );

                     ElseIf ( ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) @= 'Cognos/Digital_Approval' & ATTRN ( sTargetDimName , sTargetElement , 'IsDigital' ) = 1 );
                           ElementSecurityPut ( 'Write' ,  sTargetDimName , sTargetElement , sGroupName );

                     ElseIf ( ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) @= 'Cognos/Digital_Approval' & ATTRN ( sTargetDimName , sTargetElement , 'IsDigital' ) = 0 );
                           ElementSecurityPut ( 'None' ,  sTargetDimName , sTargetElement , sGroupName );

                     ElseIf ( ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) @= 'Cognos/Finance_Approval'  );
                           ElementSecurityPut ( 'Write' ,  sTargetDimName , sTargetElement , sGroupName );

                     ElseIf (ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) @= 'Cognos/enquiry');
                           ElementSecurityPut ( 'READ' ,  sTargetDimName , sTargetElement , sGroupName );

                     ElseIf (ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) @= 'Cognos/Strategy_Approval'  );
                           ElementSecurityPut ( 'READ' ,  sTargetDimName , sTargetElement , sGroupName );

                     Else;

                           ElementSecurityPut ( 'None' ,  sTargetDimName , sTargetElement , sGroupName );

                     EndIf;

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
575,3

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
