/* stand-in for TOBIN.xls (PROC IMPORT of a local Excel file) */
data work.tobin;
input heure se exper agee enf6;
datalines;
0 10 3 30 1
0 8 1 28 2
1200 12 8 35 0
0 9 2 26 1
1800 14 12 41 0
2000 16 15 44 0
0 7 4 33 2
900 11 6 31 1
0 10 5 37 1
1500 13 9 38 0
2100 15 14 45 0
0 8 2 29 2
600 12 5 34 1
1700 14 10 40 0
0 9 7 36 1
1100 11 8 32 1
1900 16 13 43 0
0 10 3 27 2
1400 13 9 39 0
800 12 6 33 1
;
run;

RUN;

/* Modèle de régression : TOBIT censuré*/

proc contents data=tobin;
title 'Fichier des données';
run;
proc print data=tobin(obs=50);
run;

/* Histogramme  */
proc sgplot data=tobin;
title "Nb d'heures de travail de l'épouse en 2005";
histogram heure / scale=count;
run;
 
/* OLS sur toutes les  observations */
proc reg data=tobin;
model heure = se exper agee enf6;
title 'Estimation OLS heures travaillées toutes observations';
run;

/* OLS sur observations censurées */
proc reg data=tobin ;
model heure = se exper agee enf6;
where heure>0;
title 'Estimation OLS heures travaillées sur données censurées';
run;

/* Estimation tobit */

proc qlim data=tobin outest=estim;
model heure = se exper agee enf6;
endogenous heure ~ censored(lb=0);
output out=tobit marginal;
title 'Estimations tobit';
run;

proc means data=tobit;
title 'tobit effets marginaux moyens';
run;
proc contents data=estim;
run;
proc print data=estim;
