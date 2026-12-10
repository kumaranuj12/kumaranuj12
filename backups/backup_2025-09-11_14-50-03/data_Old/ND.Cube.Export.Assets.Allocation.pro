601,100
602,"ND.Cube.Export.Assets.Allocation"
562,"NULL"
586,
585,
564,
565,"aa4`Yf7H0>3eVgokj\b6^Wd<Eb9BT8bo3tjOfK]uU6EADahuq9wZt\OGNxO_P07Y2J17PylH[rT@6;Jb<Fskj4VUmhXBSeMXKA@THR@q50zJD]zkRX`aMdOa17]INJKMa?;zXClA8pInge6fSEjS<bT?_i3Q\jHnlp`@;A5>Pjf8fd<0o[?_Jv4H^f@KR[F6qQOwfB4V"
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
569,0
592,0
599,1000
560,3
pYear
pRunMode
pDepart
561,3
2
1
2
590,3
pYear,"2019"
pRunMode,1
pDepart,"All"
637,3
pYear,"Which Year ? "
pRunMode,"Dev or Production (1 or 2) ?"
pDepart,"All Deparment / Department Number "
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,244

#****Begin: Generated Statements***
#****End: Generated Statements****

######################
### Modify on 07-19-2023
#####Modify By Anuj KUmar
##########Purpose - This process export the cube result to data base .
######################
#SetInputCharacterSet ('TM1CS_ISO_8859_6');

#===================
# Constants

cProcess = GetProcessName();
cTimeStamp = TimSt( Now, '\Y\m\d\h\i\s' );
sRandomInt = NumberToString( INT( RAND( ) * 1000 ));
sDebugFile = GetProcessErrorFileDirectory | cProcess | '.' | cTimeStamp | '.' | sRandomInt ;

#========== Open ODBC Connection =========#

# Check RunMode if Development 1 or Production 2 to retrive server name

   If (pRunMode = 1 );
       sODBCname = CellGetS( 'cDB Configuration', 'Development', 'Export', 'ODBC Name' );
       sUser = CellGetS( 'cDB Configuration', 'Development', 'Export', 'User' );
       sPassword = CellGetS( 'cDB Configuration', 'Development', 'Export', 'Password' );
       sTableName = CellGetS( 'cDB Configuration', 'Development', 'Export', 'Table Name' );

   ElseIf (pRunMode = 2);
       sODBCname = CellGetS( 'cDB Configuration', 'Production', 'Export', 'ODBC Name' );
       sUser = CellGetS( 'cDB Configuration', 'Production', 'Export', 'User' );
       sPassword = CellGetS( 'cDB Configuration', 'Production', 'Export', 'Password' );
       sTableName = CellGetS( 'cDB Configuration', 'Development', 'Export', 'Table Name' );

 Else;
       ProcessQuit;
   EndIf;

####### Odbc Connection Open

ODBCOpen( sODBCname , sUser , sPassword);

######### Cube Name and Dimension Declare
CubeName =  'ND Assets Allocation';
##### Dimension Name
DimOPProg = 'ND Operation Program';
AccountNumber = 'All Asset Types';
sDepart=pDepart;
sDepartmentNo1='';
sProgramNo1='';
sDebug=0;
#===========Global Variables=#

NumericGlobalVariable( 'gRequestResult' );
NumericGlobalVariable( 'gExistResult' );

######## Validate Pyear  shouldn't be blank
IF(pYear @='');
	AsciiOutput( sDebugFile, 'Year Does not blank : '   | pYear  );
	Processbreak;
ENDIF;
IF(pYear@<>'');
	IF(stringToNumber(pYear)>stringToNumber(cTimeStamp) );
		sDebug=sDebug+1;
		IF( sDebug>=1);
			AsciiOutput( sDebugFile,'Paremeter pYear :' ,pYear);
			AsciiOutput( sDebugFile,'Current Year :' ,pYear);			
			processquit;
		ENDIF;
	ENDIF;
ENDIF;


#=========== Loop ========#
nElementIndex = 1;
sFilterSub='sFiterSub';
i=1;
sDiS=DIMSIZ(DimOPProg);
WHILE(i<sDiS);

	IF(ELLEV( DimOPProg ,DIMNM(DimOPProg,i)) =  0);
	sSubEle=SUBST(DIMNM(DimOPProg,i),1,4);
		IF(pYear@<>sSubEle);
			AsciiOutput( sDebugFile,'Paremeter pYear :' ,pYear|' - not found as element in ND operation Dimension');

			processbreak;
		ENDIF;
	ENDIF;
