601,100
602,"Lauren.Cube.Export.New.Hire"
562,"NULL"
586,
585,
564,
565,"tTSs^vcI@jq2B5HCz<JLa^J4I\v<EoBMhiWy>XQxhIMHl[4W]k2WhJzP9ueG>SzeL_A@3z7cpoa?X\ff7B:IHzDb>oM7oxk`@IhMI=h0<CoEUy9bbxTBAcpP59MXogP;03]K7jw9`nS4j>VSgF4dU@>WCrC0:JUPhju;TAl>si7LSdcb>08KIW63J:_[aaK^M@<83CLW"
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
560,2
pYear
pDepartment
561,2
2
2
590,2
pYear,"2020"
pDepartment,""
637,2
pYear,""
pDepartment,""
577,0
578,0
579,0
580,0
581,0
582,0
603,0
572,172

#****Begin: Generated Statements***
#****End: Generated Statements****

#===================
# Constants

cProcess = GetProcessName();
cTimeStamp = TimSt( Now, '\Y\m\d\h\i\s' );
sRandomInt = NumberToString( INT( RAND( ) * 1000 ));
sDebugFile = GetProcessErrorFileDirectory | cProcess | '.' | cTimeStamp | '.' | sRandomInt ;

#========== Open ODBC Connection =========#
       
      sRunMode = CellGets ( 'cGeneral Settings' , 'Server Type' , 'Value' );
   If ( sRunMode @= 'Dev' );
       sODBCname = CellGetS( 'cDB Configuration', 'Development', 'Export', 'HR ODBC Name' );
       sUser = CellGetS( 'cDB Configuration', 'Development', 'Export', 'HR User' );
       sPassword = CellGetS( 'cDB Configuration', 'Development', 'Export', 'HR Password' );
       sTableName = CellGetS( 'cDB Configuration', 'Development', 'Export', 'HR Table Name' );

   ElseIf ( sRunMode @= 'Prod' );
       sODBCname = CellGetS( 'cDB Configuration', 'Production', 'Export', 'HR ODBC Name' );
       sUser = CellGetS( 'cDB Configuration', 'Production', 'Export', 'HR User' );
       sPassword = CellGetS( 'cDB Configuration', 'Production', 'Export', 'HR Password' );
       sTableName = CellGetS( 'cDB Configuration', 'Development', 'Export', 'HR Table Name' );

 Else;
       ProcessQuit;
   EndIf;


ODBCOpenEx( sODBCname , sUser , sPassword, 1);

#=====Initialize Variables =====#

 sCubeName =  'New Hire Budget Version';

 sSparistyCubeName = 'New Hire Budget Version Security';

 sNewEmpDim = 'New Employee - Budget';
 sProgramDim = 'Operation Program' ;

#===========Data preparation and validation for insert=============#

  nNewEmpDimSize = DimSiz( sNewEmpDim );

