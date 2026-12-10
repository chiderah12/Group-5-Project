USE hospital_database;
#query 1: To print a list of all doctors based at a particular hospital.
SELECT * FROM doctors WHERE hospital_id = 'H006';

#query 2:To print a list of all prescriptions for a particular patient, ordered by the prescription date.
SELECT * FROM prescriptions
WHERE patient_id = 'P106'
ORDER BY prescription_date;

#query 3: To print a list of all prescriptions that a particular doctor has prescribed.
SELECT * FROM prescriptions
WHERE doctor_id = 'D061';

#query 4: To Print a table showing all prescriptions ordered by the patient name alphabetically.
SELECT patients.first_name, patients.last_name,
       medications.medication_name, prescriptions.prescription_date
FROM prescriptions
JOIN patients ON prescriptions.patient_id = patients.patient_id
JOIN medications ON prescriptions.medication_id = medications.medication_id
ORDER BY patients.first_name, patients.last_name;
