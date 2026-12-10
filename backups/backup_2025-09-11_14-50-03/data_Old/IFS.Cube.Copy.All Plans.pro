601,100
602,"IFS.Cube.Copy.All Plans"
562,"NULL"
586,"Income Plan"
585,"Income Plan"
564,"apps"
565,"zAAvuFx^U5TBJ;d>EmHFYDbqi6ewFnop=jN?i_4D0L\cez`=k@wAB]X`OA29YV\vc6pxp?OqiJCMDnwPeEE@vk@ehRNBuoLxPsyEuS2<n^Q@R=q3bFWSg9QLe8mnBM2TXm9U;lYGEud\C^_WUpfUOSo=2kJ0?y=DOax1jO<9eQsm=jaiCmh^[tRtI?u_sB6mQ_v0Ap\R"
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
589,
568,""""
570,خطة الإيرادات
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
572,24

#****Begin: Generated Statements***
#****End: Generated Statements****


#================= Execute All Processes that copy from Plan Module to Budget Module====================#

returnResult = EXECUTEPROCESS( 'IFS.Cube.Copy.Assets Plan');

returnResult = EXECUTEPROCESS( 'IFS.Cube.Copy.Expense Plan');

returnResult = EXECUTEPROCESS( 'IFS.Cube.Copy.Income Plan');

#returnResult = EXECUTEPROCESS( 'IFS.Cube.Copy.Initiative Plan');

returnResult = EXECUTEPROCESS( 'IFS.Cube.Copy.Investments Plan');

returnResult = EXECUTEPROCESS( 'IFS.Cube.Copy.Sparisty.Payroll Plan');

returnResult = EXECUTEPROCESS( 'IFS.Cube.Copy.Payroll Plan');

returnResult = EXECUTEPROCESS( 'IFS.Cube.Data.Copy.Plan.New Hire Budget');

returnResult = EXECUTEPROCESS( 'IFS.Cube.Copy.Other Payroll Plan');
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
