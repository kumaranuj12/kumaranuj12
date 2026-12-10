601,100
602,"New.AJ.Data.Load.Actual.Income.Plan.Inputs"
562,"ODBC"
586,"DOF"
585,"DOF"
564,"xxag_bdg"
565,"htyX7T1sikQ@o\rI@ZBhJ=60WBSKyn6q]6`?6j`ui`?C8zxsR]1``GRy9v4lSVjDXnZiQ`fNN<hHJ0LZfFVyWiZZVPd7PwX@SfSJE]<gT5vyK?igcdqjD49SIXPAuqiiglRE<0cpJYzGnr5H0FVisHo9rufh6]IVYs4aIms0>I2In2DUDLKOz16h^T7xo[OwxC]?zK^I"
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


573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,31

#****Begin: Generated Statements***
#****End: Generated Statements****

sCurrentBudgetYear =    CellGetS( 'cGeneral Settings', 'Current Budget', 'Value' );

VSysProgram=sCurrentBudgetYear | ' - ' |VDepartment_No | ' - ' | '9999';




 #===============================
#   Write Actual value to target cube

if  (sPreYear1@= vYear);

CELLPUTN(VAMOUNT,CubeName,pPLan,  VACTIVITYNAME, VSysProgram,'Actual-1 Value');
CELLPUTN(VQTY, CubeName,pPLan,  VACTIVITYNAME, VSysProgram,'Actual-1 Qty');

elseif (  sPreYear2 @=vYear);

CELLPUTN(VAMOUNT,CubeName,pPLan,  VACTIVITYNAME, VSysProgram,'Actual-2 Value');
CELLPUTN(VQTY,CubeName,pPLan,  VACTIVITYNAME, VSysProgram,'Actual-2 Qty');

elseif ( sPreYear3@=  vYear);

CELLPUTN(VAMOUNT,CubeName,pPLan,  VACTIVITYNAME, VSysProgram,'Actual-3 Value');
CELLPUTN(VQTY,CubeName,pPLan,  VACTIVITYNAME, VSysProgram,'Actual-3 Qty');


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
