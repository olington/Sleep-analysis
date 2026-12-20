# Sleep, Circadian Preference & Academic Performance

**A statistical case study of 253 university students: are "night owls" worse sleepers, and does drinking relate to GPA?**

![SAS](https://img.shields.io/badge/Tool-SAS-1f6feb) ![Stats](https://img.shields.io/badge/Methods-ANOVA%20%7C%20ANCOVA%20%7C%20Non--parametric%20%7C%20t--tests-2ea043)

<p align="center">
  <img src="02_boxplot_sleepquality_by_larkowl.png" width="520" alt="Poor sleep quality score by circadian preference">
  <br><em>Poor-sleep-quality score by circadian preference (higher = worse sleep)</em>
</p>

---

## Table of Contents
- [About Me](#about-me)
- [Project Overview](#project-overview)
- [Key Findings](#key-findings)
- [Data](#data)
- [Methodology](#methodology)
- [Results](#results)
- [Limitations & Reflections](#limitations--reflections)
- [Repository Structure](#repository-structure)
- [Skills Demonstrated](#skills-demonstrated)

---

## About Me

Hi! I'm a data science student who enjoys turning messy real-world questions into clear, evidence-based answers.

<!-- Edit this paragraph to fit your own background and goals -->
This project was a university case study in statistics for data science. I picked it for my portfolio because it covers the full path of a statistical analysis: checking assumptions, choosing between parametric and non-parametric tests, controlling for confounders, and explaining the results to a non-technical reader.

- 💼 **LinkedIn:** https://www.linkedin.com/in/ola-o-67664944/
- 📧 **Email:** ola.olupeka@gmail.com
- 🌐 **Portfolio:** https://olington.github.io/OlaOlupeka.github.io/

---

## Project Overview

Sleep habits affect wellbeing and academic performance. This analysis asks five questions:

| # | Question | Main method |
|---|----------|-------------|
| 1 | Does sleep quality differ between **Larks** (morning types), **Owls** (evening types) and **Neither**? | One-way ANOVA, Tukey post-hoc, planned contrasts; Kruskal–Wallis + Wilcoxon as a non-parametric check |
| 2 | Does the effect hold after adjusting for **depression/anxiety/stress (DASScore)**? | ANCOVA |
| 3 | Does the effect of circadian preference depend on **gender**? | Two-way ANOVA with interaction |
| 4 | How different are Larks' and Owls' **bedtimes, wake times and sleep duration**? | Two-sample t-tests with 95% confidence intervals |
| 5 | Is **alcohol use** related to **GPA**? | One-way ANOVA, Levene's test, Welch ANOVA, Tukey |

---

## Key Findings

- 🦉 **Owls sleep worse.** Owls had the highest mean poor-sleep score (7.51) compared with Neither (6.02) and Larks (5.71). The difference was significant (*F*(2, 250) = 6.01, *p* = 0.003).
- ✅ **The result is robust.** The non-parametric Kruskal–Wallis test agreed (*p* = 0.007). Tukey and Bonferroni-adjusted Wilcoxon comparisons both showed Owls differ from Larks and from Neither, while Larks and Neither do not differ.
- 🧠 **Mental health matters, but doesn't explain it away.** DASScore correlates with poor sleep (*r* = 0.46, *p* < 0.0001). Adding it as a covariate raised R² from **4.6% to 25.1%**, and circadian preference stayed significant (*p* = 0.001).
- ⚧ **Gender moderates the effect.** The LarkOwl × Gender interaction was significant (*p* = 0.040), though gender alone was not (*p* = 0.087).
- ⏰ **Owls shift their schedule, not their sleep.** Owls went to bed **1.22 h later** (95% CI 0.77–1.68) and woke **1.11 h later** (95% CI 0.71–1.52) than Larks, but total weekday sleep did not differ (*p* = 0.49).
- 🍺 **No evidence that alcohol use relates to GPA** (*F*(3, 249) = 1.23, *p* = 0.30; the Welch ANOVA gave the same result).

---

## Data

- **Source:** The *SleepStudy* dataset (253 university students), from Onyper et al. (2012), *"Class start times, sleep, and academic performance in college"*, distributed with the Lock5 textbook datasets.
- **Groups:** 41 Larks, 49 Owls, 163 Neither.

| Variable | Description |
|----------|-------------|
| `PoorSleepQuality` | Pittsburgh-style sleep quality index (higher = worse sleep) |
| `LarkOwl` | Circadian preference: Lark / Neither / Owl |
| `DASScore` | Combined depression, anxiety and stress score |
| `Gender` | Student gender |
| `WeekdayBed`, `WeekdayRise` | Average weekday bed and wake times (hours; 24.5 = 12:30 am) |
| `WeekdaySleep` | Average weekday sleep duration (hours) |
| `AlcoholUse` | Abstain / Light / Moderate / Heavy |
| `GPA` | Grade point average |

The raw data is not included in this repo. In R, `install.packages("Lock5Data"); library(Lock5Data); data(SleepStudy)` loads it.

---

## Methodology

All analysis was done in **SAS** (`PROC MEANS`, `UNIVARIATE`, `GLM`, `NPAR1WAY`, `CORR`, `TTEST`). The SAS code is in [`analysis.sas`](analysis.sas), and the full method write-up is in [`methodology.md`](methodology.md).

1. **Explore and check assumptions.** Descriptive statistics, box plots and histograms; Shapiro–Wilk, Kolmogorov–Smirnov, Cramér–von Mises and Anderson–Darling normality tests; Levene's test for equal variances; residual diagnostics.
2. **Parametric test.** One-way ANOVA with Tukey–Kramer post-hoc comparisons and orthogonal planned contrasts.
3. **Non-parametric check.** Normality was violated (right skew), so I ran Kruskal–Wallis followed by pairwise Wilcoxon rank-sum tests at a Bonferroni-adjusted α = 0.05/3 = 0.0167.
4. **Control for a confounder.** ANCOVA with DASScore. Before using it, I checked that DASScore is linearly related to the outcome, does not differ across groups (*p* = 0.94), and has homogeneous slopes (interaction *p* = 0.80).
5. **Interaction effects.** Two-way ANOVA of LarkOwl × Gender, reading Type III sums of squares for the unbalanced design.
6. **Estimate effect sizes.** Pooled and Satterthwaite t-tests with 95% confidence intervals, plus a folded-F test for equal variances.
7. **Communicate.** A plain-language report for a non-statistical audience (pages 19–21 of the [report](Case_Study_Report.pdf)).

---

## Results

A detailed walk-through of every table and figure is in [`results.md`](results.md). Highlights:

### Q1 — Sleep quality by circadian preference

| Group | n | Mean PoorSleepQuality | SD |
|-------|---|----------------------|----|
| Lark | 41 | 5.71 | 3.12 |
| Neither | 163 | 6.02 | 2.64 |
| Owl | 49 | 7.51 | 3.32 |

| Test | Statistic | p-value |
|------|-----------|---------|
| One-way ANOVA | F(2, 250) = 6.01 | **0.0028** |
| Kruskal–Wallis | χ²(2) = 9.99 | **0.0068** |
| Wilcoxon: Owl vs Neither | — | **0.0045** |
| Wilcoxon: Owl vs Lark | — | **0.0084** |
| Wilcoxon: Neither vs Lark | — | 0.338 |

<p align="center">
  <img src="07_tukey_diffogram_larkowl.png" width="420" alt="Tukey diffogram">
</p>

### Q2 — ANCOVA, adjusting for DASScore

| Effect | F | p |
|--------|---|---|
| LarkOwl | 7.05 | **0.0010** |
| DASScore | 68.15 | **< 0.0001** |
| Model R² | 0.251 (vs 0.046 without the covariate) | |

### Q3 — Circadian preference × Gender

| Effect (Type III) | F | p |
|-------------------|---|---|
| LarkOwl | 6.71 | **0.0015** |
| Gender | 2.95 | 0.0873 |
| LarkOwl × Gender | 3.27 | **0.0398** |

### Q4 — Lark vs Owl sleep timing

| Outcome | Lark mean | Owl mean | Difference (Lark − Owl) | 95% CI | p |
|---------|-----------|----------|-------------------------|--------|---|
| Weekday bedtime | 24.25 (12:15 am) | 25.47 (1:28 am) | −1.22 h | (−1.68, −0.77) | **< 0.0001** |
| Weekday rise time | 8.04 | 9.16 | −1.11 h | (−1.52, −0.71) | **< 0.0001** |
| Weekday sleep (h) | 7.96 | 7.76 | +0.20 h | (−0.37, 0.77) | 0.49 |

### Q5 — Alcohol use and GPA

| Test | Statistic | p |
|------|-----------|---|
| Levene's (equal variance) | F = 0.92 | 0.43 |
| One-way ANOVA | F(3, 249) = 1.23 | 0.30 |
| Welch ANOVA | F = 1.08 | 0.36 |

None of the Tukey pairwise comparisons were significant.

---

## Limitations & Reflections

- **Normality.** PoorSleepQuality is right-skewed, and the "Abstain" GPA group is left-skewed. With n = 253, the Central Limit Theorem makes ANOVA reasonably robust, and the non-parametric tests gave the same conclusions.
- **Small effect sizes.** Circadian preference alone explains only about 4.6% of the variance in sleep quality (7.1% with gender), so other factors clearly matter. DASScore was the strongest single predictor.
- **Unbalanced groups.** Neither (163) is much larger than Lark (41) and Owl (49). I used Type III sums of squares and Tukey–Kramer to account for this.
- **Planned contrasts: a lesson learned.** SAS orders `CLASS` levels alphabetically (Lark, Neither, Owl). The contrast estimates show that the coefficients were applied in a different order than their labels say, so the contrast results should be read with care. The Tukey and Wilcoxon post-hoc comparisons do not depend on this ordering. The corrected coefficients are in [`analysis.sas`](analysis.sas).
- **Observational data.** These results show associations, not causes.

---

## Repository Structure

| File | What it is |
|------|------------|
| `README.md` | This overview |
| `methodology.md` | Detailed methods and assumption checks |
| `results.md` | Question-by-question results with every figure |
| `analysis.sas` | SAS code for every analysis |
| `Case_Study_Report.pdf` | The original full report |
| `01_...png` to `29_...png` | SAS output tables and plots, numbered in the order they appear in the analysis |

---

## Skills Demonstrated

`Hypothesis testing` · `ANOVA / ANCOVA` · `Two-way ANOVA with interactions` · `Post-hoc & multiple-comparison control (Tukey, Bonferroni)` · `Non-parametric statistics (Kruskal–Wallis, Wilcoxon)` · `Assumption diagnostics` · `Confidence intervals` · `SAS programming` · `Statistical communication`

