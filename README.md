# 🏥 India Hospital Network: 30-Day Readmission & Clinical Risk Analytics (Python + SQL + Power BI)

![Executive Dashboard](dashboard.png)

## 📌 Business Context & Problem Statement
Unplanned 30-day hospital readmissions (`readmitted_30d = 1`) strain inpatient bed capacity, increase out-of-pocket medical costs for families, and trigger insurance claim denials across Indian hospitals. 

Acting as a **Clinical & Operations Data Analyst**, I analyzed **1,20,000 inpatient admissions across 33 Indian hospitals (2015–2024)** to answer:
1. What is the overall readmission rate and total financial cost exposure across the hospital network?
2. Which clinical departments, hospital wards, and discharge behaviors drive the highest bounce-back rates?
3. How do patient age and insurance coverage (`Ayushman`, `ESI`, `Private`, `Uninsured`) impact out-of-pocket financial burden and repeat admissions?

---

## 🏗️ Data Architecture & Star Schema Model
The raw Kaggle dataset consists of **5 relational CSV tables** (`admissions`, `patients`, `hospitals`, `diagnoses`, and `billing`). Using **Python (`Pandas` & `SQLite3`)**, I cleaned, deduplicated, and transformed the raw tables into a **3-table Star Schema** to prevent many-to-many double-counting:

* **`Fact_Admissions` (`1,20,000` rows):** Central fact table containing admission/discharge dates, length of stay (`los_days`), admission type (`Emergency`, `Elective`, `OPD`), ward type (`ICU`, `HDU`, `General`), discharge behavior (`Recovered`, `LAMA`, `Referred`, `Expired`), primary ICD-10 diagnosis (`diag_rank = 1`), rolled-up billing totals, and 30-day readmission flags.
* **`Dim_Patients` (`86,400` rows):** Patient demographics, engineered `age_group` brackets, comorbidity counts, and `insurance_type`.
* **`Dim_Hospitals` (`33` rows):** Hospital branch names, Indian states, hospital tiers (`Tier1`, `Tier2`, `Tier3`), and bed capacity.

---

## 🛠️ Tech Stack & Workflow
1. **Python (`Pandas`, `SQLite3`):**
   * Standardized Indian `DD/MM/YYYY` dates and removed duplicate keys.
   * Filtered `diagnoses.csv` to primary diagnoses (`diag_rank == 1`) and aggregated multi-line `billing.csv` records by `admission_id` to preserve exact `1,20,000` row integrity.
   * Loaded the clean schema into `hospital_warehouse.db` and exported Power BI-ready CSVs.
2. **SQL (`DB Browser for SQLite`):**
   * Executed multi-table `JOIN` and aggregation queries across disease categories, hospital tiers, discharge types, and patient insurance groups.
3. **Power BI Desktop & DAX:**
   * Built a **4-page interactive Power BI App** with page navigation buttons and synced cross-page slicers (`Insurance Type`, `State`, `Tier`).
   * Engineered dynamic DAX measures (`Total Admissions`, `30-Day Readmissions`, `Readmission Rate %`, `LAMA Readmission %`, `Readmission Cost Exposure`, `Avg Out-of-Pocket Cost`).

---

## 🔍 Key Findings & Actionable Recommendations

| Metric / Segment | Key Finding | Business & Clinical Recommendation |
| :--- | :--- | :--- |
| **Network Baseline** | **11.84%** readmission rate (`14,210` repeat visits) costing **₹2,627.30M** | Establish a centralized post-discharge tracking desk targeting a `<10.0%` benchmark. |
| **#1 Behavioral Trigger (`LAMA`)** | **17.80%** bounce-back rate for *Left Against Medical Advice* exits (~6% higher than Recovered) | Introduce **Day-2 financial counseling** to prevent patients from signing out early due to cost anxiety. |
| **High-Risk Clinical Departments** | **Perinatal (`18.63%`)**, **Cardiovascular (`16.58%`)**, and **Respiratory (`16.15%`)** lead bounce-backs | Mandate **Day-7 nurse tele-follow-ups** and medication checks for high-risk chronic and perinatal discharges. |
| **Demographic & Insurance Stress** | **Senior (`60+`) Ayushman (`23.33%`)** & **Uninsured (`20.08%`)** patients face peak risk and high cash burden | Station dedicated Ayushman/ESI enrollment coordinators in Emergency & ICU wards. |

---

## 📊 Power BI Multi-Page App Preview

### App Home Portal (`Page 0`)
![App Home Portal](home_page.png)

### Clinical & Ward Readmission Analysis (`Page 2`)
![Clinical Report](clinical_report.png)

### Patient Financial Burden & Demographic Risk (`Page 3`)
![Financial Report](financial_report.png)

---

## 📂 Repository Structure
* `1_hospital_etl_star_schema.ipynb` — Python ETL pipeline for data cleaning, primary diagnosis filtering, billing aggregation, and SQLite creation.
* `2_hospital_readmission_analysis.sql` — SQL `JOIN` queries uncovering clinical, behavioral, and financial readmission drivers.
* `3_India_Hospital_Readmission_App.pbix` — Interactive 4-page Power BI report with Star Schema data model and DAX KPIs.
* `*.png` — High-resolution previews of all four Power BI app pages.
