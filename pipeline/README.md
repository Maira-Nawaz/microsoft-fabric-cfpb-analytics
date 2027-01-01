# Microsoft Fabric pipeline orchestration

The parent pipeline `pl_cfpb_end2end` coordinates the project workflow. The supplied Fabric screenshot shows the following activities connected through success dependencies:

1. **Invoke Pipeline — `PL_INGEST_CFPB_COMPLAINTS`**: runs the ingestion pipeline to land the source CSV in Bronze.
2. **Notebook — `NB_BRONZE_TO_SILVER_CFPB`**: profiles, validates, cleans, standardizes, and writes Silver Delta tables.
3. **Refresh SQL analytics endpoint**: refreshes the Lakehouse SQL analytics endpoint before the warehouse load.
4. **Stored procedure — `Run_Load_Gold`**: invokes `gold.sp_load_gold` to reload the Gold dimensions and fact table.
5. **Semantic model refresh — `sm_cfpb_complaints`**: refreshes the semantic model consumed by the Power BI report.

The supplied screenshot shows successful activity indicators on the displayed run. This is visual evidence of the run captured at the time of the screenshot; it is not a live status endpoint.

## Screenshot

![End-to-end Fabric pipeline](../docs/images/fabric-end-to-end-pipeline.webp)

## Notes

The Fabric pipeline definition itself was not included in the exported files. This document records the sequence visible in the workspace screenshot. Export the pipeline JSON/item definition from Fabric and add it here to make the orchestration configuration more directly reproducible.
