SELECT
    service_code,
    facility_level,
    unit_price,
    CAST(effective_from AS DATE)AS effective_date,
    ingest_month
FROM{{source('raw','tariffs')}}