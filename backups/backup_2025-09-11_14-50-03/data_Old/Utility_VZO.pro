601,100
602,"Utility_VZO"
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
572,81
#****Begin: Generated Statements***
#****End: Generated Statements****

Version='Forecast';


CubeName = 'Opex Detail Cube';
ViewNameSource = 'VE-' | CubeName | '-zSource' ;
ViewNameZero =  'VE-' | CubeName | '-Zero' ;


#Create Company
sMDX = '{TM1SUBSETALL( [Company] )}';
SubsetCreatebyMDX( ViewNameSource, sMDX);


#Create currency
#sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Currency_PM] )}, 0)}';
sMDX = '{TM1SUBSETALL( [Currency_PM] )} ';
SubsetCreatebyMDX( ViewNameSource, sMDX);


#Create Months
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Months] )}, 1,2,3,4,5,6,7)} + {TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Months] )}, 0)}, ASC)}}' ;
SubsetCreatebyMDX( ViewNameSource, sMDX);

# Use Source year
sMDX = '{TM1SUBSETALL( [Fiscal Years] )} ';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create SubAccounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [SubAccounts] )}, 1,2,3,4,5,6,7)} + {TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [SubAccounts] )}, 0)}, ASC)}}' ;
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create GL_Accounts
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [GL_Accounts] )}, 1,2,3,4,5,6,7)} + {TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [GL_Accounts] )}, 0)}, ASC)}}' ;
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create BusUnits
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [BusUnits] )}, 1,2,3,4,5,6,7)} + {TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [BusUnits] )}, 0)}, ASC)} ' ;
SubsetCreatebyMDX( ViewNameSource, sMDX);

# create Subledger
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Subledger] )}, 1,2,3,4,5,6,7)} + {TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [Subledger] )}, 0)}, ASC)} ' ;
SubsetCreatebyMDX( ViewNameSource, sMDX);

# create Vendor
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Vendor] )}, 1,2,3,4,5,6,7)} + {TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [Vendor] )}, 0)}, ASC)} ' ;
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create Detail Measures
sMDX = '{TM1SUBSETALL( [Detail Measures] )} ';
SubsetCreatebyMDX( ViewNameSource, sMDX);

ViewDestroy (CubeName, ViewNameZero);
SubsetDestroy ('Versions_PM', ViewNameZero);


# create Version
SubsetCreate ('Versions_PM', ViewNameZero);
SubsetElementInsert ( 'Versions_PM',  ViewNameZero, Version, 1);



ViewCreate( CubeName, ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'Versions_PM', ViewNameZero);
ViewSubsetAssign (CubeName, ViewNameZero, 'Company', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameZero, 'Currency_PM', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameZero, 'Fiscal Years', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameZero, 'Fiscal Months', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameZero, 'SubAccounts', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameZero, 'GL_Accounts', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameZero, 'BusUnits', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameZero, 'Subledger', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameZero, 'Vendor', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameZero, 'Detail Measures', ViewNameSource);


ViewZeroOut(CubeName, ViewNameZero);


573,1

574,1

575,19
#****Begin: Generated Statements***
#****End: Generated Statements****

ViewDestroy (CubeName, ViewNameSource);
ViewDestroy (CubeName, ViewNameZero);

SubsetDestroy ('Company', ViewNameSource);
SubsetDestroy ('Currency_PM', ViewNameSource);
SubsetDestroy ('Fiscal Years', ViewNameSource);
SubsetDestroy ('Fiscal Months', ViewNameSource);
SubsetDestroy ('SubAccounts', ViewNameSource);
SubsetDestroy ('GL_Accounts', ViewNameSource);
SubsetDestroy ('BusUnits', ViewNameSource);
SubsetDestroy ('Subledger', ViewNameSource);
SubsetDestroy ('Detail Measures', ViewNameSource);
SubsetDestroy ('Versions_PM', ViewNameZero);
SubsetDestroy ('Vendor', ViewNameSource);


576,_ParameterConstraints=e30=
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
