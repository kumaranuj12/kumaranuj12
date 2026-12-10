601,100
602,"AJ.Cube.Data.Load.Actual.Income Plan - Inputs - Actual Value"
562,"ODBC"
586,"BDG_101"
585,"BDG_101"
564,"bdg_101"
565,"i3;GpDbO7h;^L]EX5f15_2<Kc78y?kv4olTK]MZXR[MJ0i4^EQg;j6U`c4Z7l@0QO:Mo7`fjVU9Er<2@Dy`]mHf2b9eGSeLGL\jD]NVJL[PTZt^oy^[s\LJeEOE9mPeg3hnhD\yCedUDygwJM]w8ue34man<Y?7AfTbu><L@gjGG<@=ffoWBB@Q:sQvOL4anrTGCnVA8"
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
TRX_Year as vYear,  SUM(FUNCTIONAL_AMOUNT) as vAMOUNT, SUM(TOTAL_COUNT) as vQTY
FROM XXAG_REVENUE_ACTUAL_V
GROUP BY  Department_No, Name, TRX_Year;
567,","
588,"."
589,","
568,""""
570,
571,
569,0
592,0
599,1000
560,2
pFirstYear
pLastYear
561,2
2
2
590,2
pFirstYear,"2018"
pLastYear,"2021"
637,2
pFirstYear,""
pLastYear,""
577,5
VACTIVITYNAME
VDEPARTMENT_NO
VYEAR
VAMOUNT
VQTY
578,5
2
2
2
1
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
VarType=33ColType=827
VarType=33ColType=827
603,0
572,63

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
CubeName = 'Income Plan';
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


573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,38

#****Begin: Generated Statements***
#****End: Generated Statements****

VSysProgram= VDEPARTMENT_NO | ' - ' | '9999';


 #===============================
#   Write Actual value to target cube

#IF(VGL_YEAR @= pLastYear & StringToNumber(VGL_MONTH) <= stringtonumber(pLastMonth));

#PLM = stringtonumber(PLastMonth);
# nEstimatedYearValue = ( VAmount \ PLM ) * 12;
#CELLINCREMENTN(nEstimatedYearValue,'Income Plan',pPLan,  VACTIVITYNAME, VSysProgram,'This Year Adjustment Value');

#Asciioutput('D:\TM1 Servers\AJDOF_Budget\Outputfiles\Amount1.csv',VACTIVITYNAME,VYear,NumberToString(VAmount),VGL_MONTH,VGL_YEAR,NumberToString(nEstimatedYearValue));

 #nEstimatedYearQTY = ( VQTY \ PLM ) * 12;
#CELLPUTN( nEstimatedYearQTY,'Income Plan',pPLan,  VACTIVITYNAME, VSysProgram,'This Year Adjustment Qty');

if  (sPreYear1@= vYear);

CELLPUTN(VAMOUNT,'Income Plan',pPLan,  VACTIVITYNAME, VSysProgram,'Actual-1 Value');
CELLPUTN(VQTY,'Income Plan',pPLan,  VACTIVITYNAME, VSysProgram,'Actual-1 Qty');

elseif (  sPreYear2 @=vYear);

CELLPUTN(VAMOUNT,'Income Plan',pPLan,  VACTIVITYNAME, VSysProgram,'Actual-2 Value');
CELLPUTN(VQTY,'Income Plan',pPLan,  VACTIVITYNAME, VSysProgram,'Actual-2 Qty');

elseif ( sPreYear3@=  vYear);

CELLPUTN(VAMOUNT,'Income Plan',pPLan,  VACTIVITYNAME, VSysProgram,'Actual-3 Value');
CELLPUTN(VQTY,'Income Plan',pPLan,  VACTIVITYNAME, VSysProgram,'Actual-3 Qty');


endif;
575,7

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
