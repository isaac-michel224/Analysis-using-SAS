*Import House Data in Program;

/* Original script imported from a local Stata file:
/*   proc import file='/home/u59144967/My SAS files/modified house data.dta' */
/* 	out=work.house */
/* 	dbms=dta; */
/* run; */
/* That path is private to the author's machine, so this bundle builds      */
/* work.house from a small inline sample with the same columns instead.     */

data work.house;
	input price age yard sqft rooms lajolla culd fence pool view;
	datalines;
650000 12 4200 1850 4 1 0 1 1 0
890000 5  6100 2400 5 1 1 0 1 1
420000 34 3100 1400 3 0 0 1 0 0
575000 18 3800 1700 4 0 1 0 0 0
1250000 8 8200 3100 6 1 1 1 1 1
399000 41 2900 1250 3 0 0 0 0 0
715000 15 5200 2050 4 1 0 1 1 1
480000 27 3400 1500 3 0 1 0 0 0
960000 6  7000 2700 5 1 1 1 1 1
510000 22 3600 1600 4 0 0 0 0 0
605000 14 4400 1900 4 1 1 0 1 0
1050000 3  7800 2950 6 1 0 1 1 1
375000 38 2700 1200 3 0 0 0 0 0
690000 11 4900 2000 4 0 1 1 1 0
845000 9  6300 2450 5 1 1 0 1 1
455000 29 3200 1450 3 0 0 1 0 0
930000 7  6900 2650 5 1 0 1 1 1
520000 20 3700 1650 4 0 1 0 0 0
1180000 4  8000 3050 6 1 1 1 1 1
440000 31 3000 1350 3 0 0 0 0 0
;
run;

*Observations;

proc print data=work.house (obs=10) noobs;
run;

*Frequencies Example and Univariate;

proc freq data=work.house;
tables lajolla culd;
 	tables lajolla fence;
run;


proc univariate data=work.house;
		var price age yard sqft;
	run;

*Cross-Tabulations;

proc freq data=work.house;
	tables lajolla*rooms;
run;

*Correlation Test - with Matrix;

proc corr data=work.house /*plots=matrix*/;
/* var price age; */
run;

*Paired T-test;

proc ttest data=work.house;
title "Paired sample t-test example";
paired price*pool; /* Continuous*Categorical */
run;


*Chi-Square test;

proc freq data=work.house;
	tables lajolla*rooms
		/chisq;
run;

*ANOVA test;

proc anova data=work.house;
title "ANOVA test between Price of House and Number of Rooms";
class rooms;
model price = rooms;
means rooms / tukey lines; /*  Turkey's Studentized method to compare the mean values */
run;

*Linear Regression;

proc reg data = work.house;
model price = yard;
run;

*Another Linear Regression;

proc reg data = work.house;
title "Factors Influencing the Price of a House in California";
model price = yard sqft lajolla pool view age;
run;
