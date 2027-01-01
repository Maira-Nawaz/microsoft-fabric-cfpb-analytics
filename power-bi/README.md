# Power BI report

The project report is named `rpt_cfpb_complaints` and is connected to the `sm_cfpb_complaints` Fabric semantic model.

## Report pages

1. **Complaints Overview** — headline complaint volume, timely response percentage, consumer dispute percentage, average days to send, top products and companies, timely-response trend, and complaints by year.
2. **Complaint Drivers** — leading issues, company complaint concentration, a complaint drivers explorer, and submission-channel mix.
3. **Response & Resolution** — dispute rate by response outcome, company response performance, company-level response metrics, and response timelines by submission channel.

## Screenshots

### Complaints Overview
![Complaints Overview](../docs/images/dashboard-overview.webp)

### Complaint Drivers
![Complaint Drivers](../docs/images/dashboard-complaint-drivers.webp)

### Response & Resolution
![Response & Resolution](../docs/images/dashboard-response-resolution.webp)

## Report file included

`rpt_cfpb_complaints_redacted.pbix` is the supplied thin/live-connected report package. It points to a Fabric semantic model rather than embedding the semantic model and source data. Workspace, tenant, report, and semantic-model IDs in its connection metadata have been redacted in the public repository copy. Rebind it to a compatible semantic model before expecting it to render interactively. The screenshots are the durable visual reference for the report pages.
