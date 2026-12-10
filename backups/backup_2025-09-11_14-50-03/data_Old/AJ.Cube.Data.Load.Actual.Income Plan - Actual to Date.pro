601,100
602,"AJ.Cube.Data.Load.Actual.Income Plan - Actual to Date"
562,"ODBC"
586,"BDG_101"
585,"BDG_101"
564,"bdg_101"
565,"iW>W?x7rohlI0DS]KJ]uHPGpp1Y`XEr?xXcf?:?Hk5IBwl4Fp3EFE88BnkvD^t:Qlomb7:=rh@\iLvnU\CI`yGXzjIaA;_LYOTm9k0f[?B^^L5[Onxnbh6Drua^B`Ima2XQ:?:h>=HCk8rYN_:Z=PIi8kISWNFEcoM\?Rj>nZtlv30btz68@IMqU]VZ@[01cbgiO2:>r"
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
GL_YEAR= '?pYear?'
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
PYear,"2020"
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

CubeName = 'Income Allocation';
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


vDimName = 'Income Program';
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



574,40

#****Begin: Generated Statements***
#****End: Generated Statements****

sMonth = DimensionElementPrincipalName ( 'Month', VMONTH );

VSysProgram= VDepartment_No | ' - ' | '9999';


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



ExecuteProcess('Lauren.Cube.Data Load.Actual.Income Allocation Without Receivable','PYear',PYear);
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
