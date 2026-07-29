# Knowledge, Attitude and Utilization of ANC Services

Statistical analysis of Antenatal Care (ANC) knowledge, attitude, and service utilization among pregnant women attending **Muea District Hospital, Buea, Cameroon**.

This repository contains the full analysis pipeline — from raw data cleaning through to a publication-style report — built in both **R** and **Python**, addressing four specific research objectives.

---

## Objectives

1. Determine the proportion of pregnant women attending ANC services.
2. Assess the level of knowledge of pregnant women on ANC services.
3. Determine the attitude of pregnant women towards ANC services.
4. Identify factors associated with the utilization of ANC services.

---

## Repository Structure

```
├── ANC_Data_Entry_with_Scoring__Abanda_Claudia__2.xlsx   # Raw dataset (Data Entry + Codebook sheets)
├── ANC_Analysis_Script.R                                  # Clean, minimal-comment R script (RStudio-ready)
├── ANC_Script_Explained.md                                # Line-by-line explanation of the R script
├── ANC_Report.Rmd                                         # R Markdown report — knits straight to Word
├── ANC_Analysis_Report.docx                               # Finished Word report (tables, charts, narrative)
├── ANC_data_cleaned.csv                                   # Cleaned dataset with derived variables
├── 01_ANC_Utilization.png                                 # Standalone chart, Objective 1
├── 02_Trimester_ANC_Started.png                           # Standalone chart, Objective 1
├── 03_Knowledge_of_ANC.png                                # Standalone chart, Objective 2
├── 04_Attitude_Towards_ANC.png                            # Standalone chart, Objective 3
└── README.md
```

---

## Sample

- **N = 144** pregnant women (the source workbook contains 499 rows in total; 355 are blank template rows and are excluded during cleaning — see *Data Quality Notes* below).
- Mean age: 26.3 years (SD = 6.4, range 16–45).
- Mean monthly income: 39,934 FCFA (SD = 42,905).

---

## Key Findings

| Objective | Result |
|---|---|
| **1. ANC Utilization** | 38.2% of women achieved *adequate* utilization (≥4 ANC visits, WHO threshold); 61.8% were *inadequate*. 63.9% initiated ANC in the 1st trimester. |
| **2. Knowledge** | 98.6% of women demonstrated *Good* knowledge of ANC services (mean score 6.76/7). |
| **3. Attitude** | 78.5% held a *Positive* attitude towards ANC services (mean score 29.17/35). |
| **4. Associated Factors** | No sociodemographic, obstetric, knowledge, or attitude variable was significantly associated with utilization (all p > 0.05), after excluding a measurement artefact in gestational age (see notes). This suggests utilization gaps are more likely explained by structural/access barriers (cost, distance, wait times) not captured in this dataset than by who these women are. |

Full tables, chi-square test statistics, and charts for every objective are in **`ANC_Analysis_Report.docx`**.

---

## Data Quality Notes

Two issues were identified and corrected during cleaning — documented here for transparency and reproducibility:

1. **Padding rows**: rows 145–499 of the raw workbook are blank template rows. Their Knowledge/Attitude *scoring formulas* still returned a default value (0 / "Poor" / "Negative") despite having no respondent data. These rows are dropped by filtering on non-missing `Age`, leaving the true analytic sample of N = 144.
2. **Scoring formula bugs**: the workbook's built-in `Knowledge Score` and `Attitude Score` columns contained errors — a data-entry typo ("n0" instead of "no") caused some "No" responses to go unrecognized, and a formula fault scored 9 respondents who had fully and validly answered the attitude section as 0 / "Negative". Both scores are recalculated directly from the raw item responses (`K1`–`K7`, `A1`–`A7`) using the Codebook's own scoring rules:
   - **Knowledge**: Yes = 1, No = 0 per item; Good if total ≥ 5, Poor if < 5.
   - **Attitude**: Strongly Agree = 5 … Strongly Disagree = 1 per item, with the "intimidated by practitioners" item reverse-scored; Positive if total ≥ 28, Neutral 21–27, Negative ≤ 20.
3. **Interpretive caveat**: "Gestational Age at interview" shows a very large, statistically significant association with utilization (χ² = 84.03, p < 0.001) in the Objective 4 tests. This is a measurement artefact, not a real risk factor — women interviewed earlier in pregnancy have mechanically had less time to accumulate ANC visits. It should not be read as a modifiable determinant of utilization.

---

## How to Reproduce This Analysis

### Option A — R / RStudio

1. Install required packages (once):
   ```r
   install.packages(c("readxl", "dplyr", "janitor", "ggplot2", "forcats"))
   ```
2. Place `ANC_Analysis_Script.R` in the same folder as the Excel data file.
3. Open the script in RStudio, set your working directory to that folder, and run top to bottom.
4. Refer to `ANC_Script_Explained.md` for a plain-English walkthrough of every line.

### Option B — Knit directly to Word

1. Open `ANC_Report.Rmd` in RStudio (same folder as the data file).
2. Install, if needed: `install.packages(c("rmarkdown", "knitr"))`
3. Click **Knit → Knit to Word**. This regenerates `ANC_Analysis_Report.docx` from scratch, including all tables and charts.

### Variable Derivations Used

| Derived Variable | Rule |
|---|---|
| `ANC Utilization` | Adequate if ANC Visits ≥ 4, else Inadequate (WHO threshold) |
| `Age Group` | <25 / 25–34 / ≥35 |
| `Gravidity` | Primigravida (1 pregnancy) / Multigravida (2–4) / Grand multigravida (5+) |
| `Parity` | Nulliparous (0) / Primiparous (1) / Multiparous (2–4) / Grand multiparous (5+) |
| `Income Group` | Low (<20,000 FCFA) / Moderate (20,000–50,000) / High (>50,000) — *placeholder cut-offs; adjust if exact study bands differ* |

---

## Statistical Methods

- **Descriptive statistics**: frequencies, percentages, means, and standard deviations for all sociodemographic, obstetric, knowledge, and attitude variables.
- **Inferential statistics**: Chi-square tests of independence, used to test associations between categorical predictors and (a) ANC utilization and (b) attitude category. Significance threshold: p < 0.05.

---

## Citation / Attribution

If referencing this analysis, please cite it as part of the underlying dissertation research on ANC service utilization conducted at Muea District Hospital, Buea, Cameroon.

Analysis prepared by **Che Miriam Mbong**.

---

## License

Add a license of your choice (e.g., MIT) before making this repository public, particularly if the underlying dataset contains identifiable participant information — confirm any data-sharing/ethics approval requirements with the original research team first.