i=i+1;
END;

IF(sDepart @='All');

	IF (SubsetExists(DimOPProg,sFilterSub)=1);
		SubsetDestroy(DimOPProg,sFilterSub);
		xMDX='{TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [ND Operation Program] )}, 0)}, ASC)}';
		SubsetCreatebyMDX(sFilterSub, xMDX);
		
	ELSE;
		xMDX='{TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [ND Operation Program] )}, 0)}, ASC)}';
		SubsetCreatebyMDX(sFilterSub, xMDX);

	ENDIF;

ELSE;
	IF (SubsetExists(DimOPProg,sFilterSub)=1);
		SubsetDestroy(DimOPProg,sFilterSub);
		xMDX='{TM1SORT({TM1FILTERBYLEVEL( {TM1FILTERBYPATTERN( {TM1SUBSETALL( [ND Operation Program] )}, "*'|sDepart|'*")},0)},ASC)}';
		SubsetCreatebyMDX(sFilterSub, xMDX);

	ELSE;
		xMDX='{TM1SORT({TM1FILTERBYLEVEL( {TM1FILTERBYPATTERN( {TM1SUBSETALL( [ND Operation Program] )}, "*'|sDepart|'*")},0)},ASC)}';
		SubsetCreatebyMDX(sFilterSub, xMDX);

	ENDIF;


ENDIF;

nDimSiz=SubsetGetSize(DimOPProg, sFilterSub);

while ( nDimSiz >= nElementIndex  );
	######## Subset Element
	sDimOPProg = SubsetGetElementName(DimOPProg, sFilterSub, nElementIndex);
	IF(ELLEV( DimOPProg ,sDimOPProg ) =  0);

