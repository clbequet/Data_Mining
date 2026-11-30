/* stand-in for EDUCATION.xls (PROC IMPORT of a local Excel file) */
data work.education;
input y niveau;
datalines;
1 1.2
2 0.8
1 2.1
2 3.5
1 4.2
1 1.9
2 3.1
3 6.0
2 7.2
2 4.8
3 5.9
3 8.1
1 2.5
3 3.9
2 6.8
2 4.4
2 1.5
3 7.7
1 3.3
3 5.5
;
run;


/* Probit ordonné*/
/*XXXXXXXXXXXXXXXX*/
PROC contents data=education (obs=5);
RUN;
/* Lecture et élimination de data */
data EDUCATION1;					
set education;
keep y niveau;
run;
proc print data=education1 (obs=5);
title 'Education observations';
run;

/* Ajout d'observations */
data more;
input y niveau;
datalines;
. 6.64
. 2.635
;
run;
data pse;
set education1 more;
run;

/* Estimation probit ordonné*/
proc qlim data=pse;
model y = niveau / discrete(d=logit) limit1=varying; *(d=normal);
output out=pseout proball marginal;
title 'Estimation probit ordonné';
run;

proc print data=pseout;
where y = .;
title 'Sortie proba et effets marginaux';
run;

proc means data=pseout;
var meff_p1_niveau meff_p2_niveau meff_p3_niveau;
where y ne .;
title 'Effets marginaux moyens';
run;

