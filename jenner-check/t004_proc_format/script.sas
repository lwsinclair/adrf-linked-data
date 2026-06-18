/*********************************
 Recode HMDA race and purchaser-type variables
 (from HMDA_state_1009.sas, Urban Institute ADRF)

 The PROC FORMAT picture of the project's recoding rules:
   race_f  collapses the numeric race code into Urban's
           B / H / W / AS / O categories (5-high -> "O")
   $TYP_f  maps the character purchaser-type code to the
           agency abbreviations, with OTHER as the catch-all.
 The format definitions are kept verbatim; a short DATA step
 applies them with PUT so the recoding is visible.
*********************************/

proc format;

  value race_f
				 1 = "B"
                 2 = "H"
				 3 = "W"
				 4 = "AS"
				5-high= "O"
;

  value $TYP_f
				 '1' = "FNMA"
                 '2' = "GNMA"
				 '3' = "FHLMC"
				 OTHER = "OTHER"
;

run;

data recoded;
  input race prch_typ $;
  race_cat = put(race, race_f.);
  prch_cat = put(prch_typ, $TYP_f.);
datalines;
1 1
2 2
3 3
4 9
7 X
;
run;

proc print data=recoded; run;

proc freq data=recoded;
  tables race_cat prch_cat;
run;
