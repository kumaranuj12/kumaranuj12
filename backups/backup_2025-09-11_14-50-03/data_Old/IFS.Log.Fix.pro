601,100
602,"IFS.Log.Fix"
562,"CHARACTERDELIMITED"
586,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\tm1s20190124101632.log"
585,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\tm1s20190124101632.log"
564,
565,"fYhVROaWrCymmCoP7Ku>v;DI[5c4t8`a[a[Ph45gMua80pTUSf2lZfeoIy:BdSSIHogG4n?Z80^4PvCoWRw?Sx^f;Ykhk0?g\77;\DjWt]4ohGvmIpIv9Pf;t1RVprLoX@\Gp9Gm5CSuj2mU^awjEQCn^C:A3Ri?c3\Rtg^>8`w2TjYCg9RqwqZfBkBQQX2@CpwiT9LA"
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
577,14
vTimestamp1
vTimestamp2
vUserName
vDatatype
vOldvalue
vNewvalue
vCube
vDim1
vDim2
vDim3
vDim4
vDim5
vDim6
vDim7
578,14
2
2
2
2
2
2
2
2
2
2
2
2
2
2
579,14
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
580,14
0
0
0
0
0
0
0
0
0
0
0
0
0
0
581,14
0
0
0
0
0
0
0
0
0
0
0
0
0
0
582,15
IgnoredInputVarName=V1VarType=32ColType=1165
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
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
572,57

#****Begin: Generated Statements***
#****End: Generated Statements****


IF ( vDim3 @= '' );
	IF ( vDatatype @= 'N' );
		IF ( CellIsUpdateable ( vCube, vDim1, vDim2 ) = 1);
			CellPutN (StringToNumber( vNewvalue ), vCube, vDim1, vDim2 );
		ENDIF;
	ELSEIF ( vDatatype @= 'S' );
		IF ( CellIsUpdateable ( vCube, vDim1, vDim2 ) = 1 );
			CellPutS ( vNewvalue, vCube, vDim1, vDim2 );
		ENDIF;
	ENDIF;
ELSEIF ( vDim4 @= '' );
	IF ( vDatatype @= 'N' );
		IF ( CellIsUpdateable ( vCube, vDim1, vDim2, vDim3 ) = 1);
			CellPutN (StringToNumber( vNewvalue ), vCube, vDim1, vDim2, vDim3 );
		ENDIF;
	ELSEIF ( vDatatype @= 'S' );
		IF ( CellIsUpdateable ( vCube, vDim1, vDim2, vDim3 ) = 1 );
			CellPutS ( vNewvalue, vCube, vDim1, vDim2, vDim3);
		ENDIF;
	ENDIF;
ELSEIF ( vDim5 @= '' );
	IF ( vDatatype @= 'N' );
		IF ( CellIsUpdateable ( vCube, vDim1, vDim2, vDim3, vDim4 ) = 1);
			CellPutN (StringToNumber( vNewvalue ), vCube, vDim1, vDim2, vDim3, vDim4 );
		ENDIF;
	ELSEIF ( vDatatype @= 'S' );
		IF ( CellIsUpdateable ( vCube, vDim1, vDim2, vDim3, vDim4 ) = 1 );
			CellPutS ( vNewvalue, vCube, vDim1, vDim2, vDim3, vDim4 );
		ENDIF;
	ENDIF;
ELSEIF ( vDim6 @= '' );
	IF ( vDatatype @= 'N' );
		IF ( CellIsUpdateable ( vCube, vDim1, vDim2, vDim3, vDim4 , vDim5 ) = 1);
			CellPutN (StringToNumber( vNewvalue ), vCube, vDim1, vDim2, vDim3, vDim4 , vDim5 );
		ENDIF;
	ELSEIF ( vDatatype @= 'S' );
		IF ( CellIsUpdateable ( vCube, vDim1, vDim2, vDim3, vDim4 , vDim5 ) = 1 );
			CellPutS ( vNewvalue, vCube, vDim1, vDim2, vDim3, vDim4 , vDim5 );
		ENDIF;
	ENDIF;
ELSE ;
	IF ( vDatatype @= 'N' );
		IF ( CellIsUpdateable ( vCube, vDim1, vDim2, vDim3, vDim4 , vDim5 , vDim6 ) = 1);
			CellPutN (StringToNumber( vNewvalue ), vCube, vDim1, vDim2, vDim3, vDim4 , vDim5 , vDim6 );
		ENDIF;
	ELSEIF ( vDatatype @= 'S' );
		IF ( CellIsUpdateable ( vCube, vDim1, vDim2, vDim3, vDim4 , vDim5 , vDim6 ) = 1 );
			CellPutS ( vNewvalue, vCube, vDim1, vDim2, vDim3, vDim4 , vDim5 , vDim6 );
		ENDIF;
	ENDIF;	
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
