SELECT 
    diag_category,
    COUNT(admission_id) AS total_admissions,
    SUM(readmitted_30d) AS total_readmissions,
    ROUND(100.0 * SUM(readmitted_30d) / COUNT(admission_id), 2) AS readmission_rate_pct,
    ROUND(AVG(los_days), 1) AS avg_stay_days,
    ROUND(AVG(total_cost_inr), 0) AS avg_bill_inr
FROM Fact_Admissions
GROUP BY diag_category
ORDER BY readmission_rate_pct DESC;


SELECT 
    h.tier,
    a.discharge_type,
    COUNT(a.admission_id) AS total_admissions,
    ROUND(100.0 * SUM(a.readmitted_30d) / COUNT(a.admission_id), 2) AS readmission_rate_pct,
    ROUND(AVG(a.los_days), 1) AS avg_stay_days
FROM Fact_Admissions a
JOIN Dim_Hospitals h ON a.hospital_id = h.hospital_id
GROUP BY h.tier, a.discharge_type
ORDER BY readmission_rate_pct DESC;


SELECT 
    p.age_group,
    p.insurance_type,
    COUNT(a.admission_id) AS total_admissions,
    ROUND(100.0 * SUM(a.readmitted_30d) / COUNT(a.admission_id), 2) AS readmission_rate_pct,
    ROUND(AVG(a.out_of_pocket_inr), 0) AS avg_out_of_pocket_inr
FROM Fact_Admissions a
JOIN Dim_Patients p ON a.patient_id = p.patient_id
GROUP BY p.age_group, p.insurance_type
ORDER BY readmission_rate_pct DESC
LIMIT 10;

