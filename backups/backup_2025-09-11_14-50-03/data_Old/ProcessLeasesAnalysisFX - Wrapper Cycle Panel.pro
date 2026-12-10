601,100
602,"ProcessLeasesAnalysisFX - Wrapper Cycle Panel"
562,"NULL"
586,
585,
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
589,
568,""""
570,
571,
569,0
592,0
599,1000
560,14
pVersion
pYear
pCurrency
pRestatement
pVariation
pCurrencyTo
pCo
pFX
pYearFrom
pMonStart
pMonEnd
pVersionFrom
pCurrencyType
pCurrencyTypeTo
561,14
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
590,14
pVersion,"Actuals"
pYear,"2018"
pCurrency,"No"
pRestatement,"No"
pVariation,"No"
pCurrencyTo,"USD"
pCo,"All Companies"
pFX,"No"
pYearFrom,"2018"
pMonStart,"Mon"
pMonEnd,"Dec"
pVersionFrom,"Budget"
pCurrencyType,"Opex"
pCurrencyTypeTo,"Opex"
637,14
pVersion,"Version to Convert"
pYear,"Year to Convert"
pCurrency,"Yes/No Run Currency Conversion"
pRestatement,"Yes/No Run Restatement"
pVariation,"Yes/No Run Currency Elim Var"
pCurrencyTo,"Currency to Convert To"
pCo,"Company for Currency Load"
pFX,"Yes/No Run FX Update"
pYearFrom,"Year to copy from"
pMonStart,"Start Month"
pMonEnd,"End Month"
pVersionFrom,"Version to copy from"
pCurrencyType,"Currency Type From"
pCurrencyTypeTo,"Currency Type To"
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,150

#****Begin: Generated Statements***
#****End: Generated Statements****

cProcess = GETPROCESSNAME ;
cubMessages = '}ElementAttributes_}Processes';
elmSuccessMessage = 'Success' ;
elmFailureMessage = 'Failure' ;
CellPutS('',cubMessages,cProcess,elmfailureMessage);

#######################################Define Variables#######################################
cubGlobalControl = 'Global Control';
vClientType=CELLGETN(cubGlobalControl, 'Client Model Type', 'Value');
vCurType = 'Opex';
vCM = 'Rate';
######################################################################################


#####################Calculate FX Rates###########################
IF(pFX @= 'Yes');

dFiscalMon='Fiscal Months';
vMonStart = DimensionElementPrincipalName(dFiscalMon, pMonStart);
vMonEnd = DimensionElementPrincipalName(dFiscalMon, pMonEnd);

	IF(SUBST(vMonStart,1,2)@='M0');
		sMonStart=SUBST(vMonStart, 3, 1);
		else;
		sMonStart=SUBST(vMonStart, 2, 2);
	ENDIF;

	IF(SUBST(vMonEnd,1,2)@='M0');
		sMonEnd=SUBST(vMonEnd, 3, 1);
		else;
		sMonEnd=SUBST(vMonEnd, 2, 2);
	ENDIF;

	ExecuteProcess( 'CopyVersion - Fx Rates', 'pSourceVersion',pVersionFrom ,'pTargetVersion',pVersion, 'pSourceYear', pYearFrom,'pTargetYear',pYear,'pMonthStart',sMonStart,'pMonthEnd',sMonEnd,'pCurrencyType',pCurrencyType,'pCurrencyTypeTo',pCurrencyTypeTo);

ENDIF;
###############################################################

###############Currency Validation Check########################

vError=0;

IF(pCurrency@='Yes' % pRestatement @='Yes' % pVariation@='Yes');
	##Define Variables##
	cube='Currency Exchange Cube';

###Lookup Rates####
	#Create Company
	sDim = 'Company';
	sSub= 'pCompany';
	SubsetDestroy( sDim, sSub );
	
	IF(pCo @= 'All Companies') ;
		sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [Company] )}, 0)}';
		SubsetCreatebyMDX( sSub, sMDX);
	ELSE;
		SubsetCreate( sDim, sSub );
		SubsetElementInsert( sDim, sSub, pCo, 0 );
	ENDIF;

	sDim2 = 'Currency Type';
	sSub2= 'pCurrency';
			
	SubsetDestroy( sDim2, sSub2 );
		
	IF(pRestatement@='Yes') ;
		sMDX = '{TM1FILTERBYLEVEL( {TM1SUBSETALL( [CurrencyType] )}, 0)}';
		SubsetCreatebyMDX( sSub2, sMDX);
	ELSE;
		SubsetCreate( sDim2, sSub2 );
		SubsetElementInsert( sDim2, sSub2, 'Opex', 0 );
	ENDIF;
	
	sDim3 = 'Fiscal Months';
	sSub3= 'pMonths';	
	SubsetDestroy(sDim3, sSub3);
	sMDX = '{ EXCEPT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [Fiscal Months] )}, 0)}, { [Fiscal Months].[M00] }) }';
	SubsetCreatebyMDX( sSub3, sMDX);

		#Run through Company
		nMax = SubsetGetSize(sDim, sSub);
		nCtr = 1;
		WHILE(nCtr <= nMax);
			sCo = SubsetGetElementName(sDim,sSub, nCtr);
			vCurFrom = ATTRS('Company', sCo, 'Currency');
			#Run through Currency Type
			
			nMax2 = SubsetGetSize(sDim2, sSub2);
			nCtr2 = 1;
			WHILE(nCtr2 <= nMax2);
				sCurType = SubsetGetElementName(sDim2,sSub2, nCtr2);
				#Run through Months
				nMax3 = SubsetGetSize(sDim3, sSub3);
				nCtr3 = 1;
				WHILE(nCtr3 <= nMax3);
					sMon = SubsetGetElementName(sDim3, sSub3, nCtr3);
                        				vValue = CellgetN(cube, pVersion, sCo, sCurType, vCurFrom, pCurrencyTo, sMon, pYear, vCM);
                        				###End process if the value is zero M01 - M12 - Do not end if M00 is zero
                        				IF( vValue=0);
						vError=1;
                				            	vMessage='Currency exchange rates is zero for combination';
  						Asciioutput('..\logs\System\Error_Currency.txt', vMessage, sCo, sCurType, pVersion, pYear, sMon);
					ENDIF;
                				nCtr3 = nCtr3 + 1;
               				END;
                			nCtr2 = nCtr2 + 1;
            			END;
            			nCtr = nCtr + 1;
         		END;

	 IF(vError=1);
		vMessage='Process failed: Make sure currency exchange rates are populated for selected company/version/year combination';
        		CellPutS(vMessage,cubMessages,cProcess,elmfailureMessage);
		ProcessQuit;
	ENDIF;

SubsetDestroy( sDim, sSub );
SubsetDestroy( sDim2, sSub2 );
SubsetDestroy( sDim3, sSub3 );
ENDIF;



#######################Execute Conversion Processes#############################

#Set Company based on parameter
vCompany = DimensionElementPrincipalName('Company', pCo);

#Execute Currency processes based on cycle panel settings 
###Currency Conversion
IF(pCurrency @= 'Yes');
     ExecuteProcess( 'ProcessLeasesAnalysisFX - Company', 'pVersion', pVersion, 'pYear', pYear, 'pCo', vCompany, 'pCurrencyTo', pCurrencyTo, 'pExtractCalc', 'No');
ENDIF;

###Restatement Conversion
IF(pRestatement @= 'Yes');
     ExecuteProcess( 'ProcessLeasesAnalysisFX - Restatement', 'pVersion', pVersion, 'pYear', pYear, 'pCo', vCompany, 'pCurrencyTo', pCurrencyTo, 'pExtractCalc', 'No');
ENDIF;

###FX Variance Calculation
IF(pVariation @= 'Yes');
     ExecuteProcess( 'ProcessLeasesAnalysisFX - FX Variance', 'pVerSource', pVersion, 'pYear', pYear, 'pCo', vCompany, 'pCurTo',pCurrencyTo);
ENDIF;



573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,3

#****Begin: Generated Statements***
#****End: Generated Statements****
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
