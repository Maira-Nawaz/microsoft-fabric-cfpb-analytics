# CFPB Consumer Complaints Analytics | Microsoft Fabric

An end-to-end data engineering and analytics project built with **Microsoft Fabric**, PySpark, SQL, and Power BI. The solution takes Consumer Financial Protection Bureau (CFPB) consumer complaint data from **Kaggle API ingestion** through a Medallion architecture, dimensional modelling, orchestration, semantic modelling, and a three-page Power BI report.

> This repository preserves the project implementation and evidence for future portfolio reviews. It includes the Silver PySpark notebook, Gold SQL scripts, report and Fabric screenshots, a redacted thin-report package, and documentation. Some Fabric workspace items could not be exported as standalone files and are therefore documented with screenshots.

## Project at a glance

- **Source:** CFPB Consumer Complaint Database, retrieved through the Kaggle API.
- **Time period displayed in the report:** 2011–2017.
- **Architecture:** Bronze Lakehouse → Silver Lakehouse → Gold Warehouse → Semantic model → Power BI.
- **Recorded Silver processing run:** 896,931 clean records and 7,052 quarantined records.
- **Report pages:** Complaints Overview, Complaint Drivers, and Response & Resolution.
- **Orchestration:** Microsoft Fabric end-to-end Data Pipeline.

## Architecture

```mermaid
flowchart TD
    A[CFPB complaints data via Kaggle API] --> B[Bronze ingestion pipeline]
    B --> C[Bronze Lakehouse: raw CSV]
    C --> D[PySpark Bronze-to-Silver notebook]
    D --> E[Silver: clean Delta table]
    D --> F[Silver: quarantine table]
    E --> G[Gold Warehouse: star schema]
    G --> H[Semantic model]
    H --> I[Power BI report]
    J[Fabric end-to-end pipeline] -. orchestrates .-> B
    J -.-> D
    J -.-> G
    J -.-> H
```

See [detailed architecture](docs/architecture.md).

## 1. Data ingestion — Kaggle API to Bronze

The CFPB dataset was obtained through the **Kaggle API** and landed in the Microsoft Fabric Lakehouse Bronze area. The Silver notebook reads the source file from:

`Files/bronze/consumer_complaints/Consumer_Complaints.csv`

The workspace identifies the ingestion pipeline as `PL_INGEST_CFPB_COMPLAINTS`, invoked by the parent pipeline `pl_cfpb_end2end`.

**Reproducibility note:** The exact Kaggle dataset slug and original download script were not included in the uploaded materials. This repository documents the ingestion stage without inventing a dataset identifier or pretending that a runnable Kaggle download script is present. See [ingestion documentation](ingestion/README.md). Keep `kaggle.json` and all API credentials out of source control.

## 2. Bronze — raw landing

The downloaded complaint CSV is retained in the Bronze Lakehouse as the raw input to the transformation process.

## 3. Silver — PySpark transformation

Notebook: [`nb_bronze_to_silver_cfpb_complaints.ipynb`](notebooks/silver/nb_bronze_to_silver_cfpb_complaints.ipynb)

The notebook includes profiling, validation, standardization, and Delta table writes. The committed notebook has its cell outputs and execution counts cleared; code and markdown cells are retained. This reduces repository size and avoids publishing notebook output samples, which can contain complaint narrative text.

Key operations:

- Profile row and column counts, schema, null values, and complaint ID uniqueness.
- Parse received and sent-to-company date columns.
- Identify invalid date sequences where the sent date precedes the received date; route those records to a quarantine table with data-quality status, rule, and reason.
- Standardize product, sub-product, issue, and sub-issue categories.
- Clean company names and standardize state and ZIP-code values.
- Trim and rename tags, submission channel, consent, company response, timely response, and dispute fields.
- Drop complaint narrative text from the curated Silver output.
- Write `silver.consumer_complaints` and `silver.consumer_complaints_quarantine` as Delta tables.

**Recorded processing figures from the project run:**

| Output | Rows |
|---|---:|
| Clean Silver table | 896,931 |
| Quarantine table | 7,052 |

These are recorded project-run figures, not a guarantee of a fresh run from GitHub.

## 4. Gold — Fabric Warehouse dimensional model

The Gold layer consists of a fact table and seven dimensions.

**Dimensions**
- `gold.dim_date`
- `gold.dim_product`
- `gold.dim_issue`
- `gold.dim_company`
- `gold.dim_location`
- `gold.dim_channel`
- `gold.dim_response`

**Fact**
- `gold.fact_complaint`

SQL assets:
- [Gold table DDL](sql/gold/create_gold_tables.sql)
- [Gold load stored procedure](sql/gold/sp_load_gold.sql)
- [Gold validation queries](sql/validation/validate_gold_load.sql)

The `gold.sp_load_gold` procedure performs a full refresh: it truncates the Gold tables, loads the date and descriptive dimensions from Silver, and then populates the fact table by joining Silver records to the dimensions. Review the procedure before running it in another environment because it clears the existing Gold tables before reloading them.

The response-dimension column spelling `company_public_repsonse` is retained to match the implementation shared from the Fabric Warehouse. Correct it only as a coordinated schema migration across the DDL, procedure, and semantic model.

