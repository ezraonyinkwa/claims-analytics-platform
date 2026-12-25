SELECT
    claim_id,
    visit_id,
    member_id,
    facility_id,
    CAST(submitted_date AS DATE)AS submitted_date,
    CAST(total_billed AS NUMERIC)AS total_billed,
    LOWER(TRIM(submission_channel))AS submission_channel,
    ingest_month
FROM {{ source('raw', 'claims') }}


