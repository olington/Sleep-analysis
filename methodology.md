# Methodology

[← Back to README](README.md)

All analysis was done in SAS. The significance level is α = 0.05 unless stated otherwise.

## 1. Exploratory analysis

- `PROC MEANS` for group sizes, means, standard deviations, skewness and kurtosis.
- Box plots and histograms by group, to check spread and symmetry.

## 2. Assumption checks

| Assumption | How it was checked | Outcome |
|------------|--------------------|---------|
| Independence | Study design (each student belongs to one group) | Assumed |
| Normality | Shapiro–Wilk, Kolmogorov–Smirnov, Cramér–von Mises, Anderson–Darling (`PROC UNIVARIATE`); Q–Q plots of residuals | Violated for PoorSleepQuality (right skew) and for the "Abstain" GPA group |
| Equal variances | Comparing group SDs; Levene's test; folded-F test for t-tests | Reasonably satisfied |
| Residual behaviour | `PROC GLM` fit diagnostics (residual vs predicted, leverage, Cook's D) | Acceptable apart from normality |

Because normality was violated, every main ANOVA result was checked with a non-parametric test.

## 3. Question-by-question approach

### Q1 — PoorSleepQuality by LarkOwl
1. One-way ANOVA (`PROC GLM`).
2. Tukey–Kramer post-hoc comparisons, shown as a diffogram.
3. Orthogonal planned contrasts: Owl vs (Lark + Neither), and Neither vs Lark.
4. Kruskal–Wallis test (`PROC NPAR1WAY WILCOXON`), followed by three pairwise Wilcoxon rank-sum tests. Each was judged against a Bonferroni-adjusted α = 0.05 / 3 = 0.0167 to keep the family-wise error rate at 5%.

### Q2 — ANCOVA with DASScore
Before using DASScore as a covariate, I checked three things:
1. **It relates to the outcome:** Pearson correlation and scatter plot (`PROC CORR`).
2. **It is independent of the grouping factor:** one-way ANOVA of DASScore by LarkOwl (*p* = 0.94, so the groups don't differ on the covariate).
3. **Its slopes are homogeneous:** the DASScore × LarkOwl interaction term was not significant (*p* = 0.80).

The final model was `PoorSleepQuality = LarkOwl + DASScore`.

### Q3 — Two-way ANOVA
Model: `PoorSleepQuality = LarkOwl + Gender + LarkOwl*Gender`. The groups have different sizes, so I read Type III sums of squares. Planned contrasts followed.

### Q4 — Larks vs Owls on sleep timing
`PROC TTEST` on WeekdayBed, WeekdayRise and WeekdaySleep, using only the Lark and Owl groups. I used the folded-F test to choose between the pooled and Satterthwaite results, and reported 95% confidence intervals for the mean differences.

### Q5 — Alcohol use and GPA
`PROC UNIVARIATE` normality tests by group, Levene's test (`HOVTEST=LEVENE`), one-way ANOVA, Welch ANOVA as a robustness check, and Tukey post-hoc comparisons.

## 4. Communication
I finished with a plain-language report for a non-technical audience, covering the introduction, methods, results and conclusion (pages 19–21 of the original report).
