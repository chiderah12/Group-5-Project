USE hospital_database;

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
        
