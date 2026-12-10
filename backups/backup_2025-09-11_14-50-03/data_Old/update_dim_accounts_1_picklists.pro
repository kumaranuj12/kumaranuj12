601,100
602,"update_dim_accounts_1_picklists"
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
572,46
#****Begin: Generated Statements***
#****End: Generated Statements****



############################################################# Constants
cDimName = 'GL_Accounts';
cDimName2 =  '}ElementAttributes_'|cDimName;
cCubeName = '}ElementAttributes_'|cDimName;
sLocalCube = 'local:'|cCubeName;
pGLAH = CELLGETN('Global Control', 'GA Accounts AH Hierarchies', 'Value');
pGLAL = CELLGETN('Global Control', 'GA Accounts AL Hierarchies', 'Value');
pGLAO = CELLGETN('Global Control', 'GA Accounts AO Hierarchies', 'Value');
cProcess = GETPROCESSNAME ;
cubMessages = '}ElementAttributes_}Processes';
elmSuccessMessage = 'Success' ;
elmFailureMessage = 'Failure' ;

bAccGLA = 0;
if (DIMIX('}ElementAttributes_GL_Accounts','Global Assumption GLA Category')>0);
	bAccGLA = 1;
endif;


if (bAccGLA = 1);  
	DimensionDeleteAllElements( 'GL_Accounts_GLA_Category' );
    DimensionElementInsert('GL_Accounts_GLA_Category', '', 'Portfolio Rate', 'N' );
endif;

#Create all the dimension or subsets needed
eCnt = DIMSIZ( cDimName );
x = 1;
WHILE( x <=eCnt);
	ElName = DIMNM( cDimName , x );
   	#Global Assumption GLA Category 
    if (bAccGLA = 1);
   		vGLA = ATTRS( cDimName,ElName, 'Global Assumption GLA Category'  );
  		if (vGLa@<>'');
        	DimensionElementInsert( 'GL_Accounts_GLA_Category', '', vGLA, 'N' );
        endif;
    endif;
    x=x+1;
END;



573,1

574,1

575,12
#****Begin: Generated Statements***
#****End: Generated Statements****

if (bAccGLA = 1);
	if (SubsetExists( 'GL_Accounts_GLA_Category', 'level0' )=0);
    	SubsetCreate( 'GL_Accounts_GLA_Category', 'level0');
    endif;
    vMDX = '{TM1SORT( {TM1FILTERBYLEVEL( {TM1SUBSETALL( [GL_Accounts_GLA_Category] )}, 0)}, ASC)}';
	SubsetMDXSet( 'GL_Accounts_GLA_Category', 'level0', vMDX );
endif;


576,_ParameterConstraints=e30=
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
