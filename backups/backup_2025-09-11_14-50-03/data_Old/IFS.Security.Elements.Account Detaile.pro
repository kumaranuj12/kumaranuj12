601,100
602,"IFS.Security.Elements.Account Detaile"
562,"NULL"
586,
585,
564,
565,"n=yUuZ0DCUnjeAa9QNy^h@u1Hll_M;^J[ZoYNbhYIv;^SI=g]MOJgG_]YsOVd@ws7cR:0h@Is4\BZwdQE=eL]\<XeN:9eVK=2dVBL^27_Br>aUix]ybV0zHPaaClQp=j1g0aSL_Oi7v<>]^ZgNF]dB:2i8uTuf^=^tl1XSrqZE8<;ZZsM>g[bYc>PugkhqlkCQW6zRb9"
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
572,88

#****Begin: Generated Statements***
#****End: Generated Statements****

#========================
# Variable Initialization

  sTargetDimName = 'Account Detaile' ;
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

# Test if element is activity (income) element

    If ( ELISANC ( sTargetDimName , '040000' , sTargetElement ) = 1 ) ;

# Test if Group has department is equal to element department
  
              If (  DIMIX ( 'Income Program' ,  'Dep - ' | SUBST ( sGroupName , 16 , 4 ) ) <> 0 ); 
                    If ( CellGetN ( 'Income Program Activity Security' , 'Dep - ' | SUBST ( sGroupName , 16 , 4 ) ,  sTargetElement ,  'Value') >= 1 );
                        IF ( ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) @= 'Cognos/1001_Income' );
                           ElementSecurityPut ( 'Read' ,  sTargetDimName , sTargetElement , sGroupName );
                        Else;
                           ElementSecurityPut ( 'Write' ,  sTargetDimName , sTargetElement , sGroupName );
                        EndIf;
                    Else;
                           ElementSecurityPut ( 'None' ,  sTargetDimName , sTargetElement , sGroupName );
                    EndIf;
              ElseIf (sTargetElement @= '040000' ); 
                        IF ( ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) @= 'Cognos/1001_Income' );
                           ElementSecurityPut ( 'Read' ,  sTargetDimName , sTargetElement , sGroupName );
                        Else;
                           ElementSecurityPut ( 'Write' ,  sTargetDimName , sTargetElement , sGroupName );
                        EndIf;

              ElseIf ( ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' )  @= 'Cognos/Finance_Approval' );
                     ElementSecurityPut ( 'Write' ,  sTargetDimName , sTargetElement , sGroupName );        

              ElseIf ( ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' )  @= 'Cognos/enquiry' );
                     ElementSecurityPut ( 'READ' ,  sTargetDimName , sTargetElement , sGroupName );    

              ElseIf ( ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' )  @= 'Cognos/Strategy_Approval' );
                     ElementSecurityPut ( 'READ' ,  sTargetDimName , sTargetElement , sGroupName );                
              Else ;
                     ElementSecurityPut ( 'None' ,  sTargetDimName , sTargetElement , sGroupName );
              EndIf;

#  If account element not activity (income) account

    Else;
             IF ( ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) @= 'Cognos/1001_Income' );
                    ElementSecurityPut ( 'Read' ,  sTargetDimName , sTargetElement , sGroupName );
             Else;
                    ElementSecurityPut ( 'Write' ,  sTargetDimName , sTargetElement , sGroupName );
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
