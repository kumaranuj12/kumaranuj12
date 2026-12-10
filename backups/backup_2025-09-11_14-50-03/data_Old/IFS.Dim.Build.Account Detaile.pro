601,100
602,"IFS.Dim.Build.Account Detaile"
562,"NULL"
586,
585,
564,
565,"ub9ME1Mp=De_MSWDSz``Wa\YD<LxbYcA;_So_pd@92o5CfMqZTH;FMBdcpKIDx1vUAEGmUVVCdputR?bLi40kpLRbzi0KTI8LVnhA_ktX6>a>W57dCMRu3Te=PQkA_N=;td`[fbxmI:UQ6Fkpg244nY_Rcen5qq`m0o[wZ2EWKD`_Ede4c\pso`PQoFpr8Qdds[L]KVW"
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
572,177

#****Begin: Generated Statements***
#****End: Generated Statements****



#=========================
#
# Build Account Detaile dimension
#
# Acount Detaile dimension has following:
#
#   1- Expenses hierarchy from Expense dimension
#   2- Assets hierarchy from Asset dimension
#   3- Payroll account --> manual
#   4- Projects and Investments  from dimension Project and Investment Account
#   5- Income and activities from dimension Activity
#
#==========================


#=== Expenses =======

 ExecuteProcess ( 'Bedrock.Dim.Clone' ,
                              'pSourceDim' , 'Expense Account' ,
                              'pTargetDim' , 'Account Detaile' ,
                              'pAttr' , 1 ,
                              'pUnwind' , 1 ,
                              'pDebug' , 0 
                             );

#=== Assets=======

ExecuteProcess ( 'Bedrock.Dim.Clone' ,
                              'pSourceDim' , 'Asset Type' ,
                              'pTargetDim' , 'Account Detaile' ,
                              'pAttr' , 1 ,
                              'pUnwind' , 1 ,
                              'pDebug' , 0 
                             );

#=== Projects and Investments ========

ExecuteProcess ( 'Bedrock.Dim.Clone' ,
                              'pSourceDim' , 'Project and Investment Account' ,
                              'pTargetDim' , 'Account Detaile' ,
                              'pAttr' , 1 ,
                              'pUnwind' , 1 ,
                              'pDebug' , 0 
                             );

#=== Income and activities ========

ExecuteProcess ( 'Bedrock.Dim.Clone' ,
                              'pSourceDim' , 'Activity' ,
                              'pTargetDim' , 'Account Detaile' ,
                              'pAttr' , 1 ,
                              'pUnwind' , 1 ,
                              'pDebug' , 0 
                             );

### Add Elements to Account Detaile dimension ###

nElement= DIMSIZ('Account Detaile');

While (nElement >0);
    vElement= DIMNM('Account Detaile' , nElement) ;
    sElType = DType ( 'Account Detaile'  ,  vElement );
    IF ( sElType @= 'C' );
    nChild = ELCOMPN('Expense Account', vElement);
              While (nChild >0 );
                    sChild = ELCOMP('Expense Account', vElement , nChild  );
                     IF (nChild > 0);
                          DimensionElementComponentAddDirect('Account Detaile', vElement ,sChild, 1);
                     EndIF;
                    nChild = nChild - 1;
                
                End;
       EndIf;
nElement = nElement  -1;

End;

nElement= DIMSIZ('Account Detaile');

While (nElement >0);
    vElement= DIMNM('Account Detaile' , nElement) ;
    sElType = DType ( 'Account Detaile'  ,  vElement );
    IF ( sElType @= 'C' );
    nChild = ELCOMPN('Asset Type', vElement);
              While (nChild >0 );
                    sChild = ELCOMP('Asset Type', vElement , nChild  );
                     IF (nChild > 0);
                          DimensionElementComponentAddDirect('Account Detaile', vElement ,sChild, 1);
                     EndIF;
                    nChild = nChild - 1;
                
                End;
       EndIf;
nElement = nElement  -1;

End;

nElement= DIMSIZ('Account Detaile');

While (nElement >0);
    vElement= DIMNM('Account Detaile' , nElement) ;
    sElType = DType ( 'Account Detaile'  ,  vElement );
    IF ( sElType @= 'C' );
    nChild = ELCOMPN('Project and Investment Account', vElement);
              While (nChild >0 );
                    sChild = ELCOMP('Project and Investment Account', vElement , nChild  );
                     IF (nChild > 0);
                          DimensionElementComponentAddDirect('Account Detaile', vElement ,sChild, 1);
                     EndIF;
                    nChild = nChild - 1;
                
                End;
       EndIf;
nElement = nElement  -1;

End;


#04112020
#Update Expenditure Hierarchy
sParent ='Expenditure' ;
sChild =  '050000';
DIMENSIONELEMENTCOMPONENTADD ( 'Account Detaile' , sParent , sChild , 1 );

sChild =  'All Asset Types';
DIMENSIONELEMENTCOMPONENTADD ( 'Account Detaile' , sParent , sChild , 1 );

sChild =  'All Payroll';
DIMENSIONELEMENTCOMPONENTADD ( 'Account Detaile' , sParent , sChild , 1 );

sChild =  'ALL';
DIMENSIONELEMENTCOMPONENTADD ( 'Account Detaile' , sParent , sChild , 1 );

sChild =  '030000';
DIMENSIONELEMENTCOMPONENTADD ( 'Account Detaile' , sParent , sChild , 1 );

sChild =  '080000';
DIMENSIONELEMENTCOMPONENTADD ( 'Account Detaile' , sParent , sChild , 1 );

#update Payroll Hierarchy

sParent ='All Payroll' ;

sChild =  'Payroll';
DIMENSIONELEMENTCOMPONENTADD ( 'Account Detaile' , sParent , sChild , 1 );

sChild =  'New Hires';
DIMENSIONELEMENTCOMPONENTADD ( 'Account Detaile' , sParent , sChild , 1 );

sChild =  'Other Payroll';
DIMENSIONELEMENTCOMPONENTADD ( 'Account Detaile' , sParent , sChild , 1 );

sChild =  'Localization differences';
DIMENSIONELEMENTCOMPONENTADD ( 'Account Detaile' , sParent , sChild , 1 );

sChild =  'Workers salaries';
DIMENSIONELEMENTCOMPONENTADD ( 'Account Detaile' , sParent , sChild , 1 );

sChild =  'Health Insurance';
DIMENSIONELEMENTCOMPONENTADD ( 'Account Detaile' , sParent , sChild , 1 );

sChild =  'Promotions';
DIMENSIONELEMENTCOMPONENTADD ( 'Account Detaile' , sParent , sChild , 1 );

sChild =  'Localization Difference-Health Insurance';
DIMENSIONELEMENTCOMPONENTADD ( 'Account Detaile' , sParent , sChild , 1 );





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
