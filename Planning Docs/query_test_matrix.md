# SQL Query Validation & Test Matrix

This matrix tracks the functional validation criteria for Queries 1–19 against `hospital_database`.

| Query | Category | Key Validation Check | Edge Case / Note |
| :--- | :--- | :--- | :--- |
| **Q1** | Filter (`SELECT`) | Returns only doctors matching `hospital_id = 'H006'` | Confirm string quotes on `VARCHAR` ID |
| **Q2** | Filter + Sort | Prescriptions for `'P106'` sorted ascending by `prescription_date` | Verify chronological order across years |
| **Q3** | Filter (`SELECT`) | Returns all prescriptions issued by `'D061'` | Check doctor exists in `doctors` table |
| **Q4** | Multi-table Join | Joins `prescriptions`, `patients`, and `medications`; sorted by `last_name`, `first_name` | Verify no Cartesian product duplicates |
| **Q5** | `INSERT` + Verify | New patient `'P601'` links to valid `doctor_id` and `hospital_name` | Foreign key fails if `doctor_id` is invalid |
| **Q6** | `UPDATE` + Verify | Updates `address` for `'P001'` without affecting other rows | Scoped strictly by primary key `patient_id` |
| **Q7** | 3-Table Join | Patient names and addresses for `'Ashford General Hospital'` | Ordered alphabetically by patient name |
| **Q8** | Date Range Filter | Doctors at `'Teaching'` hospitals accredited `2015-01-01` to `2024-12-31` | Excludes `NULL` accreditation dates |
| **Q9** | 5-Table Join | `DISTINCT` patients linked to `'Type 2 Diabetes'` via prescribed medications | `DISTINCT` prevents duplicate patient rows |
| **Q10** | Junction Join | Doctors specialising in `'Asthma'` via `doctor_disease` | Uses `INNER JOIN` across junction table |
| **Q11** | Date Calculation | Lab results for patients aged `> 60` | Uses `YEAR(CURDATE()) - YEAR(date_of_birth)` |
| **Q12** | Appointment Lookup | All appointments for `'P001'` ordered by `appointment_datetime` | Displays both patient and doctor names |
| **Q13** | Schedule Lookup | All appointments for `'D003'` ordered by `appointment_datetime` | Confirms chronological sorting |
| **Q14** | 5-Table Join | Prescriptions from `'Riverside University Hospital'` sorted by `medication_name` | Links prescriptions to hospital via `doctors` |
| **Q15** | Accreditation Filter | Lab results from hospitals accredited between `2013` and `2020` | Inclusive `BETWEEN` check on `YEAR()` |
| **Q16** | Aggregation | Doctor with highest `COUNT(prescription_id)` using `GROUP BY` + `LIMIT 1` | Ordered descending by `total` |
| **Q17** | Subquery | Doctors at hospital(s) matching `MAX(bed_count)` | Handles ties if multiple hospitals share max beds |
| **Q18** | Boolean + Date | Hospitals accredited `< 2015` with `emergency_service_availability = 1` | Excludes `NULL` dates and `0` flag |
| **Q19** | Capacity Filter | Patients registered with doctors at hospitals with `bed_count < 400` | Joins `patients` → `doctors` → `hospitals` |
