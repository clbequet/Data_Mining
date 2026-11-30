/* stand-in for TRANSPORT.xls (PROC IMPORT of a local Excel file) */
data work.transport;
input y x;
datalines;
0 5
0 8
0 12
0 15
1 3
0 20
1 10
0 25
1 14
0 18
1 22
0 30
1 28
1 35
0 9
1 40
1 16
0 6
1 33
1 45
1 24
;
run;


/* MODELES A CHOIX BINAIRE */
/***************************/

proc contents;					
title 'Contenu du fichier TRANSPORT.XLS';
run;
proc print data=transport;
run;
proc means; 						
title 'Statistiques de base';
run;
/*XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX */
/* S1 : Le modèle de probabilité linéaire i.e. OLS  */

proc reg data=transport;
model y=x/clb hcc hccmethod=1;	* utilisation robuste se; 	
title 'OLS avec robuste se';
output out=olsout p=probaols; 				
run;

proc print data=olsout; 			
title 'Prévisions avec le modèle de probabilité linéaire (OLS)';
run;
/*XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX */
/* S2: le modèle  PROBIT  */

proc qlim data=transport outest=estim method=QUANEW;			
model y =x/discrete; 			    * discrete pour probit;
output out=probitout xbeta marginal;
title 'Estimations Probit';
run;

/*METHOD=CONGRA DBLDOG NMSIMP NEWRAP NRRIDG QUANEW TRUREG*/

proc print data=probitout (obs=21); 
title 'Sortie du probit';
run;

/* Effet marginal moyen EMM*/
proc means data=probitout;
var meff_p1_x meff_p2_x;
title 'Effet marginal moyen pour PROBIT';
run; 

/*  Calculs des Valeurs prédites  */
data transport2;
set probitout;
pnormale = probnorm(xbeta_y);  * calcul des probabilités loi normale;
phat = (pnormale >= .5); 		 * phat = 1 si p >= .5;
run;
proc print data=transport2;
run;

