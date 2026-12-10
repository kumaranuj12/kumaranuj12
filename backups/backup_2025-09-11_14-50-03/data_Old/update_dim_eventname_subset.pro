601,100
602,"update_dim_eventname_subset"
562,"VIEW"
586,"Leases Fixed Rates"
585,"Leases Fixed Rates"
564,
565,"bYaz3eyyzVKNZUatVO9CD6Oy:vmn7\[M_7yC252VFb5bJ[aapdEFX9mnnt>7bo<s;lu9FTH=U@oFpABpGJPIDwVy><;mi23us_^FJ<ZlfEK>X<u0Y<JG[2L?H]7ZZvs=?CE7K[COOTmrd@9p\R\CqmNwBw5Lny<_NW=ohrghA=4LYC5meMWaCJ<pqw1k;iCscGB6KdO\"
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
570,VE-Leases Fixed Rates-zSource
571,Level0
569,0
592,0
599,1000
560,1
pVersion
561,1
2
590,1
pVersion,"budget"
637,1
pVersion,""
577,8
Version
EventName
TenureID
Measure
Value
NVALUE
SVALUE
VALUE_IS_STRING
578,8
2
2
2
2
2
1
2
1
579,8
1
2
3
4
5
0
0
0
580,8
0
0
0
0
0
0
0
0
581,8
0
0
0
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
VarType=32ColType=827
603,0
572,74

#****Begin: Generated Statements***
#****End: Generated Statements****


###This code is for TA & DA to execute cycle panel jobs against contributor objects##
CubeLockOverride(1);
########################################################################

TenureDim='Tenure ID';
TenureAttrCube='}ElementAttributes_Tenure ID';
FixedRatesCube='Leases Fixed Rates';

nStartMonth=StringtoNumber(DimensionElementPrincipalName('Calendar Months',AttrS('Fiscal Months','M01','Name')));
sSet=AttrS('Fiscal Months','M01','Year');
IF(pVersion@='Forecast');
	nStartYear=StringtoNumber(CellGetS('Global Control','Lease Forecast Year','String'))+IF(sSet@='PY',-1,0);	
ELSEIF(pVersion@='Budget');    
	nStartYear=StringtoNumber(CellGetS('Global Control','Lease Budget Year','String'))+IF(sSet@='PY',-1,0);
ENDIF;


## Set up view for zeroing at Data ##
CubeName=FixedRatesCube ;
ViewNameSource =  'VE-' | CubeName | '-zSource' ;
ViewDestroy (CubeName, ViewNameSource);
SubsetDestroy ('Versions_PM', ViewNameSource);
SubsetDestroy ('Event Name', ViewNameSource);
SubsetDestroy ('Tenure ID', ViewNameSource);
SubsetDestroy ('Fixed Rates Measures', ViewNameSource);

# Create views and subsets for SourceView

#Create Version
SubsetCreate ('Versions_PM', ViewNameSource);
SubsetElementInsert ( 'Versions_PM',  ViewNameSource, pVersion, 1);

#Create EventName
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Event Name] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create Portfolio Assumptions
sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Tenure ID] )}, 0)}';
SubsetCreatebyMDX( ViewNameSource, sMDX);

#Create Fixed Rates Measures
SubsetCreate('Fixed Rates Measures', ViewNameSource);
SubsetElementInsert('Fixed Rates Measures', ViewNameSource, 'JLLEventCategory',0);

#Create View
ViewCreate( CubeName, ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Versions_PM', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Event Name', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Tenure ID', ViewNameSource);
ViewSubsetAssign (CubeName, ViewNameSource, 'Fixed Rates Measures', ViewNameSource);
ViewExtractSkipZeroesSet (CubeName, ViewNameSource,1);
ViewExtractSkipCalcsSet(CubeName, ViewNameSource,1);
ViewExtractSkipRuleValuesSet(CubeName, ViewNameSource,0);

sDim = 'TenureID'; 
sSub = 'level0';
nMax = SubsetGetSize(sDim,sSub);
nCtr = 1;
WHILE(nCtr <= nMax);
	sEl_Ten = SubsetGetElementName(sDim,sSub,nCtr);
	sSub_Event='S'|sEl_Ten;
	sDim_Event='Event Name';
	IF(SubsetExists( sDim_Event, sSub_Event)<>0);
		SubsetDestroy(sDim_Event, sSub_Event);
	ENDIF;
 	nCtr = nCtr + 1;
END;


573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,24

#****Begin: Generated Statements***
#****End: Generated Statements****


sDim_Event='Event Name';

sSub='S'|TenureID;

IF(SubsetExists( sDim_Event, sSub)=0);
	SubsetCreate(sDim_Event, sSub);
ENDIF;

Check=AttrS('Event Type',Value,'Class');

IF(Check@='Incremental'); 
	sDate=CellGetS(FixedRatesCube,pversion,EventName,TenureID,'Event Date');
	nYear=StringtoNumber(SUBST(sDate,1,4));
	nMonth=StringtoNumber(SUBST(sDate,6,2));
	IF(nStartYear<nYear % (nStartYear=nYear & nStartMonth<nMonth));
		SubsetElementInsert(sDim_Event, sSub, EventName, 0 );
	ENDIF;
ENDIF;

575,13

#****Begin: Generated Statements***
#****End: Generated Statements****




ViewDestroy (CubeName, ViewNameSource);
SubsetDestroy ('Versions_PM', ViewNameSource);
SubsetDestroy ('Event Name', ViewNameSource);
SubsetDestroy ('Tenure ID', ViewNameSource);
SubsetDestroy ('Fixed Rates Measures', ViewNameSource);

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
920,0
921,""
922,""
923,0
924,""
925,""
926,""
927,""
