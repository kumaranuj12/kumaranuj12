601,100
602,"IFS.Security.Elements.New Employee - Plan"
562,"NULL"
586,
585,
564,
565,"po@G5v__h?6dkX]uas_3@tV^22xuIgk7I<Ejw=uMKTHHomY4aGhLf58?vVdIpQ29W^1tI;2NPxFtlfqOWR1=bL]Zz10UR4A`?xwvoAe=qaAEBcfVj^92gNMRdfPigf`OgAIzC1nluSl0HcM><2`6IeeUT[;EV>0=p5bukh3nP=izP?4LJL<GD?7\^03kDpMMm3HK]Utt"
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
572,90

#****Begin: Generated Statements***
#****End: Generated Statements****

#==============================
# Variable Initialization

  sTargetDimName = 'New Employee - Plan' ;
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

############################################
sDefaultDisplyValue  = ATTRS( sDimGroups, sGroupName, '}TM1_DefaultDisplayValue' );
sGroupNameSubST = SUBST ( sGroupName , 16 , 4 );
IF ( ELPAR ( sTargetDimName ,  sTargetElement , 1 ) @<> '' );
   sDepartmentAtt = ATTRS ( sTargetDimName , ELPAR ( sTargetDimName ,  sTargetElement , 1 ) ,'Department' );
EndIf;
sDeptAttr  = ATTRS ( sTargetDimName , sTargetElement , 'Department' );
############################################

# Test if Group has department is equal to element department
           
              If ( sGroupNameSubST  @= sDeptAttr );
                         ElementSecurityPut ( 'Write' ,  sTargetDimName , sTargetElement , sGroupName );
              ElseIf (( ELPAR ( sTargetDimName ,  sTargetElement , 1 ) @<> '' ) &  (sGroupNameSubST  @= sDepartmentAtt  ));
                         ElementSecurityPut ( 'Write' ,  sTargetDimName , sTargetElement , sGroupName );                        
              ElseIf ( sTargetElement @= 'Promotions1' %
                          sTargetElement @= 'Promotions2' %
                          sTargetElement @= 'Promotions3' %
                          sTargetElement @= 'All Employees'
                        );
                     ElementSecurityPut ( 'Write' ,  sTargetDimName , sTargetElement , sGroupName );

              ElseIf ( sDefaultDisplyValue  @= 'Cognos/Digital_Approval' ); 
                   
                     ElementSecurityPut ( 'Read' ,  sTargetDimName , sTargetElement , sGroupName );

              ElseIf ( sDefaultDisplyValue  @= 'Cognos/Finance_Approval' );
                    
                     ElementSecurityPut ( 'Write' ,  sTargetDimName , sTargetElement , sGroupName );  

              ElseIf ( sDefaultDisplyValue @= 'Cognos/HR_Approval'  ) ;
                    
                     ElementSecurityPut ( 'Write' ,  sTargetDimName , sTargetElement , sGroupName );    

              ElseIf ( sDefaultDisplyValue @= 'Cognos/Strategy_Approval'  ) ;
                    
                     ElementSecurityPut ( 'READ' ,  sTargetDimName , sTargetElement , sGroupName );   

              ElseIf ( sDefaultDisplyValue @= 'Cognos/enquiry'  ) ;
                    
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
920,0
921,""
922,""
923,0
924,""
925,""
926,""
927,""
