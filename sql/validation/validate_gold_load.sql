-- =========================================================
-- GOLD LOAD EXECUTION AND DATA QUALITY VALIDATION
-- Run after creating the Gold tables and stored procedure.
-- =========================================================

EXEC gold.sp_load_gold;

-- =========================================================
-- 10. EXECUTE GOLD LOADING PROCEDURE
-- =========================================================

EXEC gold.sp_load_gold;


-- =========================================================
-- 11. VALIDATE SILVER VS GOLD RECORD COUNTS
-- =========================================================

SELECT
    (
        SELECT COUNT(*)
        FROM [LK_CFPB].[silver].[consumer_complaints]
    ) AS silver_rows,

    (
        SELECT COUNT(*)
        FROM gold.fact_complaint
    ) AS fact_rows,

    (
        SELECT COUNT(DISTINCT complaint_id)
        FROM gold.fact_complaint
    ) AS distinct_fact_complaints;


-- =========================================================
-- 12. VALIDATE DATE DIMENSION RELATIONSHIPS
-- =========================================================

SELECT
    SUM(
        CASE WHEN rd.date_key IS NULL THEN 1 ELSE 0 END
    ) AS missing_received_date_keys,

    SUM(
        CASE WHEN sd.date_key IS NULL THEN 1 ELSE 0 END
    ) AS missing_sent_date_keys,

    SUM(
        CASE WHEN f.days_to_send < 0 THEN 1 ELSE 0 END
    ) AS negative_days_to_send

FROM gold.fact_complaint AS f

LEFT JOIN gold.dim_date AS rd
    ON f.received_date_key = rd.date_key

LEFT JOIN gold.dim_date AS sd
    ON f.sent_date_key = sd.date_key;


-- =========================================================
-- 13. VALIDATE GOLD TABLE ROW COUNTS
-- =========================================================

SELECT 'dim_date' AS table_name, COUNT(*) AS row_count
FROM gold.dim_date

UNION ALL

SELECT 'dim_product', COUNT(*)
FROM gold.dim_product

UNION ALL

SELECT 'dim_issue', COUNT(*)
FROM gold.dim_issue

UNION ALL

SELECT 'dim_company', COUNT(*)
FROM gold.dim_company

UNION ALL

SELECT 'dim_location', COUNT(*)
FROM gold.dim_location

UNION ALL

SELECT 'dim_channel', COUNT(*)
FROM gold.dim_channel

UNION ALL

SELECT 'dim_response', COUNT(*)
FROM gold.dim_response

UNION ALL

SELECT 'fact_complaint', COUNT(*)
FROM gold.fact_complaint;


-- =========================================================
-- 14. VALIDATE FACT TABLE DIMENSION KEYS
-- =========================================================

SELECT
    SUM(CASE WHEN product_key IS NULL THEN 1 ELSE 0 END)
        AS null_product_keys,

    SUM(CASE WHEN issue_key IS NULL THEN 1 ELSE 0 END)
        AS null_issue_keys,

    SUM(CASE WHEN company_key IS NULL THEN 1 ELSE 0 END)
        AS null_company_keys,

    SUM(CASE WHEN location_key IS NULL THEN 1 ELSE 0 END)
        AS null_location_keys,

    SUM(CASE WHEN channel_key IS NULL THEN 1 ELSE 0 END)
        AS null_channel_keys,

    SUM(CASE WHEN response_key IS NULL THEN 1 ELSE 0 END)
        AS null_response_keys

FROM gold.fact_complaint;
