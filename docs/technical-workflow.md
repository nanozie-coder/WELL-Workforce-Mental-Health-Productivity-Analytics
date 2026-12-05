# Technical workflow and deliverable register

The local WELL project was organised into ten deliverables. The portfolio includes selected evidence; the full local project remains separate.

| Deliverable | Scope | Evidence / boundary |
|---|---|---|
| D01 | Scope and requirements | Research objectives, acceptance and governance |
| D02 | Data quality and dictionary | Profiling, rating interpretation and age–experience anomalies |
| D03 | Transformation and feature engineering | Dataset v1.0.0: 5,000 observations and 40 variables; employee-level files excluded |
| D04 | SQL Server development | Five schemas, staging, dimensional model and analytical views; database integrity, referential integrity and actual backup restoration verified; final KPI reconciliation output unreviewed |
| D05 | Exploratory analysis | Aggregate outcomes and management comparisons |
| D06 | Statistical testing and modelling | Nine hypotheses, four populations, six fitted models |
| D07 | KPI framework and DAX | Exported metadata: 94 measures, 17 tables, 155 columns, four unique relationships; live execution not independently verified |
| D08 | Power BI dashboard | Five pages built and published to Power BI Service; functionality author-confirmed, access-control limitations documented |
| D09 | Executive research report | Accepted eight-page report |
| D10 | Portfolio and publication | Thirteen-slide executive deck prepared; required LinkedIn and X publications with tagging author-confirmed |

## Model design
Schemas: stg, dw, analytics, audit, ref. One fact table (FactWorkforceSurvey), four dimensions (DimEmployee, DimJob, DimRegion, DimWorkLocation). Grain: one employee survey observation. Research tables are disconnected.

## Measurement conventions
Reported mental health condition: Anxiety, Burnout or Depression, not None. Low social connection, poor work-life balance and low support: rating 1–2. Social connection: 1 isolated to 5 connected. Productivity balance: increase share minus decrease share, percentage points. Remote-specific support and satisfaction comparisons use Remote and Hybrid records.

## Reproduction boundary
Original data, notebooks, full SQL deployment sequence and PBIX are excluded. SQL files are historical readiness and simplified validation examples, not a complete installation sequence. CSVs are aggregate findings, not raw observations. Full reproduction requires authorised data and local project files.

## Technical closure

The local file inventory and 14-sheet master deliverable register were generated and verified by the author. See the [technical closure summary](technical-closure.md) for backup and recovery evidence, deployment status and remaining limitations. Internal governance records and backups are not part of the public release.
