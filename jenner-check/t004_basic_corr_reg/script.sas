/* stand-in for DATAbase 2022-2023.XLSX (PROC IMPORT of a local Excel file) */
data work.m1;
input obs genre $ poids taille age pointure;
datalines;
1 F 52 160 19 37
2 F 58 165 20 38
3 M 75 180 21 43
4 M 82 185 22 44
5 F 49 158 19 36
6 M 70 175 20 42
7 F 61 168 21 39
8 M 90 190 23 45
9 F 55 162 20 38
10 M 78 182 22 43
11 F 63 170 21 40
12 M 68 172 19 41
13 F 57 164 20 38
14 M 85 188 22 44
15 F 50 159 19 37
;
run;

/*QUESTION 3 : CORRELATION */
proc sort data=m1;
by genre;
run;


PROC CORR data=m1;
VAR poids taille age POINTURE;
*where m1="IEE";
*by genre;
RUN;

/*QUESTION 4 : ESTIMATION  ET NUAGE DE POINTS AVEC DROITE DE REGRESSION
EQUATION ESTIMEE : POIDS = A*TAILLE + B */

PROC REG data=M1 outest=coef;;
MODEL poids = taille /all;
PLOT poids*taille;

plot poids*taille / conf;
plot poids*taille / pred;

SYMBOL1 v=dot;
TITLE color=red height=3 "Regression simple GR4";
OUTPUT OUT=file1 P=prev R=res1;
*where m1="N4E";
*by genre;
RUN;
