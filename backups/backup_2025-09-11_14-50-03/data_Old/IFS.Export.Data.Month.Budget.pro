601,100
602,"IFS.Export.Data.Month.Budget"
562,"NULL"
586,
585,
564,
565,"lcinp=fIcnR>aRQ1r57S39OM1IcAatV@A1XmjFrYhh5uZ[b2NsCj0F8VAb5N2fY<sn?6nowQYU;15WL>Ibe9qXFy>J7w[5`1QL=ldLA44UliDBS>\]6AyAw?s=1;?Zg8VAcScJEB^aLH4n8woJ=g\=aY6Snx6dCtgpBSZ9HDDwTBv]W;_jVy[2;_=O6M6suB_?UabQ[9"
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
560,1
pYear
561,1
2
590,1
pYear,"2019"
637,1
pYear,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,103

#****Begin: Generated Statements***
#****End: Generated Statements****


#========== Open ODBC Connection =========#

ODBCOpen('SQLSERVER', 'sa', '123456');

CubeName =  'Expenses Allocation';
DimOPProg = 'Operation Program';
AccountNumber = '050000';

##=====================================##
#========= Empty table in Database ==========#

#        ODBCOutput('SQLSERVER' , 
#                                           Expand( '
#                                                      DELETE FROM [MonthBudget]
#                                                          ')
#                            );

#=========== Loop ========#

nElementIndex = 1;

 nDimSiz = DimSiz ( DimOPProg );
 sDimSiz = NumberToString( nDimSiz );

#ASCIIOutput('C:\Users\IFS3\Desktop\test\ok', sDimSiz );

#while (  DimNM ( DimOPProg, nElementIndex)  @<> '0' );
while ( nDimSiz >= nElementIndex  );


  sDimOPProg = DimNM( DimOPProg, nElementIndex);

#ASCIIOutput('C:\Users\IFS3\Desktop\test\ok', sDimSiz  );

 if (ELCOMPN( DimOPProg ,sDimOPProg ) =  0);

ASCIIOutput('C:\Users\IFS3\Desktop\test\ok', sDimSiz , sDimOPProg  );

#=========== Sub string the value to get Dep & Prog numbers ========#


 sDepartmentNo = SUBST ( sDimOPProg , 1 , 4 );
 sProgramNo = SUBST (  sDimOPProg , 8 , 4 );


#=========== Insert in DataBase =============#

 nJanValue = CellGetN( CubeName , sDimOPProg , AccountNumber , pYear , 'Jan' , 'Budget' , 'Cash' , 'Final Value' );
 nFebValue = CellGetN( CubeName , sDimOPProg , AccountNumber , pYear , 'Feb' , 'Budget' , 'Cash' , 'Final Value' );
 nMarValue = CellGetN( CubeName , sDimOPProg , AccountNumber , pYear , 'Mar' , 'Budget' , 'Cash' , 'Final Value' );
 nAprValue = CellGetN( CubeName , sDimOPProg , AccountNumber , pYear , 'Apr' , 'Budget' , 'Cash' , 'Final Value' );
 nMayValue = CellGetN( CubeName , sDimOPProg , AccountNumber , pYear , 'May' , 'Budget' , 'Cash' , 'Final Value' );
 nJunValue = CellGetN( CubeName , sDimOPProg , AccountNumber , pYear , 'Jun' , 'Budget' , 'Cash' , 'Final Value' );
 nJulValue = CellGetN( CubeName , sDimOPProg , AccountNumber , pYear , 'Jul' , 'Budget' , 'Cash' , 'Final Value' );
 nAugValue = CellGetN( CubeName , sDimOPProg , AccountNumber , pYear , 'Aug' , 'Budget' , 'Cash' , 'Final Value' );
 nSepValue = CellGetN( CubeName , sDimOPProg , AccountNumber , pYear , 'Sep' , 'Budget' , 'Cash' , 'Final Value' );
 nOctValue = CellGetN( CubeName , sDimOPProg , AccountNumber , pYear , 'Oct' , 'Budget' , 'Cash' , 'Final Value' );
 nNovValue = CellGetN( CubeName , sDimOPProg , AccountNumber , pYear , 'Nov' , 'Budget' , 'Cash' , 'Final Value' );
 nDecValue = CellGetN( CubeName , sDimOPProg , AccountNumber , pYear , 'Dec' , 'Budget' , 'Cash' , 'Final Value' );

if (  nJanValue <> 0 %  nFebValue <> 0 %  nMarValue <> 0 %  nAprValue <> 0
%  nMayValue <> 0
% nJunValue <> 0
% nJulValue <> 0
% nAugValue <> 0
% nSepValue <> 0
% nOctValue <> 0
% nNovValue <> 0
%  nDecValue <> 0);


        ODBCOutput('SQLSERVER' , 
                                            Expand( '
                                                      INSERT INTO 
                                                            MonthBudget ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit ) 
                                                      VALUES ( ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999984'' , ''%pYear%'' , ''Jan'' , %nJanValue%  ) ,
                                                                     ( ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999984'' , ''%pYear%'' , ''Feb'' , %nFebValue%  ) , 
                                                                     ( ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999984'' , ''%pYear%'' , ''Mar'' , %nMarValue%  ) , 
                                                                     ( ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999984'' , ''%pYear%'' , ''Apr'' , %nAprValue%  ) , 
                                                                     ( ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999984'' , ''%pYear%'' , ''May'' , %nMayValue%  ) , 
                                                                     ( ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999984'' , ''%pYear%'' , ''Jun'' , %nJunValue%  ) , 
                                                                     ( ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999984'' , ''%pYear%'' , ''Jul'' , %nJulValue%  ) , 
                                                                     ( ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999984'' , ''%pYear%'' , ''Aug'' , %nAugValue%  ) , 
                                                                     ( ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999984'' , ''%pYear%'' , ''Sep'' , %nSepValue%  ) , 
                                                                     ( ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999984'' , ''%pYear%'' , ''Oct'' , %nOctValue%  ) , 
                                                                     ( ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999984'' , ''%pYear%'' , ''Nov'' , %nNovValue%  ) , 
                                                                     ( ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999984'' , ''%pYear%'' , ''Dec'' , %nDecValue%  ) 
'
                                                         ) 
                       );
endif;
endif; 

 nElementIndex = nElementIndex +1 ;

END;

##===================================##
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,6

#****Begin: Generated Statements***
#****End: Generated Statements****


ODBCClose('SQLSERVER');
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
