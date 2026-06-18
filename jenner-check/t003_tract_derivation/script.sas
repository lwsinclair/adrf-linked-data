/*********************************
 Derive county and census-tract codes from a packed AREAKEY
 (from cross_walks.sas, Urban Institute ADRF)

 AREAKEY packs a county and tract into one integer. The original
 splits it back out with INT / MOD division, formats the tract to
 a fixed 6 digits with the Zw. (zero-fill) format, and re-inserts
 the decimal point with CATS + SUBSTR. The derivation is kept
 verbatim; only the AREAKEY values are supplied inline.
*********************************/

data aa;
  input areakey0 areakey1 weight;
datalines;
1001020100 1003010100 1.00
6037101110 6037101110 0.62
36061000100 36061000100 1.00
;
run;

data dd1;
  set aa;

	 if int(areakey0 /10000000000) >0 then county2k =  put(int(areakey0 /1000000),$5.);
	else  county2k = cat('0', put(int(areakey0 /1000000),$4.));
   tracta= put(mod(areakey0 ,1000000),$6.);
   tract2K=cats( substr(put(input(tracta,best6.),z6.), 1, 4),'.', substr(put(input(tracta,best6.),z6.), 5, 6));

   	 if int(areakey1 /10000000000) >0 then county10 =  put(int(areakey1 /1000000),$5.);
	else  county10 = cat('0', put(int(areakey1 /1000000),$4.));
   tracta= put(mod(areakey1 ,1000000),$6.);
   tract10=cats( substr(put(input(tracta,best6.),z6.), 1, 4),'.', substr(put(input(tracta,best6.),z6.), 5, 6));
   drop tracta;
run;

proc print data=dd1; run;