#=========== Sub string the value to get Dep & Prog numbers ========#
	sDash=SCAN('-',sDimOPProg);
	sDash=sDash+2;
	
	IF(sDepart @='All');
		sDepartmentNo =TRIM(SUBST(sDimOPProg,sDash,SCAN('-',sDimOPProg)-2));
		sProgramNo=TRIM(SUBST(sDimOPProg,SCAN(sDepartmentNo,sDimOPProg)+7,long(sDimOPProg)));
		IF(SCAN(sDepartmentNo,sDepartmentNo1)=0);
			sDepartmentNo1=sDepartmentNo1 |','''|sDepartmentNo|'''';
		ENDIF;
		IF(SCAN(sProgramNo,sProgramNo1)=0);
			sProgramNo1=sProgramNo1|','''|sProgramNo|'''';
		ENDIF;
	
	ELSE;
		sDepartmentNo =TRIM(SUBST(sDimOPProg,sDash,SCAN('-',sDimOPProg)-2));
		sProgramNo=TRIM(SUBST(sDimOPProg,SCAN(sDepartmentNo,sDimOPProg)+7,long(sDimOPProg)));
		IF (sDepartmentNo@=sDepart & sDepart@<>sProgramNo);		
			sDepartmentNo =TRIM(SUBST(sDimOPProg,sDash,SCAN('-',sDimOPProg)-2));
			sProgramNo=TRIM(SUBST(sDimOPProg,SCAN(sDepartmentNo,sDimOPProg)+7,long(sDimOPProg)));
			IF(SCAN(sDepartmentNo,sDepartmentNo1)=0);
				sDepartmentNo1=sDepartmentNo1 |','''|sDepartmentNo|'''';
			ENDIF;
			IF(SCAN(sProgramNo,sProgramNo1)=0);
				sProgramNo1=sProgramNo1|','''|sProgramNo|'''';
			ENDIF;
		ENDIF;
	ENDIF;
	
#================While loop count and Close=======#
	ENDIF;

 nElementIndex = nElementIndex +1 ;

END;

sDepartmentNo1=Trim(SUBST(sDepartmentNo1,2,long(sDepartmentNo1)-1));
sProgramNo1=Trim(SUBST(sProgramNo1,2,long(sProgramNo1)-1));


#asciiOutPut('AnujTest.csv','Department Number:'|sDepartmentNo1,sProgramNo1);

##===================================##

#============ Test Export request=============================#

ExecuteProcess ( 'ND.SQL.Export.Request' , 'pYear' ,  pYear ,
					'pDepartment' , sDepartmentNo1,
					'pProgram' , sProgramNo1 ,
					'pAccount' ,  '999985' );


 nRequest = gRequestResult ;
 nExist = gExistResult;

# ======= Log data count =======#
  AsciiOutput( sDebugFile, 'Rows found : '   | NumberToString( nExist ) );
  AsciiOutput( sDebugFile, 'Rows requested : '   | NumberToString( nRequest ) );

# ======= Log data delete =======#

   IF ( nExist > 0 &  nRequest = 0 );
      AsciiOutput( sDebugFile, 'Rows deleted ');
   ENDIF;

#### Subset Create in Month Dim
IF (SubsetExists('Month','Leaf')=1);
	SubsetDestroy('Month','Leaf');
	xMDX='{TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Month] )} ) }, 0)}';
	SubsetCreatebyMDX('Leaf', xMDX);
ELSE;
	xMDX='{TM1FILTERBYLEVEL( { HIERARCHIZE( {TM1SUBSETALL( [Month] )} ) }, 0)}';
	SubsetCreatebyMDX('Leaf', xMDX);
ENDIF;
sSubSize=SubsetGetSize('Month', 'Leaf');

###################### Month Sub set

nElementIndex = 1;
nDimSiz=SubsetGetSize(DimOPProg, sFilterSub);

while ( nDimSiz >= nElementIndex  );
	sDimOPProg = SubsetGetElementName(DimOPProg, sFilterSub, nElementIndex);
	sDash=SCAN('-',sDimOPProg);
	sDash=sDash+2;
	sDepartmentNo =TRIM(SUBST(sDimOPProg,sDash,SCAN('-',sDimOPProg)-2));
	sProgramNo=TRIM(SUBST(sDimOPProg,SCAN(sDepartmentNo,sDimOPProg)+7,long(sDimOPProg)));
	
############# Month Sub Set Size
	
	iSub=1;
	IF(ELLEV( DimOPProg ,sDimOPProg ) =  0);
		WHILE(iSub<=sSubSize);
			sSubMonEle=SubsetGetElementName('Month', 'Leaf',iSub);
			sMonthAttr=ATTRS('Month',sSubMonEle,'MonthNumberAlias');
			IF ( nRequest = 0 );

				nValue = CellGetN( CubeName , 'Budget',pYear ,sSubMonEle ,'Accrual' ,AccountNumber,sDimOPProg, 'Final Value' );
				IF(  nValue <>0);
					ODBCOutput( sODBCname , 
                                            				Expand( '
                                                      				INSERT INTO 
                                                            					%sTableName% ( Department_Number , Program_Number ,  Account_Number , Year , Month , Debit , Journal_Source , Journal_Category  , Creation_Date, Created_By, Transfer_No) 
								SELECT  ''%sDepartmentNo%'' , ''%sProgramNo%'' ,''999985'' , ''%pYear%'' , %sMonthAttr% , %nValue% , ''IBM'' , ''Approved Budget'' ,  ''01-JAN-20'' ,  ''IBM Admin'' , ''Initial Budget 2020''  FROM DUAL;
                                                       				' )) ;
				AsciiOutput( sDebugFile, 'Rows inserted for department : ' | sDepartmentNo | ' Program: ' | sProgramNo | ' and account: 999985', sMonthAttr);
				ENDIF;
			ELSE;
			AsciiOutput( sDebugFile, 'Rows for department : ' | sDepartmentNo | ' Program: ' | sProgramNo | ' and account: 999985 has been requested before' , sMonthAttr);
			ENDIF;

		iSub=iSub+1;
		END;

	ENDIF;
 nElementIndex = nElementIndex +1 ;
END;
573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,18

#****Begin: Generated Statements***
#****End: Generated Statements****


ODBCOutput( sODBCname , 'commit;' );

ODBCClose(sODBCname);

IF (SubsetExists('Month','Leaf')=1);
	SubsetDestroy('Month','Leaf');
ENDIF;

IF (SubsetExists(DimOPProg,sFilterSub)=1);
	SubsetDestroy(DimOPProg,sFilterSub);
ENDIF;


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
