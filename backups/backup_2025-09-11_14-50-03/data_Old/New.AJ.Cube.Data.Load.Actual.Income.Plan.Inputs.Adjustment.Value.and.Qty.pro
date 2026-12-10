601,100
602,"New.AJ.Cube.Data.Load.Actual.Income.Plan.Inputs.Adjustment.Value.and.Qty"
562,"ODBC"
586,"PROD"
585,"PROD"
564,"xxag_bdg"
565,"y<ZXUfKUZUS13]vJHbe5WKuXniZsm>Vy6UZJfYcyWrYE7wXd`xJ650mG=8\TA]hDd<Xg1TWYk6[:h32R_nZpNCS]C:g7@tsjScDg;EUfT\1^K4kw5G3k?>\rXEwi>A<7\hG3foW3eIui1Hfk7Pj`lG[0aq4bMCt7qMZHTGsEfsIPjR84ZT>Bsdm:=j<uK]?}hChCXtIx"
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
SELECT Name as vActivityName, Department_No as vDepartment_No,GL_YEAR as vGL_YEAR,
TRX_Year as vYear, SUM(FUNCTIONAL_AMOUNT) as vAMOUNT, SUM(TOTAL_COUNT) as vQTY,GL_MONTH as vGL_MONTH
FROM XXAG_REVENUE_ACTUAL_V
GROUP BY  Department_No, Name, TRX_Year,GL_MONTH,GL_YEAR
567,","
588,"."
589,","
568,""""
570,
571,
569,0
592,0
599,1000
560,3
pFirstYear
pLastYear
pLastMonth
561,3
2
2
2
590,3
pFirstYear,"2022"
pLastYear,"2024"
pLastMonth,"7"
637,3
pFirstYear,""
pLastYear,""
pLastMonth,""
577,7
VACTIVITYNAME
VDEPARTMENT_NO
VGL_YEAR
VYEAR
VAMOUNT
VQTY
VGL_MONTH
578,7
2
2
2
2
1
1
2
579,7
1
2
3
4
5
6
7
580,7
0
0
0
0
0
0
0
581,7
0
0
0
0
0
0
0
582,7
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=33ColType=827
VarType=33ColType=827
VarType=32ColType=827
603,0
572,67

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


# Turn of Log Changes
CubeName = 'New Income Plan';
#OriginalLog= CubeGetLogChanges(CubeName);
CubeSetLogChanges(CubeName, 0);

#=========================
# Unlimit the maximum number of errors.

MinorErrorLogMax = -1;

#=============================
#  Prepare source year as text element


 nYear = StringToNumber ( pLastYear );
 nPreYear1 = nYear - 1;
 nPreYear2 = nYear - 2;
 nPreYear3 = nYear - 3; 
 nPlan = nYear + 1;

 sPreYear1 = NumberToString( nPreYear1 );
 sPreYear2 = NumberToString( nPreYear2 );
 sPreYear3 = NumberToString( nPreYear3 );
 sPlan = NumberToString( nPlan );

pPlan =  'Plan ' | sPlan;




ViewZeroOut('New Income Plan','View Zero Out - Adjustment');


573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,41

#****Begin: Generated Statements***
#****End: Generated Statements****


sCurrentBudgetYear =    CellGetS( 'cGeneral Settings', 'Current Budget', 'Value' );

VSysProgram=sCurrentBudgetYear | ' - ' |VDepartment_No | ' - ' | '9999';


 #===============================
#   Write Actual value to target cube

IF(VGL_YEAR @= pLastYear & StringToNumber(VGL_MONTH) <= stringtonumber(pLastMonth));

PLM = stringtonumber(PLastMonth);
 nEstimatedYearValue = ( VAmount \ PLM ) * 12;
CELLINCREMENTN(nEstimatedYearValue,'New Income Plan',pPLan,  VACTIVITYNAME, VSysProgram,'This Year Adjustment Value');

Asciioutput('D:\TM1 Servers\AJDOF_Budget\Outputfiles\Amount1.csv',VACTIVITYNAME,VYear,NumberToString(VAmount),VGL_MONTH,VGL_YEAR,NumberToString(nEstimatedYearValue));

 nEstimatedYearQTY = ( VQTY \ PLM ) * 12;
CELLPUTN( nEstimatedYearQTY,'New Income Plan',pPLan,  VACTIVITYNAME, VSysProgram,'This Year Adjustment Qty');

#elseif  (sPreYear1@= vYear);

#CELLPUTN(VAMOUNT,'New Income Plan',pPLan,  VACTIVITYNAME, VSysProgram,'Actual-1 Value');
CELLPUTN(VQTY,'New Income Plan',pPLan,  VACTIVITYNAME, VSysProgram,'Actual-1 Qty');

#elseif (  sPreYear2 @=vYear);

#CELLPUTN(VAMOUNT,'New Income Plan',pPLan,  VACTIVITYNAME, VSysProgram,'Actual-2 Value');
CELLPUTN(VQTY,'New Income Plan',pPLan,  VACTIVITYNAME, VSysProgram,'Actual-2 Qty');

#elseif ( sPreYear3@=  vYear);

#CELLPUTN(nEstimatedYearValue,'New Income Plan',pPLan,  VACTIVITYNAME, VSysProgram,'Actual-3 Value');
#CELLPUTN(VQTY,'New Income Plan',pPLan,  VACTIVITYNAME, VSysProgram,'Actual-3 Qty');


endif;
575,8

#****Begin: Generated Statements***
#****End: Generated Statements****


# Return the Log Change Value to the one Before the Process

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
