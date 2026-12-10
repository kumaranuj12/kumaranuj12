601,100
602,"}tp_reset_view_by_cube_user"
562,"NULL"
586,
585,
564,
565,"qgZU4xPnas3d`5zDxaneb:HxJIiF@cWE1[\n9xMy9^[YT=nctw\4@htU>^Q_kp6UgBEHexsL3XySaUkvXMnMRGx6oyT;En;a[=GqBf:xy\x?1=5=uSH81Rfo;<`z9EiEaBZ4Sw3c9HJ2[DzTy;9DYsmqV<^G7q5dAX>1ZhNu3dzif:LL_lSoINdAAb`xNHTHz[86?Y2a"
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
560,4
pExecutionId
pAppId
pCube
pUser
561,4
2
2
2
2
590,4
pExecutionId,"None"
pAppId,"MyApp"
pCube,"None"
pUser,"None"
637,4
pExecutionId,""
pAppId,""
pCube,""
pUser,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,32

#################################################################
## IBM Confidential
##
## OCO Source Materials
##
## BI and PM: pmpsvc
##
## (C) Copyright IBM Corp. 2008, 2009, 2010
##
## The source code for this program is not published or otherwise
## divested of its trade secrets, irrespective of what has been
## deposited with the U.S. Copyright Office.
#################################################################

#delete private views (.vue files)
vPath = pUser | '\' | pCube | '}vues\';
vFilePattern =  '*_' | pAppId |  '*.vue';
vFile = wildcardfilesearch( vPath | vFilePattern , '');
AsciiDelete(vPath | vFile);
vPropertyFile = pCube | '.' | SUBST(vFile, 1, Long(vFile)-4) | '.' | pUser | '.blb';
AsciiDelete(vPropertyFile);
vFileCount = 0;
While (vFile @<> '' );
	vFileCount = vFileCount + 1;
	vFile = wildcardfilesearch( vPath | vFilePattern , '');
	AsciiDelete(vPath | vFile);
	AsciiDelete(vPath | vFile);
	vPropertyFile = pCube | '.' | SUBST(vFile, 1, Long(vFile)-4) | '.' | pUser | '.blb';
	AsciiDelete(vPropertyFile);
END;

573,1

574,1

575,1

576,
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
