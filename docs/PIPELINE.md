# Fabric Pipeline

The end-to-end pipeline `pl_cfpb_end2end` orchestrates the project workflow:

1. Invoke `PL_INGEST_CFPB_COMPLAINTS` to acquire and land the CFPB dataset in Bronze. The source extract was obtained using the Kaggle API.
2. Run the Bronze-to-Silver PySpark notebook activity.
3. Refresh the Lakehouse SQL analytics endpoint.
4. Execute `gold.sp_load_gold` in the Fabric Warehouse.
5. Refresh the `sm_cfpb_complaints` semantic model.

The provided pipeline screenshot documents the activity sequence and successful activity status shown in the captured run. Connection references, workspace IDs, and credentials are environment-specific and must be configured when recreating the pipeline.

## Screenshot

![End-to-end Fabric pipeline](images/fabric-end-to-end-pipeline.jpg)
