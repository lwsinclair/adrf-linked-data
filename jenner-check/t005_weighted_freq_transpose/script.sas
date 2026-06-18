/*********************************
 Weighted category tabulation, reshaped wide
 (from ACS_state_person.sas, Urban Institute ADRF)

 The project builds one row per geography by running a
 person-weight PROC FREQ for each categorical variable and
 transposing the counts into wide columns. The macro %m1 does
 this for a list of variables; here the body is shown for one
 variable (SEX) with the geography (year state) and the survey
 weight (afact) exactly as the pipeline uses them.
*********************************/

/* person-level ACS sample: year, state, sex code, person weight */
data person_2015;
  input year state $ sex afact;
datalines;
2015 01 1 18.0
2015 01 2 22.0
2015 01 1 15.0
2015 01 2 17.0
2015 06 1 30.0
2015 06 2 28.0
2015 06 1 12.0
2015 36 1 25.0
2015 36 2 21.0
;
run;

proc sort data=person_2015; by year state; run;

/* weighted counts of SEX within each year x state */
proc freq data=person_2015 noprint ;
  by year state;
  weight afact;
  tables sex / out = sex_num;
run;

data sex_num_1;
  set sex_num;
  keep year state sex count;
run;

/* one row per geography, one column per SEX category */
proc transpose data=sex_num_1 out=sex_wide prefix=sex_;
  by year state;
  id sex;
  var count;
run;

proc print data=sex_wide; run;
