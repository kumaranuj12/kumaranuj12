601,100
602,"Utility_VZO_LeasesCube"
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
572,75

#****Begin: Generated Statements***
#****End: Generated Statements****

Version='Budget';
pNode='AL1';

CubeName='Leases Cube';
ViewNameTarget =  'VE-' | CubeName | '-zLoad' ;
ViewDestroy (CubeName, ViewNameTarget);
SubsetDestroy ('Versions_PM', ViewNameTarget);
SubsetDestroy ('Currency_PM', ViewNameTarget);
SubsetDestroy ('Fiscal Month Year', ViewNameTarget);
SubsetDestroy ('Company', ViewNameTarget);
SubsetDestroy ('SubAccounts', ViewNameTarget);
SubsetDestroy ('GL_Accounts', ViewNameTarget);
SubsetDestroy ('BusUnits', ViewNameTarget);
SubsetDestroy ('Tenure ID', ViewNameTarget);
SubsetDestroy ('Leases Measures', ViewNameTarget);

# Create views and subsets to Zero out
SubsetCreate ('Versions_PM', ViewNameTarget);
SubsetElementInsert ( 'Versions_PM',  ViewNameTarget, Version, 1);

#Create Cuurency
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Currency_PM] )}, 0)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create Fiscal Month Years
sMDX='{ EXCEPT( {TM1SUBSETALL( [Fiscal Month Year] )}, { [Fiscal Month Year].[Attribute] }) }';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create Company
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Company] )}, 0)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create SubAccounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [SubAccounts] )}, 0)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create SubAccounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [GL_Accounts] )}, 0)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create BusUnits_Leases
sMDX='{TM1FILTERBYLEVEL({TM1DRILLDOWNMEMBER( {[BusUnits].['|pNode|']}, ALL, RECURSIVE ) }] , 0)} ';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create Tenure
sMDX = '{TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [Tenure ID] )}, 0)}, ASC)}';
SubsetCreatebyMDX( ViewNameTarget, sMDX);

#Create Lease Measures
SubsetCreate ('Leases Measures', ViewNameTarget);
SubsetElementInsert('Leases Measures', ViewNameTarget, 'Rate', 0);
SubsetElementInsert('Leases Measures', ViewNameTarget, 'Lease Value', 0);
SubsetElementInsert('Leases Measures', ViewNameTarget, 'Assumption Category', 0);
SubsetElementInsert('Leases Measures', ViewNameTarget, 'Assumption Rate', 0);
SubsetElementInsert('Leases Measures', ViewNameTarget, 'Event Dates', 0);
SubsetElementInsert('Leases Measures', ViewNameTarget, 'Event Type', 0);
SubsetElementInsert('Leases Measures', ViewNameTarget, 'Month Rate', 0);

#Create View
ViewCreate( CubeName, ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Versions_PM', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Currency_PM', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'FIscal Month Year', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Company', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'SubAccounts', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'GL_Accounts', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'BusUnits', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Tenure ID', ViewNameTarget);
ViewSubsetAssign (CubeName, ViewNameTarget, 'Leases Measures', ViewNameTarget);

ViewZeroOut(CubeName, ViewNameTarget);
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,17

#****Begin: Generated Statements***
#****End: Generated Statements****


CubeName='Leases Cube';
ViewNameTarget =  'VE-' | CubeName | '-zLoad' ;
ViewDestroy (CubeName, ViewNameTarget);
SubsetDestroy ('Versions_PM', ViewNameTarget);
SubsetDestroy ('Currency_PM', ViewNameTarget);
SubsetDestroy ('Fiscal Month Year', ViewNameTarget);
SubsetDestroy ('Company', ViewNameTarget);
SubsetDestroy ('SubAccounts', ViewNameTarget);
SubsetDestroy ('GL_Accounts', ViewNameTarget);
SubsetDestroy ('BusUnits', ViewNameTarget);
SubsetDestroy ('Tenure ID', ViewNameTarget);
SubsetDestroy ('Leases Measures', ViewNameTarget);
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
