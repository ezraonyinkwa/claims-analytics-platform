
SELECT
    payment_id,
    claim_id,
    facility_id,
    CAST(payment_date AS DATE) AS payment_date,
    CAST(paid_amount AS NUMERIC) AS paid_amount,
    payment_reference,
    ingest_month
FROM{{source('raw','payments')}}