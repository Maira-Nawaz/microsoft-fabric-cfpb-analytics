# Consumer Financial Complaints Analytics | Microsoft Fabric

An end-to-end data engineering and analytics project built with **Microsoft Fabric**, using the Consumer Financial Protection Bureau (CFPB) Consumer Complaint Database. The project demonstrates how raw complaint data can be ingested, cleaned, modelled, orchestrated, and transformed into business-facing insights.

**Project focus:** Build a complete analytics workflow — from raw data ingestion to a production-ready Power BI reporting experience — rather than just creating a dashboard.

## Project Overview

The solution follows a Medallion-style architecture:

```text
CFPB Consumer Complaint Data
            |
            v
     Bronze Lakehouse
       Raw ingestion
            |
            v
     Silver Lakehouse
  PySpark cleaning, validation,
   standardization & quarantine
            |
            v
      Gold Warehouse
    SQL star schema model
            |
            v
   Semantic Model + Power BI
            |
            v
   Consumer Complaints Report
```

The workflow is orchestrated through a Microsoft Fabric Data Pipeline and moved through Development-to-Production deployment.

## Architecture & Implementation

### 1. Bronze — Raw Data Ingestion
- Ingested CFPB consumer complaint records into a Microsoft Fabric Lakehouse.
- Preserved the source data as the raw layer for downstream processing.

### 2. Silver — Data Cleaning & Validation
- Used PySpark notebooks to profile, validate, clean, and standardize the raw data.
- Applied data quality checks and handled invalid records separately through a quarantine approach.
- Prepared a consistent dataset for analytical modelling.

**Recorded processing figures from this project:**
- Clean records: **896,931**
- Quarantined records: **7,052**

These figures reflect the processing run documented during project development.

### 3. Gold — Analytics Warehouse
- Built a dimensional model in a Fabric Warehouse.
- Organized the reporting layer into a fact table and supporting dimensions to enable analysis across dates, products, issues, companies, locations, channels, and responses.
- Created a SQL stored procedure, `gold.sp_load_gold`, to load the Gold tables.

### 4. Orchestration
A Microsoft Fabric Data Pipeline coordinates the end-to-end workflow:

1. Run the Bronze ingestion pipeline.
2. Execute the Bronze-to-Silver PySpark notebook.
3. Refresh the SQL analytics endpoint.
4. Run the Gold load stored procedure.
5. Refresh the semantic model.

### 5. Semantic Model & Power BI
Created a semantic model on top of the Gold layer and developed a three-page Power BI report:

| Report page | Focus |
|---|---|
| Complaints Overview | High-level complaint trends and key metrics |
| Complaint Drivers | Products, issues, companies, and complaint concentration |
| Response & Resolution | Company responses and complaint outcomes |

### 6. Development-to-Production
Used Microsoft Fabric deployment capabilities to move the project from Development to Production.

## Technology Stack

- **Microsoft Fabric** — Lakehouse, Warehouse, Data Factory pipelines, semantic model, deployment
- **PySpark** — data profiling, transformation, validation, and cleaning
- **SQL** — dimensional modelling and Gold-layer loading procedure
- **Power BI** — reporting and data visualization
- **CFPB Consumer Complaint Database** — source dataset

## Repository Structure

The repository will be expanded as the project assets are organized. A suggested structure is:

```text
microsoft-fabric-cfpb-analytics/
├── README.md
├── notebooks/
│   ├── bronze_ingestion/
│   └── bronze_to_silver/
├── sql/
│   └── gold/
├── pipeline/
├── semantic-model/
├── report/
└── docs/
    └── images/
```

> The structure above is a suggested organization for exported project assets. Notebooks, SQL scripts, pipeline definitions, report files, and screenshots will appear here as they are added to the repository.

## How to Explore the Project

1. Review the architecture and transformation approach described above.
2. Explore the PySpark notebooks to understand data quality and Silver-layer preparation.
3. Review the Gold SQL model and stored procedure.
4. Inspect the Fabric pipeline to see how the stages are orchestrated.
5. Explore the Power BI report pages for the final analytical experience.

Some assets are authored and executed inside a Microsoft Fabric workspace. To make the full project reproducible, exported notebooks, SQL scripts, report assets, and setup notes can be added to this repository.

## Data Source

The project uses the [CFPB Consumer Complaint Database](https://www.consumerfinance.gov/data-research/consumer-complaints/). Please refer to the CFPB website for the dataset, field definitions, and applicable data-use information.

## Learning Reference & Acknowledgement

The implementation was informed in part by the Microsoft Fabric walkthrough from **DataToCrunch**:

[DataToCrunch — Microsoft Fabric project tutorial](https://www.youtube.com/watch?v=nTOMcGsVpMI)

Credit to the tutorial creator for the learning reference. The project was built hands-on in a separate Fabric environment.

## Future Improvements

- Add exported Fabric notebooks and SQL scripts.
- Add architecture, pipeline, and report screenshots under `docs/images/`.
- Document data-quality rules and key business metrics.
- Add setup instructions for reproducing the workflow in a Fabric workspace.

---

**Project:** Consumer Financial Complaints Analytics  
**Platform:** Microsoft Fabric  
**Repository:** [microsoft-fabric-cfpb-analytics](https://github.com/Maira-Nawaz/microsoft-fabric-cfpb-analytics)
