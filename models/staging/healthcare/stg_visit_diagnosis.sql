SELECT
    visit_id,
    CASE
    WHEN icd10 = 'B54' THEN 'Unspecified malaria'
    WHEN icd10 = 'J06.9' THEN 'Acute upper respiratory infection'
    WHEN icd10 = 'A09' THEN 'Gastroenteritis and colitis'
    WHEN icd10 = 'I10' THEN 'Essential hypertension'
    WHEN icd10 = 'E11' THEN 'Type 2 diabetes mellitus'
    WHEN icd10 = 'J15.9' THEN 'Bacterial pneumonia, unspecified'
    WHEN icd10 = 'N39.0' THEN 'Urinary tract infection'
    WHEN icd10 = 'T14.1' THEN 'Open wound, unspecified'
    WHEN icd10 = 'M54.5' THEN 'Low back pain'
    WHEN icd10 = 'Z34' THEN 'Supervision of normal pregnancy'
    WHEN icd10 = 'N18.6' THEN 'End-stage renal disease'
    WHEN icd10 = 'K35' THEN 'Acute appendicitis'
    WHEN icd10 = 'A41.9' THEN 'Sepsis, unspecified'
    WHEN icd10 = 'J18.9' THEN 'Pneumonia, unspecified organism'
    WHEN icd10 = 'I21.9' THEN 'Acute myocardial infarction'
    WHEN icd10= 'I25.1' THEN 'Atherosclerotic heart disease'
    WHEN icd10 = 'O80' THEN 'Single spontaneous delivery'
    WHEN icd10 = 'O82' THEN 'Delivery by caesarean section'
    ELSE 'Other / Unmapped diagnosis'
END AS diagnosis_description,
is_primary,
ingest_month
FROM {{source('raw','visit_diagnosis')}}


