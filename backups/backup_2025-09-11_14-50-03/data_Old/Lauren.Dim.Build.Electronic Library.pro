601,100
602,"Lauren.Dim.Build.Electronic Library"
562,"CHARACTERDELIMITED"
586,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\Electronic Library\2021\Data Upload Electronic Library-15-03-2021 -.txt"
585,"D:\TM1 Servers\AJDOF_Budget\sourcefiles\Electronic Library\2021\Data Upload Electronic Library-15-03-2021 -.txt"
564,
565,"lKCnr7Zk:qgDaD^W2\4C;EDBu2flT6v9O@r?WvWX4eY0nH=noZ6Fg@:PK8bsiX\KfmFiN<Xr<o`TieFsL`?zIOBd2Xk=vOvzZ;pw^HHKgjkp2KL1zP`>50Et;96OF<ekODzPu2AKZKXkRDExfRWrRhzXR1?_s<8YSxmauuUFL8CW4GL[aGixsb;gPC?ynsXB<5u^9jeR"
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
pYear,"2021"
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
572,7

#****Begin: Generated Statements***
#****End: Generated Statements****



DimName = 'h_Electronic_Library';
573,119

#****Begin: Generated Statements***
#****End: Generated Statements****

#Create Incoming parent  for Department

IF (vBookType @=  'وارد' % vBookType @= 'Incoming'  );

Incoming_Parent = pYear | ' - ' |vDepartment | ' - ' | 'Incoming';

ENDIF;




#Create OutBound  parent  for Department

IF (vBookType @= 'صادر' % vBookType @= 'Outbound'  );

Outbound_Parent = pYear | ' - ' |vDepartment | ' - ' | 'Outbound';

ENDIF;



#Create  Child for Parent as Incoming

IF (vBookType @=  'وارد' % vBookType @= 'Incoming'  );

Incoming_Child= pYear | ' - ' |vDepartment | ' - '  | vBookNumber;

ENDIF;

#Create  Child for Parent as Outbound

IF (vBookType @= 'صادر' % vBookType @= 'Outbound'  );

Outbound_Child= pYear | ' - ' |vDepartment | ' - '  | vBookNumber;

ENDIF;



# Insert elemets

DimensionElementInsert(DimName, '',  Incoming_Child, 'N');

DimensionElementInsert(DimName, '',  Outbound_Child, 'N');

IF (vBookType @=  'وارد' % vBookType @= 'Incoming'  );

DimensionElementComponentAddDirect(DimName,Incoming_Parent  ,Incoming_Child,1);

ENDIF;


IF (vBookType @= 'صادر' % vBookType @= 'Outbound'  );

 DimensionElementComponentAddDirect(DimName,Outbound_Parent  ,Outbound_Child,1);

ENDIF;





IF (vBookType @=  'وارد' % vBookType @= 'Incoming'  );

ATTRPUTS(vDate,DimName,Incoming_Child,'Date');
ATTRPUTS(vDepartment,DimName,Incoming_Child,'Department');
ATTRPUTS(vBookNumber,DimName,Incoming_Child,'Caption');

ENDIF;


IF (vBookType @= 'صادر' % vBookType @= 'Outbound'  );

ATTRPUTS(vDate,DimName,Outbound_Child,'Date');
ATTRPUTS(vDepartment,DimName,Outbound_Child,'Department');
ATTRPUTS(vBookNumber,DimName,Outbound_Child,'Caption');

ENDIF;




IF (vBookType @=  'وارد' % vBookType @= 'Incoming'  );

CELLPUTS(vDate,'i_Electronic_Library',Incoming_Child,'Date');
CELLPUTS(vBookNumber,'i_Electronic_Library',Incoming_Child,'Book Number');
CELLPUTS(vBookName,'i_Electronic_Library',Incoming_Child ,'Subject of the Book');

ENDIF;

IF (vBookType @= 'صادر' % vBookType @= 'Outbound'  );

CELLPUTS(vDate,'i_Electronic_Library',Outbound_Child ,'Date');
CELLPUTS(vBookNumber,'i_Electronic_Library',Outbound_Child ,'Book Number');
CELLPUTS(vBookName,'i_Electronic_Library',Outbound_Child ,'Subject of the Book');

ENDIF;


















574,36

#****Begin: Generated Statements***
#****End: Generated Statements****

































575,48

#****Begin: Generated Statements***
#****End: Generated Statements****


IF (vBookType @=  'وارد' % vBookType @= 'Incoming'  );

ATTRPUTS(vDate,DimName,Incoming_Child,'Date');
ATTRPUTS(vDepartment,DimName,Incoming_Child,'Department');
ATTRPUTS(vBookNumber,DimName,Incoming_Child,'Caption');

ENDIF;


IF (vBookType @= 'الصادر' % vBookType @= 'Outbound'  );

ATTRPUTS(vDate,DimName,Outbound_Child,'Date');
ATTRPUTS(vDepartment,DimName,Outbound_Child,'Department');
ATTRPUTS(vBookNumber,DimName,Outbound_Child,'Caption');

ENDIF;




IF (vBookType @=  'وارد' % vBookType @= 'Incoming'  );

CELLPUTS(vDate,'i_Electronic_Library',Incoming_Child,'Date');
CELLPUTS(vBookNumber,'i_Electronic_Library',Incoming_Child,'Book Number');
CELLPUTS(vBookName,'i_Electronic_Library',Incoming_Child ,'Subject of the Book');

ENDIF;

IF (vBookType @= 'الصادر' % vBookType @= 'Outbound'  );

CELLPUTS(vDate,'i_Electronic_Library',Outbound_Child ,'Date');
CELLPUTS(vBookNumber,'i_Electronic_Library',Outbound_Child ,'Book Number');
CELLPUTS(vBookName,'i_Electronic_Library',Outbound_Child ,'Subject of the Book');

ENDIF;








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
