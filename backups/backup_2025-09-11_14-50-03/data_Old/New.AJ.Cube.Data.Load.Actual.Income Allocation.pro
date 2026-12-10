601,100
602,"New.AJ.Cube.Data.Load.Actual.Income Allocation"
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
566,6
SELECT Name as vActivityName, Department_No as vDepartment_No,
GL_YEAR as vYear, CAST(GL_MONTH as INT) as vMonth,  SUM(FUNCTIONAL_AMOUNT) as vAMOUNT
FROM XXAG_REVENUE_ACTUAL_V
WHERE 
GL_YEAR= '?PYear?'
GROUP BY  Department_No, Name, GL_YEAR , GL_MONTH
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
572,161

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


#=========================
# Unlimit the maximum number of errors.

MinorErrorLogMax = -1;

#11082020
#ViewZeroOut( CubeName, 'View Zero Out Income Allocation');

#######################################################

ViewName = '_TrgTemp';

IF ( ViewExists ( CubeName, ViewName ) = 1 );
ViewDestroy ( CubeName, ViewName );
ENDIF;

ViewCreate ( CubeName, ViewName );

#######################################################


vDimName = 'Year';
vSubName = '_Trgtemp';


IF ( SubsetExists ( vDimName, vSubName ) = 1 );
SubsetDestroy ( vDimName, vSubName );
ENDIF;


SubsetCreate ( vDimName, vSubName );

SubsetElementInsert ( vDimName, vSubName, PYear, 1 );

ViewSubsetAssign ( CubeName, ViewName, vDimName, vSubName );


#######################################################


vDimName = 'Version';
vSubName = '_Trgtemp';


IF ( SubsetExists ( vDimName, vSubName ) = 1 );
SubsetDestroy ( vDimName, vSubName );
ENDIF;


SubsetCreate ( vDimName, vSubName );

SubsetElementInsert ( vDimName, vSubName, 'Actual', 1 );

ViewSubsetAssign ( CubeName, ViewName, vDimName, vSubName );


#######################################################

vDimName = 'AllocationType';
vSubName = '_Trgtemp';


IF ( SubsetExists ( vDimName, vSubName ) = 1 );
SubsetDestroy ( vDimName, vSubName );
ENDIF;


SubsetCreate ( vDimName, vSubName );

SubsetElementInsert ( vDimName, vSubName, 'Cash', 1 );

ViewSubsetAssign ( CubeName, ViewName, vDimName, vSubName );


#######################################################


vDimName = 'mIncome Allocation';
vSubName = '_Trgtemp';


IF ( SubsetExists ( vDimName, vSubName ) = 1 );
SubsetDestroy ( vDimName, vSubName );
ENDIF;


SubsetCreate ( vDimName, vSubName );

SubsetElementInsert ( vDimName, vSubName, 'Adjustment', 1 );

ViewSubsetAssign ( CubeName, ViewName, vDimName, vSubName );


#######################################################


vDimName = 'New Income Program';
vSubName = 'Leaf Level';

# No need to destroy and create subset as it contains multiple elements which are specific to income allocation

ViewSubsetAssign ( CubeName, ViewName, vDimName, vSubName );


#######################################################

vDimName = 'Month';
vSubName = 'Leaf Level Months';

# No need to destroy and create subset as it contains multiple elements which are specific to income allocation

ViewSubsetAssign ( CubeName, ViewName, vDimName, vSubName );


#######################################################


ViewZeroOut ( CubeName, ViewName );




573,6

#****Begin: Generated Statements***
#****End: Generated Statements****



574,42

#****Begin: Generated Statements***
#****End: Generated Statements****

sMonth = DimensionElementPrincipalName ( 'Month', VMONTH );

sCurrentBudgetYear =    CellGetS( 'cGeneral Settings', 'Current Budget', 'Value' );

VSysProgram=sCurrentBudgetYear | ' - ' |VDepartment_No | ' - ' | '9999';


#CELLPUTN( VAmount , CubeName , VSysProgram , vactivityname , PYear , sMonth , 'Actual' , 'Cash' , 'Adjustment' );


CurrentMonth = CellGetS('cGeneral Settings','Last Actual Month','Value');

MonthCount = ATTRN('Month',CurrentMonth,'MonthNumber');

SourceFileMonth = ATTRN('Month',sMonth,'MonthNumber');

IF(SourceFileMonth > MonthCount);



ELSE;

#CELLPUTN( VAmount , CubeName , VSysProgram , vactivityname , PYear , sMonth , 'Actual' , 'Cash' , 'Adjustment' );
CELLINCREMENTN( VAmount , CubeName , VSysProgram , VACTIVITYNAME , PYear , sMonth , 'Actual' , 'Cash' , 'Adjustment' );


ENDIF;











575,49

#****Begin: Generated Statements***
#****End: Generated Statements****

CubeSetLogChanges(CubeName, 1);


ViewDestroy ( CubeName, ViewName );

#######################################################


vDimName = 'Year';
vSubName = '_Trgtemp';

SubsetDestroy ( vDimName, vSubName );


#######################################################


vDimName = 'Version';
vSubName = '_Trgtemp';

SubsetDestroy ( vDimName, vSubName );


#######################################################

vDimName = 'AllocationType';
vSubName = '_Trgtemp';

SubsetDestroy ( vDimName, vSubName );


#######################################################


vDimName = 'mIncome Allocation';
vSubName = '_Trgtemp';

SubsetDestroy ( vDimName, vSubName );


#######################################################



ExecuteProcess('New.AJ.Data.Load.Actual.Income.Allocation.Without.Receivable','PYear',PYear);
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
