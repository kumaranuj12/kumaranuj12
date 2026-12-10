601,100
602,"IFS.Security.Elements.New Employee - Budget"
562,"NULL"
586,
585,
564,
565,"fTSEIFa\od>JM:t:RkZpHLQ]jH1:fZB=d=YPd?x@:\0SuhFhMOuM6XZ5?IWAl5o:I:nVn4orywaxPyVYm=yZoi8mc69z8A^o_4Ie0FUuL8IHg>j_v`:OEOivQ2Yft][I;w_vLd27OSoxLx599<t1=E4Z78T`j]=wSkkj6i:16qjJNq0UV;:SZI=^ra^SckZIsI8r26a="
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
572,89

#****Begin: Generated Statements***
#****End: Generated Statements****

#================================
# Variable Initialization

  sTargetDimName = 'New Employee - Budget' ;
  sDimGroups = '}Groups' ;

  nTargetDimIndex = 1 ;


  nTargetDimSize = DIMSIZ ( sTargetDimName );
  nDimGroupsSize = DIMSIZ ( sDimGroups );


#================================
#   Start Looping on Target Dimension

  WHILE ( nTargetDimSize >= nTargetDimIndex );

# Read Target Element Name and initialize Group index

      nDimGroupsIndex = 1; 
     sTargetElement = DIMNM( sTargetDimName , nTargetDimIndex );

#  Start looping on Groups Dimension

           WHILE ( nDimGroupsSize >=  nDimGroupsIndex );

# Read Group Element Name

               sGroupName = DIMNM ( sDimGroups , nDimGroupsIndex );
              sGroupAlias = ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' );

# Test if Group department is equal to element department

  ############################################
sDefaultDisplyValue  = ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' );
sGroupNameSubST = SUBST ( sGroupName , 16 , 4 );
IF ( ELPAR ( sTargetDimName ,  sTargetElement , 1 ) @<> '' );
   sDepartmentAtt = ATTRS ( sTargetDimName , ELPAR ( sTargetDimName ,  sTargetElement , 1 ) ,'Department' );
EndIf;
sDeptAttr  = ATTRS ( sTargetDimName , sTargetElement , 'Department' );
############################################

              If ( sGroupNameSubST  @= sDeptAttr   ); 
                     ElementSecurityPut ( 'Write' ,  sTargetDimName , sTargetElement , sGroupName );

              ElseIf (( ELPAR ( sTargetDimName ,  sTargetElement , 1 ) @<> '' ) &  (sGroupNameSubST  @= sDepartmentAtt  ));
                                ElementSecurityPut ( 'Write' ,  sTargetDimName , sTargetElement , sGroupName );

              ElseIf ( sTargetElement @= 'Promotions1' %
                          sTargetElement @= 'Promotions2' %
                          sTargetElement @= 'Promotions3'  %
                          sTargetElement @= 'All Employees'
                        );
                     ElementSecurityPut ( 'Write' ,  sTargetDimName , sTargetElement , sGroupName );


              ElseIf ( sGroupAlias  @= 'Cognos/Digital_Approval' ); 
                     ElementSecurityPut ( 'Read' ,  sTargetDimName , sTargetElement , sGroupName );


              ElseIf ( sGroupAlias  @= 'Cognos/Strategy_Approval' ); 
                     ElementSecurityPut ( 'Read' ,  sTargetDimName , sTargetElement , sGroupName );


              ElseIf ( sGroupAlias  @= 'Cognos/enquiry' ); 
                     ElementSecurityPut ( 'Read' ,  sTargetDimName , sTargetElement , sGroupName );

              ElseIf ( sDefaultDisplyValue   @= 'Cognos/Finance_Approval'  % sDefaultDisplyValue   @= 'Cognos/HR_Approval'   ) ;

                     ElementSecurityPut ( 'Write' ,  sTargetDimName , sTargetElement , sGroupName );                    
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
