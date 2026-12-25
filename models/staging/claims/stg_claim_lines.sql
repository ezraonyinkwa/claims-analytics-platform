SELECT
    claim_id,
    line_no,
    CASE
    WHEN service_code = 'CONS-OPD' THEN 'Outpatient consultation'
    WHEN service_code = 'ANC-VISIT' THEN 'Antenatal care visit'
    WHEN service_code = 'LAB-MAL' THEN 'Malaria test'
    WHEN service_code = 'LAB-URI' THEN 'Urinalysis'
    WHEN service_code = 'LAB-GLU' THEN 'Blood glucose'
    WHEN service_code = 'LAB-CBC' THEN 'Full blood count'
    WHEN service_code = 'XR-CHEST' THEN 'Chest X-ray'
    WHEN service_code = 'US-ABD' THEN 'Abdominal ultrasound'
    WHEN service_code = 'DRUG-ANTIMAL' THEN 'Antimalarial course'
    WHEN service_code = 'DRUG-ANTIB' THEN 'Antibiotic course'
    WHEN service_code = 'DRUG-ANTIHYP' THEN 'Antihypertensive (monthly)'
    WHEN service_code = 'DRUG-INSULIN' THEN 'Insulin / diabetes meds (monthly)'
    WHEN service_code = 'PROC-SUTURE' THEN 'Minor wound suturing'
    WHEN service_code = 'PHYSIO' THEN 'Physiotherapy session'
    WHEN service_code = 'DIAL-HD' THEN 'Haemodialysis session'
    WHEN service_code = 'DEL-NORMAL' THEN 'Normal delivery'
    WHEN service_code = 'PROC-CSEC' THEN 'Caesarean section'
    WHEN service_code = 'PROC-APPEND' THEN 'Appendicectomy'
    WHEN service_code = 'BED-GEN' THEN 'Inpatient bed day (general)'
    WHEN service_code = 'BED-ICU' THEN 'Inpatient bed day (ICU)'
    WHEN service_code = 'PROC-CABG' THEN 'Coronary artery bypass'
    ELSE 'Other / Unmapped service'
END AS service_description,
CASE
    WHEN service_code = 'CONS-OPD' THEN 'Consultation'
    WHEN service_code = 'ANC-VISIT' THEN 'Maternity'
    WHEN service_code IN ('LAB-MAL', 'LAB-URI', 'LAB-GLU', 'LAB-CBC') THEN 'Laboratory'
    WHEN service_code IN ('XR-CHEST', 'US-ABD') THEN 'Imaging'
    WHEN service_code IN ('DRUG-ANTIMAL', 'DRUG-ANTIB', 'DRUG-ANTIHYP', 'DRUG-INSULIN') THEN 'Pharmacy'
    WHEN service_code IN ('PROC-SUTURE', 'DIAL-HD', 'PROC-APPEND', 'PROC-CABG') THEN 'Procedure'
    WHEN service_code = 'PHYSIO' THEN 'Therapy'
    WHEN service_code IN ('DEL-NORMAL', 'PROC-CSEC') THEN 'Maternity'
    WHEN service_code IN ('BED-GEN', 'BED-ICU') THEN 'Inpatient'
    ELSE 'OTHER'
END AS service_category,
    quantity,
    unit_price_billed,
    quantity*unit_price_billed AS billed_amount,
    CAST(service_date AS DATE) AS service_date, --Format of date is in 'YYYY-MM-DD'
    ingest_month
FROM {{source('raw','claim_lines')}}


