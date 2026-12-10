601,100
602,"zProcessLoadE1Extract"
562,"ODBC"
586,"tm1RODW"
585,"tm1RODW"
564,"TM1_Readonly"
565,"sxNiFhJbsZb1RMIQIL]lIwQ;ngnvfRi4E=JNCduA`?`uIhmq9jqdnWx>oel>mgid^pl0QVA3uUgYr=ti>es\vRk3SidOynq?K8ID63fE^J2iCNvrIQYuLj_nzZqQiw5H_ZR`^Rs\[9WzZJMY;6=7Dm>xmDnQY2vfWXc\Sh1TJ\MKfA3M5=Peji_Ol>SuRiEvdf7o@zl9"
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
566,2
select *
from [Stage_E1].[PRODDTA].[F0911] with (readuncommitted)
567,","
588,"."
589,
568,""""
570,
571,
569,0
592,0
599,1000
560,9
pVersion
pEmail
pSubAccount
pCYear
pFYear
pGL4x
pLedger
bDebug
pCompany
561,9
2
2
1
2
2
1
2
1
2
590,9
pVersion,"Actuals"
pEmail,"TM1Admin@am.jll.com"
pSubAccount,0
pCYear,"2017"
pFYear,"2017"
pGL4x,0
pLedger,"AA"
bDebug,1
pCompany,"All Companies"
637,9
pVersion,"Target Version"
pEmail,"Enter Email Address that should recieve the issue logs"
pSubAccount,"0 for No Sub Clients, 1 for Sub Clients"
pCYear,"Current Year DW Source"
pFYear,"Fiscal Year Target"
pGL4x,"0 to Exclude 4 Series GL Accounts, 1 to Include"
pLedger,"Data Warehouse Ledger AA or AZ"
bDebug,"1 to generage log files"
pCompany,"Input one company or leave at 'All Companies' to run all at once"
577,144
GLKCO
GLDCT
GLDOC
GLDGJ
GLJELN
GLEXTL
GLPOST
GLICU
GLICUT
GLDICJ
GLDSYJ
GLTICU
GLCO
GLANI
GLAM
GLAID
GLMCU
GLOBJ
GLSUB
GLSBL
GLSBLT
GLLT
GLPN
GLCTRY
GLFY
GLFQ
GLCRCD
GLCRR
GLHCRR
GLHDGJ
GLAA
GLU
GLUM
GLGLC
GLRE
GLEXA
GLEXR
GLR1
GLR2
GLR3
GLSFX
GLODOC
GLODCT
GLOSFX
GLPKCO
GLOKCO
GLPDCT
GLAN8
GLCN
GLDKJ
GLDKC
GLASID
GLBRE
GLRCND
GLSUMM
GLPRGE
GLTNN
GLALT1
GLALT2
GLALT3
GLALT4
GLALT5
GLALT6
GLALT7
GLALT8
GLALT9
GLALT0
GLALTT
GLALTU
GLALTV
GLALTW
GLALTX
GLALTZ
GLDLNA
GLCFF1
GLCFF2
GLASM
GLBC
GLVINV
GLIVD
GLWR01
GLPO
GLPSFX
GLDCTO
GLLNID
GLWY
GLWN
GLFNLP
GLOPSQ
GLJBCD
GLJBST
GLHMCU
GLDOI
GLALID
GLALTY
GLDSVJ
GLTORG
V98
GLPYID
GLUSER
GLPID
GLJOBN
GLUPMJ
GLUPMT
GLABR1
GLABR2
GLABR3
GLABR4
GLABT1
GLABT2
GLABT3
GLABT4
GLITM
GLPM01
GLPM02
GLPM03
GLPM04
GLPM05
GLPM06
GLPM07
GLPM08
GLPM09
GLPM10
GLBCRC
GLCRRM
GLPRGF
GLTXA1
GLEXR1
GLTXITM
GLACTB
GLGPF1
GLACR
GLDLNID
GLCKNU
GLBUPC
GLAHBU
GLEPGC
GLJPGC
GLRC5
GLSFXE
GLOFM
DTL__CAPXTIMESTAMP
DTL__CAPXACTION
Binary_checksum_all
578,144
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
1
579,144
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
580,144
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
581,144
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
0
582,145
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
VarType=33ColType=827
VarName=vSubVarType=32ColType=827VarFormula=vSub=IF(GLSUB@='','NA',GLSUB);:VarFormulaDestination=BOTH
603,0
572,130

#****Begin: Generated Statements***
#****End: Generated Statements****

#######################################Define Variables#######################################
cubGlobalControl = 'Global Control';
vServer=CELLGETS(cubGlobalControl, 'Client Server Name', 'String');
vRecNo = 1;
vCubeName = 'Opex Plan Cube';
sProcess = getProcessName();
ViewTransfer = 'Source-' | sProcess;
CubeSetLogChanges(vCubeName, 0);
vPMeasure = 'Value';
vYear = pCYear;
vMetadataUpdate='';
bKickouts = 0;



########################################Check if Version Exists#################################
vDim='Versions_PM';
vElement=pVersion;
   IF(DIMIX(vDim, vElement)=0);
     sMessage = 'Version does not exist';  
     ItemReject (sMessage);
    ProcessQuit;
   EndIf;


vDim='Versions';
vElement=pVersion;
   IF(DIMIX(vDim, vElement)=0);
     sMessage = 'Version does not exist';  
     ItemReject (sMessage);
    ProcessQuit;
   EndIf;

######################################Define Version & Year####################################

vYear = IF(pFYear @= '', CELLGETS(cubGlobalControl, 'Forecast Year', 'String'), pFYear);

sYear = SUBST(pCYear, 3,2);

sVersion = pLedger;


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
ASCIIOUTPUT('..\logs\System\Debug.Company.txt' ,vYear, sCompanyString, sVersion);
ENDIF;

#####################################Cleanup Views & Subsets###################################
#ViewDestroy (vCubeName, ViewTransfer);
#SubsetDestroy ('Versions_PM', ViewTransfer);
#SubsetDestroy ('Fiscal Years', ViewTransfer);
#SubsetDestroy ('Plan Measures', ViewTransfer);


###################################Create View & Subsets#######################################
# Create views and subsets for Export
#Create Versions_PM
#SubsetCreate ('Versions_PM', ViewTransfer);
#SubsetElementInsert ( 'Versions_PM',  ViewTransfer, pVersion, 1);

#Create Year
#SubsetCreate ('Fiscal Years', ViewTransfer);
#SubsetElementInsert ( 'Fiscal Years',  ViewTransfer, vYear, 1);

#Create Measure
#SubsetCreate ('Plan Measures', ViewTransfer);
#SubsetElementInsert ( 'Plan Measures',  ViewTransfer, vPMeasure, 1);

#Create Company
#SubsetCreate ('Company', ViewTransfer);

#IF(pCompany@<>'All Companies');
#SubsetElementInsert ( 'Company',  ViewTransfer, pCompany, 1);
#ELSE;
#SubsetIsAllSet( 'Company', ViewTransfer, 1 );
#ENDIF;



#ViewSubsetAssign(Cube, ViewName, DimName, SubName);
#ViewCreate( vCubeName, ViewTransfer);
#ViewSubsetAssign (vCubeName, ViewTransfer, 'Versions_PM', ViewTransfer);
#ViewSubsetAssign (vCubeName, ViewTransfer, 'Fiscal Years', ViewTransfer);
#ViewSubsetAssign (vCubeName, ViewTransfer, 'Plan Measures', ViewTransfer);
#ViewSubsetAssign (vCubeName, ViewTransfer, 'Company', ViewTransfer);

#ViewZeroOut(vCubeName, ViewTransfer);


####################################Define Datasource Tab#####################################
sSQL =  'select  *
from [Stage_E1].[PRODDTA].[F0911] with (readuncommitted)
where ltrim(rtrim([GLCO])) in ('| sCompanyString| ')
and ltrim(rtrim([GLFY])) =  ''' | sYear | '''  
and  ltrim(rtrim([GLLT])) = '''|sVersion|''' ';

DataSourceType = 'ODBC';
DataSourceNameForServer = 'TM1RODW';
DataSourceUserName = 'TM1_Readonly';
DataSourcePassword = 'tm1readonly';
DataSourceQuery = sSQL;

IF(bDebug=1);
ASCIIOUTPUT('..\logs\System\Debug.sql.txt',vYear, sCompanyString, sVersion, sSQL);
ENDIF;
573,105

#****Begin: Generated Statements***
vSub=IF(GLSUB@='','NA',GLSUB);
#****End: Generated Statements****


#Define Variables
vSubAccount=IF(vSub@='','NA',vSub);
vGLASub=IF(vSubAccount@='NA',GLOBJ,GLOBJ|'-'|vSubAccount);

##############################################Unassigned Elements


###########Constants
#sBU = 'BusUnits';
#vUnassignedBU = 'Unassigned BusUnits' ;
#sGL ='GL_Accounts' ;
#vUnassignedAcct = 'Unassigned GL' ;
#sCO ='Company' ;
#vUnassignedCompany = 'Unassigned Company';
#sSA ='SubAccounts' ;
#vUnassignedSub = 'Unassigned SubAccount';  


###########Update Business Units
#SKIP when BU = Company
#IF (vBusUnits@=vCompany) ;
#   ITEMSKIP; 
#ENDIF;

#Insert unassigned BusUnit
#IF(DIMIX(sBU, vBusUnits ) = 0);
#  DimensionElementInsert(sBU, '',  vBusUnits, 'N');
 # IF(DIMIX(sBU, vUnassignedBU ) = 0);
  #DimensionElementInsert(sBU, '', vUnassignedBU , 'C');   
  #EndIf;
  #DimensionElementComponentAdd(sBU, vUnassignedBU, vBusUnits, 1);
  #ENDIF;


###########Update General Ledger
#IF(pGL4x=0);
#vSeries=4;
#ELSE;
#vSeries=3;
#ENDIF;
#SKIP GL Accounts
#IF ( NUMBR(SUBST(vAccountNumber,1,1)) <= vSeries ) ;
 #  ITEMSKIP; 
#ENDIF;

#vDim = 'GL_Accounts';
#IF(pSubAccount=0);
#vElement=vGLASub;
#ELSE;
#vElement = vAccountNumber;
#ENDIF;

#Insert unassigned General Ledger
#IF(DIMIX(sGL, vElement ) = 0);
#  DimensionElementInsert(sGL, '', vElement, 'N');
#  IF(DIMIX(sGL, vUnassignedAcct ) = 0);
#      DimensionElementInsert(sGL, '', vUnassignedAcct , 'C');  
#   EndIf;
#  DimensionElementComponentAdd(sGL, vUnassignedAcct,vElement, 1);
#ENDIF;


###########Update Company

#IF(DIMIX(sCO, vCompany ) = 0);
#   DimensionElementInsert(sCO,'',vCompany,'n');
#  IF(DIMIX(sCO, vUnassignedCompany ) = 0);
#  DimensionElementInsert(sCO, '', vUnassignedCompany, 'C');  
#  EndIf;
#  DimensionElementComponentAdd(sCO, vUnassignedCompany,vCompany, 1);
#ENDIF;


###########Update SubAccount
#SKIP if client is no sub
#vDim = 'SubAccounts';
#IF(pSubAccount=0);
#ITEMSKIP;
#ENDIF;

#IF(DIMIX(sSA, vSubAccount ) = 0);
#    DIMENSIONELEMENTINSERT(sSA,'',vSubAccount,'n');
#  IF(DIMIX(sSA, vUnassignedSub ) = 0);
#      DimensionElementInsert(sSA, '', vUnassignedSub , 'C');  
#  EndIf;
#  DimensionElementComponentAdd(sSA, vUnassignedSub,vSubAccount, 1);
#ENDIF;












574,103

#****Begin: Generated Statements***
vSub=IF(GLSUB@='','NA',GLSUB);
#****End: Generated Statements****


################################Define Variables##########################################################
vSubAccount=IF(vSub@='','NA',vSub);
vGLASub=IF(vSubAccount@='NA',GLOBJ,GLOBJ|'-'|vSubAccount);

######SKIP GL Accounts that begin with '3' or less (we only bring in revenue
#IF(pGL4x=0);
#vSeries=4;
#ELSE;
#vSeries=3;
#ENDIF;

######SKIP GL Accounts
#IF ( NUMBR(SUBST(vAccountNumber,1,1)) <= vSeries ) ;
#   ITEMSKIP; 
#ENDIF;

######SKIP when BU = Company
IF (GLMCU@=GLCO) ;
   ITEMSKIP; 
ENDIF;

###########################Create Error Reports for new elements##################################################
#vCurency= 'Local' ;
#vFY = pFYear;

#vDim = 'Company';
#vElement = vCompany;
#IF(DIMIX(vDim, vElement)=0);
#    bKickouts = 1;
#    ASCIIOUTPUT('..\DataSources\Exports\LoadKickout.txt', NUMBERTOSTRING(vRecNo), vDim, vElement);
#ENDIF;

#vDim = 'Currency';
#vElement = vCurrency;
#IF(DIMIX(vDim, vElement)=0);
#    bKickouts = 1;
#    ASCIIOUTPUT('..\DataSources\Exports\LoadKickout.txt', NUMBERTOSTRING(vRecNo), vDim, vElement);
#ENDIF;

#vDim = 'Fiscal Years';
#vElement = vFY;
#IF(DIMIX(vDim, vElement)=0);
#    bKickouts = 1;
#    ASCIIOUTPUT('..\DataSources\Exports\LoadKickout.txt', NUMBERTOSTRING(vRecNo), vDim, vElement);
#ENDIF;

#vDim = 'Sub Accounts';
#vElement = vSubAccount;
#IF(pSubAccount=1 & DIMIX(vDim, vElement)=0);
#    bKickouts = 1;
#    ASCIIOUTPUT('..\DataSources\Exports\LoadKickout.txt', NUMBERTOSTRING(vRecNo), vCompany, vDim, vElement);
#ENDIF;

#vDim = 'GL_Accounts';
#IF(pSubAccount=0);
#vElement = vGLASub;
#ELSE;
#vElement= vAccountNumber;
#ENDIF;

#IF(DIMIX(vDim, vElement)=0);
#    bKickouts = 1;
#    ASCIIOUTPUT('..\DataSources\Exports\LoadKickout.txt', NUMBERTOSTRING(vRecNo), vDim, vElement);
#ENDIF;

#vDim = 'BusUnits';
#vElement = vBusUnits;
#IF(DIMIX(vDim, vElement)=0);
#    bKickouts =1;
#    ASCIIOUTPUT('..\DataSources\Exports\LoadKickout.txt', NUMBERTOSTRING(vRecNo), vDim, vElement);
#ENDIF;


#####################################Load Data################################################

#If the client is a no sub client, then concatenate GL Account & Sub Account as vGLA and set vSubAccount to load to 'NA'

#IF(pSubAccount=0);
#vSubAccount='NA';
#vAccountNumber=vGLASub;
#ENDIF;

#vDim='Company';
#IF(Attrs(vDim,vCompany,'Scale') @= 'No' );
#CellIncrementN(vM01,vCubeName,pVersion,vCompany,'Local','M01',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);
#CellIncrementN(vM02,vCubeName,pVersion,vCompany,'Local','M02',vFY,vSubAccount,vAccountNumber,vBusUnits,vPMeasure);


##############################Export DW Records###############################################################

IF(bDebug=1);
ASCIIOUTPUT('..\logs\System\F0911DebugLoad.txt',GLKCO,GLDCT,GLDOC,GLDGJ,GLJELN,GLEXTL,GLPOST,GLICU,GLICUT,GLDICJ,GLDSYJ,GLTICU,GLCO,GLANI,GLAM,GLAID,GLMCU,GLOBJ,GLSUB,GLSBL,GLSBLT,GLLT,GLPN,GLCTRY,GLFY,GLFQ,GLCRCD,GLCRR,GLHCRR,GLHDGJ,GLAA,GLU,GLUM,GLGLC,GLRE,GLEXA,GLEXR,GLR1,GLR2,GLR3,GLSFX,GLODOC,GLODCT,GLOSFX,GLPKCO,GLOKCO,GLPDCT,GLAN8,GLCN,GLDKJ,GLDKC
,GLASID,GLBRE,GLRCND,GLSUMM,GLPRGE,GLTNN,GLALT1,GLALT2,GLALT3,GLALT4,GLALT5,GLALT6,GLALT7,GLALT8	,GLALT9,	GLALT0	,GLALTT,	GLALTU,	GLALTV,GLALTW,GLALTX,GLALTZ,GLDLNA,GLCFF1,GLCFF2,GLASM,GLBC,GLVINV,GLIVD,GLWR01,GLPO,GLPSFX,GLDCTO,GLLNID,GLWY,GLWN,GLFNLP,GLOPSQ,GLJBCD,GLJBST,GLHMCU,GLDOI,GLALID,GLALTY,GLDSVJ,GLTORG
,GLPYID,GLUSER,GLPID,GLJOBN,GLUPMJ,GLUPMT,GLABR1,GLABR2,GLABR3,GLABR4,GLABT1,GLABT2,GLABT3	,GLABT4	,GLITM,GLPM01,GLPM02,GLPM03,GLPM04,GLPM05,GLPM06,GLPM07,GLPM08,GLPM09,GLPM10,GLBCRC,GLCRRM,GLPRGF,GLTXA1	,GLEXR1,GLTXITM,GLACTB,	GLGPF1,	GLACR,GLDLNID,GLCKNU,GLBUPC,GLAHBU,GLEPGC,GLJPGC,GLRC5,GLSFXE,GLOFM,NUMBERTOSTRING(Binary_checksum_all)); 
ENDIF;

vRecNo = vRecNo +1;
575,48

#****Begin: Generated Statements***
#****End: Generated Statements****


#####################################Cleanup Views & Subsets####################################################
#ViewDestroy (vCubeName, ViewTransfer);
#SubsetDestroy ('Versions_PM', ViewTransfer);
#SubsetDestroy ('Fiscal Years', ViewTransfer);
#SubsetDestroy ('Plan Measures', ViewTransfer);
#SubsetDestroy ('Company', ViewTransfer);

#####################################Messages displayed in Emails##################################################
#Set Email Address
#Execute Email Process

#IF (vMetadataUpdate @<>'');
#   IF (vMetadataUpdate @='BU');
#       vSubject = ' BusUnits Hierarchy - New element added under Unassigned BusUnit parent ';
#   ENDIF;
#   IF (vMetadataUpdate @='GL');
#       vSubject = ' GLAccount Hierarchy - New element added under Unassigned GL parent ';
#   ENDIF;
#   IF (vMetadataUpdate @='SUBGL');
#       vSubject = ' SubAccount Hierarchy - New element added under Unassigned Sub parent ';
#   ENDIF;

#   vBody = 'During the data load a new element was added. Please review the hierarchy, reposition the element and assign attributes.';
#   sProcessName = 'ProcessEmail BUPM Update';
#ASCIIOUTPUT('..\logs\System\DebugLoad.txt', sProcessName, 'pSendTo', pEmail, 'pSubject', vSubject, 'pBody', vBody, 'pLocation', '', 'pFileName', '');
#   EXECUTEPROCESS(sProcessName, 'pSendTo', pEmail, 'pSubject', vSubject, 'pBody', vBody, 'pLocation', '..\DataSources\Exports\', 'pFileName', 'NewElements.csv');
#ENDIF;

#IF (bKickouts = 1);
#   vSubject = 'TM1 data load issue';
#   vBody = 'There is an issue with unmatched dimension elements during the data load. Please review the file attached and proceed with updating the dimension elements.';
#   sProcessName = 'ProcessEmail BUPM Update';
#   EXECUTEPROCESS(sProcessName, 'pSendTo', pEmail, 'pSubject', vSubject, 'pBody', vBody, 'pLocation', '..\DataSources\Exports\', 'pFileName', 'LoadKickout.txt');
#ENDIF;


#####################################Populate Opex Analysis cube#################################################
#sProcessName='CopyVersion - OpexPlan to OpexAnalysis Value';
#EXECUTEPROCESS(sProcessName,'pSourceVersion',pVersion,'pCompany','All Companies','pSourceYear',pFYear,'pTargetYear',pFYear,'pTargetVersion',pVersion);

#####################################Trigger ProcessAnalysisFX_Wrapper#################################################
#sProcessName='ProcessAnalysisFX - Wrapper';
#EXECUTEPROCESS(sProcessName,'pVersion','Actuals', 'pYear',pFYear, 'pCompany','All Companies','pCurrency','Yes','pRestatement','No','pVariation','No');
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
