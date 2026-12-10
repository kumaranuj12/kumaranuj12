601,100
602,"z_Test"
562,"CHARACTERDELIMITED"
586,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\Data Upload Electronic Library Test.txt"
585,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\Data Upload Electronic Library Test.txt"
564,
565,"vHJlv@DC6vFWA5^jkgFBGvax>_4Z1gqWr;GHqT]:s<?RCN6VYPZOedJ019R4b>LYG8JbAWI[`TvcgKJEP5yzulDt\sHOkR2Yqx0Q8nLSVVRFfeVA<xz_7TXWxaOizr80phUZ`;lt`wQ`9w8MckJ0@Z0jZKs95@tnqD9wmc[@_GQ@MjP\XBH@LJWtLz@0]la2g2S1by4s"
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
567,"	"
588,"."
589,","
568,""""
570,
571,
569,1
592,0
599,1000
560,1
pYear
561,1
2
590,1
pYear,"2020"
637,1
pYear,""
577,5
vDate
vDepartment
vBookNumber
vBookName
vBookType
578,5
2
2
2
2
2
579,5
1
2
3
4
5
580,5
0
0
0
0
0
581,5
0
0
0
0
0
582,5
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
VarType=32ColType=827
603,0
572,8

#****Begin: Generated Statements***
#****End: Generated Statements****




DimName = 'h_Electronic_Library_Test';
573,75

#****Begin: Generated Statements***
#****End: Generated Statements****


#Create Incoming parent  for Department

IF (vBookType @=  'وارد' % vBookType @= 'Incoming'  );

Incoming_Parent = pYear | ' - ' |vDepartment | ' - ' | 'Incoming';

ENDIF;


ASCIIOUTPUT('D:\Temp\test1.txt',Incoming_Parent );


#Create OutBound  parent  for Department

IF (vBookType @= 'الصادر' % vBookType @= 'Outbound'  );

Outbound_Parent = pYear | ' - ' |vDepartment | ' - ' | 'Outbound';

ENDIF;

ASCIIOUTPUT('D:\Temp\test2.txt',Outbound_Parent );

#Create  Child for Parent as Incoming

IF (vBookType @=  'وارد' % vBookType @= 'Incoming'  );

Incoming_Child= pYear | ' - ' |vDepartment | ' - '  | vBookNumber;

ENDIF;

#Create  Child for Parent as Outbound

IF (vBookType @= 'الصادر' % vBookType @= 'Outbound'  );

Outbound_Child= pYear | ' - ' |vDepartment | ' - '  | vBookNumber;

ENDIF;



# Insert elemets

DimensionElementInsert(DimName, '',  Incoming_Child, 'N');

DimensionElementInsert(DimName, '',  Outbound_Child, 'N');

IF (vBookType @=  'وارد' % vBookType @= 'Incoming'  );

DimensionElementComponentAddDirect(DimName,Incoming_Parent  ,Incoming_Child,1);

ENDIF;


IF (vBookType @= 'الصادر' % vBookType @= 'Outbound'  );

 DimensionElementComponentAddDirect(DimName,Outbound_Parent  ,Outbound_Child,1);

ENDIF;












574,25

#****Begin: Generated Statements***
#****End: Generated Statements****






















575,7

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
