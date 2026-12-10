601,100
602,"utility_update_costtype_attributes"
562,"NULL"
586,
585,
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
572,33

#****Begin: Generated Statements***
#****End: Generated Statements****

sDim='Cost Type';
sDimCostType='}ElementAttributes_Cost Type';
subSetGL='GL_Accounts_Mapping';
subSetSub='Sub_Accounts_Mapping';
sSubCostType='Cost_Type';

IF(DIMIX(sDimCostType,'SubAccounts Payable')=0);
	AttrInsert(sDim, 'Name', 'SubAccounts Payable','S');
ENDIF;
IF(DIMIX(sDimCostType,'SubAccounts Receivable')=0);
	AttrInsert(sDim, 'SubAccounts Payable', 'SubAccounts Receivable','S');
ENDIF;

IF(SubsetExists(sDimCostType, subSetGL)=1);
          SubsetDestroy(sDimCostType, subSetGL);
ENDIF;
	sMDX='{[}ElementAttributes_Cost Type].[Name], [}ElementAttributes_Cost Type].[Cost Category],[}ElementAttributes_Cost Type].[Accounts Payable],[}ElementAttributes_Cost Type].[Accounts Receivable]}';
	SubsetCreatebyMDX(subSetGL, sMDX);


IF(SubsetExists(sDimCostType, subSetSub)=1);
          SubsetDestroy(sDimCostType, subSetSub);
ENDIF;
	sMDX='{[}ElementAttributes_Cost Type].[Name], [}ElementAttributes_Cost Type].[Cost Category],[}ElementAttributes_Cost Type].[Accounts Payable],[}ElementAttributes_Cost Type].[Accounts Receivable],[}ElementAttributes_Cost Type].[SubAccounts Payable],[}ElementAttributes_Cost Type].[SubAccounts Receivable]}';
	SubsetCreatebyMDX(subSetSub, sMDX);




573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,7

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
