
SELECT
    claim_id,
    LOWER(TRIM(decision_status)) AS claim_status,
    LOWER(TRIM(reason_code)) AS reason_code,
    CAST(approved_amount AS NUMERIC) AS approved_amount,
    CAST(decided_at AS DATE) AS decision_date,
   ingest_month
FROM {{source('raw','claim_decision')}}
