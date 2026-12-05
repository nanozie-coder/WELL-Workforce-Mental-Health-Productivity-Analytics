# WELL — Workforce Experience & Lifestyle Lab

## Impact of Remote Work on Mental Health

**End-to-end workforce analytics | Python · SQL Server · Power BI · DAX · Excel**

An exploratory research and business intelligence project developed by **Ndubuisi Anozie** as part of the **Amdor Analytics Data Analytics Internship** (December 2026).

WELL investigates whether remote, hybrid and onsite working arrangements are associated with employee mental health, stress, social connection, work-life balance and reported productivity. It translates descriptive and statistical evidence into proposed workforce-wide management actions.

> **Central finding:** The observed differences between working arrangements are small, while recorded wellbeing and support needs are substantial. The evidence does not justify a blanket working-arrangement policy.

## Executive findings

| Indicator | Result |
|---|---:|
| Employee observations | 5,000 |
| Source / processed variables | 20 / 40 |
| Primary hypotheses significant after Holm adjustment | 0 of 9 |
| Sensitivity tests significant after Holm adjustment | 0 of 36 |
| Logistic model fits evaluated | 6 |
| Holdout ROC AUC | 0.482–0.528 |
| Maximum work-arrangement outcome gap | 1.82 percentage points |
| Mental health resource access gap | 51.06% |
| Reported productivity net balance | −3.02 percentage points |

### Research outcomes by working arrangement

| Outcome | Remote (n=1,714) | Hybrid (n=1,649) | Onsite (n=1,637) | Max gap (pp) |
|---|---:|---:|---:|---:|
| Reported mental health condition | 75.50% | 75.74% | 77.03% | 1.54 |
| High stress | 34.42% | 34.02% | 32.68% | 1.74 |
| Low social connection | 41.42% | 39.60% | 40.07% | 1.82 |
| Poor work-life balance | 40.14% | 38.81% | 40.44% | 1.63 |
| Productivity decline | 34.31% | 35.84% | 34.09% | 1.75 |

Rates use work-mode-specific denominators. Gaps are calculated before rounding. These are recorded survey categories, not verified clinical diagnoses or objective productivity measurements.

### Statistical and predictive evidence

- Nine primary hypotheses assessed with chi-square, Kruskal–Wallis and Spearman tests; Holm family-wise adjustment at α = 0.05.
- Four nested analytical populations (5,000; 4,685; 3,393; 3,171 records) used to test sensitivity to age–experience quality flags. All 36 tests retained non-rejection decisions.
- The six categorical primary associations have Cramér's V below 0.04. The nominal resource-access result (raw p = 0.0434) is not significant after adjustment (p = 0.3909).
- Three binomial logistic model specifications fitted to two populations; all six fits converged. Stratified 75/25 holdout discrimination was close to chance, and Brier scores were worse than simple baselines. The models are not suitable for individual risk prediction or deployment.

## Analytical architecture

```mermaid
flowchart TD
    A[Excel source] --> B[Python profiling and feature engineering]
    B --> C[SQL Server staging and quality checks]
    C --> D[Dimensional model and analytical views]
    D --> E[Power BI semantic model and DAX]
    B --> F[Python EDA and statistical modelling]
    F --> G[Fixed research evidence tables]
    G --> E
    E --> H[Five-page interactive dashboard]
    H --> I[Executive report and management recommendations]
    F --> I
```

The local project uses SQL Server staging, a fact table and four dimensions. The exported semantic model metadata records 94 measures, 17 tables, 155 columns (including internal columns) and four unique active relationships. Fixed research evidence is isolated from interactive workforce filtering. The metadata review did not independently execute every measure. Subsequent technical closure verified the SQL Server backup and an actual restoration into a separate database, with all nine tested objects matching expected row counts and no DBCC errors reported. The five-page report and semantic model were also published to Power BI Service for personal research use, with scheduled refresh disabled and documented access-control limitations. See the [technical closure summary](docs/technical-closure.md).

## Dashboard pages

| Page | Analytical purpose |
|---|---|
| 01 — Executive Workforce Overview | Workforce composition, core KPIs and dynamic management insights |
| 02 — Mental Health & Well-Being | Recorded condition categories, stress and wellbeing indicators |
| 03 — Remote Work Effectiveness | Work-mode comparisons, satisfaction, social connection and support |
| 04 — Productivity & Organisational Support | Productivity balance, support and exploratory factor comparisons |
| 05 — Management Insights & Research Conclusions | Fixed research evidence, hypotheses, model diagnostics, sensitivity and actions |

The following five original dashboard screenshots show the full-study view. These are static previews; the interactive PBIX model is withheld for data protection. See the [dashboard gallery](dashboard/README.md) for the image index.

### 01 — Executive Workforce Overview

