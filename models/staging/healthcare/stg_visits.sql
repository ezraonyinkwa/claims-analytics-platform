SELECT
    visit_id,
    member_id,
    facility_id,
    LOWER(TRIM(visit_type))AS visit_type,
    CAST(admission_date AS DATE)AS admission_date,
    CAST(discharge_date AS DATE)AS discharge_date,
    DATE_DIFF(
        CAST(discharge_date as DATE),
        CAST(admission_date AS DATE),
        DAY
    ) AS days_admitted,
CASE
    WHEN primary_icd10 = 'B54' THEN 'Unspecified malaria'
    WHEN primary_icd10 = 'J06.9' THEN 'Acute upper respiratory infection'
    WHEN primary_icd10 = 'A09' THEN 'Gastroenteritis and colitis'
    WHEN primary_icd10 = 'I10' THEN 'Essential hypertension'
    WHEN primary_icd10 = 'E11' THEN 'Type 2 diabetes mellitus'
    WHEN primary_icd10 = 'J15.9' THEN 'Bacterial pneumonia, unspecified'
    WHEN primary_icd10 = 'N39.0' THEN 'Urinary tract infection'
    WHEN primary_icd10 = 'T14.1' THEN 'Open wound, unspecified'
    WHEN primary_icd10 = 'M54.5' THEN 'Low back pain'
    WHEN primary_icd10 = 'Z34' THEN 'Supervision of normal pregnancy'
    WHEN primary_icd10 = 'N18.6' THEN 'End-stage renal disease'
    WHEN primary_icd10 = 'K35' THEN 'Acute appendicitis'
    WHEN primary_icd10 = 'A41.9' THEN 'Sepsis, unspecified'
    WHEN primary_icd10 = 'J18.9' THEN 'Pneumonia, unspecified organism'
    WHEN primary_icd10 = 'I21.9' THEN 'Acute myocardial infarction'
    WHEN primary_icd10 = 'I25.1' THEN 'Atherosclerotic heart disease'
    WHEN primary_icd10 = 'O80' THEN 'Single spontaneous delivery'
    WHEN primary_icd10 = 'O82' THEN 'Delivery by caesarean section'
    ELSE 'Other / Unmapped diagnosis'
END AS primary_diagnosis,
ingest_month    
FROM {{source('raw','visits')}}