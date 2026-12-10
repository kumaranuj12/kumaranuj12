601,100
602,"sProcessSecurity Group Listing - TAT"
562,"NULL"
586,
585,
564,
565,"bYaz3eyyzVKNZUatVO9CD6Oy:vmn7\[M_7yC252VFb5bJ[aapdEFX9mnnt>7bo<s;lu9FTH=U@oFpABpGJPIDwVy><;mi23us_^FJ<ZlfEK>X<u0Y<JG[2L?H]7ZZvs=?CE7K[COOTmrd@9p\R\CqmNwBw5Lny<_NW=ohrghA=4LYC5meMWaCJ<pqw1k;iCscGB6KdO\"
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
572,81

#****Begin: Generated Statements***
#****End: Generated Statements****

# This process will dump the list of Clients and their Group(s) to the specified text file


vGlobal = 'Global Control';
vTime = TIMST ( NOW, '\Y\m\d\h');

vClient = CellGetS(vGlobal, 'Client Name', 'String');
vServer = CellGetS(vGlobal, 'Client Server Name', 'String');
vSecurity = CellGetS(vGlobal, 'Security Folder', 'String');
vEnv = CellGetS(vGlobal, 'TAT Environment', 'String');
vSecurityGroup = '..\..\AdminServer\security\Groups\';

vOutput = vSecurity | vClient | 'Security.csv';
vOutputGroup = vSecurityGroup | vClient | 'GrpSecurity.csv';


ASCIIOUTPUT ( vOutputGroup, 'SERVER', 'ACCOUNT', 'GROUP', 'TimeStamp', 'Environment') ;
vClientDim = '}Clients' ;
vGroupDim = '}Groups'  ;
vClientGrpCube = '}ClientGroups' ;
vNumClients = DIMSIZ ( vClientDim ) ;
vNumGroups = DIMSIZ ( vGroupDim ) ;

##Load all groups

K=1;
WHILE ( K <= vNumGroups ) ;
               vGroup = DIMNM ( vGroupDim, k )  ;
               vCurGroup = ATTRS ( vGroupDim, vGroup , '}TM1_DefaultDisplayValue' ) ;
IF ( vCurGroup @='' ) ;
                       vCurGroup = vGroup ;
               ENDIF;

 IF ( SCAN('Everyone', vCurGroup) = 0 ) ;
ASCIIOUTPUT ( vOutputGroup, vServer, vClient, vCurGroup, vTime, vEnv) ;
EndIF;

K=K+1;
END;


##  Load only logged in users
i = 1;
k = 1 ;

ASCIIOUTPUT ( vOutput, 'SERVER', 'ACCOUNT', 'CLIENT', 'GROUP', 'TimeStamp', 'Environment') ;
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
               IF ( vMember @<> '' & SCAN('Everyone', vCurGroup) = 0 ) ;
                    sStringWithQuotes  = vCurElement;
                    vLocNext = Scan ( Char(34), sStringWithQuotes  );
                    While ( vLocNext > 0 );
                       sStringWithQuotes  = Subst ( sStringWithQuotes , 1, vLocNext - 1) | Char(39) | Subst ( sStringWithQuotes , vLocNext+1, Long (sStringWithQuotes ) - vLocNext );
                       vLocNext = Scan ( Char(34), sStringWithQuotes  );
                    End;
                    ASCIIOUTPUT ( vOutput, vServer, vClient, vCurClient, vCurGroup, vTime, vEnv, sStringWithQuotes) ;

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

576,CubeAction=1511DataAction=1503CubeLogChanges=0_DeployParams={&quotdimensionConflictResolutions&quot:{}&#044&quotclass&quot:&quotDeployParams&quot&#044&quotdataAction&quot:&quotACCUMULATE&quot}_ParseParams={&quotskipRows&quot:&quot0&quot&#044&quotlocale&quot:{&quotlanguange&quot:&quoten&quot&#044&quotvariant&quot:&quot&quot&#044&quotcountry&quot:&quotUS&quot}&#044&quotdimensions&quot:[]&#044&quotmeasures&quot:[]&#044&quotnumColumns&quot:&quot0&quot&#044&quothasHeader&quot:&quotfalse&quot}_importSourceDefinition={"scriptOnlySource":{},"sourceType":"NONE","originalColumns":null,"locale":{"localeIsDefault":false,"localeCurrencySymbol":"$","languageCode":"en","languageDisplay":"English","thousandsSeparator":",","localeCode":"en_US","localeCurrencyCode":"$","localeDisplay":"English (United States)","countryDisplay":"United States","countryCode":"US","decimalSeparator":"."},"excludedColumns":[],"columns":[],"sourceTypeHasBeenChanged":false}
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
