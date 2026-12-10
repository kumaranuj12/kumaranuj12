601,100
602,"}Drill_information"
562,"VIEW"
586,"Lease Rate"
585,"Lease Rate"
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
589,
568,""""
570,Information
571,
569,0
592,0
599,1000
560,8
cubename
Busunits
company
GL_Accounts
tenure_id
year
version
Le_Meassure
561,8
2
2
2
2
2
2
2
2
590,8
cubename,"Lease"
Busunits,"SH1"
company,"All Companies"
GL_Accounts,"SH1"
tenure_id,"0191"
year,"2015"
version,"Budget"
Le_Meassure,"Flag"
637,8
cubename,""
Busunits,""
company,""
GL_Accounts,""
tenure_id,""
year,""
version,""
Le_Meassure,""
577,3
NVALUE
SVALUE
VALUE_IS_STRING
578,3
1
2
1
579,3
0
0
0
580,3
0
0
0
581,3
0
0
0
582,5
IgnoredInputVarName=V1VarType=32ColType=1165
IgnoredInputVarName=V2VarType=32ColType=1165
IgnoredInputVarName=versionVarType=32ColType=1165
IgnoredInputVarName=V4VarType=32ColType=1165
IgnoredInputVarName=ValueVarType=32ColType=1165
603,0
572,69

#****Begin: Generated Statements***
#****End: Generated Statements****

Cube='Lease Rate';
View='Information';
eDim='event name';
tDim='tenure id';
vDim='version';
rDim='rate measure';

#Define the Subset
eSub='Drill'|eDim;
tSub='Drill'|tDim;
vSub='Drill'|vDim;
rSub='Drill'|rDim;

VIEWDESTROY(Cube,View);

if(SubsetExists(eDim,eSub)=1);
	SubsetDeleteAllElements(eDim,eSub);
ELSE;
	SubsetCreate(eDim,eSub);
ENDIF;

if(SubsetExists(tDim,tSub)=1);
	SubsetDeleteAllElements(tDim,tSub);
ELSE;
	SubsetCreate(tDim,tSub);
ENDIF;
if(SubsetExists(vDim,vSub)=1);
	SubsetDeleteAllElements(vDim,vSub);
ELSE;
	SubsetCreate(vDim,vSub);
ENDIF;
if(SubsetExists(rDim,rSub)=1);
	SubsetDeleteAllElements(rDim,rSub);
ELSE;
	SubsetCreate(rDim,rSub);
ENDIF;



MDX='{TM1FILTERBYLEVEL( {TM1SUBSETALL( [event name] )},1)}';
SubsetMDXSet(eDim, eSub, MDX);

MDX='{TM1FILTERBYLEVEL( {TM1SUBSETALL( ['|rDim|'])}, 0)}';
SubsetMDXSet(rDim, rSub, MDX);

MDX='{TM1FILTERBYLEVEL( {TM1SUBSETALL( ['|vDim|'] )}, 0)}';
SubsetMDXSet(vDim, vSub, MDX);

MDX='{TM1FILTERBYLEVEL( {TM1SUBSETALL( ['|tDim|'])}, 0)}';
SubsetMDXSet(tDim, tSub, MDX);

ViewCreate(Cube, View);
ViewSubsetAssign(Cube, View, eDim, eSub);
ViewSubsetAssign(Cube, View, tDim, tSub);
ViewSubsetAssign(Cube, View, vDim, vSub);
ViewSubsetAssign(Cube, View, rDim, rSub);

ViewSuppressZeroesSet(Cube, View, 1);
ViewRowSuppressZeroesSet(Cube, View, 1);
ViewColumnDimensionSet(Cube, View, rDim, 1);
ViewRowDimensionSet(Cube, View, tDim, 1);

ViewTitleDimensionSet(Cube, View, eDim);
ViewTitleDimensionSet(Cube, View, vDim);

573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,4

#****Begin: Generated Statements***
RETURNVIEWHANDLE('Lease Rate','Information');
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
