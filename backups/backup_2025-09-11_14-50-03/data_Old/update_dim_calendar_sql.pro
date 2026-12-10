601,100
602,"update_dim_calendar_sql"
562,"ODBC"
586,"tm1RODW"
585,"tm1RODW"
564,"TM1_Readonly"
565,"bYlz3eyyzVKNZUatVO9CD6Oy:vmn7\[M_7yC252VFb5bJkmapdEFX9mnnt>7bolt;lu9ATH=U@oFpABpGJPIDwVy><koi23us_^FJ<ZlfEK>X<urY<JG[2L?H]7ZZvs=?CEgN[COOTmrd@9p\R\CqmNwBw5Lny<_NWmlhrghA=4LiA5meMWaCJ<pqw1k;iEsdGB6KdO\"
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
566,1
SELECT 1,2,3,4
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
577,4
sFirstMonthDate
sClient
sYear
sType
578,4
2
2
2
2
579,4
1
2
3
4
580,4
0
0
0
0
581,4
0
0
0
0
582,4
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,32

#****Begin: Generated Statements***
#****End: Generated Statements****

#######################################Define Variables#######################################
cubGlobalControl = 'Global Control';
vServer=CELLGETS(cubGlobalControl, 'Client Server Name', 'String');
sClientID = CELLGETS(cubGlobalControl, 'Client ID OneView', 'String');

vDim = 'Calendar Months';
vSub = 'Level0';
vDimFiscalMonths = 'Fiscal Months';
vSubFiscalMonths = 'Level 0';

####################################Define Datasource Tab#####################################
sSQL = 'SELECT  
dateadd(dd, (convert(varchar,[PRODDTA].[F0008].[CDD01J],10) - ((convert(varchar,[PRODDTA].[F0008].[CDD01J],10)/1000) * 1000)) - 1, dateadd(yy, convert(varchar,[PRODDTA].[F0008].[CDD01J],10)/1000, 0))
,[PRODDTA].[F0010].[CCCO]
,[PRODDTA].[F0010].[CCDFF]
,[PRODDTA].[F0010].[CCDTPN]
FROM [PRODDTA].[F0008]
INNER JOIN [PRODDTA].[F0010] ON [PRODDTA].[F0010].[CCDFF]=[PRODDTA].[F0008].[CDFY] AND [PRODDTA].[F0010].[CCDTPN]=[PRODDTA].[F0008].[CDDTPN] 
WHERE [PRODDTA].[F0010].[CCCO] = '|sClientID;


DataSourceType = 'ODBC';
DataSourceNameForServer = 'TM1RODW';
DataSourceUserName = 'TM1_Readonly';
DataSourcePassword = 'tm1readonly';
DataSourceQuery = sSQL;

AttrInsert('Fiscal Months','', 'AliasCorrigo', 'A');
573,15

#****Begin: Generated Statements***
#****End: Generated Statements****

AttrInsert('Fiscal Months','', 'AliasCorrigo', 'A');










574,65

#****Begin: Generated Statements***
#****End: Generated Statements****

### Obtains the first month from the E1 table
sFirstMonth = SUBST(sFirstMonthDate,6,2);

### Loops for each month element in the Fiscal Month dimension 
vLoop = 1;
vMax = 12;

WHILE (vLoop <= vMax);
	element = SubSetGetElementName(vDim,vSubFiscalMonths,vLoop);

    ### Assigns month number to vMonth 
	IF (vLoop = 1);
		vMonth = sFirstMonth;
	ELSE;
		vMonth = AttrS(vDim,vMonth,'NextMonth');
	ENDIF;
	
   ### Updates attributes for Fiscal Months Dimension
	AttrPutS('',vDimFiscalMonths,'M' | vMonth,'AliasCorrigo');

	vLoop = vLoop + 1;
END;

vLoop = 1;
vMax = 12;
WHILE (vLoop <= vMax);
	element = SubSetGetElementName(vDim,vSubFiscalMonths,vLoop);

    ### Assigns month number to vMonth 
	IF (vLoop = 1);
		vMonth = sFirstMonth;
	ELSE;
		vMonth = AttrS(vDim,vMonth,'NextMonth');
	ENDIF;
	
    ### Gets the month name from the Calendar Month dimension.
	vName = AttrS(vDim,element,'MonthName');
	vNameQTD = vName | ' QTD';
	vNameYTD = vName | ' YTD';
	vAliasCorrigo = element;

    ### Updates attributes for Fiscal Months Dimension
	AttrPutS(vAliasCorrigo,vDimFiscalMonths,'M' | vMonth,'AliasCorrigo');
	AttrPutS(vName,vDimFiscalMonths,'M' | vMonth,'Name');
	AttrPutS(vName,vDimFiscalMonths,'M' | vMonth,'RetentionEnglishName');
	AttrPutS(vNameQTD,vDimFiscalMonths,'M' | vMonth | ' QTD','Name');
	AttrPutS(vNameQTD,vDimFiscalMonths,'M' | vMonth | ' QTD','RetentionEnglishName');
	AttrPutS(vNameYTD,vDimFiscalMonths,'M' | vMonth | ' YTD','Name');
	AttrPutS(vNameYTD,vDimFiscalMonths,'M' | vMonth | ' YTD','RetentionEnglishName');

	

	vLoop = vLoop + 1;
END;



	



575,38

#****Begin: Generated Statements***
#****End: Generated Statements****


# Close Database Connection
vDataBase= 'tm1RODW';
ODBCClose(vDataBase);


### Loops for each month element in the Fiscal Month dimension to populate the Year attribute.
# If client is using calendar year, then column should be filled with “FY”. 
# If calendar is different, then the year column should be filled with “PY” for the months that apply to previous year.
vFY = 0;
vLoop = 1;
vMax = 12;
WHILE (vLoop <= vMax);
	element = SubSetGetElementName(vDim,vSubFiscalMonths,vLoop);
	vMonthName = AttrS(vDimFiscalMonths,'M'|element,'Name');

	IF (vMonthName@='Jan');
		vFY = 1;
	ENDIF;
    
    ### Updates attributes for Fiscal Months Dimension
	IF (vFY = 1);
		AttrPutS('FY',vDimFiscalMonths,'M'|element,'Year');
	ELSE;
		AttrPutS('PY',vDimFiscalMonths,'M'|element,'Year');
	ENDIF;

	vLoop = vLoop + 1;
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
