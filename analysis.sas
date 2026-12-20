/*==========================================================================
  Statistics for Data Science : Case Study
  Sleep, Circadian Preference and Academic Performance

  Data   : SleepStudy (n = 253), Onyper et al. (2012) / Lock5 datasets.
           Save it as SleepStudy.csv next to this file (see README, Data section).

  Note on CONTRAST statements: SAS orders CLASS levels alphabetically
  (Lark, Neither, Owl), so coefficients must follow that order.
==========================================================================*/

proc import datafile="SleepStudy.csv" out=sleep dbms=csv replace;
    getnames=yes;
run;

ods graphics on;

/*------------------------------------------------------------------------
  QUESTION 1a : One-way ANOVA - PoorSleepQuality by LarkOwl
------------------------------------------------------------------------*/
proc means data=sleep n mean std min max skewness kurtosis;
    class LarkOwl;
    var PoorSleepQuality;
run;

proc sgplot data=sleep;
    vbox PoorSleepQuality / category=LarkOwl;
    xaxis label="Circadian Preference (Lark, Owl, Neither)";
    yaxis label="Poor Sleep Quality";
run;

proc univariate data=sleep normal;
    class LarkOwl;
    var PoorSleepQuality;
    histogram PoorSleepQuality / normal;
    qqplot   PoorSleepQuality / normal(mu=est sigma=est);
run;

proc glm data=sleep plots=(diagnostics);
    class LarkOwl;
    model PoorSleepQuality = LarkOwl / solution;
    means LarkOwl / hovtest=levene;
    lsmeans LarkOwl / pdiff=all adjust=tukey plots=diffplot;
    /* Level order: Lark  Neither  Owl */
    contrast 'Owl vs Lark & Neither'  LarkOwl -1 -1  2;
    contrast 'Neither vs Lark'        LarkOwl -1  1  0;
    estimate 'Owl vs Lark & Neither'  LarkOwl -1 -1  2 / divisor=2;
    estimate 'Neither vs Lark'        LarkOwl -1  1  0;
run;
quit;

/*------------------------------------------------------------------------
  QUESTION 1b : Kruskal-Wallis + pairwise Wilcoxon (Bonferroni a = 0.0167)
------------------------------------------------------------------------*/
proc npar1way data=sleep wilcoxon;
    class LarkOwl;
    var PoorSleepQuality;
run;

%macro pairwise(g1, g2);
    proc npar1way data=sleep wilcoxon;
        where LarkOwl in ("&g1", "&g2");
        class LarkOwl;
        var PoorSleepQuality;
        title "Wilcoxon: &g1 vs &g2 (compare p to 0.0167)";
    run;
%mend;
%pairwise(Neither, Owl);
%pairwise(Neither, Lark);
%pairwise(Owl, Lark);
title;

/*------------------------------------------------------------------------
  QUESTION 2 : ANCOVA with DASScore as covariate
------------------------------------------------------------------------*/
proc corr data=sleep plots=scatter(ellipse=prediction);
    var PoorSleepQuality DASScore;
run;

/* Covariate must not differ across groups */
proc glm data=sleep;
    class LarkOwl;
    model DASScore = LarkOwl;
run;
quit;

/* Homogeneity of regression slopes */
proc glm data=sleep;
    class LarkOwl;
    model PoorSleepQuality = LarkOwl DASScore LarkOwl*DASScore;
run;
quit;

/* Final ANCOVA */
proc glm data=sleep;
    class LarkOwl;
    model PoorSleepQuality = LarkOwl DASScore / solution;
    lsmeans LarkOwl / pdiff=all adjust=tukey;
run;
quit;

/*------------------------------------------------------------------------
  QUESTION 3 : Two-way ANOVA - LarkOwl x Gender
------------------------------------------------------------------------*/
proc glm data=sleep;
    class LarkOwl Gender;
    model PoorSleepQuality = LarkOwl Gender LarkOwl*Gender / ss3;
    lsmeans LarkOwl*Gender / slice=Gender;
    estimate 'Owl vs Lark & Neither' LarkOwl -1 -1  2 / divisor=2;
    estimate 'Neither vs Lark'       LarkOwl -1  1  0;
run;
quit;

/*------------------------------------------------------------------------
  QUESTION 4 : t-tests - Larks vs Owls on sleep timing
------------------------------------------------------------------------*/
proc ttest data=sleep alpha=0.05;
    where LarkOwl in ("Lark", "Owl");
    class LarkOwl;
    var WeekdayBed WeekdayRise WeekdaySleep;
run;

/*------------------------------------------------------------------------
  QUESTION 5 : One-way ANOVA - GPA by AlcoholUse
------------------------------------------------------------------------*/
proc univariate data=sleep normal;
    class AlcoholUse;
    var GPA;
    histogram GPA / normal;
run;

proc glm data=sleep;
    class AlcoholUse;
    model GPA = AlcoholUse / solution;
    means AlcoholUse / hovtest=levene welch tukey;
    lsmeans AlcoholUse / pdiff=all adjust=tukey plots=diffplot;
run;
quit;

ods graphics off;
