601,100
602,"AJ.Cube.Data.Load.Actual.Payroll Actual"
562,"NULL"
586,"BDG"
585,"BDG"
564,"apps"
565,"qJx[dW;UE\1I2^Q?>eqC9Lp;LV[sbbQ?mrEE5hCp3wKxNq0fha]aM96ns^?X:z@c;kHqPc6_3C@@VTY@a74L?bp5Y5?Z[qGihD5Hs3TAIf78JGx3f_tMDcn:8_V8h`853:Pi2TIaBEFz@fHqWX0Xo6wsJh7wXTsuXX<g0DHGsn4>`a6C>fYuq^CG@ptH>lse1^A]:Dlm"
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
566,48
SELECT *
FROM
(
SELECT pr.employee_number,
       BASIC_SALAY, 
       COMPLEMENTARY, 
       CHILD_ALLOWANCE, 
       WORK_ALLOWANCE,
       SCIENTIFIC_DEGREE, 
       PHONE_ALLOWANCE, 
       OTHER_ALLOWANCE + SPECIAL_ALLOWANCE + PD_SPECIAL_LOCAL AS OTHER_ALLOANCE_Total , 
       SOCIAL, 
       position, 
       grade 
FROM XXAG_IBM_PAYROLL_CURR_EMP pr 
LEFT OUTER JOIN XXAG_IBM_HR_CURR_EMP bd ON pr.employee_number = bd.employee_number
WHERE pr.program_number NOT IN ( '0000' , '00' )
UNION ALL
SELECT pr.employee_number,
       BASIC_SALAY, 
       COMPLEMENTARY, 
       CHILD_ALLOWANCE, 
       WORK_ALLOWANCE,
       SCIENTIFIC_DEGREE, 
       PHONE_ALLOWANCE, 
       OTHER_ALLOWANCE + SPECIAL_ALLOWANCE + PD_SPECIAL_LOCAL AS OTHER_ALLOANCE_Total , 
       SOCIAL, 
       POSITION_NAME AS position, 
       grade 
FROM XXAG_IBM_PAYROLL_OLD_VACANCY pr 
--LEFT OUTER JOIN XXAG_IBM_HR_OLD_VACANCY bd ON pr.employee_number = bd.employee_number
WHERE pr.program_number NOT IN ( '0000' , '00' )
UNION ALL
SELECT pr.employee_number,
       BASIC_SALAY, 
       COMPLEMENTARY, 
       CHILD_ALLOWANCE, 
       WORK_ALLOWANCE,
       SCIENTIFIC_DEGREE, 
       PHONE_ALLOWANCE, 
       OTHER_ALLOWANCE + SPECIAL_ALLOWANCE + PD_SPECIAL_LOCAL AS OTHER_ALLOANCE_Total , 
       SOCIAL, 
       POSITION_NAME AS POSITION, 
       grade 
FROM XXAG_IBM_PAYROLL_NEW_VACANCY pr 
--LEFT OUTER JOIN XXAG_IBM_HR_NEW_VACANCY bd ON pr.employee_number = bd.employee_number
WHERE pr.program_number NOT IN ( '0000' , '00' )
) AS INNER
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
572,8

#****Begin: Generated Statements***
#****End: Generated Statements****

EXECUTEPROCESS ( 'IFS.Cube.Data.Load.Actual.Payroll Actual.Current' );
EXECUTEPROCESS ( 'IFS.Cube.Data.Load.Actual.Payroll Actual.NewVacancies' );
EXECUTEPROCESS ( 'IFS.Cube.Data.Load.Actual.Payroll Actual.OldVacancies' );

573,6

#****Begin: Generated Statements***
#****End: Generated Statements****



574,9

#****Begin: Generated Statements***
#****End: Generated Statements****






575,8

#****Begin: Generated Statements***
#****End: Generated Statements****

ExecuteProcess('Nationality Update');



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
