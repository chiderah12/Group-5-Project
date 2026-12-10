-- ============================================================================
-- Hospital Management Database — Data Integrity & Verification Checks
-- Purpose: Validate table populations, referential integrity, and key fields
--          prior to running analytical queries 1-19.
-- ============================================================================

USE hospital_database;

-- ----------------------------------------------------------------------------
-- 1. Row Count Summary Across All 10 Tables
-- ----------------------------------------------------------------------------
SELECT 'hospitals' AS table_name, COUNT(*) AS row_count FROM hospitals
UNION ALL
SELECT 'doctors', COUNT(*) FROM doctors
UNION ALL
SELECT 'patients', COUNT(*) FROM patients
UNION ALL
SELECT 'medications', COUNT(*) FROM medications
UNION ALL
SELECT 'diseases', COUNT(*) FROM diseases
UNION ALL
SELECT 'prescriptions', COUNT(*) FROM prescriptions
UNION ALL
SELECT 'appointments', COUNT(*) FROM appointments
UNION ALL
SELECT 'lab_results', COUNT(*) FROM lab_results
UNION ALL
SELECT 'doctor_disease', COUNT(*) FROM doctor_disease
UNION ALL
SELECT 'disease_medication', COUNT(*) FROM disease_medication;

-- ----------------------------------------------------------------------------
-- 2. Foreign Key & Orphan Record Checks (Expected: 0 rows returned for each)
-- ----------------------------------------------------------------------------

-- Doctors without a valid hospital
SELECT d.doctor_id, d.hospital_id
FROM doctors d
LEFT JOIN hospitals h ON d.hospital_id = h.hospital_id
WHERE h.hospital_id IS NULL;

-- Patients without a valid assigned doctor
SELECT p.patient_id, p.doctor_id
FROM patients p
LEFT JOIN doctors d ON p.doctor_id = d.doctor_id
WHERE d.doctor_id IS NULL;

-- Prescriptions with invalid patient, doctor, or medication references
SELECT pr.prescription_id
FROM prescriptions pr
LEFT JOIN patients p ON pr.patient_id = p.patient_id
LEFT JOIN doctors d ON pr.doctor_id = d.doctor_id
LEFT JOIN medications m ON pr.medication_id = m.medication_id
WHERE p.patient_id IS NULL
   OR d.doctor_id IS NULL
   OR m.medication_id IS NULL;

-- Appointments with invalid patient or doctor references
SELECT a.appointment_id
FROM appointments a
LEFT JOIN patients p ON a.patient_id = p.patient_id
LEFT JOIN doctors d ON a.doctor_id = d.doctor_id
WHERE p.patient_id IS NULL
   OR d.doctor_id IS NULL;

-- Lab results with invalid patient or doctor references
SELECT lr.lab_result_id
FROM lab_results lr
LEFT JOIN patients p ON lr.patient_id = p.patient_id
LEFT JOIN doctors d ON lr.doctor_id = d.doctor_id
WHERE p.patient_id IS NULL
   OR d.doctor_id IS NULL;

-- ----------------------------------------------------------------------------
-- 3. Domain & Sanity Checks
-- ----------------------------------------------------------------------------

-- Verify bed counts are positive integers
SELECT hospital_id, hospital_name, bed_count
FROM hospitals
WHERE bed_count <= 0;

-- Verify emergency service flag only contains binary values (0 or 1)
SELECT hospital_id, hospital_name, emergency_service_availability
FROM hospitals
WHERE emergency_service_availability NOT IN (0, 1);

-- Verify no patients have a future date of birth
SELECT patient_id, first_name, last_name, date_of_birth
FROM patients
WHERE date_of_birth > CURDATE();

-- Verify hospital_name uniqueness
SELECT hospital_name, COUNT(*) AS occurrences
FROM hospitals
GROUP BY hospital_name
HAVING COUNT(*) > 1;
