USE hospital_database;

-- Query 1: To print a list of all doctors based at a particular hospital.
SELECT * FROM doctors WHERE hospital_id = 'H006';

-- Query 2:To print a list of all prescriptions for a particular patient, ordered by the prescription date.
SELECT * FROM prescriptions
WHERE patient_id = 'P106'
ORDER BY prescription_date;

-- Query 3: To print a list of all prescriptions that a particular doctor has prescribed.
SELECT * FROM prescriptions
WHERE doctor_id = 'D061';

-- Query 4: To Print a table showing all prescriptions ordered by the patient name alphabetically.
SELECT patients.first_name, patients.last_name,
       medications.medication_name, prescriptions.prescription_date
FROM prescriptions
JOIN patients ON prescriptions.patient_id = patients.patient_id
JOIN medications ON prescriptions.medication_id = medications.medication_id
ORDER BY patients.first_name, patients.last_name;

-- Query 5: Add a new patient, registered with one of the doctors
--    (patients.doctor_id links the patient to their doctor)
INSERT INTO patients (patient_id, doctor_id, first_name, last_name, date_of_birth, address) 
VALUES ('P601', 'D001', 'Emma', 'Watson', '1990-05-14', 
        '12 Oak Street, Exeter, Devon, EX1 2AB');

-- Check: show the new patient with their doctor and hospital
SELECT p.patient_id, p.first_name, p.last_name, p.address,
       CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
       h.hospital_name
FROM patients p
JOIN doctors d ON d.doctor_id   = p.doctor_id
JOIN hospitals h ON h.hospital_id = d.hospital_id
WHERE p.patient_id = 'P601';

-- Query 6: Modify the address of an existing patient
UPDATE patients
SET address = '45 Elm Road, Exeter, Devon, EX4 7HH'
WHERE  patient_id = 'P001'; 

SELECT  patient_id, first_name, last_name, address
FROM patients
WHERE patient_id = 'P001';

-- Query 7: Mailing list : names and addresses of all patients
--    registered to doctors based at ONE particular hospital

SELECT CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
       p.address
FROM patients p
JOIN doctors   d ON d.doctor_id   = p.doctor_id
JOIN hospitals h ON h.hospital_id = d.hospital_id
WHERE h.hospital_name = 'Ashford General Hospital'
ORDER BY p.last_name, p.first_name;

-- Query 8: All doctors based at teaching hospitals that were
--    accredited between 2015 and 2024 (inclusive)
SELECT d.doctor_id,
       CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
       h.hospital_name,
       h.accreditation_date
FROM doctors d
JOIN hospitals h ON h.hospital_id = d.hospital_id
WHERE h.hospital_type = 'Teaching'
  AND h.accreditation_date BETWEEN '2015-01-01' AND '2024-12-31'
ORDER BY h.hospital_name, d.last_name;

-- Query 9: List all patients who may have a particular disease 
-- based on which medication they have been prescribed

SELECT DISTINCT p.patient_id,
       CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
       ds.disease_name
FROM patients p
JOIN prescriptions pr ON p.patient_id = pr.patient_id
JOIN medications m ON pr.medication_id = m.medication_id
JOIN disease_medication dm ON m.medication_id = dm.medication_id
JOIN diseases ds ON dm.disease_id = ds.disease_id
WHERE ds.disease_name = 'Type 2 Diabetes'
ORDER BY patient_name;

USE hospital_database;

--Query 10: doctors specialising in Asthma
SELECT d.doctor_id, d.first_name, d.last_name, dis.disease_name
FROM doctors d
INNER JOIN doctor_disease dd ON d.doctor_id = dd.doctor_id
INNER JOIN diseases dis ON dd.disease_id = dis.disease_id
WHERE dis.disease_name = 'Asthma';

-- Query 11: lab results for patients over 60
-- just subtracting birth year from current year to get rough age
SELECT l.lab_result_id, p.first_name, p.last_name, p.date_of_birth, l.test_type, l.test_result, l.test_date
FROM lab_results l
JOIN patients p on l.patient_id = p.patient_id
WHERE TIMESTAMPDIFF(YEAR, p.date_of_birth, CURDATE()) > 60;

-- Query 12: appointments for patient P001
SELECT a.appointment_id, p.first_name, p.last_name, d.first_name, d.last_name, a.appointment_datetime
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id
WHERE p.patient_id = 'P001'
ORDER BY a.appointment_datetime;

-- Query 13: appointments for doctor D003
SELECT a.appointment_id, d.first_name, d.last_name, p.first_name, p.last_name, a.appointment_datetime
FROM appointments a
JOIN doctors d ON a.doctor_id = d.doctor_id
JOIN patients p ON a.patient_id = p.patient_id
WHERE d.doctor_id = 'D003'
ORDER BY a.appointment_datetime;

-- Query 14: prescriptions from Riverside University Hospital (4 columns only)
-- had to use concat so doctor and patient names stay in 1 column each
SELECT m.medication_name,
       CONCAT(d.first_name, ' ', d.last_name) as doctor_name,
       CONCAT(p.first_name, ' ', p.last_name) as patient_name,
       h.hospital_name
FROM prescriptions pr
JOIN medications m on pr.medication_id = m.medication_id
JOIN doctors d on pr.doctor_id = d.doctor_id
JOIN patients p on pr.patient_id = p.patient_id
JOIN hospitals h on d.hospital_id = h.hospital_id
WHERE h.hospital_name = 'Riverside University Hospital'
ORDER BY m.medication_name;

-- Query 15 - lab results from hospitals accredited between 2013 and 2020
SELECT lr.lab_result_id, lr.test_type, lr.test_result, lr.test_date, h.hospital_name, h.accreditation_date
FROM lab_results lr
JOIN doctors d on lr.doctor_id = d.doctor_id
JOIN hospitals h on d.hospital_id = h.hospital_id
WHERE YEAR(h.accreditation_date) between 2013 and 2020;

--16) doctor who wrote the most prescriptions
SELECT d.doctor_id, d.first_name, d.last_name, COUNT(pr.prescription_id) AS total
FROM doctors d
JOIN prescriptions pr ON d.doctor_id = pr.doctor_id
GROUP BY d.doctor_id, d.first_name, d.last_name
ORDER BY total DESC
LIMIT 1;

-- Query 17: doctors at the hospital with the most beds
SELECT d.doctor_id, d.first_name, d.last_name, h.hospital_name, h.bed_count
FROM doctors d
JOIN hospitals h on d.hospital_id = h.hospital_id
WHERE h.bed_count = (select max(bed_count) from hospitals);

--  Query 18: hospitals accredited before 2015 with emergency services
SELECT hospital_name FROM hospitals
WHERE YEAR(accreditation_date) < 2015 AND emergency_service_availability = 0;

--Query 19: patients registered with doctors at hospitals under 400 beds
SELECT p.patient_id, p.first_name, p.last_name, h.hospital_name, h.bed_count
FROM patients p
JOIN doctors d ON p.doctor_id = d.doctor_id
JOIN hospitals h ON d.hospital_id = h.hospital_id
WHERE h.bed_count < 400;
        
