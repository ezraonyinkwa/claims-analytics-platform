SELECT
    facility_id,
    facility_name,
    county,
    facility_level,
    LOWER(TRIM(ownership))AS ownership,
    LOWER(TRIM(accreditation_status))AS accreditation_status,
    CAST(updated_at AS DATE)AS updated_date,
    ingest_month
FROM{{source('raw','facilities')}}