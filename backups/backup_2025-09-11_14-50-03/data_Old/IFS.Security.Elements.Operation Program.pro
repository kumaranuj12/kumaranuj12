601,100
602,"IFS.Security.Elements.Operation Program"
562,"NULL"
586,
585,
564,
565,"l\Hz`dUiN:emaSGMOf=zBpaSY<\F@WK70>5?LT8WG:0]cASo10<[rHpz2u^P4VkG]UhUXyKwRZpl:?\LCXz\T_oWC@cOG=s0tfJ@N4[WTA_;B_gvFJ@EK_ePOsr53CNf7`jq0ME1LgY:Wru5T9kmBSyB5_4DEjHlsLA1xlpU[]Lg=8sqAaO?f0rspU]0ks`jepk6`5uL"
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
572,59

#****Begin: Generated Statements***
#****End: Generated Statements****

#==============================
# Variable Initialization

  sTargetDimName = 'Operation Program' ;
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

# Test if Group has department is equal to elemnt department
  
              If ( SUBST ( sGroupName , 16 , 4 ) @=  ATTRS( sTargetDimName , sTargetElement , 'Department' )  ) ;
                     ElementSecurityPut ( 'Write' ,  sTargetDimName , sTargetElement , sGroupName );
              ElseIf ( ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) @= 'Cognos/Finance_Approval' % 
                          ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) @= 'Cognos/Strategy_Approval' %
                          ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) @= 'Cognos/Digital_Approval' ) ;
                     ElementSecurityPut ( 'Write' ,  sTargetDimName , sTargetElement , sGroupName );  
             ElseIf ( ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' ) @= 'Cognos/enquiry' );  
                ElementSecurityPut ( 'READ' ,  sTargetDimName , sTargetElement , sGroupName );
              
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
