/*********************************
 Chain two geographic crosswalks and multiply their
 allocation factors  (from cross_walks.sas, Urban Institute ADRF)

 The PROC SQL inner join on (county, tract) and the follow-on
 DATA step that forms the combined allocation factor
   afact = afact1 * afact2
 are kept exactly as authored. The two source crosswalks here
 are small inline samples instead of the network datasets.
*********************************/

/* census-2000-tract -> census-2010-tract, with weight afact1 */
data census2000tocensus2010;
  input county10 $ tract10 $ afact1;
datalines;
01001 020100 1.00
01003 010100 0.85
01003 010100 0.15
06037 101110 0.62
06037 101110 0.38
;
run;

/* census-2010-tract -> ZCTA (zip), with weight afact2 */
data census2010tozip2010;
  input county $ tract $ zcta5 $ afact2;
datalines;
01001 020100 36067 1.00
01003 010100 36526 0.70
01003 010100 36527 0.30
06037 101110 90011 1.00
;
run;

proc sql;

create table aa as
select

  a.county10
  ,a.tract10
  ,a.afact1
  ,b.zcta5 as zip10
  ,b.afact2

from                census2000tocensus2010     a
inner join          census2010tozip2010         b
on (a.county10 =b.county and a.tract10 = b.tract)
;

quit;

data census2000tozip10 ;
   set  aa;
   afact=afact1*afact2;
   drop afact1 afact2;
run;

proc print data=census2000tozip10; run;
