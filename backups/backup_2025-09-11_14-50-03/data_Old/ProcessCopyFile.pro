601,100
602,"ProcessCopyFile"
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
589,
568,""""
570,
571,
569,0
592,0
599,1000
560,2
pSourceFile
pTargetFile
561,2
2
2
590,2
pSourceFile,"LoadActuals2016.csv"
pTargetFile,"LoadCubeOpexPlanFile.csv"
637,2
pSourceFile,"Input file name to load"
pTargetFile,"Do Not Change"
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,29

#****Begin: Generated Statements***
#****End: Generated Statements****

#### copy file

###Chris Malone 111716 Define Constants
cFilePath = 'E:\TM1Models\';
cClientName = CellGetS('Global Control', 'Client Server Name','String');
cSourceFolder = '\DataSources\imports\';
cTargetFolder = '\DataSources\imports\';


####Define String Path
sLocation = cFilePath|cClientName|cSourceFolder;

#Commented out Line Not sure why these are here - follow up with Suresh.
#vLocation = 'E:\TM1Models\PlanOpex44181\DataSources\imports\';
#vTargetFile = 'LoadCubeOpexFile.csv';

#Chris Malone - Change to new path
#Old Line
#vCombine = 'cmd /c copy /Y ' | pSourceLocation|pSourceFile |' '| pTargetLocation|pTargetFile;

#New Line
#Note Original Parameters - Path for source and target are the same
vCombine = 'cmd /c copy /Y ' | sLocation|pSourceFile |' '| sLocation|pTargetFile;
ExecuteCommand(vCombine,0 );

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
