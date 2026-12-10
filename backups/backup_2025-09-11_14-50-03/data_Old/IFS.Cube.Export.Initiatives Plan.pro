601,100
602,"IFS.Cube.Export.Initiatives Plan"
562,"SUBSET"
586,"Initiative"
585,"Initiative"
564,
565,"ge4nFQKa3ql\mwYt972Ob<kTN:qygutISqLn\?6VAj7Mz3g8K^r]pAQG:Bzkqbs`adAo^SD[FeKT?Bw`eSN_Ta=Jtq?YQu0;mvCD2umO:xwJH>o;X^nG623gRn>=dvLo?92TA[UKNmPgvzJ@D[58=@35GQCK^:V0\m6Tg]=ay3CZjB_i6xFJCmG?CRszf>8fFaCrFSiT"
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
570,خطة المبادرات
571,All Members
569,0
592,0
599,1000
560,2
pPlan
pRunMode
561,2
2
1
590,2
pPlan,"Plan 2019"
pRunMode,1
637,2
pPlan,"Which Plan ?"
pRunMode,"Dev or Production (1 or 2) ?"
577,1
vInitiative
578,1
2
579,1
1
580,1
0
581,1
0
582,1
VarType=32ColType=827
603,0
572,34

#****Begin: Generated Statements***
#****End: Generated Statements****

      SourceCubeName = 'Initiatives Plan';
      SparistyCubeName = 'Initiative Department Security';
      sDimName = 'Initiative' ;

# Set export file name
sFileName = 'Initiatives Plan.csv';

# Check RunMode if Development 1 or Production 2 to retrive server name
 
   If (pRunMode = 1 );
       sServer = CellGetS( 'cGeneral Settings', 'Development Server', 'Value');
   ElseIf (pRunMode = 2);
       sServer = CellGetS( 'cGeneral Settings', 'Production Server', 'Value');
   Else;
       ProcessQuit;
   EndIf;

# Get export file path from control cube

   sFilePath = CellGetS( 'cGeneral Settings', 'Exportfiles', 'Value');

# Construct full file path name
sFullFilePath = sServer | '\' | sFilePath | '\' | sFileName;



Start = 1;
 X = 'TM1CS_WCP1256';
 SetOutputCharacterSet( sFullFilePath , X );

573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,46


#****Begin: Generated Statements***
#****End: Generated Statements****

# Create Header for the data in the file

if ( start = 1 );
TextOutPut  ( sFullFilePath , 'Initiative Number' , 'Element Name' , 'Initiative Name' , 'Department Number' , 'Deppartment Name' , 'Initiative Type' , 'Goal Number' , 'Goal Name' );
endif;
start = 2 ;

#================================
#   Get values from source cube

sDepNumber = SUBST (ATTRS( sDimName , vInitiative , 'Department' ) , 1 , 4);

sApproval = CellGetS( SourceCubeName , pPlan, 'All Departments' , vInitiative , 'Approval' );

nSparsity = CellGetN(SparistyCubeName , pPlan, 'All Departments' , vInitiative, 'Value' );

 sElType = DType( sDimName , vInitiative );

 nActive = ATTRN( sDimName , vInitiative , 'IsActive' );

if( sApproval @= 'موافقة' & nSparsity >= 1 & sElType @<> 'C' & nActive = 1 );


 sInitiativeNumber = CellGetS(SourceCubeName, pPlan, 'All Departments' , vInitiative, 'Initiative Number' );
 sInitiativeName    = CellGetS(SourceCubeName, pPlan, 'All Departments' , vInitiative, 'Initiative Name' );


 sDepName = ATTRS ( 'Department' , sDepNumber , 'Name'  );
 IsDigital = ATTRN ( sDimName , vInitiative , 'IsDigital'  );
 IF ( IsDigital = 1);
          sIsDigital = 'Digital';
 Else;
          sIsDigital = 'Non Digital';  
 ENDIF;          

 sGoalNumber = ELPAR ( sDimName , vInitiative , 1  );
 sGoalName = ATTRS ( sDimName , sGoalNumber , 'Name'  );

TextOutput  ( sFullFilePath , sInitiativeNumber , vInitiative , sInitiativeName , sDepNumber , sDepName ,  sIsDigital , sGoalNumber , sGoalName  );

Endif;
575,4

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
