# clinic-retention-sql

SQLite healthcare retention & churn analysis for a multi-specialty clinic chain in Ahmedabad (cutoff date: `2026-12-26`, 90-day inactivity churn rule).

## Files
- `schema.sql` — SQLite schema (`clinics`, `patients`, `visits`) with foreign keys and indexes.
- `queries.sql` — Repeat-purchase, churn, cohort retention, and follow-up gap queries (`JOIN`, `CTE`, `LAG`, `ROW_NUMBER`).
- `diagram.md` — Mermaid Entity-Relationship Diagram (ERD).
- `results.md` — Query tables, business answers, and two-proportion z-test.
- `repeat_rate.csv`, `churn_summary.csv`, `cohort_retention.csv`, `follow_up_gaps.csv` — Exported query results.

## Key Findings
- **Branch repeat rate:** Flagship/specialty hubs (**80.17%**, 190/237) vs. satellite/community clinics (**60.74%**, 99/163) — `+19.43` pp, `z = 4.265`, `p = 0.000020`, 95% CI `[10.38%, 28.49%]`.
- **Churn:** **21.0%** churned (84/400 patients, avg 1.51 visits) vs. **79.0%** active (316/400, avg 2.30 visits).