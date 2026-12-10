601,100
602,"sys_Update_Group"
562,"SUBSET"
586,"}Groups"
585,"}Groups"
564,
565,"qSzrvUnkpv4z2tUD\aYx]Q?8=<phT]jVhd5^@C:\dZzz0QZX3IFJeJ]_OgAfCXN0KYS0repzSzg=DnhRBT:rcBPOG3DA1<xbi^65K@R1[G3>gD9TySs78>pMa[7<[iklORuQ:Zi=19UGghGgr;09l>;cAX;h8PQn8J@H:=3HP9=gH`Q>o=<jgtpq3ZOKDR=J;mpBOoF:"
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
571,All Members
569,0
592,0
599,1000
560,0
561,0
590,0
637,0
577,1
vGrp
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
572,75

#****Begin: Generated Statements***
#****End: Generated Statements****

#****Begin: Generated Statements***
#****End: Generated Statements****

##############
##### Modify on - 21-06-2023
######## Anuj Kumar
################ This Process give the element type security

#==============================
# Variable Initialization

  sTargetDimName = 'ND Operation Program' ;
  sDimGroups = '}Groups' ;

  nTargetDimIndex = 1 ;


  nTargetDimSize = DIMSIZ ( sTargetDimName );
  nDimGroupsSize = DIMSIZ ( sDimGroups );


#==============================
#   Start Looping on Target Dimension

  WHILE ( nTargetDimSize >= nTargetDimIndex );

# Read Target Element Name and initialize Group index

      nDimGroupsIndex = 1; 
     sTargetElement = DIMNM( sTargetDimName , nTargetDimIndex );
sAttDea=ATTRS( sTargetDimName , sTargetElement , 'Department' );
#  Start looping on Groups Dimension

           WHILE ( nDimGroupsSize >=  nDimGroupsIndex );

# Read Group Element Name

               sGroupName = DIMNM ( sDimGroups , nDimGroupsIndex );
IF(sAttDea @<>'');

sEleGrpEn='CAMID(":DOFBUD:'|sAttDea|'_Entry")';
sEleGrpEnq='CAMID(":DOFBUD:'|sAttDea|'_Enquire")';
sEleGrpHr='CAMID(":DOFBUD:'|sAttDea|'_HR")';
sEleGrpRe='CAMID(":DOFBUD:'|sAttDea|'_Review")';
sEleGrpSt='CAMID(":DOFBUD:'|sAttDea|'_Strategy")';
	IF(DIMIX(sDimGroups,sEleGrpEn)=0);
		DimensionElementInsert(sDimGroups, '', sEleGrpEn,'S');
	ENDIF;
	IF(DIMIX(sDimGroups,sEleGrpEnq)=0);
		DimensionElementInsert(sDimGroups, '', sEleGrpEnq,'S');
	ENDIF;
	IF(DIMIX(sDimGroups,sEleGrpHr)=0);
		DimensionElementInsert(sDimGroups, '', sEleGrpHr,'S');
	ENDIF;
	IF(DIMIX(sDimGroups,sEleGrpRe)=0);
		DimensionElementInsert(sDimGroups, '', sEleGrpRe,'S');
	ENDIF;
	IF(DIMIX(sDimGroups,sEleGrpSt)=0);
		DimensionElementInsert(sDimGroups, '', sEleGrpSt,'S');
	ENDIF;
ENDIF;

#  Increase group index
               nDimGroupsIndex = nDimGroupsIndex + 1 ; 
# End Group dimension loop
           END;
# Increase target dimension index
         nTargetDimIndex = nTargetDimIndex + 1;
# End target dimension loop
   END;

573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,24

#****Begin: Generated Statements***
#****End: Generated Statements****


sVgrp=vGrp;

sDimGroups = '}Groups' ;
sAttTm1Dis='}TM1_DefaultDisplayValue';
sAttEn='en';
sAttEn_US='en-us';
sAttrAr='ar';

If(scan('_HR',sVgrp)<>0 % scan('_Entry',sVgrp)<>0 %scan('_Enquire',sVgrp)<>0 % scan('_Review',sVgrp)<>0 %scan('_Strategy',sVgrp)<>0);

	sAtValue=SUBST(sVgrp,16,long(sVgrp)-17);
	sAttFval='Cognos/'|sAtValue;
	AttrPutS(sAttfvAL, sDimGroups , sVgrp,sAttTm1Dis );
	AttrPutS(sAttfvAL, sDimGroups , sVgrp,sAttEn );
	AttrPutS(sAttfvAL, sDimGroups , sVgrp,sAttEn_US );
	AttrPutS(sAttfvAL, sDimGroups , sVgrp,sAttrAr );
ENDIF;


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
