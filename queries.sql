-- 1. Repeat-Purchase Analysis (JOIN + CTE)
WITH patient_visits AS (
    SELECT
        p.patient_id,
        c.branch_name,
        COUNT(v.visit_id) AS total_visits,
        SUM(v.fee_inr) AS total_spend_inr
    FROM patients p
    JOIN visits v ON p.patient_id = v.patient_id
    JOIN clinics c ON v.clinic_id = c.clinic_id
    WHERE v.payment_status = 'Paid'
    GROUP BY p.patient_id, c.branch_name
)
SELECT
    branch_name,
    COUNT(*) AS total_patients,
    SUM(CASE WHEN total_visits >= 2 THEN 1 ELSE 0 END) AS repeat_patients,
    ROUND(100.0 * SUM(CASE WHEN total_visits >= 2 THEN 1 ELSE 0 END) / COUNT(*), 2) AS repeat_rate_pct
FROM patient_visits
GROUP BY branch_name
ORDER BY repeat_rate_pct DESC;

-- 2. Churn Definition & Query (Inactive > 90 days from 2026-12-26)
WITH last_visit AS (
    SELECT
        patient_id,
        MAX(visit_date) AS last_visit_date,
        COUNT(*) AS total_visits
    FROM visits
    WHERE payment_status = 'Paid'
    GROUP BY patient_id
)
SELECT
    CASE
        WHEN julianday('2026-12-26') - julianday(last_visit_date) > 90 THEN 'Churned (>90d)'
        ELSE 'Active (<=90d)'
    END AS status,
    COUNT(*) AS patients,
    ROUND(AVG(total_visits), 2) AS avg_visits
FROM last_visit
GROUP BY status;

-- 3. Cohort Retention Table (CTEs + Month Index)
WITH first_visits AS (
    SELECT
        patient_id,
        strftime('%Y-%m', MIN(visit_date)) AS cohort_month
    FROM visits
    WHERE payment_status = 'Paid'
    GROUP BY patient_id
),
cohort_activity AS (
    SELECT DISTINCT
        fv.cohort_month,
        v.patient_id,
        (
            (CAST(substr(strftime('%Y-%m', v.visit_date), 1, 4) AS INTEGER)
             - CAST(substr(fv.cohort_month, 1, 4) AS INTEGER)) * 12
            + (CAST(substr(strftime('%Y-%m', v.visit_date), 6, 2) AS INTEGER)
               - CAST(substr(fv.cohort_month, 6, 2) AS INTEGER))
        ) AS month_index
    FROM visits v
    JOIN first_visits fv ON v.patient_id = fv.patient_id
    WHERE v.payment_status = 'Paid'
),
cohort_sizes AS (
    SELECT cohort_month, COUNT(*) AS cohort_size
    FROM first_visits
    GROUP BY cohort_month
)
SELECT
    ca.cohort_month,
    cs.cohort_size,
    ca.month_index,
    COUNT(*) AS retained_patients,
    ROUND(100.0 * COUNT(*) / cs.cohort_size, 1) AS retention_pct
FROM cohort_activity ca
JOIN cohort_sizes cs ON ca.cohort_month = cs.cohort_month
WHERE ca.month_index BETWEEN 0 AND 4
GROUP BY ca.cohort_month, cs.cohort_size, ca.month_index
ORDER BY ca.cohort_month, ca.month_index;

-- 4. Follow-Up Gap (Window Functions: LAG & ROW_NUMBER)
WITH visit_gaps AS (
    SELECT
        patient_id,
        visit_date,
        LAG(visit_date) OVER (PARTITION BY patient_id ORDER BY visit_date) AS prev_visit_date,
        ROW_NUMBER() OVER (PARTITION BY patient_id ORDER BY visit_date) AS visit_number
    FROM visits
    WHERE payment_status = 'Paid'
)
SELECT
    visit_number,
    COUNT(*) AS transitions,
    ROUND(AVG(julianday(visit_date) - julianday(prev_visit_date)), 1) AS avg_days_between_visits
FROM visit_gaps
WHERE prev_visit_date IS NOT NULL
GROUP BY visit_number
ORDER BY visit_number;