#=========Loop on 'New Employee - Budget' dimension===========#
  ASCIIOUTPUT ( sDebugFile , 'Looping in dimension New Employee - Budget' );
  While ( nNewEmpDimSize > 0 );
        sNewEmp = DIMNM ( sNewEmpDim , nNewEmpDimSize );
        ASCIIOUTPUT ( sDebugFile , 'Element found: ' | sNewEmp );
        #======Validate employee lement is leaf and  need export======#

        IF ( ELLEV( sNewEmpDim , sNewEmp ) = 0 );
            IF ( sNewEmp @<> 'Promotions1' & sNewEmp @<> 'Promotions2' & sNewEmp @<> 'Promotions3' );
               ASCIIOUTPUT ( sDebugFile , 'Element ' | sNewEmp | ' is new employee' );
               sExportStatus = ATTRS ( sNewEmpDim , sNewEmp , 'Export' );

              IF ( sExportStatus @<> 'Yes' );
                  nProgramDimSize = DimSiz( sProgramDim );
                 ASCIIOUTPUT ( sDebugFile , 'Element ' | sNewEmp | ' need export' );
                 ASCIIOUTPUT ( sDebugFile , 'Looping on Operation Program dimension' );
              #=========Loop on 'Operation Program' dimension==#
               While ( nProgramDimSize > 0 );
                    sProgram =  DIMNM ( sProgramDim , nProgramDimSize );
                    ASCIIOUTPUT ( sDebugFile , 'element found: ' | sProgram );
                     #=========Validate program element is leaf==========#

                     IF ( ELLEV( sProgramDim , sProgram ) = 0 );
                           ASCIIOUTPUT ( sDebugFile , 'element ' | sProgram | ' is a program element' );

                              #=======Test if Employee , Program compination valid===#

                               nSparisty = CellGetN ( sSparistyCubeName , sProgram , sNewEmp , pYear , 'Budget' , 'Value' );
                               
                               IF ( nSparisty = 1 );
                                    ASCIIOUTPUT ( sDebugFile , 'Employee: ' | sNewEmp | ' is assigned to program: ' | sProgram );                                        
                               #===================Read Employee data to export=====================================#

                                 IF ( ( ELLEV( sProgramDim , sProgram ) = 0 ) & SUBST ( sProgramDim , 1 , 4 ) @= pDepartment );

                                        #sDepartmentNumber = ATTRS ( sProgramDim , sProgram , 'Department' );
                                        sDepartmentNumber = pDepartment;
                                        sProgramNumber = SUBST ( sProgram , 8, 4 );
                                        sProgramNo = SUBST (  '1701-5873' , 8 , 4 );
                                        sOrgNumber = ELPAR ( sNewEmpDim , sNewEmp , 1 );
                                        sNationality = CELLGETS ( sCubeName , sProgram , sNewEmp , pYear , 'Budget' , 'Nationality' );
                                        sDegree = CELLGETS ( sCubeName , sProgram , sNewEmp , pYear , 'Budget' , 'Degree' );
                                        sPositionName = CELLGETS ( sCubeName , sProgram , sNewEmp , pYear , 'Budget' , 'Position' );
                                        sPositionId = DimensionElementPrincipalName ( 'Positions' , sPositionName );
                                        nBasicSalary = CELLGETN ( sCubeName , sProgram , sNewEmp , pYear , 'Budget' , 'Basic Salary' ) + CELLGETN ( sCubeName , sProgram , sNewEmp , pYear , 'Budget' , 'Additional Basic' );
                                        nSupplementaryAllowance = CELLGETN ( sCubeName , sProgram , sNewEmp , pYear , 'Budget' , 'Supplementary Allowance' ) + CELLGETN ( sCubeName , sProgram , sNewEmp , pYear , 'Budget' , 'Additional Supplementary' );
                                        nChildAllowance = CELLGETN ( sCubeName , sProgram , sNewEmp , pYear , 'Budget' , 'Citizens Children Allowance' );
                                        nWorkAllowance = CELLGETN ( sCubeName , sProgram , sNewEmp , pYear , 'Budget' , 'Nature of work Allowance' );
                                        nScientificAllowance = CELLGETN ( sCubeName , sProgram , sNewEmp , pYear , 'Budget' , 'Education level Allowance' );
                                        nMobileAllowance = CELLGETN ( sCubeName , sProgram , sNewEmp , pYear , 'Budget' , 'Mobile Allowance' );
                                        nOther = CELLGETN ( sCubeName , sProgram , sNewEmp , pYear , 'Budget' , 'Other Allowances' );
                                        nSocial = CELLGETN ( sCubeName , sProgram , sNewEmp , pYear , 'Budget' , 'Pension contribution' );
                                        nHealthcare = CELLGETN ( sCubeName , sProgram , sNewEmp , pYear , 'Budget' , 'Healthcare contribution' );
                                        nIDRenewal = CELLGETN ( sCubeName , sProgram , sNewEmp , pYear , 'Budget' , 'ID renewal and Other' );


                                        sNationality = CELLGETS ( sCubeName , '1701-5873' , sNewEmp , pYear , 'Budget' , 'Nationality' );
                                        sDegree = CELLGETS ( sCubeName , '1701-5873' , sNewEmp , pYear , 'Budget' , 'Degree' );
                                        sPositionName = CELLGETS ( sCubeName , '1701-5873' , sNewEmp , pYear , 'Budget' , 'Position' );
                                        sPositionId = DimensionElementPrincipalName ( 'Positions' , sPositionName );
                                        nBasicSalary = CELLGETN ( sCubeName , '1701-5873' , sNewEmp , pYear , 'Budget' , 'Basic Salary' ) + CELLGETN ( sCubeName , '1701-5873' , sNewEmp , pYear , 'Budget' , 'Additional Basic' );
                                        nSupplementaryAllowance = CELLGETN ( sCubeName , '1701-5873', sNewEmp , pYear , 'Budget' , 'Supplementary Allowance' ) + CELLGETN ( sCubeName , '1701-5873', sNewEmp , pYear , 'Budget' , 'Additional Supplementary' );
                                        nChildAllowance = CELLGETN ( sCubeName , '1701-5873' , sNewEmp , pYear , 'Budget' , 'Citizens Children Allowance' );
                                        nWorkAllowance = CELLGETN ( sCubeName , '1701-5873' , sNewEmp , pYear , 'Budget' , 'Nature of work Allowance' );
                                        nScientificAllowance = CELLGETN ( sCubeName , '1701-5873' , sNewEmp , pYear , 'Budget' , 'Education level Allowance' );
                                        nMobileAllowance = CELLGETN ( sCubeName , '1701-5873' , sNewEmp , pYear , 'Budget' , 'Mobile Allowance' );
                                        nOther = CELLGETN ( sCubeName , '1701-5873' , sNewEmp , pYear , 'Budget' , 'Other Allowances' );
                                        nSocial = CELLGETN ( sCubeName , '1701-5873' , sNewEmp , pYear , 'Budget' , 'Pension contribution' );
                                        nHealthcare = CELLGETN ( sCubeName , '1701-5873' , sNewEmp , pYear , 'Budget' , 'Healthcare contribution' );
                                        nIDRenewal = CELLGETN ( sCubeName , '1701-5873' , sNewEmp , pYear , 'Budget' , 'ID renewal and Other' );

                                 #==================Insert Into statement===========================================#
                                            ODBCOutput( sODBCname , 
                                            Expand( '
                                                            INSERT INTO 
                                                                     %sTableName% ( BudgetYear , DepartmentNumber , ProgramNumber , OrgNumber , EmployeeName , Nationality , Degree , PositionName , PositionId , BasicSalary , 
                                                                     ComplementarySalary , ChildAllowance , WorkAllowance , ScientificDegree , PhoneAllowance , OtherAllowance , Social , MedicalInsurance , IDRenewal )
                                                            VALUES ( ''%pYear%'' , ''%sDepartmentNumber%'' , ''%sProgramNumber%'' ,''%sOrgNumber%'' , N''%sNewEmp%'' , N''%sNationality%'' , N''%sDegree%'' , N''%sPositionName%'' , ''%sPositionId%'' , %nBasicSalary% ,
                                                                      %nSupplementaryAllowance% , %nChildAllowance% , %nWorkAllowance% , %nScientificAllowance% , %nMobileAllowance% , %nOther% , %nSocial% , %nHealthcare% , %nIDRenewal% )
                                                        ' ) 
                                             );
                                  
                                       ATTRPUTS ( 'Yes' , sNewEmpDim , sNewEmp , 'Export' );
                                       ASCIIOUTPUT ( sDebugFile , 'Employee: ' | sNewEmp | ' data exported' );       

                                       
                                          #=======#

                                    ELSE;

                                   ASCIIOUTPUT ( sDebugFile , 'Department: ' | sDepartmentNumber| ' is incorrect: ' | sDepartmentNumber);   
                                     ENDIF;                                 
                                 #===== End sparisty test======#
                                 Else;
                                    ASCIIOUTPUT ( sDebugFile , 'Employee: ' | sNewEmp | ' is not assigned to program: ' | sProgram );                                                                              
                                 EndIF;

                     #=========End validation for program element is leaf==========#
                     Else;
                          ASCIIOUTPUT ( sDebugFile , 'Element: ' | sProgram | ' is not a program' );                                        
                     EndIF;

                  nProgramDimSize = nProgramDimSize -1;
              #=========End Loop on 'Operation Program' dimension==#
              END;


              #====End Export status test for Employee===#
              Else;
                   ASCIIOUTPUT ( sDebugFile , 'Employee: ' | sNewEmp | ' already has been exported before' );
              EndIF;

           #====End Promotion element test=====#
           Else;
                ASCIIOUTPUT ( sDebugFile , 'Element: ' | sNewEmp | ' is promotion element' );                 
           EndIF;

       #====End element level test=====#
       EndIF;

    nNewEmpDimSize = nNewEmpDimSize - 1;
#==== End loop on 'New Employee - Budget' dimension===#
    END;


573,3

#****Begin: Generated Statements***
#****End: Generated Statements****
574,3

#****Begin: Generated Statements***
#****End: Generated Statements****
575,8

#****Begin: Generated Statements***
#****End: Generated Statements****


#ODBCOutput( sODBCname , 'commit;' );

ODBCClose(sODBCname);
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
