SELECT
    member_id,
    CASE
    WHEN UPPER(TRIM(gender)) = 'M' THEN 'Male'
    WHEN UPPER(TRIM(gender)) = 'F' THEN 'Female'
    ELSE 'Other'
END AS gender,
    CAST(date_of_birth AS DATE)AS date_of_birth,
    DATE_DIFF(
    CURRENT_DATE(),
    CAST(date_of_birth AS DATE),
    YEAR
) AS patient_age,
    county,
    LOWER(TRIM(member_category))AS member_category,
    LOWER(TRIM(scheme_status))AS scheme_status,
    CAST(registration_date AS DATE)AS registration_date,
    DATE_DIFF(
       CAST(registration_date AS DATE),
       CAST(date_of_birth AS DATE),
       YEAR
    ) AS age_registered,
    CAST(updated_at AS DATE)AS updated_date,
    ingest_month
FROM{{source('raw','patients')}}