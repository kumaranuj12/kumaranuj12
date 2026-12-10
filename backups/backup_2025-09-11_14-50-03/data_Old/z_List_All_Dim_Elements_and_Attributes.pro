601,100
602,"z_List_All_Dim_Elements_and_Attributes"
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
572,61

#****Begin: Generated Statements***
#****End: Generated Statements****

# this process will list all Dimensions and Attribute value for each element
vOutputfile = '..\DataSources\Exports\Dim and Attr.txt' ;
DataSourceASCIIQuoteCharacter = CHAR(34)   ;

vNoDims = DIMSIZ ( '}Dimensions' ) ;
vDelimiter = ' ; '  ;
i = 1 ;

ASCIIOUTPUT ( vOutputFile , 'DIMENSION; ELEMENT; ATTRIBUTE1;  ATTRIBUTE2; ATTRIBUTE3;  ATTRIBUTE4;  ATTRIBUTE5;  ATTRIBUTE6;  ATTRIBUTE7; ATTRIBUTE8;  ATTRIBUTE9; ATTRIBUTE10; ATTRIBUTE11;  ATTRIBUTE12;  ATTRIBUTE13; ATTRIBUTE14; ATTRIBUTE15   '      ) ;


WHILE  ( i <= vNoDims ) ;
     vDim = DIMNM ( '}Dimensions', i ) ;
     vDimAttrDim = '}ElementAttributes_' | vDim ;
     vDimSize = DIMSIZ ( vDim ) ;
     vDimAttrDimSize = DIMSIZ ( vDimAttrDim ) ;
      vWriteHeader = 'F' ;
      vHeader = '' ;
      IF ( SUBST ( vDim, 1, 1 ) @<> '}' ) ;
      k = 1 ;
     # write the Header for the current Dim and its Attribute Names
     vHeader = vDim |   vDelimiter  | 'Element ; ' ;
      x = 1 ;
      WHILE  ( x <= vDimAttrDimSize ) ;
           vAttrName = DIMNM( vDimAttrDim , x ) ;
           vHeader = vHeader |  vAttrName |  vDelimiter ;
            x = x + 1 ;
     END;       
     ASCIIOUTPUT ( vOutputFile , vHeader ) ;
     WHILE ( k <= vDimSize ) ;
        vString =  vDim |  vDelimiter  ;     
         x = 1 ;
         vElem = DIMNM ( vDim, k ) ;
         IF( SCAN( ',', vElem ) <> 0 );
                vElem = CHAR(44) | vElem | CHAR(44)  ;
         ENDIF;
         vString = vString |  vElem |  vDelimiter ;
         WHILE  ( x <= vDimAttrDimSize ) ;
              vAttrName = DIMNM( vDimAttrDim , x ) ;
               vAttrType = DTYPE ( vDimAttrDim, vAttrName ) ;
                IF ( vAttrType @='N' ) ;
                    vString = vString |  NUMBERTOSTRING( ATTRN ( vDim, vElem, vAttrName ) )  |  vDelimiter ;                 
                ELSE;
                    vAttrValue = ATTRS ( vDim, vElem, vAttrName ) ;
                    IF( vAttrValue @= '' ) ;
                           vAttrValue ='None' ;
                    ENDIF;
                    vString = vString |  vAttrValue |  vDelimiter ;                 
                ENDIF;
              x = x + 1 ;
          END;       
          k = k + 1 ;
          ASCIIOUTPUT ( vOutputFile , vString ) ;
     END ;
     ENDIF;
    i = i + 1 ;
END;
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
