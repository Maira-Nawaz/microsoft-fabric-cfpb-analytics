# Semantic model and Gold star schema

The semantic model `sm_cfpb_complaints` is built over the Gold Warehouse model. The supplied model-view screenshot shows a central `fact_complaint` table related to six descriptive dimensions plus a date dimension, and a separate `Measure` table.

## Tables

| Table | Role | Main fields visible in the model / DDL |
|---|---|---|
| `fact_complaint` | Fact | `complaint_id`, received/sent date keys, dimension keys, `tags`, `days_to_send`, `complaint_count` |
| `dim_date` | Dimension | `full_date`, year, quarter, month, day attributes |
| `dim_product` | Dimension | product and sub-product values plus standardized versions |
| `dim_issue` | Dimension | issue and sub-issue values plus standardized versions |
| `dim_company` | Dimension | company name and cleaned company name |
| `dim_location` | Dimension | state and ZIP code |
| `dim_channel` | Dimension | `submitted_via` |
| `dim_response` | Dimension | public response, response to consumer, timely response, dispute status, and consumer consent |
| `Measure` | Measures | report measures including Total Complaints, Timely Response %, Consumer Dispute %, and Avg Days to Send |

## Modelling approach

- `fact_complaint` stores one complaint record with keys to the descriptive dimensions.
- Dimension tables provide the filtering and grouping attributes used by the report.
- The date dimension supports calendar analysis using received and sent date keys.
- The separate measure table keeps report measures together in the model.

## Screenshot

![Gold semantic model star schema](../docs/images/semantic-model-star-schema.webp)

## Availability limitation

The semantic model was authored in the Fabric workspace and was not available as a downloadable model file in this export. The screenshot and SQL DDL preserve the documented structure, but they do not recreate the model's relationships, storage settings, or DAX definitions automatically. Export the model as TMDL/PBIP when available and add it here.
