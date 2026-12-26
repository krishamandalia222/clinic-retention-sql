# Schema Diagram — Ahmedabad Multi-Specialty Clinic Chain

```mermaid
erDiagram
    PATIENTS ||--o{ VISITS : books
    CLINICS ||--o{ VISITS : hosts

    PATIENTS {
        int patient_id PK
        string city
        string area
        string age_group
        date registration_date
    }
    CLINICS {
        int clinic_id PK
        string branch_name
        string locality
        string specialty_focus
    }
    VISITS {
        int visit_id PK
        int patient_id FK
        int clinic_id FK
        string specialty
        date visit_date
        float fee_inr
        string payment_status
    }