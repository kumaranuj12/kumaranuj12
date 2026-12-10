601,100
602,"sYS.Process.Cube.Creation"
562,"NULL"
586,
585,
564,
565,"cLya8fr`y>B^3pc5CK:FflAtLppU]l\3JCRvtIki_lnUlcQTLUN`QFGjN]6ZHv2FXHK3SqTQy<AoZV5I83VhKlTYKZo8ahB\ZgDBnaN6Jldi8g\t;:aeJW^[0M]i<i4eYET:PqxgLDw6eq?]QJ^wvNEkCB0zjOFwun_Cb9Kq5EmHtd;=uCl49[E<yv<b043g8sc\588k"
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
572,192

#****Begin: Generated Statements***
#****End: Generated Statements****


sCubeName='ND Expense Allocation';


sDim1='Version';
sDim2='Year';
sDim3='Month';
sDim4='AllocationType';
sDim5='Expense Account';
sDim6='ND Operation Program';
sDim7='mExpenses Allocation';


######### Cube Create ND Expense Allocation Cube

If(Dimix('}Cubes',sCubeName)=0);	
	CubeCreate(sCubeName,sDim1,sDim2,sDim3,sDim4,sDim5,sDim6,Sdim7 );
ENDIF;

######################### Cube ND Expense Budget

sCubeName='ND Expense Budget';

sDim1='Version';
sDim2='Year';
sDim3='Expense Account';
sDim4='ND Operation Program';
sDim5='mExpenses Budget';

######### Cube ND Expense Budget

If(Dimix('}Cubes',sCubeName)=0);
	CubeCreate(sCubeName,sDim1,sDim2,sDim3,sDim4,sDim5 );
ENDIF;


######################### Cube ND Budget Total

sCubeName='ND Budget Total';

sDim1='Version';
sDim2='Year';
sDim3='Month';
sDim4='AllocationType';
sDim5='Account';
sDim6='ND Operation Program';
sDim7='mBudget Total';
######### Cube ND Budget Tota

If(Dimix('}Cubes',sCubeName)=0);
	CubeCreate(sCubeName,sDim1,sDim2,sDim3,sDim4,sDim5,sDim6,sDim7);
ENDIF;


######################### ND Budget Transfer Details Accrual

sCubeName='ND Budget Transfer Details Accrual';

sDim1='Year';
sDim2='Month';
sDim3='Account Expenditure';
sDim4='ND Operation Program';
sDim5='Transfer';
sDim6='mBudget Transfer Details Accrual';

######### ND Budget Transfer Details Accrual

If(Dimix('}Cubes',sCubeName)=0);
	CubeCreate(sCubeName,sDim1,sDim2,sDim3,sDim4,sDim5,sDim6);
ENDIF;


######################### ND Budget Transfer Details Cash

sCubeName='ND Budget Transfer Details Cash';

sDim1='Year';
sDim2='Month';
sDim3='Account Expenditure';
sDim4='ND Operation Program';
sDim5='Transfer';
sDim6='mBudget Transfer Details Cash';

######### Cube ND Budget Transfer Details Cash

If(Dimix('}Cubes',sCubeName)=0);
	CubeCreate(sCubeName,sDim1,sDim2,sDim3,sDim4,sDim5,sDim6);
ENDIF;

######################### Cube ND Financial Performance

sCubeName='ND Financial Performance';


sDim1='Year';
sDim2='Period YTM';
sDim3='Account Detaile';
sDim4='ND Operation Program';
sDim5='mFinancial performance';

######### Cube ND Financial Performance

If(Dimix('}Cubes',sCubeName)=0);
	CubeCreate(sCubeName,sDim1,sDim2,sDim3,sDim4,sDim5);
ENDIF;

######################### Cube ND Statement OF Financial Performance

sCubeName='ND Statement Financial Performance';

sDim1='Year';
sDim2='Period YTM';
sDim3='Account Detaile';
sDim4='ND Operation Program';
sDim5='mFinancial performance';

######### Cube ND Statement Financial Performance

If(Dimix('}Cubes',sCubeName)=0);
	CubeCreate(sCubeName,sDim1,sDim2,sDim3,sDim4,sDim5);
ENDIF;


######################### Cube ND Asset Allocation

sCubeName='ND Assets Allocation';

sDim1='Version';
sDim2='Year';
sDim3='Month';
sDim4='AllocationType';
sDim5='Asset Type';
sDim6='ND Operation Program';
sDim7='mAssets Allocation';

######### Cube ND Assets Allocation

If(Dimix('}Cubes',sCubeName)=0);
	CubeCreate(sCubeName,sDim1,sDim2,sDim3,sDim4,sDim5,sDim6,sDim7);
ENDIF;

######################### Cube ND Asset Budget

sCubeName='ND Assets Budget';

sDim1='Version';
sDim2='Year';
sDim3='Asset Type';
sDim4='ND Operation Program';
sDim5='mAssets Budget';

######### Cube ND Asset Budget

If(Dimix('}Cubes',sCubeName)=0);
	CubeCreate(sCubeName,sDim1,sDim2,sDim3,sDim4,sDim5);
ENDIF;


######################### Cube ND Expense Plan

sCubeName='ND Expenses Plan';

sDim1='Plan';
sDim2='Expense Account';
sDim3='ND Operation Program';
sDim4='mExpenses Plan';

######### Cube ND Expense Plan

If(Dimix('}Cubes',sCubeName)=0);
	CubeCreate(sCubeName,sDim1,sDim2,sDim3,sDim4);
ENDIF;

######################### Cube ND Asset Plan

sCubeName='ND Assets Plan';

sDim1='Plan';
sDim2='Asset Type';
sDim3='ND Operation Program';
sDim4='mAssets Plan';

######### Cube ND Asset Plan

If(Dimix('}Cubes',sCubeName)=0);
	CubeCreate(sCubeName,sDim1,sDim2,sDim3,sDim4);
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
