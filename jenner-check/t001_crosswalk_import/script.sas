/***************************************
 Import census 2000 to PUMA 2000 crosswalk
 (from cross_walks.sas, Urban Institute ADRF)

 The DSD / MISSOVER and the paired INFORMAT / FORMAT / INPUT
 character layout are kept exactly as authored. The original
 reads a Census geographic-correspondence CSV from a network
 path; here the same records are supplied inline so the import
 runs standalone.
**************************************/

data census2000Topuma2000 ;
 infile datalines delimiter = ',' MISSOVER DSD lrecl=32767 ;
informat county $8. ;
 informat tract $19. ;
informat state $12. ;
 informat puma5 $7. ;
 informat stab $19. ;
 informat cntyname $12. ;
  informat pop2k $24. ;
 informat afact $29. ;
   format county $8. ;
 format tract $19. ;
  format state $12. ;
 format puma5 $7. ;
  format stab $19. ;
 format cntyname $12. ;
     format pop2k $24. ;
     format afact $29. ;
  input
          county $
          tract $
          state $
          puma5 $
           stab $
           cntyname $
           pop2k $
           afact $;
datalines;
01001,020100,01,01000,AL,Autauga AL,1921,1.0
01001,020200,01,01000,AL,Autauga AL,1968,1.0
01003,010100,01,01100,AL,Baldwin AL,2400,0.85
01003,010100,01,01200,AL,Baldwin AL,424,0.15
01005,030200,01,01300,AL,Barbour AL,3150,1.0
06037,101110,06,05300,CA,Los Angeles CA,5000,0.62
06037,101110,06,05301,CA,Los Angeles CA,3060,0.38
36061,000100,36,03801,NY,New York NY,4100,1.0
;
run;

proc contents data=census2000Topuma2000; run;

proc print data=census2000Topuma2000; run;
