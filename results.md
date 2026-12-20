# Detailed Results

[← Back to README](README.md)

`PoorSleepQuality`: **higher scores mean worse sleep.**

---

## Question 1 — Does sleep quality differ by circadian preference?

### Descriptive statistics
![Descriptive statistics](01_descriptive_stats.png)

Owls have the highest mean poor-sleep score (7.51), followed by Neither (6.02) and Larks (5.71). The group SDs are similar (2.6–3.3), which supports the equal-variance assumption.

![Box plot](02_boxplot_sleepquality_by_larkowl.png)

### Normality
![Histograms](03_histograms_sleepquality_by_larkowl.png)
![Normality tests](04_normality_tests_larkowl.png)

The histograms are right-skewed, and most normality tests reject normality (p < 0.05). With n = 253, ANOVA is reasonably robust to this, and I also ran a non-parametric check (below).

### One-way ANOVA
![ANOVA table](05_anova_table.png)

**F(2, 250) = 6.01, p = 0.0028.** Mean sleep quality differs across the three groups.

![Parameter estimates](06_anova_parameter_estimates.png)

Owl is the reference level. Owls score about **1.80 points higher** (worse) than Larks and **1.49 points higher** than Neither.

### Post-hoc (Tukey–Kramer)
![Diffogram](07_tukey_diffogram_larkowl.png)

- Owl vs Lark: **significant**
- Owl vs Neither: **significant**
- Neither vs Lark: not significant

### Model diagnostics
![Fit diagnostics](08_anova_fit_diagnostics.png)

The residual histogram and Q–Q plot confirm the skew. The other diagnostics (residual spread, leverage, Cook's D) look acceptable.

### Planned contrasts
![Contrasts](09_planned_contrasts.png)

> **Note:** SAS orders the `LarkOwl` levels alphabetically (Lark, Neither, Owl). The estimates in this table (−2.11 and −1.49) equal 2·Lark − Neither − Owl and Neither − Owl. That means the coefficients were applied in a different order than the labels suggest. The corrected `CONTRAST` statements are in [`analysis.sas`](analysis.sas). The Tukey and Wilcoxon comparisons are not affected.

### Non-parametric check: Kruskal–Wallis and Wilcoxon
![Kruskal-Wallis](10_kruskal_wallis.png)

**χ²(2) = 9.99, p = 0.0068.** The median sleep-quality scores differ across groups.

Pairwise Wilcoxon tests, each judged against Bonferroni α = 0.0167:

| Comparison | p (two-sided) | Significant? |
|------------|---------------|--------------|
| Neither vs Owl | 0.0045 | ✅ |
| Neither vs Lark | 0.338 | ❌ |
| Owl vs Lark | 0.0084 | ✅ |

![Wilcoxon Neither vs Owl](11_wilcoxon_neither_vs_owl.png)
![Wilcoxon Neither vs Lark](12_wilcoxon_neither_vs_lark.png)
![Wilcoxon Owl vs Lark](13_wilcoxon_owl_vs_lark.png)

**The parametric and non-parametric post-hoc results agree:** Owls differ from both other groups, and Larks and Neither do not differ from each other.

---

## Question 2 — ANCOVA with DASScore as a covariate

### Is DASScore a suitable covariate?
![Correlation](14_correlation_dasscore.png)
![Scatter plot](15_scatter_dasscore_vs_sleepquality.png)

DASScore and PoorSleepQuality are moderately and positively correlated: **r = 0.457, p < 0.0001**.

![Covariate independence](16_covariate_independence_check.png)

DASScore does not differ across the LarkOwl groups (F = 0.06, p = 0.94), so the covariate is independent of the grouping factor.

### ANCOVA results
![ANCOVA](17_ancova_results.png)

- Model: F = 27.80, p < 0.0001, **R² = 0.251**. Without DASScore, R² was 0.046.
- LarkOwl (Type III): F = 7.05, **p = 0.0010**. This is stronger than the unadjusted p = 0.0028.
- DASScore: F = 68.15, **p < 0.0001**.
- Adjusted for DASScore, Owls still score about 1.76 points higher than Larks and 1.42 points higher than Neither.

### Homogeneity of slopes
![Interaction check](18_ancova_interaction_check.png)

The DASScore × LarkOwl interaction is not significant (p = 0.80), so the equal-slopes assumption holds.

---

## Question 3 — Circadian preference × Gender

![Two-way ANOVA](19_twoway_anova_larkowl_gender.png)

- Model: F = 3.78, p = 0.0026, R² = 0.071. The model is significant but explains little of the variance.
- LarkOwl: F = 6.71, **p = 0.0015**
- Gender: F = 2.95, p = 0.087 (not significant)
- LarkOwl × Gender: F = 3.27, **p = 0.040**. The effect of circadian preference depends on gender.

![Contrasts](20_twoway_contrasts.png)

The contrast labelled "Owl vs Lark & Neither" was not significant (p = 0.089). The one labelled "Neither vs Lark" was significant (p = 0.0005). The level-ordering note from Q1 applies here too.

---

## Question 4 — Larks vs Owls: sleep timing

![Bedtime](21_ttest_weekdaybed.png)
![Rise time](22_ttest_weekdayrise.png)
![Sleep duration](23_ttest_weekdaysleep.png)

| Outcome | Difference (Lark − Owl) | 95% CI | p |
|---------|------------------------|--------|---|
| WeekdayBed | −1.22 h | (−1.68, −0.77) | < 0.0001 |
| WeekdayRise | −1.11 h | (−1.52, −0.71) | < 0.0001 |
| WeekdaySleep | +0.20 h | (−0.37, 0.77) | 0.49 |

The folded-F tests were not significant, so I report the pooled results. Owls go to bed and wake up about an hour later than Larks, but they get **the same amount of sleep**.

---

## Question 5 — Alcohol use and GPA

![Normality](24_gpa_normality_tests.png)
![GPA histograms](25_gpa_histograms.png)

GPA looks approximately normal in every group except "Abstain", which is left-skewed.

![Levene and Welch](26_levene_welch_gpa.png)

Levene's test: p = 0.43, so the equal-variance assumption holds. Welch ANOVA: p = 0.36.

![ANOVA](27_anova_gpa_alcohol.png)

**F(3, 249) = 1.23, p = 0.30.** There is no significant difference in mean GPA across the alcohol-use groups.

![Tukey](28_tukey_gpa_alcohol.png)
![Diffogram](29_diffogram_gpa_alcohol.png)

None of the pairwise Tukey comparisons were significant. Because the Abstain group isn't normal, the result should be read with some care. The Welch test gave the same conclusion.
