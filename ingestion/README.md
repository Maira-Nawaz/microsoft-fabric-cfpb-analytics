# Source ingestion: Kaggle API to Microsoft Fabric Bronze

The CFPB Consumer Complaint data used in this project was obtained through the **Kaggle API** and then made available in the Microsoft Fabric Lakehouse Bronze layer.

## Ingestion flow

1. Authenticate the Kaggle API in the environment used for the download. Keep Kaggle credentials outside source control.
2. Download the CFPB consumer complaints dataset from Kaggle using the Kaggle API.
3. Place the downloaded CSV in the Fabric Bronze landing location.
4. The Bronze-to-Silver notebook reads the landed file from:

   `Files/bronze/consumer_complaints/Consumer_Complaints.csv`

5. The end-to-end Fabric pipeline invokes the ingestion pipeline before running the Bronze-to-Silver notebook.

## Fabric items visible in the project

- End-to-end pipeline: `pl_cfpb_end2end`
- Ingestion pipeline: `PL_INGEST_CFPB_COMPLAINTS`
- Lakehouse referenced by the SQL and model: `LK_CFPB`
- Silver table produced by the notebook: `silver.consumer_complaints`

## Reproducibility notes

The exact Kaggle dataset slug and the original download script were not included in the files shared for this repository update. This document records the ingestion stage without inventing a dataset identifier or claiming that a runnable Kaggle download script is present. Add the original Kaggle API script and exact dataset URL/slug here when exporting them from your environment.

Never commit `kaggle.json`, API keys, access tokens, or any other credential file. Configure Kaggle authentication separately in the environment where ingestion is run.

The underlying complaint data originates from the [CFPB Consumer Complaint Database](https://www.consumerfinance.gov/data-research/consumer-complaints/).
