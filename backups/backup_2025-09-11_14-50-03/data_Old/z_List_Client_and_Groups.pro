601,100
602,"z_List_Client_and_Groups"
562,"NULL"
586,
585,
564,
565,"sxNiFhJbsZb1RMIQIL]aIwQ;ngnvfRi4E=JNCduA`?`uIheq9jqdnWx>oel>mgic^pl0YVA3uUgYr=ti>es\vRk3SitHynq?K8ID63fE^J2iCNVGNQYuLj_nzZqQiw5H_ZRPPRs\[9WzZJMY;6=7Dm>xmDnQY2vfWXSTSh1TJ\MKVN3M5=Peji_Ol>SuR9AFif7o@zl9"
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
560,2
pPath
pFileName
561,2
2
2
590,2
pPath,"..\datasources\exports\"
pFileName,"ClientList.csv"
637,2
pPath,"Output path and file"
pFileName,"FileName"
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,53

#****Begin: Generated Statements***
#****End: Generated Statements****

# This process will dump the list of Clients and their Group(s) to the specified text file




####Chris Malone New Code 111617 for client informatoin
cServer = CELLGETS('Global Control', 'Client Server Name', 'String');
cClientName = CELLGETS('Global Control', 'Client Name', 'String');



vOutput = pPath | cClientName | pFileName ;
vServer = cServer ;

vClientDim = '}Clients' ;
vGroupDim = '}Groups'  ;
vClientGrpCube = '}ClientGroups' ;
vNumClients = DIMSIZ ( vClientDim ) ;
vNumGroups = DIMSIZ ( vGroupDim ) ;


i = 1;
k = 1 ;

ASCIIOUTPUT ( vOutput, 'SERVER', 'CLIENT', 'GROUP') ;
WHILE ( i <= vNumClients );
         vCurElement = DIMNM ( vClientDim, i ) ;
          IF ( vCurElement @<> '' ) ;
         vCurClient = ATTRS ( vClientDim, vCurElement , '}TM1_DefaultDisplayValue' ) ;
          IF ( vCurClient @='' ) ;
                  vCurClient = vCurElement ;
          ENDIF;
          k = 1 ;
          WHILE ( K <= vNumGroups ) ;
               vGroup = DIMNM ( vGroupDim, k )  ;
               vCurGroup = ATTRS ( vGroupDim, vGroup , '}TM1_DefaultDisplayValue' ) ;
               IF ( vCurGroup @='' ) ;
                       vCurGroup = vGroup ;
               ENDIF;
               vMember = CELLGETS ( vClientGrpCube, vCurClient, vCurGroup ) ;
               IF ( vMember @<> '' ) ;
                    ASCIIOUTPUT ( vOutput, vServer, vCurClient, vCurGroup) ;
               ENDIF ; 
               k = k + 1; 
           END;
           ENDIF;
          i = i + 1 ;  
END;

573,4

#****Begin: Generated Statements***
#****End: Generated Statements****

574,4

#****Begin: Generated Statements***
#****End: Generated Statements****

575,4

#****Begin: Generated Statements***
#****End: Generated Statements****

576,ReplaceEmptyValues=1_ParseParams={&quotskipRows&quot:&quot0&quot&#044&quotlocale&quot:{&quotlanguange&quot:&quoten&quot&#044&quotvariant&quot:&quot&quot&#044&quotcountry&quot:&quotUS&quot}&#044&quotdimensions&quot:[]&#044&quotmeasures&quot:[]&#044&quotnumColumns&quot:&quot0&quot&#044&quothasHeader&quot:&quotfalse&quot}_DeployParams={&quotdimensionConflictResolutions&quot:{}&#044&quotclass&quot:&quotDeployParams&quot&#044&quotdataAction&quot:&quotACCUMULATE&quot}_importSourceDefinition={"scriptOnlySource":{},"sourceType":"NONE","originalColumns":null,"locale":{"localeIsDefault":false,"localeCurrencySymbol":"$","languageCode":"en","languageDisplay":"English","thousandsSeparator":",","localeCode":"en_US","localeCurrencyCode":"$","localeDisplay":"English (United States)","countryDisplay":"United States","countryCode":"US","decimalSeparator":"."},"excludedColumns":[],"columns":[],"sourceTypeHasBeenChanged":false}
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
