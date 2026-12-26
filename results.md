# Query Results Report — Stage 2: Healthcare Retention (Ahmedabad)

**Cutoff Date:** 2026-12-26  
**Churn Definition:** Patients with at least one paid visit who have had **no paid visit in the last 90 days**.

## 1. Repeat-Purchase Analysis
- **Business answer:** Specialty/flagship centers (**SG Highway Center** at 81.98%, **Navrangpura Flagship** at 78.57%) retain repeat patients better than **Maninagar Clinic** (62.34%) and **Satellite Care** (59.30%).

| Branch | Total Patients | Repeat Patients (2+) | Repeat Rate | Avg Visits |
| :--- | :---: | :---: | :---: | :---: |
| SG Highway Center | 111 | 91 | 81.98% | 2.25 |
| Navrangpura Flagship | 126 | 99 | 78.57% | 2.32 |
| Maninagar Clinic | 77 | 48 | 62.34% | 1.97 |
| Satellite Care | 86 | 51 | 59.30% | 1.86 |

## 2. Churn Summary
- **Business answer:** 21.0% of patients (84/400) are churned (>90 days inactive) and average only 1.51 visits, showing drop-off happens mostly after the first visit.

| Status | Patients | Share | Avg Visits |
| :--- | :---: | :---: | :---: |
| Active (<=90d) | 316 | 79.0% | 2.30 |
| Churned (>90d) | 84 | 21.0% | 1.51 |

## 3. Cohort Retention Table (% Retained)
- **Business answer:** Month-1 retention sits between 37.5% and 50.0% across cohorts, with gradual decay through Month 4.

| Cohort | Size | M0 | M1 | M2 | M3 | M4 |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| 2026-07 | 88 | 100.0% | 37.5% | 35.2% | 28.4% | 21.6% |
| 2026-08 | 90 | 100.0% | 48.9% | 40.0% | 34.4% | 28.9% |
| 2026-09 | 68 | 100.0% | 45.6% | 45.6% | 32.4% | — |
| 2026-10 | 82 | 100.0% | 46.3% | 41.5% | — | — |
| 2026-11 | 72 | 100.0% | 50.0% | — | — | — |

## 4. Statistical Test
- **Test:** Two-proportion z-test comparing Flagship/SG Highway hubs (190/237 = 80.17%) vs. Satellite/Maninagar clinics (99/163 = 60.74%).
- **Result:** Difference = +19.43 percentage points, `z = 4.265`, two-sided `p = 0.000020`, **95% CI: [10.38%, 28.49%]**.
- **Caveat:** Specialty mix and follow-up acuity are not controlled in this test.