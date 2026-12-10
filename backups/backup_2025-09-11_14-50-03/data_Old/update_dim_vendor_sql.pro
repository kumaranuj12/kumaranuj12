601,100
602,"update_dim_vendor_sql"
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
SELECT 1,2,3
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
pEmail
bDebug
pCompany
561,3
2
1
2
590,3
pEmail,"TM1Admin@am.jll.com"
bDebug,1
pCompany,"All Companies"
637,3
pEmail,"Enter Email Address that should recieve the issue logs"
bDebug,"1 to generage log files"
pCompany,"Base Vendor List on Company"
577,3
GLCO
GLAN8
ABDC
578,3
2
2
2
579,3
1
2
3
580,3
0
0
0
581,3
0
0
0
582,4
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarName=CONVarType=32ColType=827VarFormula=CON='SH1';:VarFormulaDestination=BOTH
603,0
572,82

#****Begin: Generated Statements***
#****End: Generated Statements****




#######################################Define Variables#######################################
cubGlobalControl = 'Global Control';
vServer=CELLGETS(cubGlobalControl, 'Client Server Name', 'String');
vRecNo = 1;
vdim = 'Vendor';
sProcess = getProcessName();
ViewTransfer = 'Source-' | sProcess;
vMetadataUpdate='';
bKickouts = 0;


######################################Create Company Loop####################################
dimCompany = 'Company';
subCompanyLevel0 = 'zCompanyLevel0';

 
  SUBSETDESTROY(dimCompany, subCompanyLevel0);
 

     SUBSETCREATEBYMDX(subCompanyLevel0, '{TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [Company] )}, 0)}, ASC)}');
     # loop through the elements of the subset
      j=1;
         sCompanyString = '';
     WHILE(j<=SUBSETGETSIZE(dimCompany, subCompanyLevel0));

         vElem=SUBSETGETELEMENTNAME(dimCompany, subCompanyLevel0,j);
         sCompanyString = sCompanyString | '''' | vElem  | ''' ,';
         j=j+1;
     END;

IF(pCompany@='All Companies');
sCompanyString = SUBST(sCompanyString , 1, LONG(sCompanyString) - 1);
ELSE;
sCompanyString=pCompany;
ENDIF;

IF(bDebug=1);
ASCIIOUTPUT('..\logs\System\Debug.Company.txt' , sCompanyString);
ENDIF;


####################################Define Datasource Tab#####################################
 IF(1=1);
sSQL = 'SELECT DISTINCT a.[GLCO], a.[GLAN8], b.[ABDC]   FROM [Stage_E1].[PRODDTA].[F0911] a left outer join  [Stage_E1].[PRODDTA].[F0101] b on a.[GLAN8] = b.[ABAN8] where a.GLAN8 <> 0 AND ltrim(rtrim([GLCO])) in ('| sCompanyString|')'; 
#sSQL = 'SELECT DISTINCT a.[GLCO], a.[GLAN8],  b.[ABAN8], a.[GLEXA], b.[ABALPH], b.[ABDC]   FROM [Stage_E1].[PRODDTA].[F0911] a inner join  [Stage_E1].[PRODDTA].[F0101] b on a.[GLAN8] = b.[ABAN8] where ltrim(rtrim([GLCO])) in ('| sCompanyString|')'; 
DataSourceType = 'ODBC';
DataSourceNameForServer = 'TM1RODW';
DataSourceUserName = 'TM1_Readonly';
DataSourcePassword = 'tm1readonly';
DataSourceQuery = sSQL;

IF(bDebug=1);
ASCIIOUTPUT('..\logs\System\DebugVendor.sql.txt', sSQL);
ENDIF;
#WITH (READUNCOMMITTED)
EndIF;
 

###########Update Vendor
DIMENSIONSORTORDER('Vendor','BYNAME','ASCENDING','BYHIERARCHY','ASCENDING');
#DimensionDeleteAllElements('Vendor');

##############Add Attributes
cDim = 'Vendor';
sAttr = 'Name';

ATTRINSERT(cDim,'',sAttr,'S');







 
573,50

#****Begin: Generated Statements***
CON='SH1';
#****End: Generated Statements****


####Trim leading and trailing from Vendor cm 22818
GLAN8 = TRIM(GLAN8);

cDim = 'Vendor';

###############################Create Hierarchy

##########Create SH1 Hierarchy if it doesn't exist
sP1 = 'SH1';
sP2 = 'AHIT';

IF( DIMIX(cDim, sP1)=0);
    DIMENSIONELEMENTINSERT(cDim,'',sP1,'c');
EndIf;

IF(DIMIX(cDim, sP2)=0);
    DIMENSIONELEMENTINSERT(cDim,'',sP2,'c');
EndIf;

#########
sEl = 'All Vendor and Other';
sEl1 = 'NA';
sEl2 = GLAN8;

IF(DIMIX(cDim, sEl)=0);
   DimensionElementInsert(cDim,'',sEl,'n');
   #DimensionElementComponentAdd(cDim,sP1,sEl, 0);
EndIF;

IF(DIMIX(cDim, sEl1)=0);
   DimensionElementInsert(cDim,'',sEl1,'n');
   DimensionElementComponentAdd(cDim,sP1,sEl1, 1);
EndIF;

IF(DIMIX(cDim, sEl2)=0);
   DimensionElementInsert(cDim,'',sEl2,'n');
   DimensionElementComponentAdd(cDim,sP1,sEl2, 1);
EndIF;






574,22

#****Begin: Generated Statements***
CON='SH1';
#****End: Generated Statements****

####Trim leading and trailing from Vendor cm 22818
GLAN8 = TRIM(GLAN8);


##############Add Attributes
cDim = 'Vendor';
sAttr = 'Name';
sAttrv = ABDC;
sEl2 = GLAN8;

 
IF(sEl2 @= '2');
ASCIIOUTPUT('..\logs\System\iNdATAIF.txt' , sCompanyString);

ELSE;
ATTRPUTS(sAttrv,cDim,sEl2,sAttr);
ENDIF;
575,14

#****Begin: Generated Statements***
#****End: Generated Statements****






#Close Database Connection
vDataBase= 'tm1RODW';
ODBCClose(vDataBase);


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
