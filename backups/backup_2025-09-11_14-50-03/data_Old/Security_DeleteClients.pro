601,100
602,"Security_DeleteClients"
562,"SUBSET"
586,"}Clients"
585,"}Clients"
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
570,
571,JLL-ADClients
569,0
592,0
599,1000
560,0
561,0
590,0
637,0
577,1
vClient
578,1
2
579,1
1
580,1
0
581,1
0
582,1
VarType=32ColType=827
603,0
572,21

#****Begin: Generated Statements***
#****End: Generated Statements****


cDimClient = '}Clients';
cClientSubset = 'JLL-ADClients';
sMDX = '
{UNION(
{TM1FILTERBYPATTERN( {TM1SUBSETALL( [}Clients] )}, "CAMID(*JLL:*")},
{TM1FILTERBYPATTERN( {TM1SUBSETALL( [}Clients] )}, "CAMID(*DELPHIPrd_ldap:*")}
)}
';
if (SubsetExists(cDimClient, cClientSubset)=0);
	SubsetCreate(cDimClient,cClientSubset);
endif;

SubsetMDXSet(cDimClient, cClientSubset, sMDX);
SubsetMDXSet(cDimClient, cClientSubset, '');

vLine = 0;
573,11

#****Begin: Generated Statements***
#****End: Generated Statements****

vLine = vLine +1 ;
DimensionElementDeleteDirect(cDimClient, vClient);
#Asciioutput('..\Test.txt',vClient);

if (vLine=10);
	#ProcessQuit;
endif;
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
