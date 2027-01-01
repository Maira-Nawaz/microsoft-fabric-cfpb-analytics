# Solution architecture

```mermaid
flowchart TD
    A[CFPB Consumer Complaint data via Kaggle API] --> B[Kaggle API ingestion pipeline]
    B --> C[Bronze Lakehouse - raw CSV]
    C --> D[PySpark notebook: profiling, validation, cleaning]
    D --> E[Silver Lakehouse - clean Delta table]
    D --> F[Silver quarantine table]
    E --> G[Gold Warehouse - star schema]
    G --> H[Semantic model: sm_cfpb_complaints]
    H --> I[Power BI report - 3 pages]
    J[Fabric end-to-end pipeline] -. orchestrates .-> B
    J -.-> D
    J -.-> G
    J -.-> H
```

## Medallion layers

- **Bronze:** raw complaint CSV landed in the Fabric Lakehouse after Kaggle API ingestion.
- **Silver:** PySpark data profiling, validation, date parsing, text/field standardization, ZIP-code handling, removal of complaint narrative text from the curated output, and quarantine of records with invalid date sequencing.
- **Gold:** SQL star schema in the Fabric Warehouse, loaded by `gold.sp_load_gold`.
- **Consumption:** semantic model and a three-page Power BI report.

## Fabric workspace evidence

### End-to-end pipeline
![Fabric pipeline](images/fabric-end-to-end-pipeline.webp)

### Gold semantic model
![Gold semantic model](images/semantic-model-star-schema.webp)

### Deployment pipeline
![Fabric deployment pipeline](images/deployment-pipeline.webp)

The deployment screenshot shows Development and Test stages with a successful deployment indicator on Test. The Production stage is visible but has no workspace assigned in the captured screenshot; this repository therefore treats Production assignment as a remaining workspace configuration step rather than claiming that the screenshot proves a completed Production deployment.
