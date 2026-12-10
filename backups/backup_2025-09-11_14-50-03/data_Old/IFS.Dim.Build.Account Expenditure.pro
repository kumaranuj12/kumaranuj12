601,100
602,"IFS.Dim.Build.Account Expenditure"
562,"NULL"
586,
585,
564,
565,"e_S3xa:Bn>4u3hY2UQzU];q0926ayR@:>I:3xyT9[u<@4qV`TiQ<V8sSt[V?QBQZd>pt6JjDWTYe7D_I8_ZO4ENc1EQboGoZzE@L1_>0;zD\>89TosAo7rEtMMsdsrl>N1p[lIse_wHcQ9Ed4zJ30s[[5u?J?sa]cKXb]3fiD`=sQK5gdYZ1qOd2>BQBZ6xERwKd5P4L"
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
572,122

#****Begin: Generated Statements***
#****End: Generated Statements****




## first we need to execute Expensess and asset Process


ExecuteProcess('IFS.Dim.Build.Expense Account', 'DimName', 'Account Expenditure');
ExecuteProcess('IFS.Dim.Build.Asset Type', 'DimName', 'Account Expenditure');
#18102020
ExecuteProcess('Lauren.Dim.Build.Activity Debug', 'DimName', 'Account Expenditure');


##ADD This Element for Complete New hirarcy

DIMENSIONELEMENTINSERT ( 'Account Expenditure' , '' , 'ALL Accounts' , 'N' );
DIMENSIONELEMENTINSERT ( 'Account Expenditure' , '' , 'Total Payroll' , 'N' );
DIMENSIONELEMENTINSERT ( 'Account Expenditure' , '' , 'Payroll' , 'N' );
DIMENSIONELEMENTINSERT ( 'Account Expenditure' , '' , 'Other Payroll' , 'N' );
DIMENSIONELEMENTINSERT ( 'Account Expenditure' , '' , 'New Hires' , 'N' );


sParent ='ALL Accounts' ;
sChild =  '050000';


DIMENSIONELEMENTCOMPONENTADD ( 'Account Expenditure' , sParent , sChild , 1 );

##18102020
sParent ='ALL Accounts' ;
sChild =  '040000';


DIMENSIONELEMENTCOMPONENTADD ( 'Account Expenditure' , sParent , sChild , 1 );



sParent ='ALL Accounts' ;
sChild =  'All Asset Types' ;


DIMENSIONELEMENTCOMPONENTADD ( 'Account Expenditure' , sParent , sChild , 1 );

## ------------------------------------------------------------------------------ADD Payroll Elemet hirarcy

sParent = 'Total Payroll' ;
sChild = 'Payroll'  ;


DIMENSIONELEMENTCOMPONENTADD ( 'Account Expenditure' , sParent , sChild , 1 );

sParent = 'Total Payroll' ;
sChild = 'Other Payroll'  ;


DIMENSIONELEMENTCOMPONENTADD ( 'Account Expenditure' , sParent , sChild , 1 );


sParent =  'Total Payroll';
sChild = 'New Hires' ;


DIMENSIONELEMENTCOMPONENTADD ( 'Account Expenditure' , sParent , sChild , 1 );




sParent ='ALL Accounts' ;
sChild =  'Total Payroll' ;


DIMENSIONELEMENTCOMPONENTADD ( 'Account Expenditure' , sParent , sChild , 1 );


##----------------------------------------------------------------

sElem =  'ALL Accounts';
sName =  'إجمالي النفقات';
IF (sElem @<> '');
     ATTRPUTS (sName,  'Account Expenditure', sElem, 'Name');
ENDIF;




sElem =  'All Asset Types';
sName =  'إجمالي الاصول';
IF (sElem @<> '');
     ATTRPUTS (sName,  'Account Expenditure', sElem, 'Name');
ENDIF;

sElem =  'Total Payroll';
sName =  'إجمالي الرواتب';
IF (sElem @<> '');
     ATTRPUTS (sName,  'Account Expenditure', sElem, 'Name');
ENDIF;

sElem =  'Payroll';
sName =  'الرواتب';
IF (sElem @<> '');
     ATTRPUTS (sName,  'Account Expenditure', sElem, 'Name');
ENDIF;


sElem =  'Other Payroll';
sName =  'رواتب و اجور أخرى';
IF (sElem @<> '');
     ATTRPUTS (sName,  'Account Expenditure', sElem, 'Name');
ENDIF;


sElem =  'New Hires';
sName =  'الإستحداث';
IF (sElem @<> '');
     ATTRPUTS (sName,  'Account Expenditure', sElem, 'Name');
ENDIF;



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
