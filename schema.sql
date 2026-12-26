CREATE TABLE clinics (
    clinic_id INTEGER PRIMARY KEY,
    branch_name TEXT NOT NULL,
    locality TEXT NOT NULL,
    specialty_focus TEXT NOT NULL
);

CREATE TABLE patients (
    patient_id INTEGER PRIMARY KEY,
    city TEXT NOT NULL DEFAULT 'Ahmedabad',
    area TEXT NOT NULL,
    age_group TEXT NOT NULL,
    registration_date DATE NOT NULL
);

CREATE TABLE visits (
    visit_id INTEGER PRIMARY KEY,
    patient_id INTEGER NOT NULL,
    clinic_id INTEGER NOT NULL,
    specialty TEXT NOT NULL,
    visit_date DATE NOT NULL,
    fee_inr REAL NOT NULL,
    payment_status TEXT NOT NULL DEFAULT 'Paid',
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (clinic_id) REFERENCES clinics(clinic_id)
);