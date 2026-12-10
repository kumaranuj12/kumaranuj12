601,100
602,"IFS.Cube.Data.Load.Actual.Income Plan"
562,"NULL"
586,"Income Plan"
585,"Income Plan"
564,"apps"
565,"jTS=]49B;1epCN;A@bNqqZEsktzWWY9;pQpj94mxkIRjZ~0>Q1inALyvYwKV<ZA\>c]|PjOEVo@?y;o1[_F@\@I2pPJHa^xAwvE7gmTCvS`Zm[tS8uat`cp7tSH6UXxbijTCSM=TVpEW5rL<QIiBRkGJibqF_8L=NbNcQRHeM<Cu=pG[jOnCqmiji;AQynqi1`imSsg]"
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
566,4
SELECT Name as vActivityName, Department_No as vDepartment_No,
TRX_Year as Year, SUM(AMOUNT) as vAMOUNT, SUM(TOTAL_COUNT) as vQTY
FROM XXAG_REVENUE_ACTUAL_V
GROUP BY  Department_No, Name, TRX_Year
567,","
588,"."
589,","
568,""""
570,خطة الإيرادات
571,
569,0
592,0
599,1000
560,1
pPlan
561,1
2
590,1
pPlan,"Plan 2022"
637,1
pPlan,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,38

#****Begin: Generated Statements***
#****End: Generated Statements****




# Turn of Log Changes
#CubeName = 'Income Plan';
#OriginalLog= CubeGetLogChanges(CubeName);
#CubeSetLogChanges(CubeName, 0);



 sMonth = CellGetS( 'cGeneral Settings', 'Last Actual Month' , 'Value' );
 nMonth = ATTRN ('Month' ,  DimensionElementPrincipalName( 'Month' , sMonth ) , 'MonthNumber' );
 ssMonth  = NumberToString ( nMonth );



#=============================
#  Prepare source year as text element

 sYear = ATTRS( 'Plan' , pPlan , 'Year-1');

 nYear = StringToNumberEx ( sYear , '' , '' );

 nPreYear3 = nYear - 3; 


 sPreYear3 = NumberToString( nPreYear3 );

#returnResult = EXECUTEPROCESS( 'IFS.Cube.Data.Load.Actual.Income Plan - Inputs', 'pFirstYear',sPreYear3, 'pLastYear', sYear, 'pLastMonth', ssMonth);


returnResult = EXECUTEPROCESS( 'AJ.Cube.Data.Load.Actual.Income Plan - Inputs - Adjustment Value and Qty', 'pFirstYear',sPreYear3, 'pLastYear', sYear, 'pLastMonth', ssMonth);

returnResult = EXECUTEPROCESS( 'AJ.Cube.Data.Load.Actual.Income Plan - Inputs - Actual Value', 'pFirstYear',sPreYear3, 'pLastYear', sYear);
573,6

#****Begin: Generated Statements***
#****End: Generated Statements****



574,15

#****Begin: Generated Statements***
#****End: Generated Statements****

#VSysProgram= VDEPARTMENT_NO | ' - ' | '9999';

#CELLPUTN(VAMOUNT,'Income Plan',pPLan,  VACTIVITYNAME, VSysProgram,'This Year Adjustment Value');

#CELLPUTN(VQTY,'Income Plan',pPLan,  VACTIVITYNAME, VSysProgram,'This Year Adjustment Qty');






575,8

#****Begin: Generated Statements***
#****End: Generated Statements****


# Return the Log Change Value to the one Before the Process

#CubeSetLogChanges(CubeName, OriginalLog);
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
