SELECT
    member_id,
    CAST(contribution_month AS DATE) AS contribution_date,
    CAST(amount AS NUMERIC)AS contribution_amount,
    CAST(paid_date AS DATE) AS paid_date,
     DATE_DIFF(
        CAST(paid_date AS DATE),
        CAST(contribution_month AS DATE),
        DAY
    ) AS days_to_payment,
    LOWER(TRIM(channel))AS payment_channel,
    ingest_month
FROM{{source('raw','contributions')}}