## 5. Pipeline orchestration

The parent pipeline is `pl_cfpb_end2end`. Its visible activity sequence is:

1. Invoke `PL_INGEST_CFPB_COMPLAINTS`.
2. Run notebook `NB_BRONZE_TO_SILVER_CFPB`.
3. Refresh the SQL analytics endpoint.
4. Run stored procedure activity `Run_Load_Gold`.
5. Refresh semantic model `sm_cfpb_complaints`.

See [pipeline documentation](pipeline/README.md).

## 6. Semantic model

The semantic model `sm_cfpb_complaints` is based on the Gold star schema. The model view shows `fact_complaint`, the seven dimensions, and a separate `Measure` table. Report measures include Total Complaints, Timely Response %, Consumer Dispute %, and Avg Days to Send.

See [semantic model documentation](semantic-model/README.md).

## 7. Power BI report

The report `rpt_cfpb_complaints` contains three pages:

### Complaints Overview
High-level complaint volume and KPIs, top products and companies, timely-response trend, and complaints by year.

### Complaint Drivers
Top complaint issues, company complaint concentration, a complaint drivers explorer, and submission-channel mix.

### Response & Resolution
Dispute rate by response outcome, company response performance, company-level metrics, and response timelines by submission channel.

See [Power BI report documentation](power-bi/README.md).

### Report page previews

![Complaints Overview](docs/images/dashboard-overview.jpg)

![Complaint Drivers](docs/images/dashboard-complaint-drivers.jpg)

![Response & Resolution](docs/images/dashboard-response-resolution.jpg)

## 8. Development and deployment

The Fabric deployment screenshot shows Development, Test, and Production stages. The captured view displays a successful deployment to **Test**. The Production stage had no workspace assigned in that screenshot, so this repository does not claim that a Production deployment was completed.

## Technology stack

- Microsoft Fabric Lakehouse and Warehouse
- Microsoft Fabric Data Factory pipelines and deployment pipelines
- Kaggle API
- PySpark / Spark SQL
- SQL stored procedures and dimensional modelling
- Power BI semantic model and report

## Repository structure

```text
.
├── README.md
├── ingestion/README.md
├── notebooks/silver/nb_bronze_to_silver_cfpb_complaints.ipynb
├── sql/
│   ├── gold/create_gold_tables.sql
│   ├── gold/sp_load_gold.sql
│   └── validation/validate_gold_load.sql
├── pipeline/README.md
├── semantic-model/README.md
├── power-bi/
│   ├── README.md
│   └── rpt_cfpb_complaints_redacted.pbix
└── docs/
    ├── architecture.md
    └── images/
        ├── dashboard-overview.jpg
        ├── dashboard-complaint-drivers.jpg
        ├── dashboard-response-resolution.jpg
        ├── fabric-end-to-end-pipeline.jpg
        ├── semantic-model-star-schema.jpg
        └── deployment-pipeline.jpg
```

## Reproducing the project

To rebuild the solution in a compatible Fabric environment:

1. Retrieve the CFPB dataset through the Kaggle API and configure credentials outside the repository.
2. Create a Fabric workspace, Lakehouse, and Warehouse.
3. Land the CSV at the Bronze path referenced by the notebook.
4. Import and run the Silver notebook.
5. Execute the Gold DDL, then the stored procedure and validation queries in the Warehouse.
6. Recreate the semantic model relationships and measures, then connect the Power BI report to that model.
7. Recreate the Data Factory pipeline activities and deployment stages using the accompanying documentation and screenshots.

The exact Kaggle download script, Fabric pipeline item definition, and downloadable semantic model definition were not included in the shared exports. The repository explicitly identifies these gaps rather than fabricating files.

## Important — preserving the project after the Fabric trial

GitHub preserves the exported notebook, SQL, documentation, and screenshots independently of the Fabric trial workspace. It does **not** preserve the live Lakehouse, Warehouse, pipeline execution environment, semantic model, or Fabric capacity. The screenshots and source artifacts remain available here after a trial expires, but running the full solution will require an eligible Fabric environment, compatible data/model resources, and access permissions. Export any remaining Fabric item definitions (especially the Kaggle ingestion script, pipeline JSON, and semantic model/TMDL) before workspace access expires.

## Data source and acknowledgement

- [CFPB Consumer Complaint Database](https://www.consumerfinance.gov/data-research/consumer-complaints/)
- Learning reference: [DataToCrunch — Microsoft Fabric project walkthrough](https://www.youtube.com/watch?v=nTOMcGsVpMI). The tutorial was a learning reference; this solution was implemented hands-on in a separate Fabric workspace.

## Security and data handling

- Do not commit Kaggle credentials, API keys, access tokens, connection strings, or workspace secrets.
- The complaint narrative field is excluded from the curated Silver output.
- The thin Power BI report included in this repository has its workspace, tenant, report, and model IDs redacted.
- The raw complaint dataset is not included; retrieve it from the source when rebuilding the project.

---

**Project:** Consumer Financial Complaints Analytics  
**Platform:** Microsoft Fabric  
**Repository:** [Maira-Nawaz/microsoft-fabric-cfpb-analytics](https://github.com/Maira-Nawaz/microsoft-fabric-cfpb-analytics)
