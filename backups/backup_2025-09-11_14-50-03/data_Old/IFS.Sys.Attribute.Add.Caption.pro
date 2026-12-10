601,100
602,"IFS.Sys.Attribute.Add.Caption"
562,"NULL"
586,
585,
564,
565,"td7G7T?cHAP;xF`;BVxSa`vuSE7t]Ci2VdTD_FWvm9:25Y?byHk6c<kX1IVxp6mq1eirkGYSbbP[KVC`3xmINqzif<S;xaKs59ob=QV0D=<lvmBg_1TpqJf`Y0P^5VsjPoqujNEn>LFgPvQj@ry\GXtRhnHV0tpuUmq=_j5N1HbA6cG@ioaBnFY>bpgWlt:1oMttP<d4"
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
572,58

#****Begin: Generated Statements***
#****End: Generated Statements****

####################################
####Loop on all user defined dimensions ####
####################################

vCtrlDimensions = '}Dimensions' ;

#Specify the Alias to copy

vAlias1 = 'Name';
vAlias2 = 'Ar';
vAlias = '';

vDimension = '';
vDimIndex = 1;

While ( vDimIndex <= DimSiz( vCtrlDimensions ) );
  
  vDimension = DIMNM ( vCtrlDimensions , vDimIndex );
  IF ( SUBST ( vDimension , 1 , 1 ) @<> '}' );

####################################
# Check which Alias to use vAlias1 or vAlias2

     IF( DIMIX( '}ElementAttributes_' | vDimension , vAlias1 ) > 0 );
            vAlias = vAlias1;
     ELSEIF ( DIMIX( '}ElementAttributes_' | vDimension , vAlias2 ) > 0 );
            vAlias = vAlias2;
     ENDIF;

# Check for an attribute named caption 
      IF(  DIMIX( '}ElementAttributes_' | vDimension , 'Caption' ) = 0 );

# Insert an attribute named caption with the type alias
          AttrInsert ( vDimension, '', 'Caption', 'A' );

          vElement = '';
          vCaption = '';
          iElemIndex = 1;

          While ( iElemIndex <= DimSiz( vDimension ) );
             vElement = DIMNM( vDimension, iElemIndex );
             vCaption = CellGetS ( '}ElementAttributes_' | vDimension , vElement , vAlias );
             CellPutS ( vCaption, '}ElementAttributes_' | vDimension , vElement , 'Caption' );
             iElemIndex = iElemIndex + 1;
          End;
     
       ENDIF;
####################################

   ENDIF;

    vDimIndex = vDimIndex + 1;

End;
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
