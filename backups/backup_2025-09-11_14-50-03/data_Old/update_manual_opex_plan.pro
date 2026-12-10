601,100
602,"update_manual_opex_plan"
562,"CHARACTERDELIMITED"
586,"\\USVDCVMPADEVA1\e$\TM1Models\PlanOpexDevBalance\DataSources\Imports\Opex_Plan_Load.csv"
585,"\\USVDCVMPADEVA1\e$\TM1Models\PlanOpexDevBalance\DataSources\Imports\Opex_Plan_Load.csv"
564,
565,"sxNiFhJbsZb1RMIQIL]aIwQ;ngnvfRi4E=JNCduA`?`uIheq9jqdnWx>oel>mgic^pl0YVA3uUgYr=ti>es\vRk3SitHynq?K8ID63fE^J2iCNVGNQYuLj_nzZqQiw5H_ZRPPRs\[9WzZJMY;6=7Dm>xmDnQY2vfWXSTSh1TJ\MKVN3M5=Peji_Ol>SuR9AFif7o@zl9"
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
589,","
568,""""
570,
571,
569,1
592,0
599,1000
560,15
pDebug
pZeroCube
pZeroCompany
pZeroBusUnits
pZeroGL_Accounts
pZeroFiscalMonths
pZeroFiscalYears
pEmail
pEmailFile
pZeroAssumptions
pIncrement
pVersion
pFileName
pSourceData
pCantYears
561,15
1
1
2
2
2
2
2
2
2
1
1
2
2
2
1
590,15
pDebug,0
pZeroCube,1
pZeroCompany,""
pZeroBusUnits,""
pZeroGL_Accounts,""
pZeroFiscalMonths,""
pZeroFiscalYears,""
pEmail,"tm1admin@am.jll.com"
pEmailFile,"No"
pZeroAssumptions,0
pIncrement,0
pVersion,"Budget"
pFileName,"Opex_Plan_Load.csv"
pSourceData,"FM"
pCantYears,0
637,15
pDebug,"1 to Debug"
pZeroCube,"1 to Zero Cube"
pZeroCompany,"Company: If pZeroCube = 1, """" """" is all elements, entering a parent will take all children of parent.  entering a single child or multiple children using + between will set those children"
pZeroBusUnits,"BusUnits: If pZeroCube = 1, """" """" is all elements, entering a parent will take all children of parent.  entering a single child or multiple children using + between will set those childrenBusUnits: If pZeroCube = 1, """" """" is all elements, entering a parent will take all children of parent.  entering a single child or multiple children using + between will set those children"
pZeroGL_Accounts,"GL: If pZeroCube = 1, """" """" is all elements, entering a parent will take all children of parent.  entering a single child or multiple children using + between will set those children"
pZeroFiscalMonths,"Fiscal Months: If pZeroCube = 1, """" """" is all elements, entering a parent will take all children of parent.  entering a single child or multiple children using + between will set those children"
pZeroFiscalYears,"Fiscal Years: If pZeroCube = 1, """" """" is all elements, entering a parent will take all children of parent.  entering a single child or multiple children using + between will set those children"
pEmail,"Enter client core team email"
pEmailFile,"Do you want to sent email and file? Yes or No"
pZeroAssumptions,"1 to delete assumptions"
pIncrement,"1 to increment, 0 to make a partial load"
pVersion,"Choose Version"
pFileName,"FileName"
pSourceData,"FM or BlueSky"
pCantYears,""
577,148
vVersion
vYear
vBusUnits
vAccountNumberSource
vCompany
Assumptions1
M01
M02
M03
M04
M05
M06
M07
M08
M09
M10
M11
M12
Assumptions2
M13
M14
M15
M16
M17
M18
M19
M20
M21
M22
M23
M24
Assumptions3
M25
M26
M27
M28
M29
M30
M31
M32
M33
M34
M35
M36
Assumptions4
M37
M38
M39
M40
M41
M42
M43
M44
M45
M46
M47
M48
Assumptions5
M49
M50
M51
M52
M53
M54
M55
M56
M57
M58
M59
M60
Assumptions6
M61
M62
M63
M64
M65
M66
M67
M68
M69
M70
M71
M72
Assumptions7
M73
M74
M75
M76
M77
M78
M79
M80
M81
M82
M83
M84
Assumptions8
M85
M86
M87
M88
M89
M90
M91
M92
M93
M94
M95
M96
Assumptions9
M97
M98
M99
M100
M101
M102
M103
M104
M105
M106
M107
M108
Assumptions10
M109
M110
M111
M112
M113
M114
M115
M116
M117
M118
M119
M120
Assumptions11
M121
M122
M123
M124
M125
M126
M127
M128
M129
M130
M131
M132
578,148
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
2
579,148
1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
16
17
18
19
20
21
22
23
24
25
26
27
28
29
30
31
32
33
34
35
36
37
38
39
40
41
42
43
44
45
46
47
48
49
50
51
52
53
54
55
56
57
58
59
60
61
62
63
64
65
66
67
68
69
70
71
72
73
74
75
76
77
78
79
80
81
82
83
84
85
86
87
88
89
90
91
92
93
94
95
96
97
98
99
100
101
102
103
104
105
106
107
108
109
110
111
112
113
114
115
116
117
118
119
120
121
122
123
124
125
126
127
128
129
130
131
132
133
134
135
136
137
138
139
140
141
142
143
144
145
146
147
148
580,148
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
581,148
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
582,148
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,248
#****Begin: Generated Statements***
#****End: Generated Statements****

#The purpose of the process is to load data to the opex plan cube for the version selected.
#Final user can choose to zero out the data, make a partial load, or accumulate 

CubeLockOverride(1);

#####Constants
cClient = CELLGETS('Global Control', 'Client Name', 'String');
cClientServerName = CELLGETS('Global Control', 'Client Server Name', 'String');
cImportPath = CELLGETS('Global Control','Import Shared Folder', 'String');  
cCube = 'Opex Plan Cube';
cCurrency = 'Local';


IF(pSourceData @='BlueSky');
	cMeasure='BlueSkyValue';
	cMeasureAssumption = 'Assumptions BlueSky';

ELSE;
	cMeasure = 'Value';
	cMeasureAssumption = 'Assumptions';
ENDIF;


cFileName =pFileName;

sFullPath = cImportPath|cFileName;

cProcessName = GetProcessName();
cTimeStamp = TimST(Now,'\Y\m\d\h\i\s');
sRandomInt = NumbertoString( INT( RAND() * 1000));
cDebugFile  = GetProcessErrorFileDirectory|cProcessName|'.'|cTimeStamp;
nRecordProcessedCount = 0;
nRecordPostedCount = 0;
cProcessName = GetProcessName();
sViewZero = cProcessName|' Zero';
pDelimiter = '+';
pSubsetZero = cProcessName|' Zero';
pZeroSubAccounts ='SH1';
sSubType = CELLGETS('Global Control','Client SubAcct Type', 'String');
cConsolidatedPlanning=CellGetS('Global Control','Consolidated level planning','String');
cLevel=CellGetS('Global Control','Select level of planning','String');
cUnassignedElement = 'Unassigned BusUnits AC1';

sYR = 'Fiscal Years';
sAllYR = 'All Fiscal Years';
sBU = 'BusUnits';
sABU = '}ElementAttributes_BusUnits';
sUnassignedBU = 'Unassigned BusUnits' ;
sGL ='GL_Accounts' ;
sAGL = '}ElementAttributes_GL_Accounts';
sUnassignedAcct = 'Unassigned GL' ;
sUnassignedAcctBS = 'Unassigned GL Balance Sheet' ;
sUnassignedAcctPL = 'Unassigned GL PL Account' ;
sUnassignedAcctST = 'Unassigned GL Statistical' ;
sCO ='Company' ;
sACO = '}ElementAttributes_Company';
sUnassignedCompany = 'Unassigned Company';
sSA ='SubAccounts' ;
sASA = '}ElementAttributes_SubAccounts';
sUnassignedSub = 'Unassigned SubAccount';  
sDateAttr = 'CreationDate';

##### Check if Leases Client
cFMorLeases='FM';

IF(DIMIX('Global Control Items', 'Client Tenure Type')<>0);
	cClientIsLease=CellGetS('Global Control', 'Client Tenure Type', 'String');
	IF(cClientIsLease@='Tenure');
		cFMorLeases='Leases';
	ENDIF;
ENDIF;

vGLAL = 0;
vGLAO = 0;
vBusUnitssAL = 0;
vBusUnitssAO = 0;

IF(cFMorLeases@='Leases');
	vGLAL = CELLGETN('Global Control', 'GA Accounts AL Hierarchies', 'Value');
	vGLAO = CELLGETN('Global Control', 'GA Accounts AO Hierarchies', 'Value');
	vBusUnitssAL = CELLGETN('Global Control', 'BusUnits AL Hierarchies', 'Value');
	vBusUnitssAO = CELLGETN('Global Control', 'BusUnits AO Hierarchies', 'Value');
ENDIF;

vGLAH = CELLGETN('Global Control', 'GA Accounts AH Hierarchies', 'Value');
vSAAH = CELLGETN('Global Control', 'Subaccounts AH Hierarchies', 'Value');
vBusUnitssAH = CELLGETN('Global Control', 'BusUnits AH Hierarchies', 'Value');

#######################################Set Debug

nMetaCount = 0;
nDataCount  = 0;

IF( pDebug >=1);
	sFulPath = cImportPath|cFileName;
	#Set Debug file name
	sDebugFile = cDebugFile|'Prolog.debug';

	#Log start time
	AsciiOutput( sDebugFile,'Process Started: '|Timst( Now, '\d-\m-\Y\h:\i:\s') );


	#Log Variables, Constants and Strings
	AsciiOutput( sDebugFile, 'Constants: cClientServerName      : '|cImportPath|cFileName);
	AsciiOutput( sDebugFile, '           cFileName                           : '| cFileName);
	AsciiOutput( sDebugFile, '           sFullPath                             : '| sFullPath);
	AsciiOutput( sDebugFile, '           cCube                                  : '| cCube);
	AsciiOutput( sDebugFile, '           Company Parameter               : '| pZeroCompany);
	AsciiOutput( sDebugFile, '           BusUnits Parameter               : '| pZeroBusUnits);
	AsciiOutput( sDebugFile, '           GL Account Parameter           : '| pZeroGL_Accounts);
	AsciiOutput( sDebugFile, '           Years Parameter                     : '| pZeroFiscalYears);
	AsciiOutput( sDebugFile, '           Months Parameter                   : '| pZeroFiscalMonths);
	AsciiOutput( sDebugFile, '           Version Parameter                   : '| pVersion);

	AsciiOutput( sDebugFile, '           Zero Cube Parameter                   : '| NumberToString(pZeroCube));
	AsciiOutput( sDebugFile, '           Zero Assumptions Parameter                : '| NumberToString(pZeroAssumptions));
	AsciiOutput( sDebugFile, '           Increment Parameter                : '| NumberToString(pIncrement));
EndIf; 

##############################################################Check to make sure file path exists

IF( FileExists ( sFullPath ) = 0);
	nError = 1;
	sMessage = 'Location or File does not exist: Please review';
	If( pDebug >=1 );
		AsciiOutput ( sDebugFile, sMessage );
	EndIf;
	DataSourceType = 'NULL';
	ProcessQuit;
EndIf;

##############################################################Check if Cube Constant Exists

IF( Trim( cCube ) @=' ');
	nErrors = 1;
	sMessage = 'No Cube named in Constant Section of Process';
	If( pDebug >= 1);
		AsciiOutput ( sDebugFile, sMessage );
	EndIf;    
	DatSourceType = 'NULL';   
	ItemReject (sMessage);
EndIf;



#Create view zero out cube if pZeroCube =1
if (pZeroCube=1);
	##########################################Destroy View if preent
	 IF( ViewExists(cCube, sViewZero ) = 1);
		ViewDestroy( cCube, sViewZero );
	EndIf;


	#Create Subsets#
	ExecuteProcess('utility_update_create_subset','pDim','Versions_PM','pSubset',pSubsetZero,'pSelection',pVersion);
	ExecuteProcess('utility_update_create_subset','pDim','Company','pSubset',pSubsetZero,'pSelection',pZeroCompany);
	ExecuteProcess('utility_update_create_subset','pDim','BusUnits','pSubset',pSubsetZero,'pSelection',pZeroBusUnits);
	ExecuteProcess('utility_update_create_subset','pDim','GL_Accounts','pSubset',pSubsetZero,'pSelection',pZeroGL_Accounts);
	ExecuteProcess('utility_update_create_subset','pDim','SubAccounts','pSubset',pSubsetZero,'pSelection',pZeroSubAccounts);
	ExecuteProcess('utility_update_create_subset','pDim','Fiscal Months','pSubset',pSubsetZero,'pSelection',pZeroFiscalMonths);
	SubsetElementInsert('Fiscal Months',pSubsetZero,'Total Months',0);
	ExecuteProcess('utility_update_create_subset','pDim','Fiscal Years','pSubset',pSubsetZero,'pSelection',pZeroFiscalYears);
	vCantYears  = CellGetN('Global Control','FM Years','Value');
	zeroYear = pZeroFiscalYears;
	i = 1;
	While( i < vCantYears );
 	   zeroYear = DNEXT('Fiscal Years',zeroYear);
 	   SubsetElementInsert('Fiscal Years',pSubsetZero,zeroYear,0);
	    i = i +1;
	End;
	ExecuteProcess('utility_update_create_subset','pDim','Currency_PM','pSubset',pSubsetZero,'pSelection','Local');


	IF(pZeroAssumptions = 1);
		IF (pSourceData @='BlueSky');
			sMDX = '{[Plan Measures].[BlueSkyValue],{[Plan Measures].[Assumptions BlueSky]}}';

		ELSE;
			sMDX = '{[Plan Measures].[Value],{[Plan Measures].[Assumptions]}}';

		ENDIF;
	ELSE;

		IF (pSourceData @='BlueSky');
			sMDX = '{[Plan Measures].[BlueSkyValue]}';
		ELSE;
			sMDX = '{[Plan Measures].[Value]}';

		ENDIF;
	   
	ENDIF;

	SubsetCreatebyMDX(pSubsetZero, sMDX);	
	ViewCreate( cCube, sViewZero );	
	ViewColumnDimensionSet(cCube, sViewZero, 'Fiscal Months',1);
	ViewRowDimensionSet( cCube, sViewZero, 'BusUnits',1);
	ViewTitleDimensionSet(cCube, sViewZero,  'Versions_PM' );
	ViewTitleDimensionSet(cCube, sViewZero, 'Currency_PM' );
	ViewTitleDimensionSet(cCube, sViewZero, 'Fiscal Years' );
	ViewTitleDimensionSet(cCube, sViewZero, 'Company' );
	ViewTitleDimensionSet(cCube, sViewZero,  'SubAccounts' );
	ViewTitleDimensionSet(cCube, sViewZero,  'GL_Accounts' );
	ViewTitleDimensionSet(cCube, sViewZero, 'Plan Measures' );
	
	ViewSubsetAssign(cCube, sViewZero,'Fiscal Months', pSubsetZero );
	ViewSubsetAssign(cCube, sViewZero,  'BusUnits',pSubsetZero);
	ViewSubsetAssign(cCube, sViewZero, 'Versions_PM', pSubsetZero);
	ViewSubsetAssign(cCube, sViewZero,'Fiscal Years', pSubsetZero);
	ViewSubsetAssign(cCube, sViewZero,  'Currency_PM', pSubsetZero);
	ViewSubsetAssign(cCube, sViewZero, 'Company',pSubsetZero);
	ViewSubsetAssign(cCube, sViewZero,  'SubAccounts', pSubsetZero );
	ViewSubsetAssign(cCube, sViewZero,  'GL_Accounts', pSubsetZero );
	ViewSubsetAssign(cCube, sViewZero, 'Plan Measures', pSubsetZero);
	
	VIEWZEROOUT(cCube,sViewZero);
endif;

####Sort Dimensions - used for adding new element if they don't exists in the metadata load but are in the data load
DIMENSIONSORTORDER('BusUnits','BYNAME','ASCENDING','BYHIERARCHY','ASCENDING');
DIMENSIONSORTORDER('GL_Accounts','BYNAME','ASCENDING','BYHIERARCHY','ASCENDING');
DIMENSIONSORTORDER('SubAccounts','BYNAME','ASCENDING','BYHIERARCHY','ASCENDING');
DIMENSIONSORTORDER('Company','BYNAME','ASCENDING','BYHIERARCHY','ASCENDING');
##

#################################################Delete View and Subset From Zero Out
 
ViewDestroy( cCube, sViewZero );
SubsetDestroy ('Company', pSubsetZero);
SubsetDestroy ('Currency_PM', pSubsetZero);
SubsetDestroy ('SubAccounts', pSubsetZero);
SubsetDestroy ('GL_Accounts', pSubsetZero);
SubsetDestroy ('Fiscal Years', pSubsetZero);
SubsetDestroy ('Fiscal Months', pSubsetZero);
SubsetDestroy ('BusUnits', pSubsetZero);
SubsetDestroy ('Versions_PM', pSubsetZero);
SubsetDestroy ('Plan Measures', pSubsetZero);


DataSourceType = 'CHARACTERDELIMITED';
DataSourceNameForServer = sFullPath;
DataSourceNameForClient = sFullPath;
DataSourceASCIIHeaderRows = 1;



573,176
#****Begin: Generated Statements***
#****End: Generated Statements****




sSubType=CELLGETS('Global Control','Client SubAcct Type', 'String');
vTrimSubAccountNumber=IF(sSubType @= 'Sub',Subst(vAccountNumberSource,8,3 ),'NA');
vTrimSubAccountNumber=if(vTrimSubAccountNumber@='','NA',vTrimSubAccountNumber);
vAccountNumber=IF(sSubType @= 'Sub',Subst(vAccountNumberSource,1,6 ),vAccountNumberSource);

##############Update Elements in Dimension - Elements coming in from load file will be added to unassigned buckets under each hierarchy. Vendor is the exception. Vendor dimension elements will be rejected.

sDateAdd = TimST(Now,'\M\D\Y'); 
### Check BlueSky /FM
##IF (pSourceData@='FM');
#Account
IF(DIMIX(sGL,vAccountNumber) = 0);
	IF(   SUBST(vAccountNumber,1,1) @= '1' %
		   SUBST(vAccountNumber,1,1) @= '2' %
		   SUBST(vAccountNumber,1,1) @= '3');
		sUnassignedAcct = 'Unassigned GL Balance Sheet' ;
		sCons = 'BS';
	ELSEIF(SUBST(vAccountNumber,1,1) @= '4' %
			SUBST(vAccountNumber,1,1) @= '5' %
			SUBST(vAccountNumber,1,1) @= '6' %
			SUBST(vAccountNumber,1,1) @= '7' %
			SUBST(vAccountNumber,1,1) @= '8' %
			(SUBST(vAccountNumber,1,1) @= '9' &
			NUMBR(SUBST(vAccountNumber,1,6)) <= 949999 & NUMBR(SUBST(vAccountNumber,1,6)) >= 955000));
		sUnassignedAcct = 'Unassigned GL PL Account' ;
		sCons = 'PL';
	ELSEIF(NUMBR(SUBST(vAccountNumber,1,6)) > 949999 & NUMBR(SUBST(vAccountNumber,1,6)) < 955000);
		sUnassignedAcct = 'Unassigned GL Statistical' ;
		sCons = 'ST';
	endif;

	DimensionElementInsert(sGL, '',  vAccountNumber, 'N');
	DimensionElementInsert(sGL, '', sUnassignedAcct|' '|'SH1', 'C');
	DimensionElementInsert(sGL, '', sCons, 'C');
	DimensionElementComponentAdd(sGL, 'SH1', sCons, 1);
	DimensionElementComponentAdd(sGL, sCons, sUnassignedAcct|' '|'SH1', 1);
	DimensionElementComponentAdd(sGL, sUnassignedAcct|' '|'SH1',vAccountNumber,1);

#################################################################### AH Hierarchies #########################################################
	nCtrAH = 1;
	
	WHILE(nCtrAH <= vGLAH); 
		sAH = 'AH'|NumberToString(nCtrAH);
		sConsAH = sCons | ' ' | sAH;
		DimensionElementInsert(sGL, '',  vAccountNumber, 'N');
		DimensionElementInsert(sGL, '', sUnassignedAcct|' '|sAH, 'C');
		DimensionElementInsert(sGL, '', sConsAH, 'C');
		DimensionElementComponentAdd(sGL, sAH, sConsAH, 1);
		DimensionElementComponentAdd(sGL, sConsAH, sUnassignedAcct|' '|sAH, 1);
		DimensionElementComponentAdd(sGL, sUnassignedAcct|' '|sAH,vAccountNumber,1);
		nCtrAH=nCtrAH+1;
	END;
	#################################################################### AL Hierarchies #########################################################

	IF(cFMorLeases@='Leases');
		nCtrAL = 1;
		WHILE(nCtrAL <= vGLAL); 
			sAL = 'AL'|NumberToString(nCtrAL);
			sConsAL = sCons | ' ' | sAL;
			DimensionElementInsert(sGL, '',  vAccountNumber, 'N');
			DimensionElementInsert(sGL, '', sUnassignedAcct|' '|sAL, 'C');
			DimensionElementInsert(sGL, '', sConsAL, 'C');
			DimensionElementComponentAdd(sGL, sAL, sConsAL, 1);
			DimensionElementComponentAdd(sGL, sConsAL, sUnassignedAcct|' '|sAL, 1);
			DimensionElementComponentAdd(sGL, sUnassignedAcct|' '|sAL,vAccountNumber,1);
			nCtrAL=nCtrAL+1;
		END;
		nCtrAO = 1;
		WHILE(nCtrAO <= vGLAO); 
			sAO = 'AO'|NumberToString(nCtrAO);
			sConsAO = sCons | ' ' | sAO;
			DimensionElementInsert(sGL, '',  vAccountNumber, 'N');
			DimensionElementInsert(sGL, '', sUnassignedAcct|' '|sAO, 'C');
			DimensionElementInsert(sGL, '', sConsAO, 'C');
			DimensionElementComponentAdd(sGL, sAO, sConsAO, 1);
			DimensionElementComponentAdd(sGL, sConsAO, sUnassignedAcct|' '|sAO, 1);
			DimensionElementComponentAdd(sGL, sUnassignedAcct|' '|sAO,vAccountNumber,1);
			nCtrAO=nCtrAO+1;
		END;
	ENDIF;
	pSendGL = 1;
endif;

#Subaccount
IF(DIMIX(sSA,vTrimSubAccountNumber) = 0);
	sUnassigned = 'Unassigned Subaccount'; 
	DimensionElementInsertDirect(sSA, '',  vTrimSubAccountNumber, 'N');
	DimensionElementInsertDirect(sSA, '', sUnassigned|' '|'SH1' , 'C');
	DimensionElementComponentAddDirect(sSA, sUnassigned|' '|'SH1',vTrimSubAccountNumber,1);
	DimensionElementComponentAddDirect(sSA, 'SH1', sUnassigned|' '|'SH1', 1);
	vLoop = 1;
	While (vLoop<=vSAAH);
		vSLoop = NumberToString(vLoop);
		DimensionElementInsertDirect(sSA,'',sUnassigned|' AH'|vSLoop, 'C');
		DimensionElementComponentAddDirect(sSA, 'AH'|vSLoop, sUnassigned|' '|'AH'|vSLoop, 1);
		DimensionElementComponentAddDirect(sSA, sUnassigned|' AH'|vSLoop,vTrimSubAccountNumber,1);
		vLoop = vLoop +1;
	END;
	pSendSA = 1;
endif;

#Busunit
IF(DIMIX(sBU, vBusUnits ) = 0);
	### Adds the BU to the dimension, and to SH & AH hierarchies
	sUnassignedBU = 'Unassigned BusUnits';
	DimensionElementInsertDirect(sBU,'',vBusUnits, 'N');
	DimensionElementInsertDirect(sBU, '', sUnassignedBU|' '|'SH1' , 'C');
	DimensionElementComponentAddDirect(sBU, 'SH1', sUnassignedBU|' '|'SH1', 1);
	DimensionElementComponentAddDirect(sBU, sUnassignedBU|' '|'SH1',vBusUnits,1);
	vLoop = 1;
	While (vLoop<=vBusUnitssAH);
		sLoop = NumberToString(vLoop);
		DimensionElementInsertDirect(sBU,'',sUnassignedBU|' AH'|sLoop, 'C');
		DimensionElementComponentAddDirect(sBU, 'AH'|sLoop, sUnassignedBU|' '|'AH'|sLoop, 1);
		DimensionElementComponentAddDirect(sBU, sUnassignedBU|' AH'|sLoop,vBusUnits,1);
		vLoop = vLoop +1;
	END;
	### If it's a leases client, adds the BU to the AL & AO hierarchies
	IF (cFMorLeases@='Leases');
		### Adds it to AL hierarchies
		vLoop = 1;
		While (vLoop<=vBusUnitssAL);
			sLoop = NumberToString(vLoop);
			DimensionElementInsert(sBU,'',sUnassignedBU|' AL'|sLoop, 'C');
			DimensionElementComponentAdd(sBU, 'AL'|sLoop, sUnassignedBU|' '|'AL'|sLoop, 1);
			DimensionElementComponentAdd(sBU, sUnassignedBU|' AL'|sLoop,vBusUnits,1);
			vLoop = vLoop +1;
		END;
		### Adds it to AO Hierachies
		vLoop = 1;
		While (vLoop<=vBusUnitssAO);
			sLoop = NumberToString(vLoop+1);
			DimensionElementInsert(sBU,'',sUnassignedBU|' AOL'|sLoop, 'C');
			DimensionElementComponentAdd(sBU, 'AO'|sLoop, sUnassignedBU|' '|'AO'|sLoop, 1);
			DimensionElementComponentAdd(sBU, sUnassignedBU|' AO'|sLoop,vBusUnits,1);
			vLoop = vLoop +1;
		END;
	ENDIF;
	pSendBU = 1;
ENDIF;

###############################if pDebut is set to 1 ASCII  OUT

If( pDebug =1 );

	#Set Debug File
	sDebugFile = cDebugFile | 'MetaData.debug';

	ASCIIOUTPUT (sDebugFile, 'Review Version Elements.','Versions_PM',vVersion);
	ASCIIOUTPUT (sDebugFile, 'Review Year Elements.','Fiscal Year',vYear);
	ASCIIOUTPUT (sDebugFile, 'Review BusUnits Elements.','BusUnits',vBusUnits);
	ASCIIOUTPUT (sDebugFile, 'Review GL_Accounts Elements.','GL_Accounts',vAccountNumber);
	ASCIIOUTPUT (sDebugFile, 'Review SubAccounts Elements.','SubAccounts',vTrimSubAccountNumber);
	ASCIIOUTPUT (sDebugFile, 'Review Company Elements.','Company',vCompany);
	ASCIIOUTPUT (sDebugFile, 'Review CurrencyPM Elements.','Currency_PM',cCurrency);
	ASCIIOUTPUT (sDebugFile, 'Review Plan Measure Elements.','Plan Measures',cMeasure);
	ASCIIOUTPUT (sDebugFile, 'Review M01 Elements.','Fiscal Months','M01');
	ASCIIOUTPUT (sDebugFile, 'Review M02 Elements.','Fiscal Months','M02');
	ASCIIOUTPUT (sDebugFile, 'Review M03 Elements.','Fiscal Months','M03');
	ASCIIOUTPUT (sDebugFile, 'Review M04 Elements.','Fiscal Months','M04');
	ASCIIOUTPUT (sDebugFile, 'Review M05 Elements.','Fiscal Months','M05');
	ASCIIOUTPUT (sDebugFile, 'Review M06 Elements.','Fiscal Months','M06');
	ASCIIOUTPUT (sDebugFile, 'Review M07 Elements.','Fiscal Months','M07');
	ASCIIOUTPUT (sDebugFile, 'Review M08 Elements.','Fiscal Months','M08');
	ASCIIOUTPUT (sDebugFile, 'Review M09 Elements.','Fiscal Months','M09');
	ASCIIOUTPUT (sDebugFile, 'Review M10 Elements.','Fiscal Months','M010');
	ASCIIOUTPUT (sDebugFile, 'Review M11 Elements.','Fiscal Months','M011');
	ASCIIOUTPUT (sDebugFile, 'Review M12 Elements.','Fiscal Months','M012');
ENDIF;
#ENDIF;
574,193
#****Begin: Generated Statements***
#****End: Generated Statements****




sSubType=CELLGETS('Global Control','Client SubAcct Type', 'String');
cTrimSubAccountNumber=IF(sSubType @= 'Sub',Subst(vAccountNumberSource,8,3 ),'NA');
cTrimSubAccountNumber=if(vTrimSubAccountNumber@='','NA',vTrimSubAccountNumber);
vAccountNumber=IF(sSubType @= 'Sub',Subst(vAccountNumberSource,1,6 ),vAccountNumberSource);

sDateAdd = TimST(Now,'\M\D\Y');

#GLAccount
IF(   SUBST(vAccountNumber,1,1) @= '1' %
	   SUBST(vAccountNumber,1,1) @= '2' %
	   SUBST(vAccountNumber,1,1) @= '3');
	sUnassignedAcct = 'Unassigned GL Balance Sheet' ;
	sCons = 'BS';
ELSEIF(SUBST(vAccountNumber,1,1) @= '4' %
		SUBST(vAccountNumber,1,1) @= '5' %
		SUBST(vAccountNumber,1,1) @= '6' %
		SUBST(vAccountNumber,1,1) @= '7' %
		SUBST(vAccountNumber,1,1) @= '8' %
		(SUBST(vAccountNumber,1,1) @= '9' &
		NUMBR(SUBST(vAccountNumber,1,6)) <= 949999 & NUMBR(SUBST(vAccountNumber,1,6)) >= 955000));
	sUnassignedAcct = 'Unassigned GL PL Account' ;
	sCons = 'PL';
ELSEIF(NUMBR(SUBST(vAccountNumber,1,6)) > 949999 & NUMBR(SUBST(vAccountNumber,1,6)) < 955000);
	sUnassignedAcct = 'Unassigned GL Statistical' ;
	sCons = 'ST';
endif;

IF(DIMIX(sGL,sUnassignedAcct|' '|'SH1')<>0);
	IF( ELISPAR(sGL,sUnassignedAcct|' '|'SH1',vAccountNumber)=1);
		ATTRPUTS(sDateAdd,sGL,vAccountNumber,sDateAttr);
		ATTRPUTS(sUnassignedAcct|' '|'SH1',sGL,vAccountNumber,'SH1Parent1' );
	EndIf;
	### Adds the attribute to the BU depending on the value of the parameter pFMorLeases.
	vLoop = 1;
	While (vLoop<=vGLAH);
		sLoop = NumberToString(vLoop);
		IF(DIMIX(sGL,sUnassignedAcct|' AH'|sLoop)<>0);
			IF(ELISPAR(sGL,sUnassignedAcct|' AH'|sLoop,vAccountNumber)=1);
				ATTRPUTS(sUnassignedAcct|' AH'|sLoop,sGL,vAccountNumber,'AH'|sLoop|'Parent1');
			EndIf;
		EndIf;
		vLoop = vLoop + 1;
	END;
	IF (cFMorLeases@='Leases');
		vLoop = 1;
		While (vLoop<=vGLAL);
			sLoop = NumberToString(vLoop);
			IF(DIMIX(sGL,sUnassignedAcct|' AL'|sLoop)<>0);
				IF(ELISPAR(sGL,sUnassignedAcct|' AL'|sLoop,vAccountNumber)=1);
					ATTRPUTS(sUnassignedAcct|' AL'|sLoop,sGL,vAccountNumber,'AL'|sLoop|'Parent1');
				EndIf;
			EndIf;
			vLoop = vLoop + 1;
		END;
		vLoop = 1;
		While (vLoop<=vGLAO);
			sLoop = NumberToString(vLoop);
			IF(DIMIX(sGL,sUnassignedAcct|' AO'|sLoop)<>0);
				IF(ELISPAR(sGL,sUnassignedAcct|' AO'|sLoop,vAccountNumber)=1);
					ATTRPUTS(sUnassignedAcct|' AO'|sLoop,sGL,vAccountNumber,'AO'|sLoop|'Parent1');
				EndIf;
			EndIf;
			vLoop = vLoop + 1;
		END;
	endif;
EndIf;

#Subaccount
sUnassigned = 'Unassigned Subaccount';  
IF(DIMIX(sSA,sUnassigned|' '|'SH1')<>0);
	IF(ELISPAR(sSA,sUnassigned|' '|'SH1',cTrimSubAccountNumber)=1 & ATTRS(sSA,cTrimSubAccountNumber,sDateAttr)@=' ');
		ATTRPUTS(sUnassigned|' SH1',sSA,cTrimSubAccountNumber,'SH1Parent1' );
		vLoop = 1;
		While (vLoop<=vSAAH);
			vSLoop = NumberToString(vLoop);
			ATTRPUTS(sUnassigned|' AH'|vSLoop,sSA,cTrimSubAccountNumber,'AH'|vSLoop|'Parent1' );
			vLoop = vLoop +1;
		END;
	endif;
endif;


#Busunit
IF(DIMIX(sBU,sUnassignedBU|' '|'SH1')<>0);
	IF(ELISPAR(sBU,sUnassignedBU|' '|'SH1',vBusUnits)=1 & ATTRS(sBU,vBusUnits,sDateAttr)@=' ');
		sUnassignedBU = 'Unassigned BusUnits';
		sDateAdd = TimST(Now,'\M\D\Y');
		ATTRPUTS(vCompany,sBU,vBusUnits,'Company');
		ATTRPUTS(sDateAdd,sBU,vBusUnits,sDateAttr);
		ATTRPUTS(sUnassignedBU|' '|'SH1',sBU,vBusUnits,'SH1Parent1' );
		ATTRPUTS('Yes',sBU,vBusUnits,'HierarchyStatus');
		### Adds the attribute to the BU depending on the value of the parameter pFMorLeases.
		vLoop = 1;
		While (vLoop<=vBusUnitssAH);
			sLoop = NumberToString(vLoop);
			IF(DIMIX(sBU,sUnassignedBU|' AH'|sLoop)<>0);
				IF(ELISPAR(sBU,sUnassignedBU|' AH'|sLoop,vBusUnits)=1);
					ATTRPUTS(sUnassignedBU|' AH'|sLoop,sBU,vBusUnits,'AH'|sLoop|'Parent1');
				EndIf;
			EndIf;
			vLoop = vLoop + 1;
		END;
		IF (cFMorLeases@='Leases');
			vLoop = 1;
			While (vLoop<=vBusUnitssAL);
				sLoop = NumberToString(vLoop);
				IF(DIMIX(sBU,sUnassignedBU|' AL'|sLoop)<>0);
					IF(ELISPAR(sBU,sUnassignedBU|' AL'|sLoop,vBusUnits)=1);
						ATTRPUTS(sUnassignedBU|' AL'|sLoop,sBU,vBusUnits,'AL'|sLoop|'Parent1');
					EndIf;
				EndIf;
				vLoop = vLoop +1;
			END;
			vLoop = 1;
			While (vLoop<=vBusUnitssAO);
				sLoop = NumberToString(vLoop+1);
				IF(DIMIX(sBU,sUnassignedBU|' AO'|sLoop)<>0);
					IF(ELISPAR(sBU,sUnassignedBU|' AO'|sLoop,vBusUnits)=1);
						ATTRPUTS(sUnassignedBU|' AL'|sLoop,sBU,vBusUnits,'AO'|sLoop|'Parent1');
					EndIf;
				EndIf;
				vLoop = vLoop +1;
			END;
		ENDIF;
	endif;
endif;

#######################################Continue Debug
If( pDebug =1 );
	#Set Debug File
	sDebugFile = cDebugFile | 'Data.debug';
EndIf;


#################################### Data paste

IF(cConsolidatedPlanning@='Yes');	
	vConsolidate=AttrS('BusUnits',vBusUnits,cLevel);
ENDIF;

vIndexY = 1;
while (vIndexY <= pCantYears);
	vIndex = 1;
	vIndexFinal = 12;
	vIndexYS = NumberToString(vIndexY);
	vAsummptionVar = Expand( '%Assumptions' | Expand( '%vIndexYS%' ) | '%' );
	vYearFinal = NUmberTOString(StringToNumber(vYear) + vIndexY -1);
	CellPutS(vAsummptionVar,  cCube,vVersion,vCompany,cCurrency,'Total Months',vYearFinal,cTrimSubAccountNumber,vAccountNumber,vBusUnits,cMeasureAssumption);
	While (vIndex <= vIndexFinal);
		vMonthName = IF (vIndex < 10, '0'|NumberToString(vIndex),NumberToString(vIndex));
		vNumMonth = (vIndexY-1)*12+vIndex;
		vIndexS = IF (vNumMonth < 10, '0'|NumberToString(vNumMonth),NumberToString(vNumMonth));
		vVarM = Expand( '%M' | Expand( '%vIndexS%' ) | '%' );

		
		IF(CELLISUPDATEABLE( cCube,vVersion,vCompany,cCurrency,'M'|vMonthName,vYearFinal,cTrimSubAccountNumber,vAccountNumber,vBusUnits,cMeasure)=1);
			IF (pIncrement = 0);
				CellPutN(StringToNumber(vVarM),   cCube,vVersion,vCompany,cCurrency,'M'|vMonthName,vYearFinal,cTrimSubAccountNumber,vAccountNumber,vBusUnits,cMeasure);
				IF ( lower( ATTRS('BusUnits',vBusUnits,'HierarchyStatus')) @='yes' & cConsolidatedPlanning@='Yes');
					IF(vConsolidate@='');
						vConsolidateBU=cUnassignedElement;
					ELSE;
						vConsolidateBU=vConsolidate|' Hierarchy';
					ENDIF;
					CellIncrementN(StringToNumber(vVarM),  cCube,vVersion,vCompany,cCurrency,'M'|vMonthName,vYearFinal,cTrimSubAccountNumber,vAccountNumber,vConsolidateBU,cMeasure);
				ENDIF;
			ELSEIF (pIncrement = 1);
				CellIncrementN(StringtoNumber(vVarM), cCube,vVersion,vCompany,cCurrency,'M'|vMonthName,vYearFinal,cTrimSubAccountNumber,vAccountNumber,vBusUnits,cMeasure);
				IF ( lower( ATTRS('BusUnits',vBusUnits,'HierarchyStatus')) @='yes' & cConsolidatedPlanning@='Yes');
					IF(vConsolidate@='');
						vConsolidateBU=cUnassignedElement;
					ELSE;
						vConsolidateBU=vConsolidate|' Hierarchy';
					ENDIF;
					CellIncrementN(StringtoNumber(vVarM), cCube,vVersion,vCompany,cCurrency,'M'|vMonthName,vYearFinal,cTrimSubAccountNumber,vAccountNumber,vConsolidateBU,cMeasure);
				ENDIF;
			ENDIF;
			IF(pDebug=1);
				Asciioutput(sDebugFile, cCube,vVersion,vCompany,cCurrency,'M'|vMonthName,vYearFinal,cTrimSubAccountNumber,vAccountNumber,vBusUnits,cMeasure);
			ENDIF;
		EndIf;
		vIndex = vIndex + 1;
	END;
	vINdexY = vINdexY +1;
end;
                                          		

575,25
#****Begin: Generated Statements***
#****End: Generated Statements****


############### Email File
IF(Lower(pEmailFile)@='yes') ;
	### BUs
	IF (pSendBU=1);
		vProcess = 'ProcessEmailWFileUnassignedBUSQL';
		ExecuteProcess(vProcess,'pSendTo',pEmail);
	ENDIF;

	### GL Accounts
	IF (pSendGL=1);
		vProcess = 'ProcessEmailWFileUnassignedGLSQL';
		ExecuteProcess(vProcess,'pSendTo',pEmail);
	ENDIF;

	### Sub Accounts
	IF (pSendSA=1);
		vProcess = 'ProcessEmailWFileUnassignedSUBACCTSQL';
		ExecuteProcess(vProcess,'pSendTo',pEmail);
	ENDIF;

ENDIF;
576,_ParameterConstraints=e30=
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