Workforce composition, headline wellbeing indicators and dynamic management insights.

[![Executive Workforce Overview](dashboard/01_Executive%20Workforce%20Overview.png)](dashboard/01_Executive%20Workforce%20Overview.png)

### 02 — Mental Health & Well-Being

Reported mental health categories, stress, sleep, physical activity, social connection and resource access.

[![Mental Health & Well-Being](dashboard/02_Mental%20Health%20%26%20Well-Being.png)](dashboard/02_Mental%20Health%20%26%20Well-Being.png)

### 03 — Remote Work Effectiveness

Working arrangements, satisfaction, workload, meetings and work-life balance.

[![Remote Work Effectiveness](dashboard/03_Remote%20Work%20Effectiveness.png)](dashboard/03_Remote%20Work%20Effectiveness.png)

### 04 — Productivity & Organisational Support

Reported productivity outcomes, benchmark comparisons, support and exploratory factor analysis.

[![Productivity & Organisational Support](dashboard/04_Productivity%20%26%20Organisational%20Support.png)](dashboard/04_Productivity%20%26%20Organisational%20Support.png)

### 05 — Management Insights & Research Conclusions

Primary hypotheses, model discrimination, sensitivity populations and proposed management actions.

[![Management Insights & Research Conclusions](dashboard/05_Management%20Insights%20%26%20Research%20Conclusions.png)](dashboard/05_Management%20Insights%20%26%20Research%20Conclusions.png)

## Management recommendations

| Selected observed challenge | Affected records | Rate | Proposed response |
|---|---:|---:|---|
| Resource access gap | 2,553 | 51.06% | Review barriers and improve confidential support access |
| Low social connection | 2,019 | 40.38% | Pilot inclusive team engagement and peer support |
| Poor work-life balance | 1,990 | 39.80% | Review workload, flexibility and working practices |
| Productivity decline | 1,737 | 34.74% | Investigate bottlenecks and role-appropriate performance measures |
| Poor sleep | 1,685 | 33.70% | Explore recovery and fatigue support |

These five selected needs are ordered by observed prevalence, not causal importance or severity. High stress (33.72%) also warrants consideration. Employees can report multiple challenges. Proposed actions have not been implemented or evaluated.

**Proposed 90-day roadmap:** Days 0–30: validate evidence and baseline; days 31–60: pilot interventions; days 61–90: evaluate outcomes before scaling.

## Project evidence and repository contents

- [Technical workflow and deliverable register](docs/technical-workflow.md)
- [Technical validation, database recovery and deployment summary](docs/technical-closure.md)
- [Aggregate outcome comparisons](results/work_arrangement_outcomes.csv)
- [Primary hypothesis results](results/primary_hypotheses.csv)
- [Sensitivity populations](results/sensitivity_populations.csv)
- [Model discrimination results](results/model_diagnostics.csv)
- [Selected management priorities](results/management_priorities.csv)
- [SQL design readiness example](sql/WELL_D04_03_Relational_Design_Readiness.sql)
- [SQL staging design example](sql/staging-validation-example.sql)
- [Python notebook release notes](python/README.md)

The CSV files contain aggregate figures transcribed from the accepted D09 Executive Research Report, which consolidates the D05 and D06 analytical registers. The SQL files include a historical readiness script and a simplified staging validation example, not a complete database deployment. The design-readiness script is intended for a pre-implementation checkpoint; the staging validation example requires existing WELL staging tables.

## Data quality, limitations and responsible use

The dataset's provenance, sampling method, collection dates, independence and representativeness are unconfirmed. Age–experience inconsistencies are material: 315 observations report experience greater than age, and only 3,171 imply a career start at age 18 or later. Restricted populations provide sensitivity checks, not verified clean samples.

This cross-sectional exploratory study cannot establish causation, clinical prevalence, equivalence between arrangements or generalisable policy effects. Non-significance does not prove absence of an effect. The near-uniform profiles raise the possibility of synthetic generation but do not establish it.

The original data, processed employee records, database backups, full PBIX model and unsanitised notebook outputs are excluded. This repository is an aggregate portfolio demonstration, not a fully rerunnable research release. Any public sharing of internship materials, derived results or scripts requires appropriate authorisation; review disclosure risks before adding segmented outputs.

## Skills demonstrated

Data profiling · Data quality assessment · Feature engineering · SQL Server · ETL validation · Dimensional modelling · Exploratory data analysis · Hypothesis testing · Multiple-testing correction · Logistic regression · Sensitivity analysis · Power BI · DAX · Deneb · Executive reporting · Business decision support

## Acknowledgement

Amdor Analytics — Data Analytics Internship, *Impact of Remote Work on Mental Health* case study. Analysis and portfolio presentation by Ndubuisi Anozie. No endorsement or deployment by an employer is implied.
