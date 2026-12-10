601,100
602,"z_UtilityProcess"
562,"NULL"
586,
585,
564,
565,"odS>?]6<RhXO@6wa]jHj:GT@;x\lxE9XBd2LwJ3kdNvu;j35duGpg`@r\Rpr3?_L[UuK9AJMiG3?Qp`tSc\aIva1]waxN\O\22p^J79?C@362nO4GRAWBR6N5n^DkVWOlO3KG`WLg[F?nXyu`hr9opaIDU4aek\EGxUsX>_oTsYC911YP<7OR[d1=fz9spQrt0O[>319"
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
572,52

#****Begin: Generated Statements***
#****End: Generated Statements****

##############################
# Authour - Anuj Kumar
## Created Date - 13-06-2023
### Purpose - This is utility process which is use adding attribute in Year Dimension (Prior Year, Next Year)


cProcess=GetProcessName();
cTimeStamp = TimSt( Now, '\Y\m\d\h\i\s' );
sRandomInt = NumberToString( INT( RAND( ) * 1000 ));
cDebugFile = GetProcessErrorFileDirectory | cProcess | '.' | cTimeStamp | '.' | sRandomInt ;

sDebugFile = cDebugFile | 'Prolog.debug';

### Dimension and Variable 
sDim='Year';
sAttDim='}ElementAttributes_'|sDim;
sAttPrYr='Prior'|sDim;
sAttNeYr='Next'|sDim;
sYears=sDim|'s';
sAttBudgetYr='Budget Year'|sDim;
sAttType='S';
sAttAlais='A';

If(Dimix('}Dimensions',sDim)=0);
	AsciiOutput( sDebugFile,'Dimension Does not exists : "' | sDim | '"' );
ENDIF;

If(Dimix(sDim,sAttNeYr)>0);
	AsciiOutput( sDebugFile, 'Attribute: "' | sAttNeYr | '" already exists in dimension: "' | sDim | '"' );
	ProcessError;
ELSE;
	AttrInsert( sDim, '', sAttNeYr, sAttType );
ENDIF;


If(Dimix(sDim,sAttPrYr)>0);
	AsciiOutput( sDebugFile, 'Attribute: "' | sAttPrYr | '" already exists in dimension: "' | sDim | '"' );
	ProcessError;
ELSE;
	AttrInsert( sDim,sAttNeYr, sAttPrYr,sAttType );
ENDIF;







573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,23

#****Begin: Generated Statements***
#****End: Generated Statements****

cTimeStamp=TIMST(now,'\Y');
i=0;
sEleCount=DimSiz(sDim);
While(i<=sEleCount);
sElem=DIMNM(sDim,i);

	IF(DTYPE(sDim,sElem)@='N');
		sElemt=StringtoNumber(sElem);
		sNext=sElemt+1;
		sPrev=sElemt-1;
		sNextY=numberToString(sNext);
		sPrevY=numberToString(sPrev);
		AttrPutS(sPrevY, sDim, sElem, sAttPrYr );
		AttrPutS(sNextY, sDim, sElem, sAttNeYr );

	ENDIF;
i=i+1;
END;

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
