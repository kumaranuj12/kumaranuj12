601,100
602,"New.AJ.Data.Load.Actual.Income.Allocation.Without.Receivable"
562,"ODBC"
586,"DOF"
585,"DOF"
564,"xxag_bdg"
565,"ij8uHeYE=iVdiw>`>_]43tB:rFj?eUAGeE2P\AL>q=4ycpHb:Kn>uu?a300meYgdW^ugA;0<L4YVdG8SBGm9yR`IW>j7:_d\rTsbh0TrlT<8f;bW^OG1Lfg`UCBG3k3Xpx]eE@rW2FBIY\]E>LRz6t?]qzd`w\`<v^mNN7oFHRc3bBA=K=6WWO858VWRW[OpXzPF:iil"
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
566,8
SELECT ACCOUNT as vActivityName, Department_No as vDepartment_No,
PERIOD_YEAR as vYear, CAST(PERIOD_NUM as INT) as vMonth,  SUM(ACCOUNTED_AMOUNT) as vAMOUNT
FROM XXAG_BUD_INT_JE_BAL_V
WHERE 
PERIOD_YEAR='?PYear?' 
AND SOURCE <> 'Receivables'
AND PROGRAM_NO = '9999'
GROUP BY  Department_No, ACCOUNT, PERIOD_YEAR , PERIOD_NUM
567,","
588,"."
589,","
568,""""
570,
571,
569,0
592,0
599,1000
560,1
PYear
561,1
2
590,1
PYear,"2022"
637,1
PYear,""
577,5
VACTIVITYNAME
VDEPARTMENT_NO
VYEAR
VMONTH
VAMOUNT
578,5
2
2
2
2
1
579,5
1
2
3
4
5
580,5
0
0
0
0
0
581,5
0
0
0
0
0
582,5
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=33ColType=827
603,0
572,54

#****Begin: Generated Statements***
#****End: Generated Statements****


#================================ Open ODBC Connection =========================#

# Get server type configuration

  sServerType =    CellGetS( 'cGeneral Settings', 'Server type', 'Value' );

# Check RunMode if Development 1 or Production 2 to retrive server name
   
   If ( sServerType @= 'Dev' );
       sODBCname = CellGetS( 'cDB Configuration', 'Development', 'Import', 'ODBC Name' );
       sUser = CellGetS( 'cDB Configuration', 'Development', 'Import', 'User' );
       sPassword = CellGetS( 'cDB Configuration', 'Development', 'Import', 'Password' );

   ElseIf ( sServerType @= 'Prod' );
       sODBCname = CellGetS( 'cDB Configuration', 'Production', 'Import', 'ODBC Name' );
       sUser = CellGetS( 'cDB Configuration', 'Production', 'Import', 'User' );
       sPassword = CellGetS( 'cDB Configuration', 'Production', 'Import', 'Password' );
   Else;
       ProcessQuit;
   EndIf;

DataSourceType= 'ODBC' ; 
DataSourceNameForServer = sODBCname ;
DatasourceUserName = sUser  ; 
DatasourcePassword = sPassword ;

#========================================================================================#

#=========================
# Turn of logging on target cube

CubeName = 'New Income Allocation';
CubeSetLogChanges(CubeName, 0);


#ViewZeroOut( CubeName, 'View Zero Out Income Allocation');
#=========================
# Unlimit the maximum number of errors.

MinorErrorLogMax = -1;









573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,35

#****Begin: Generated Statements***
#****End: Generated Statements****




sMonth = DimensionElementPrincipalName ( 'Month', VMONTH );

sCurrentBudgetYear =    CellGetS( 'cGeneral Settings', 'Current Budget', 'Value' );

VSysProgram=sCurrentBudgetYear | ' - ' |VDepartment_No | ' - ' | '9999';

CurrentMonth = CellGetS('cGeneral Settings','Last Actual Month','Value');

MonthCount = ATTRN('Month',CurrentMonth,'MonthNumber');

SourceFileMonth = ATTRN('Month',sMonth,'MonthNumber');

IF(SourceFileMonth > MonthCount);

ELSE;

CELLINCREMENTN( VAmount , CubeName , VSysProgram , vactivityname, PYear , sMonth , 'Actual' , 'Cash' , 'Adjustment' );

Asciioutput('D:\TM1 Servers\AJDOF_Budget\Outputfiles\IncomeActivity.csv',VACTIVITYNAME,VSysProgram,PYear,sMonth,NumberToString(VAMOUNT));

ENDIF;







575,5

#****Begin: Generated Statements***
#****End: Generated Statements****

CubeSetLogChanges(CubeName, 1);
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
